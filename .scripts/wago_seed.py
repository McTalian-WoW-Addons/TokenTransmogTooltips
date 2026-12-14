#!/usr/bin/env python3
"""Seed raid tier token data from wago.tools, without the game client.

Prints the "Token Data Output" and "Appearance Data Output" blocks of a token
record, in the same shape as the in-game Extract Tokens button and /tttgen.
--plan-json writes the plan that token_gen.py renders into Raids/.

There is no direct token -> item table, so the mapping is inferred:
token (classes + slot) -> the raid's transmog set per class and difficulty ->
that set's source in the slot.

Supports Vault of the Incarnates onward, where the token's spell text names the
slot.
"""

import argparse
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

import wago

# Known token mismatches: {raid dir: {"missing_tokens": {issue: [item ID]}}}.
EXCEPTIONS = Path(__file__).resolve().parent / "wago_exceptions.json"

# Index + 1 is the class ID; bit `index` of a class mask.
CLASSES = [
    ("WARRIOR", "Warrior"),
    ("PALADIN", "Paladin"),
    ("HUNTER", "Hunter"),
    ("ROGUE", "Rogue"),
    ("PRIEST", "Priest"),
    ("DEATHKNIGHT", "Death Knight"),
    ("SHAMAN", "Shaman"),
    ("MAGE", "Mage"),
    ("WARLOCK", "Warlock"),
    ("MONK", "Monk"),
    ("DRUID", "Druid"),
    ("DEMONHUNTER", "Demon Hunter"),
    ("EVOKER", "Evoker"),
]

# (set description in DB2, data key, Enum.ItemCreationContext value)
DIFFICULTIES = [
    ("Raid Finder", "RAID_FINDER", 4),
    ("Normal", "NORMAL", 3),
    ("Heroic", "HEROIC", 5),
    ("Mythic", "MYTHIC", 6),
]

SLOTS = ["HELM", "SHOULDERS", "CHEST", "GAUNTLETS", "LEGGINGS"]

# ItemSparse.InventoryType -> slot. 5 is chest, 20 is robe.
INVENTORY_TYPES = {
    "1": "HELM",
    "3": "SHOULDERS",
    "5": "CHEST",
    "20": "CHEST",
    "10": "GAUNTLETS",
    "7": "LEGGINGS",
}

TOKEN_SPELL = re.compile(
    r"(?:Create|Synthesize) a soulbound .*?\b(head|shoulder|chest|hands?|legs?)\b"
    r" item appropriate for your class",
    re.IGNORECASE,
)

SPELL_SLOTS = {
    "head": "HELM",
    "shoulder": "SHOULDERS",
    "chest": "CHEST",
    "hand": "GAUNTLETS",
    "hands": "GAUNTLETS",
    "leg": "LEGGINGS",
    "legs": "LEGGINGS",
}


def slot_from_spell(description):
    match = TOKEN_SPELL.search(description or "")
    return SPELL_SLOTS[match.group(1).lower()] if match else None


def classes_in_mask(mask):
    """Class indexes set in a class mask. -1 (any class) yields none."""
    if mask <= 0:
        return []
    return [index for index in range(len(CLASSES)) if mask & (1 << index)]


def words(text):
    return {w for w in re.split(r"[^a-z0-9]+", (text or "").lower()) if len(w) >= 3}


def pick_source(candidates, set_name):
    """Choose the source whose item name best matches the set; oldest wins ties."""
    set_words = words(set_name)
    return min(
        candidates,
        key=lambda c: (-len(set_words & words(c["name"])), c["source_id"]),
    )


def find_instances(tables, names):
    wanted = {name.lower(): name for name in names}
    found = {}
    for row in tables.rows("JournalInstance"):
        if row["Name_lang"].lower() in wanted:
            found[row["ID"]] = row["Name_lang"]
    missing = set(wanted) - {name.lower() for name in found.values()}
    if missing:
        sys.exit(f"No journal instance named: {', '.join(wanted[m] for m in missing)}")
    return found


def find_tokens(tables, instance_ids):
    """Tier tokens and curios dropped in the given journal instances."""
    encounters = {
        row["ID"]
        for row in tables.rows("JournalEncounter")
        if row["JournalInstanceID"] in instance_ids
    }
    item_ids = {
        row["ItemID"]
        for row in tables.rows("JournalEncounterItem")
        if row["JournalEncounterID"] in encounters
    }
    items = {
        row["ID"]: row for row in tables.rows("ItemSparse") if row["ID"] in item_ids
    }

    item_effects = defaultdict(list)
    for row in tables.rows("ItemXItemEffect"):
        if row["ItemID"] in items:
            item_effects[row["ItemID"]].append(row["ItemEffectID"])
    wanted_effects = {e for effects in item_effects.values() for e in effects}
    effect_spells = {
        row["ID"]: row["SpellID"]
        for row in tables.rows("ItemEffect")
        if row["ID"] in wanted_effects
    }
    wanted_spells = set(effect_spells.values())
    descriptions = {
        row["ID"]: row["Description_lang"]
        for row in tables.rows("Spell")
        if row["ID"] in wanted_spells
    }

    tokens, curios = [], []
    for item_id, item in items.items():
        name = item["Display_lang"]
        slots = [
            slot_from_spell(descriptions.get(effect_spells.get(effect)))
            for effect in item_effects[item_id]
        ]
        slot = next((s for s in slots if s), None)
        if slot:
            tokens.append(
                {
                    "id": int(item_id),
                    "name": name,
                    "slot": slot,
                    "classes": classes_in_mask(int(item["AllowableClass"])),
                }
            )
        elif item["InventoryType"] == "0" and name.endswith(" Curio"):
            curios.append({"id": int(item_id), "name": name})

    def by_id(item):
        return item["id"]

    return sorted(tokens, key=by_id), sorted(curios, key=by_id)


def coverage_problems(tokens):
    """Slots, or classes within a slot, that no token covers."""
    problems = []
    for slot in SLOTS:
        in_slot = [t for t in tokens if t["slot"] == slot]
        if not in_slot:
            problems.append(f"{slot}: no token (missing --instance?)")
            continue
        covered = {c for t in in_slot for c in t["classes"]}
        problems.extend(
            f"{class_file} {slot}: no token"
            for index, (class_file, _) in enumerate(CLASSES)
            if index not in covered
        )
    return problems


def find_sets(tables, group_name):
    """{(class index, difficulty key): {id, name}} for a transmog set group."""
    group_ids = {
        row["ID"]
        for row in tables.rows("TransmogSetGroup")
        if row["Name_lang"].lower() == group_name.lower()
    }
    if not group_ids:
        sys.exit(f"No transmog set group named: {group_name}")
    descriptions = {
        row["ID"]: row["Description_lang"] for row in tables.rows("ItemNameDescription")
    }
    keys = {label: key for label, key, _ in DIFFICULTIES}

    sets = {}
    for row in tables.rows("TransmogSet"):
        if row["TransmogSetGroupID"] not in group_ids:
            continue
        difficulty = keys.get(descriptions.get(row["ItemNameDescriptionID"]))
        classes = classes_in_mask(int(row["ClassMask"]))
        if not difficulty or len(classes) != 1:
            continue
        key = (classes[0], difficulty)
        patch = int(row["PatchIntroduced"] or 0)
        if key in sets:
            # A later patch can add extra sets to the same group; the tier set
            # is the one introduced first.
            if patch == sets[key]["patch"]:
                sys.exit(
                    f"Two sets for {CLASSES[key[0]][0]} {difficulty}: "
                    f"{sets[key]['id']} and {row['ID']}"
                )
            if patch > sets[key]["patch"]:
                continue
        sets[key] = {"id": row["ID"], "name": row["Name_lang"], "patch": patch}
    return sets


def find_set_sources(tables, sets):
    """{set id: {slot: [source]}}, a source being one ItemModifiedAppearance."""
    set_ids = {s["id"] for s in sets.values()}
    members = defaultdict(set)
    for row in tables.rows("TransmogSetItem"):
        if row["TransmogSetID"] in set_ids:
            members[row["ItemModifiedAppearanceID"]].add(row["TransmogSetID"])

    appearances = {
        row["ID"]: row
        for row in tables.rows("ItemModifiedAppearance")
        if row["ID"] in members
    }
    item_ids = {row["ItemID"] for row in appearances.values()}
    items = {
        row["ID"]: row for row in tables.rows("ItemSparse") if row["ID"] in item_ids
    }

    result = defaultdict(lambda: defaultdict(list))
    for source_id, row in appearances.items():
        item = items.get(row["ItemID"])
        slot = item and INVENTORY_TYPES.get(item["InventoryType"])
        if not slot:
            continue
        for set_id in members[source_id]:
            result[set_id][slot].append(
                {
                    "source_id": int(source_id),
                    "appearance_id": int(row["ItemAppearanceID"]),
                    "name": item["Display_lang"],
                }
            )
    for slots in result.values():
        for sources in slots.values():
            sources.sort(key=lambda s: s["source_id"])
    return result


def build_gear(sets, sources, slots):
    """Pick a source for each class, difficulty, and slot."""
    # {(class index, difficulty): {slot: (picked source, all candidates)}}
    gear, problems = {}, []
    for class_index in range(len(CLASSES)):
        for _, difficulty, _ in DIFFICULTIES:
            label = f"{CLASSES[class_index][0]} {difficulty}"
            transmog_set = sets.get((class_index, difficulty))
            if not transmog_set:
                problems.append(f"{label}: no transmog set")
                continue
            picked = {}
            for slot in slots:
                candidates = sources.get(transmog_set["id"], {}).get(slot)
                if not candidates:
                    problems.append(f"{label} {slot}: set has no source")
                    continue
                picked[slot] = (
                    pick_source(candidates, transmog_set["name"]),
                    candidates,
                )
            gear[(class_index, difficulty)] = picked
    return gear, problems


def render_tokens(tokens, curios):
    lines = []
    for _, difficulty, context in DIFFICULTIES:
        lines.append(f"-- Extracted Token Data (Difficulty: {difficulty}) --")
        lines.append(
            "-- Format: [ITEMID] - Token Name - SLOT - "
            "DIFFICULTY(ItemCreationContext) -- [Classes]"
        )
        lines.append("")
        for token in tokens:
            names = ", ".join(CLASSES[i][1] for i in token["classes"])
            lines.append(
                f"[{token['id']}] - {token['name']} - {token['slot']} - "
                f"{difficulty}({context}) -- Classes: {names}"
            )
        for curio in curios:
            lines.append(
                f"[{curio['id']}] - {curio['name']} - ALL (curio) - "
                f"{difficulty}({context})"
            )
        lines.append("")
        lines.append(f"-- Total tokens found: {len(tokens) + len(curios)}")
        lines.append("")
    return "\n".join(lines).rstrip()


def render_appearances(group_name, sets, gear, slots):
    template = [f"=== Data for '{group_name}' ===", "", "## TEMPLATE"]
    audit = []
    for (class_index, difficulty), picked in gear.items():
        class_file = CLASSES[class_index][0]
        transmog_set = sets[(class_index, difficulty)]
        label = next(name for name, key, _ in DIFFICULTIES if key == difficulty)
        header = f"### {class_file} - {transmog_set['name']} - {label}"
        template.append(header)
        for slot in slots:
            if slot not in picked:
                continue
            source, candidates = picked[slot]
            template.append(f"{slot}, {source['appearance_id']}, {source['source_id']}")
            if len(candidates) > 1:
                audit.append(f"{header} - {slot}")
                for index, candidate in enumerate(candidates, 1):
                    marker = "[X]" if candidate is source else "[ ]"
                    audit.append(
                        f"{marker} sourceIndex={index}, setID={transmog_set['id']}, "
                        f"appearanceID={candidate['appearance_id']}, "
                        f"modID={candidate['source_id']}, name={candidate['name']}"
                    )
                audit.append("")
        template.append("")
    audit = audit or ["No multi-source slots detected."]
    return "\n".join(template + ["## AUDIT"] + audit).rstrip()


def read_existing(raid_dir):
    """{(CLASS, difficulty, slot): {appearanceID: [modID]}} from checked-in files."""
    existing = {}
    for path in sorted(Path(raid_dir).rglob("*.lua")):
        parsed = wago.parse_gear_file(path.read_text(encoding="utf-8"))
        if not parsed:
            continue
        class_file, difficulties = parsed
        for difficulty, slots in difficulties.items():
            for slot, appearances in slots.items():
                existing[(class_file, difficulty, slot)] = appearances
    return existing


def compare(gear, existing):
    """Compare generated picks with checked-in data.

    Returns (counts, differences). "exact" means same appearance and the picked
    modID is listed; "appearance" means same appearance, different modID.
    """
    generated = {
        (CLASSES[class_index][0], difficulty, slot): source
        for (class_index, difficulty), picked in gear.items()
        for slot, (source, _) in picked.items()
    }
    counts = {"exact": 0, "appearance": 0, "different": 0}
    differences = []
    for key in sorted(set(generated) | set(existing)):
        source, current = generated.get(key), existing.get(key)
        label = " ".join(key)
        if source is None or current is None:
            counts["different"] += 1
            side = "checked in" if source is None else "generated"
            differences.append(f"{label}: only {side}")
        elif source["appearance_id"] not in current:
            counts["different"] += 1
            differences.append(
                f"{label}: generated appearance {source['appearance_id']}, "
                f"checked in {sorted(current)}"
            )
        elif len(current) > 1:
            counts["different"] += 1
            extra = sorted(set(current) - {source["appearance_id"]})
            differences.append(f"{label}: extra appearances checked in {extra}")
        elif source["source_id"] not in current[source["appearance_id"]]:
            counts["appearance"] += 1
            differences.append(
                f"{label}: same appearance, generated modID {source['source_id']}, "
                f"checked in {current[source['appearance_id']]}"
            )
        else:
            counts["exact"] += 1
    return counts, differences


def load_missing_tokens(raid):
    """{item ID: issue} for tokens the raid's data is known to lack."""
    entry = json.loads(EXCEPTIONS.read_text(encoding="utf-8")).get(raid, {})
    return {
        item_id: issue
        for issue, item_ids in entry.get("missing_tokens", {}).items()
        for item_id in item_ids
    }


def check_tokens(found, checked_in, excused):
    """Compare token IDs. Returns (report lines, passed)."""
    missing = found - checked_in
    unexpected = sorted(missing - set(excused))
    extra = sorted(checked_in - found)
    stale = sorted(set(excused) - missing)
    lines = [
        f"tokens: {len(found & checked_in)} in both, "
        f"only generated {unexpected}, only checked in {extra}"
    ]
    for issue in sorted(set(excused.values())):
        known = sorted(i for i in missing if excused.get(i) == issue)
        if known:
            lines.append(f"known missing tokens (#{issue}): {known}")
    if stale:
        lines.append(f"no longer missing, remove from {EXCEPTIONS.name}: {stale}")
    return lines, not (unexpected or extra or stale)


def group_names(tokens, renames=None):
    """{class index tuple: name}, named by the first word most tokens share."""
    words_by_mask = defaultdict(lambda: defaultdict(int))
    for token in tokens:
        words_by_mask[tuple(token["classes"])][token["name"].split()[0]] += 1
    names = {}
    for mask, counts in words_by_mask.items():
        name = max(sorted(counts), key=counts.get)
        names[mask] = (renames or {}).get(name, name)
    if len(set(names.values())) != len(names):
        sys.exit(
            f"Two token groups share a name: {sorted(names.values())}; use --group-name"
        )
    return names


def dir_name(set_group):
    words = re.sub(r"^the\s+", "", set_group, flags=re.IGNORECASE)
    return "".join(
        w[:1].upper() + w[1:] for w in re.split(r"[^A-Za-z0-9]+", words) if w
    )


def build_plan(args, tokens, curios, gear, slots, problems, audit):
    """Plan JSON for token_gen.py."""
    names = group_names(tokens, dict(r.split("=", 1) for r in args.group_name or []))
    groups = sorted(
        (
            {
                "key": name.upper(),
                "name": name,
                "classes": [CLASSES[i][0] for i in mask],
            }
            for mask, name in names.items()
        ),
        key=lambda g: g["key"],
    )
    by_mask = {tuple(t["classes"]): names[tuple(t["classes"])].upper() for t in tokens}
    plan_gear = defaultdict(lambda: defaultdict(dict))
    for (class_index, difficulty), picked in gear.items():
        for slot, (source, _) in picked.items():
            plan_gear[CLASSES[class_index][0]][difficulty][slot] = {
                str(source["appearance_id"]): [source["source_id"]]
            }
    instances = args.instance or []
    if instances == [args.set_group]:
        instances = []
    return {
        "dir": args.dir or dir_name(args.set_group),
        "pattern": "raid",
        "difficulties": [key for _, key, _ in DIFFICULTIES],
        "slots": slots,
        "groups": groups,
        "gear": plan_gear,
        "tokens": [
            {
                "id": t["id"],
                "name": t["name"],
                "group": by_mask[tuple(t["classes"])],
                "slot": t["slot"],
            }
            for t in tokens
        ],
        "curios": curios,
        "wago": {"set_group": args.set_group, "instances": instances},
        "warnings": problems,
        "audit": audit,
    }


def find_matches(tables, text):
    """Journal instances and transmog set groups whose name contains text."""
    needle = text.lower()
    lines = ["Journal instances:"]
    for row in tables.rows("JournalInstance"):
        if needle in row["Name_lang"].lower():
            lines.append(f"  {row['ID']}: {row['Name_lang']}")
    sets = defaultdict(list)
    for row in tables.rows("TransmogSet"):
        sets[row["TransmogSetGroupID"]].append(row)
    lines.append("Transmog set groups (sets, patches, sample):")
    for row in tables.rows("TransmogSetGroup"):
        if needle in row["Name_lang"].lower():
            members = sets.get(row["ID"], [])
            patches = sorted({m["PatchIntroduced"] for m in members})
            sample = members[0]["Name_lang"] if members else "-"
            lines.append(
                f"  {row['ID']}: {row['Name_lang']} ({len(members)} sets, "
                f"patches {', '.join(patches) or '-'}, e.g. {sample})"
            )
    return "\n".join(lines)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument(
        "set_group",
        help='transmog set group, usually the raid name: "Manaforge Omega"',
    )
    parser.add_argument(
        "--instance",
        action="append",
        help="journal instance that drops the tokens; repeat for a tier spread "
        "over several raids (default: the set group name)",
    )
    parser.add_argument("--build", help="game build, e.g. 11.2.0.62213")
    parser.add_argument("--cache-dir", default=wago.DEFAULT_CACHE)
    parser.add_argument("--refresh", action="store_true", help="download tables again")
    parser.add_argument(
        "--compare",
        metavar="RAID_DIR",
        help="report differences from checked-in data instead of printing it",
    )
    parser.add_argument(
        "--shared-tokens",
        metavar="TOKENS_LUA",
        help="with --compare, also count the tokens in this file as checked in, "
        "for tokens that several raids share",
    )
    parser.add_argument(
        "--find",
        action="store_true",
        help="list journal instances and set groups whose name contains SET_GROUP",
    )
    parser.add_argument("--plan-json", metavar="OUT", help="write a token_gen.py plan")
    parser.add_argument("--dir", help="with --plan-json, folder under Raids/")
    parser.add_argument(
        "--group-name",
        action="append",
        metavar="WORD=NAME",
        help="with --plan-json, rename a token group derived from token names",
    )
    args = parser.parse_args(argv)

    tables = wago.Tables(args.cache_dir, args.build, args.refresh)
    if args.find:
        print(find_matches(tables, args.set_group))
        return 0
    instances = find_instances(tables, args.instance or [args.set_group])
    tokens, curios = find_tokens(tables, set(instances))
    if not tokens:
        sys.exit(
            "No tier tokens found. Raids before Vault of the Incarnates "
            "are not supported."
        )
    slots = [s for s in SLOTS if any(t["slot"] == s for t in tokens)]
    sets = find_sets(tables, args.set_group)
    gear, problems = build_gear(sets, find_set_sources(tables, sets), slots)
    problems = coverage_problems(tokens) + problems

    for problem in problems:
        print(f"warning: {problem}", file=sys.stderr)
    # Not a problem: Vault of the Incarnates has no curio.
    if not curios:
        print("warning: no curio found", file=sys.stderr)

    if args.compare:
        existing = read_existing(args.compare)
        if not existing:
            sys.exit(f"No class gear files found under {args.compare}")
        counts, differences = compare(gear, existing)
        for line in differences:
            print(line)
        print(
            f"{counts['exact']} exact, {counts['appearance']} same appearance, "
            f"{counts['different']} different"
        )
        known = set()
        token_files = list(Path(args.compare).rglob("tokens.lua"))
        if args.shared_tokens:
            token_files.append(Path(args.shared_tokens))
        for path in token_files:
            text = path.read_text(encoding="utf-8")
            known |= {int(i) for i in re.findall(r"^\s*\[(\d+)\]\s*=", text, re.M)}
        found = {t["id"] for t in tokens + curios}
        excused = load_missing_tokens(Path(args.compare).resolve().name)
        lines, tokens_ok = check_tokens(found, known, excused)
        print("\n".join(lines))
        return 1 if counts["different"] or problems or not tokens_ok else 0

    if args.plan_json:
        audit = render_appearances(args.set_group, sets, gear, slots).split(
            "## AUDIT", 1
        )[1]
        plan = build_plan(args, tokens, curios, gear, slots, problems, audit.strip())
        Path(args.plan_json).write_text(
            json.dumps(plan, indent=2) + "\n", encoding="utf-8"
        )
        print(f"wrote {args.plan_json}")
        return 1 if problems else 0

    print("## Token Data Output\n")
    print("```text")
    print(render_tokens(tokens, curios))
    print("```\n")
    print("## Appearance Data Output\n")
    print("```text")
    print(render_appearances(args.set_group, sets, gear, slots))
    print("```")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
