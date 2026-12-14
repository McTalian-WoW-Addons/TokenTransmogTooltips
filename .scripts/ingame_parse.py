#!/usr/bin/env python3
"""Turn pasted in-game extractor output into a token_gen.py plan.

The input file holds, in any order:
- token lines, from the Dungeon Journal "Extract Tokens" button or typed by hand:
    [249361] - Voidcast Corrupted Nullcore - LEGGINGS - RAID_FINDER(4) -- Classes: Hunter, Shaman, Evoker
    [203612] - Primalist Cloth Helm - HELM - The Forbidden Reach
- appearance blocks from /tttgen, in Set Label mode:
    ### WARLOCK - Raging Tempest - The Forbidden Reach
    HELM, 77272, 185704
  or Item List mode:
    ### CLOTH
      BELT, 40608, { 104107, 105514 }
A "## AUDIT" block from /tttgen overrides the TEMPLATE pick for each slot it
lists: the "[X]" lines are the chosen sources (several are allowed when they
share one appearance).
"""

import argparse
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

import wago_seed

CLASS_FILES = [c for c, _ in wago_seed.CLASSES]
CLASS_BY_TITLE = {title.lower(): c for c, title in wago_seed.CLASSES}
ARMOR = {
    "CLOTH": ["PRIEST", "MAGE", "WARLOCK"],
    "LEATHER": ["ROGUE", "MONK", "DRUID", "DEMONHUNTER"],
    "MAIL": ["HUNTER", "SHAMAN", "EVOKER"],
    "PLATE": ["WARRIOR", "PALADIN", "DEATHKNIGHT"],
}
ARMOR_OF = {c: armor for armor, classes in ARMOR.items() for c in classes}
DIFFICULTY_LABELS = {label: key for label, key, _ in wago_seed.DIFFICULTIES}
SLOT_ORDER = [
    "HELM",
    "SHOULDERS",
    "CLOAK",
    "CHEST",
    "BELT",
    "LEGGINGS",
    "BOOTS",
    "BRACERS",
    "GAUNTLETS",
]

TOKEN = re.compile(
    r"^(?:--\s*)?\[(\d+)\]\s*-\s*(.+?)\s*-\s*([A-Z_ ()]+?)\s*-\s*(.+?)\s*$"
)
HEADER_SET = re.compile(r"^###\s+([A-Z]+)\s+-\s+(.+?)\s+-\s+(.+?)\s*$")
HEADER_ARMOR = re.compile(r"^###\s+(CLOTH|LEATHER|MAIL|PLATE)\s*$")
ROW = re.compile(r"^\s*([A-Z]+),\s*(\d+),\s*\{?\s*([\d,\s]+?)\s*\}?\s*,?\s*$")


AUDIT_BLOCK = re.compile(r"^## AUDIT.*?(?=^## |^```|\Z)", re.M | re.S)
AUDIT_PICK = re.compile(r"^\[([ Xx])\].*?appearanceID=(\d+), modID=(\d+)")


def split_audit(text):
    """(text without AUDIT blocks, joined AUDIT blocks)."""
    audits = AUDIT_BLOCK.findall(text)
    return AUDIT_BLOCK.sub("", text), "\n".join(audits)


def parse_audit(audit):
    """{(class file, label, slot): {appearanceID: [modID]}} from [X] lines."""
    picks, header, problems = {}, None, []
    entries = defaultdict(list)
    for line in audit.splitlines():
        match = re.match(
            r"^###\s+([A-Z]+)\s+-\s+.+?\s+-\s+(.+?)\s+-\s+([A-Z]+)\s*$", line
        )
        if match:
            header = match.groups()
            entries[header]
            continue
        pick = AUDIT_PICK.match(line.strip())
        if header and pick:
            entries[header].append(
                (pick.group(1) != " ", pick.group(2), int(pick.group(3)))
            )
    for header, candidates in entries.items():
        if not candidates:
            continue  # "No sources found"
        chosen = [(a, m) for marked, a, m in candidates if marked]
        appearances = {a for a, _ in chosen}
        if len(appearances) != 1:
            problems.append(
                f"{' - '.join(header)}: mark exactly one appearance with [X]"
            )
            continue
        picks[header] = {appearances.pop(): sorted(m for _, m in chosen)}
    if problems:
        sys.exit("AUDIT problems:\n  " + "\n  ".join(problems))
    return picks


def parse_tokens(text):
    """[{id, name, slot, rest, classes}] with duplicates (one per difficulty) removed."""
    seen, tokens = set(), []
    for line in text.splitlines():
        match = TOKEN.match(line.strip())
        if not match or int(match.group(1)) in seen:
            continue
        item_id, name, slot, rest = match.groups()
        seen.add(int(item_id))
        classes = []
        if "Classes:" in rest:
            rest, _, names = rest.partition("--")
            for title in names.split("Classes:", 1)[1].split(","):
                key = title.strip().lower()
                if key not in CLASS_BY_TITLE:
                    sys.exit(f"Unknown class {title.strip()!r} on token {item_id}")
                classes.append(CLASS_BY_TITLE[key])
        tokens.append(
            {
                "id": int(item_id),
                "name": name,
                "slot": slot.strip(),
                "rest": rest.strip(),
                "classes": classes,
            }
        )
    return tokens


def parse_appearances(text):
    """{(header owner, label): {slot: {appearanceID: [modID]}}}.

    owner is a class file (Set Label mode) or an armor type (Item List mode);
    label is the set description, or None in Item List mode.
    """
    blocks, current = defaultdict(dict), None
    for line in text.splitlines():
        armor = HEADER_ARMOR.match(line)
        header = HEADER_SET.match(line)
        if armor:
            current = (armor.group(1), None)
        elif header and header.group(1) in CLASS_FILES:
            current = (header.group(1), header.group(3))
        elif line.startswith("#"):
            current = None
        elif current:
            row = ROW.match(line)
            if row:
                slot, appearance, mods = row.groups()
                blocks[current][slot] = {
                    appearance: [int(m) for m in re.findall(r"\d+", mods)]
                }
    return blocks


def raid_plan(args, tokens, blocks):
    group_tokens = [t for t in tokens if t["classes"]]
    curios = [
        {"id": t["id"], "name": t["name"]}
        for t in tokens
        if not t["classes"] and (t["slot"] == "ALL" or t["name"].endswith("Curio"))
    ]
    if not group_tokens:
        sys.exit(
            "No token lines with 'Classes:' found; the raid pattern needs Extract Tokens output"
        )
    indexed = [
        dict(t, classes=[CLASS_FILES.index(c) for c in t["classes"]])
        for t in group_tokens
    ]
    renames = dict(r.split("=", 1) for r in args.group_name or [])
    names = wago_seed.group_names(indexed, renames)
    groups = sorted(
        (
            {"key": n.upper(), "name": n, "classes": [CLASS_FILES[i] for i in mask]}
            for mask, n in names.items()
        ),
        key=lambda g: g["key"],
    )
    gear = defaultdict(dict)
    labels = set()
    unknown = sorted({str(lb) for _, lb in blocks if lb not in DIFFICULTY_LABELS})
    if unknown:
        sys.exit(
            "Raid appearance blocks need a difficulty label; got: " + ", ".join(unknown)
        )
    for (owner, label), slots in blocks.items():
        labels.add(DIFFICULTY_LABELS[label])
        gear[owner][DIFFICULTY_LABELS[label]] = slots
    difficulties = [key for _, key, _ in wago_seed.DIFFICULTIES if key in labels]
    if not difficulties:
        sys.exit("No raid appearance blocks with a difficulty label found")
    slots = [s for s in SLOT_ORDER if any(t["slot"] == s for t in group_tokens)]
    return {
        "dir": args.dir,
        "pattern": "raid",
        "difficulties": difficulties,
        "slots": slots,
        "groups": groups,
        "gear": gear,
        "tokens": [
            {
                "id": t["id"],
                "name": t["name"],
                "group": names[tuple(i["classes"])].upper(),
                "slot": t["slot"],
            }
            for t, i in zip(group_tokens, indexed, strict=True)
        ],
        "curios": curios,
    }


def armor_plan(args, tokens, blocks):
    if not args.source_key:
        sys.exit("The armor pattern needs --source-key, e.g. NAZJATAR")
    per_armor = {}
    for (owner, label), slots in blocks.items():
        if label is not None and args.label and label != args.label:
            continue
        armor = owner if owner in ARMOR else ARMOR_OF[owner]
        if armor in per_armor and per_armor[armor] != slots:
            sys.exit(f"Two different {armor} blocks; pass --label to pick one")
        per_armor[armor] = slots
    missing = [a for a in ARMOR if a not in per_armor]
    if missing:
        sys.exit(f"No appearance data for {', '.join(missing)}")
    gear = {c: {args.source_key: per_armor[ARMOR_OF[c]]} for c in CLASS_FILES}
    plan_tokens = []
    for token in tokens:
        words = token["name"].upper().split()
        armor = next((a for a in ARMOR if a in words), "*")
        plan_tokens.append(
            {
                "id": token["id"],
                "name": token["name"],
                "group": armor,
                "slot": token["slot"],
            }
        )
    slots = [s for s in SLOT_ORDER if any(t["slot"] == s for t in plan_tokens)]
    return {
        "dir": args.dir,
        "pattern": "armor",
        "difficulties": [args.source_key],
        "slots": slots,
        "groups": [
            {
                "key": a,
                "name": a.capitalize(),
                "classes": [c for c in CLASS_FILES if ARMOR_OF[c] == a],
            }
            for a in ARMOR
        ],
        "gear": gear,
        "tokens": plan_tokens,
    }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("input", help="text file with the pasted output")
    parser.add_argument(
        "--dir", required=True, help="folder under Raids/, e.g. ForbiddenReach"
    )
    parser.add_argument("--pattern", choices=["raid", "armor"], required=True)
    parser.add_argument(
        "--source-key", help="armor: the single data key, e.g. THE_FORBIDDEN_REACH"
    )
    parser.add_argument(
        "--label", help="armor: keep only Set Label blocks with this description"
    )
    parser.add_argument(
        "--group-name",
        action="append",
        metavar="WORD=NAME",
        help="raid: rename a token group",
    )
    parser.add_argument(
        "--skip", action="append", type=int, default=[], help="ignore this token ID"
    )
    parser.add_argument("-o", "--output", required=True, help="plan JSON to write")
    args = parser.parse_args(argv)

    text, audit = split_audit(Path(args.input).read_text(encoding="utf-8"))
    tokens = [t for t in parse_tokens(text) if t["id"] not in args.skip]
    blocks = parse_appearances(text)
    unmatched = []
    for (owner, label, slot), pick in parse_audit(audit).items():
        if (owner, label) in blocks:
            blocks[(owner, label)][slot] = pick
        else:
            unmatched.append(f"{owner} - {label} - {slot}")
    if unmatched:
        sys.exit("AUDIT picks match no appearance block:\n  " + "\n  ".join(unmatched))
    bad_slots = sorted(
        {t["slot"] for t in tokens if t["classes"] or args.pattern == "armor"}
        - set(SLOT_ORDER)
    )
    if bad_slots:
        sys.exit(
            f"Token slot(s) not in {', '.join(SLOT_ORDER)}: {', '.join(bad_slots)}; "
            "edit the slot in the input file (the Wowhead scraper writes TOKEN when unknown)"
        )
    if not tokens or not blocks:
        sys.exit(
            f"Found {len(tokens)} token lines and {len(blocks)} appearance blocks; need both"
        )
    plan = (
        raid_plan(args, tokens, blocks)
        if args.pattern == "raid"
        else armor_plan(args, tokens, blocks)
    )
    Path(args.output).write_text(json.dumps(plan, indent=2) + "\n", encoding="utf-8")
    print(
        f"wrote {args.output}: {len(plan['tokens'])} tokens, {len(plan['groups'])} groups"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
