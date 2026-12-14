#!/usr/bin/env python3
"""Write a token source's Lua/XML files under Raids/ from a plan JSON file.

`wago_seed.py --plan-json` and `ingame_parse.py` produce the plan. This script
only renders it, so the same input always gives the same files.

Plan shape:
{
  "dir": "VenomousAbyss",              # folder under Raids/, also the ns._Gear key
  "pattern": "raid" | "armor",         # armor: one key per source, no Difficulties
  "difficulties": ["RAID_FINDER", ...] # raid; armor uses one source key, e.g. ["NAZJATAR"]
  "slots": ["HELM", ...],
  "groups": [{"key": "VENOMCAST", "name": "Venomcast", "classes": ["HUNTER", ...]}],
  "gear": {"HUNTER": {"RAID_FINDER": {"HELM": {"128047": [306973]}}}},
  "tokens": [{"id": 270928, "name": "Venomcast Icon", "group": "VENOMCAST", "slot": "CHEST"}],
                                       # armor: "group": "*" for a token every class can use
  "curios": [{"id": 270909, "name": "Slumbering Coil Curio"}],   # raid only
  "wago": {"set_group": "The Venomous Abyss", "instances": []}   # optional
}
"""

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAIDS_DIR = ROOT / "TokenTransmogTooltips" / "Raids"
COMPARE_SCRIPT = Path(__file__).resolve().parent / "wago_compare.py"

RAID_DIFFICULTIES = ["RAID_FINDER", "NORMAL", "HEROIC", "MYTHIC"]
CONTEXTS = {
    "RAID_FINDER": "RaidFinder",
    "NORMAL": "RaidNormal",
    "HEROIC": "RaidHeroic",
    "MYTHIC": "RaidMythic",
}
SUFFIX = {"RAID_FINDER": "RF", "NORMAL": "N", "HEROIC": "H", "MYTHIC": "M"}
MERGED = {
    "RAID_FINDER": "RaidFinderAllGear",
    "NORMAL": "NormalAllGear",
    "HEROIC": "HeroicAllGear",
    "MYTHIC": "MythicAllGear",
}
# Slot order and local-variable names for tokens.lua in the raid pattern.
TOKEN_SLOTS = [
    ("CHEST", "Chest", "Chest"),
    ("HELM", "Head", "Head"),
    ("LEGGINGS", "Legs", "Leg"),
    ("GAUNTLETS", "Hands", "Hand"),
    ("SHOULDERS", "Shoulders", "Shoulder"),
]
CLASS_NAMES = {"DEATHKNIGHT": "Death Knight", "DEMONHUNTER": "Demon Hunter"}


def class_title(class_file):
    return CLASS_NAMES.get(class_file, class_file.capitalize())


def slug(name):
    return re.sub(r"[^a-z0-9]+", "-", name.lower().replace("'", "")).strip("-")


def mod_list(mods):
    return "{ " + ", ".join(str(m) for m in mods) + " }"


def slot_line(slot, appearances, indent):
    items = sorted(appearances.items(), key=lambda kv: int(kv[0]))
    body = ", ".join(f"[{a}] = {mod_list(m)}" for a, m in items)
    return f'{indent}["{slot}"] = {{ {body} }},'


def lua(lines):
    return "\n".join(lines) + "\n"


class Plan:
    def __init__(self, data):
        self.data = data
        self.dir = data["dir"]
        self.pattern = data["pattern"]
        self.diffs = data["difficulties"]
        self.slots = data["slots"]
        self.groups = data["groups"]
        self.gear = data["gear"]
        self.tokens = data["tokens"]
        self.curios = data.get("curios", [])
        self.validate()

    def validate(self):
        if self.pattern not in ("raid", "armor"):
            sys.exit(f"Unknown pattern: {self.pattern}")
        if not re.fullmatch(r"[A-Za-z][A-Za-z0-9]*", self.dir):
            sys.exit(f"Bad dir name: {self.dir}")
        problems = []
        for group in self.groups:
            for class_file in group["classes"]:
                for diff in self.diffs:
                    slots = self.gear.get(class_file, {}).get(diff, {})
                    missing = [s for s in self.slots if not slots.get(s)]
                    if missing:
                        problems.append(
                            f"{class_file} {diff}: no data for {', '.join(missing)}"
                        )
        keys = {g["key"] for g in self.groups}
        for token in self.tokens:
            if token["group"] != "*" and token["group"] not in keys:
                problems.append(f"token {token['id']}: unknown group {token['group']}")
            if token["slot"] not in self.slots:
                problems.append(
                    f"token {token['id']}: slot {token['slot']} has no data"
                )
        if self.pattern == "raid":
            if not self.diffs:
                problems.append("raid plan has no difficulties")
            known = {s[0] for s in TOKEN_SLOTS}
            seen = set()
            for token in self.tokens:
                if token["slot"] not in known:
                    problems.append(
                        f"token {token['id']}: slot {token['slot']} is not rendered "
                        f"(supported: {', '.join(sorted(known))})"
                    )
                key = (token["group"], token["slot"])
                if key in seen:
                    problems.append(
                        f"token {token['id']}: duplicate {key[0]} {key[1]} token"
                    )
                seen.add(key)
        if self.curios and self.pattern != "raid":
            problems.append("curios are only supported in the raid pattern")
        if problems:
            sys.exit("Plan problems:\n  " + "\n  ".join(problems))


def render(plan):
    """{relative path: text} for every file of the source."""
    return render_raid(plan) if plan.pattern == "raid" else render_armor(plan)


# --- raid pattern ---------------------------------------------------------


def render_raid(plan):
    ns = plan.dir
    files = {}
    has_all = bool(plan.curios)

    index = ["local addonName, ns = ...", "", f"---@class {ns}GearLookup"]
    for group in plan.groups:
        index.append(f"---@field {group['key']} {ns}{group['key'].capitalize()}")
        index += [f"---@field {c} {ns}{c.capitalize()}" for c in group["classes"]]
    index.append(f"ns._Gear.{ns} = {{}}")
    files["_index.lua"] = lua(index)
    files["_index.xml"] = xml_index(plan)

    for group in plan.groups:
        folder = group["key"].lower()
        for class_file in group["classes"]:
            files[f"{folder}/{class_file.lower()}.lua"] = raid_class(
                plan, class_file, has_all
            )
        files[f"{folder}/{folder}.lua"] = raid_group(plan, group, has_all)
        files[f"{folder}/_index.xml"] = xml_group(group, header=False)

    files["tokens.lua"] = raid_tokens(plan)
    return files


def raid_class(plan, class_file, has_all):
    ns = plan.dir
    out = [
        "local addonName, ns = ...",
        "",
        "local mergeTable = ns.mergeTable",
        "",
        f"---@class {ns}{class_file.capitalize()}",
    ]
    out += [f"---@field {d} table<string, table>" for d in plan.diffs]
    out += ["", f"ns._Gear.{ns}.{class_file} = {{"]
    for diff in plan.diffs:
        out.append(f'\t["{diff}"] = {{')
        for slot in plan.slots:
            out.append(slot_line(slot, plan.gear[class_file][diff][slot], "\t\t"))
        out.append("\t},")
    out.append("}")
    if has_all:
        for diff in plan.diffs:
            var = f"{class_file}_{diff}_ALL_GEAR"
            out += ["", f"local {var} = {{}}"]
            out += [
                f'mergeTable({var}, ns._Gear.{ns}.{class_file}["{diff}"]["{slot}"])'
                for slot in plan.slots
            ]
            out.append(f'ns._Gear.{ns}.{class_file}["{diff}"]["ALL"] = {var}')
    return lua(out)


def raid_group(plan, group, has_all):
    ns = plan.dir
    out = [
        "local addonName, ns = ...",
        "",
        f"---@type {ns}GearLookup",
        f"local gear = ns._Gear.{ns}",
        "",
    ]
    for class_file in group["classes"]:
        out += [
            f"---@type {ns}{class_file.capitalize()}",
            f'local {class_file.lower()} = gear["{class_file}"]',
        ]
    out += [
        "",
        f"---@class {ns}{group['key'].capitalize()}",
        f'ns._Gear.{ns}["{group["key"]}"] = {{',
    ]
    for diff in plan.diffs:
        out.append(f'\t["{diff}"] = {{')
        for slot in plan.slots + (["ALL"] if has_all else []):
            out.append(f'\t\t["{slot}"] = {{')
            out += [
                f'\t\t\t["{c}"] = {c.lower()}["{diff}"]["{slot}"],'
                for c in group["classes"]
            ]
            out.append("\t\t},")
        out.append("\t},")
    out.append("}")
    return lua(out)


def raid_tokens(plan):
    ns = plan.dir
    slots = [s for s in TOKEN_SLOTS if s[0] in plan.slots]
    out = [
        "local addonName, ns = ...",
        "",
        "local mergeTable = ns.mergeTable",
        "",
        "-- Reference variables for gear tables",
    ]
    for group in plan.groups:
        for slot, short, _ in slots:
            for diff in plan.diffs:
                out.append(
                    f'local {group["name"]}{short}{SUFFIX[diff]} = ns._Gear.{ns}.{group["key"]}["{diff}"]["{slot}"]'
                )
        out.append("")
    if plan.curios:
        for group in plan.groups:
            for diff in plan.diffs:
                out.append(
                    f'local {group["name"]}AllGear{SUFFIX[diff]} = ns._Gear.{ns}.{group["key"]}["{diff}"]["ALL"]'
                )
        out.append("")
        for diff in plan.diffs:
            out.append(f"local {MERGED[diff]} = {{}}")
            out += [
                f"mergeTable({MERGED[diff]}, {g['name']}AllGear{SUFFIX[diff]})"
                for g in plan.groups
            ]
            out.append("")

    def difficulties(name_for):
        lines = ["\t\tDifficulties = {"]
        lines += [
            f"\t\t\t[Enum.ItemCreationContext.{CONTEXTS[d]}] = {name_for(d)},"
            for d in plan.diffs
        ]
        return lines + ["\t\t},", "\t},"]

    out += [f"ns.Raids.{ns} = {{"]
    for curio in plan.curios:
        out += [
            "",
            f"\t-- https://www.wowhead.com/item={curio['id']}/{slug(curio['name'])}",
            f"\t[{curio['id']}] = {{ -- All Gear",
        ]
        out += difficulties(lambda d: MERGED[d])
    by_key = {(t["group"], t["slot"]): t for t in plan.tokens}
    for group in plan.groups:
        classes = ", ".join(class_title(c) for c in group["classes"])
        out += ["", f"\t--#region {group['name']} ({classes})"]
        for slot, short, label in slots:
            token = by_key.get((group["key"], slot))
            if not token:
                continue
            out += [
                f"\t-- https://www.wowhead.com/item={token['id']}/{slug(token['name'])}",
                f"\t[{token['id']}] = {{ -- {label}",
            ]
            out += difficulties(
                lambda d, n=group["name"], s=short: f"{n}{s}{SUFFIX[d]}"
            )
        out.append("\t--#endregion")
    out.append("}")
    return lua(out)


# --- armor pattern (no Difficulties wrapper) -------------------------------


def render_armor(plan):
    ns = plan.dir
    key = plan.diffs[0]
    if len(plan.diffs) != 1:
        sys.exit("The armor pattern takes exactly one source key")
    files = {
        "_index.lua": lua(["local addonName, ns = ...", "", f"ns._Gear.{ns} = {{}}"]),
        "_index.xml": xml_index(plan),
    }
    for group in plan.groups:
        folder = group["key"].lower()
        for class_file in group["classes"]:
            out = [
                "local addonName, ns = ...",
                "",
                f"ns._Gear.{ns}.{class_file} = {{",
                f'\t["{key}"] = {{',
            ]
            out += [
                slot_line(s, plan.gear[class_file][key][s], "\t\t") for s in plan.slots
            ]
            out += ["\t},", "}"]
            files[f"{folder}/{class_file.lower()}.lua"] = lua(out)
        out = ["local addonName, ns = ...", "", f"local gear = ns._Gear.{ns}", ""]
        out += [f'local {c.lower()} = gear["{c}"]' for c in group["classes"]]
        out += ["", f'ns._Gear.{ns}["{group["key"]}"] = {{', f'\t["{key}"] = {{']
        for slot in plan.slots:
            out.append(f'\t\t["{slot}"] = {{')
            out += [
                f'\t\t\t["{c}"] = {c.lower()}["{key}"]["{slot}"],'
                for c in group["classes"]
            ]
            out.append("\t\t},")
        out += ["\t},", "}"]
        files[f"{folder}/{folder}.lua"] = lua(out)
        files[f"{folder}/_index.xml"] = xml_group(group, header=True)
    files["tokens.lua"] = armor_tokens(plan, key)
    return files


def armor_tokens(plan, key):
    ns = plan.dir
    local = {g["key"]: f"{g['key'].lower()}Gear" for g in plan.groups}
    out = ["local addonName, ns = ...", "", "local mergeTable = ns.mergeTable", ""]
    out += [
        f'local {local[g["key"]]} = ns._Gear.{ns}["{g["key"]}"]["{key}"]'
        for g in plan.groups
    ]
    out.append("")
    universal = all(t["group"] == "*" for t in plan.tokens)
    if universal:
        quoted = ", ".join(f'"{s}"' for s in plan.slots)
        out += [
            "-- Every token is usable by all classes, so each slot merges all groups.",
            f"local SLOTS = {{ {quoted} }}",
            "local allClassGear = {}",
            "for _, slot in ipairs(SLOTS) do",
            "\tallClassGear[slot] = {}",
        ]
        out += [
            f"\tmergeTable(allClassGear[slot], {local[g['key']]}[slot])"
            for g in plan.groups
        ]
        out += ["end", ""]
    else:
        for slot in sorted(
            {t["slot"] for t in plan.tokens if t["group"] == "*"}, key=plan.slots.index
        ):
            var = f"allClass{slot.capitalize()}Gear"
            out.append(f"local {var} = {{}}")
            out += [
                f'mergeTable({var}, {local[g["key"]]}["{slot}"])' for g in plan.groups
            ]
            out.append("")
    out.append(f"ns.Raids.{ns} = {{")
    out.append(
        f"\t-- No Difficulties wrapper: these tokens have no item creation context ({key})."
    )
    for token in sorted(plan.tokens, key=lambda t: t["id"]):
        slot = token["slot"]
        if token["group"] != "*":
            value = f'{local[token["group"]]}["{slot}"]'
        elif universal:
            value = f'allClassGear["{slot}"]'
        else:
            value = f"allClass{slot.capitalize()}Gear"
        out.append(f"\t[{token['id']}] = {value}, -- {token['name']}")
    out.append("}")
    return lua(out)


# --- XML and registration --------------------------------------------------


def xml_index(plan):
    out = [
        '<Ui xsi:schemaLocation="http://www.blizzard.com/wow/ui/ ../FrameXML/UI.xsd">',
        '  <Script file="_index.lua"/>',
    ]
    out += [f'  <Include file="{g["key"].lower()}/_index.xml"/>' for g in plan.groups]
    out += ['  <Script file="tokens.lua"/>', "</Ui>"]
    return "\n".join(out) + "\n"


def xml_group(group, header):
    folder = group["key"].lower()
    opening = (
        '<Ui xsi:schemaLocation="http://www.blizzard.com/wow/ui/ ../FrameXML/UI.xsd">'
        if header
        else "<Ui>"
    )
    out = [opening] + [
        f'    <Script file="{c.lower()}.lua"/>' for c in group["classes"]
    ]
    out += [f'    <Script file="{folder}.lua"/>', "</Ui>"]
    return "\n".join(out) + "\n"


def register_xml(raids_xml, dir_name, after=None):
    text = raids_xml.read_text(encoding="utf-8")
    line = f'  <Include file="{dir_name}/_index.xml"/>'
    if line in text:
        return False
    if after:
        anchor = re.search(
            rf'^.*<Include file="{re.escape(after)}/_index\.xml"/>.*$', text, re.M
        )
        if not anchor:
            sys.exit(f"No include for {after} in {raids_xml}")
        pos = anchor.end() + 1
    else:
        pos = text.rindex("</Ui>")
    raids_xml.write_text(text[:pos] + line + "\n" + text[pos:], encoding="utf-8")
    return True


def register_compare(script, dir_name, wago):
    text = script.read_text(encoding="utf-8")
    if f'"{dir_name}"' in text:
        return False
    instances = wago.get("instances") or []
    entry = f'    ("{dir_name}", {json.dumps(wago["set_group"])}, {json.dumps(instances)}),\n'
    start = text.index("RAIDS = [")
    end = text.index("\n]\n", start) + 1
    script.write_text(text[:end] + entry + text[end:], encoding="utf-8")
    return True


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("plan", help="plan JSON file")
    parser.add_argument(
        "--out", type=Path, help="write here instead of Raids/<dir> (no registration)"
    )
    parser.add_argument(
        "--force", action="store_true", help="overwrite an existing source folder"
    )
    parser.add_argument(
        "--after", help="place the _raids.xml include after this folder (default: last)"
    )
    args = parser.parse_args(argv)

    plan = Plan(json.loads(Path(args.plan).read_text(encoding="utf-8")))
    target = args.out or RAIDS_DIR / plan.dir
    if target.exists() and any(target.iterdir()) and not args.force:
        sys.exit(f"{target} already exists; pass --force to overwrite")
    for rel, text in render(plan).items():
        path = target / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
    print(f"wrote {target}")
    if args.out:
        return 0
    if register_xml(RAIDS_DIR / "_raids.xml", plan.dir, args.after):
        print("registered in Raids/_raids.xml")
    if plan.data.get("wago") and register_compare(
        COMPARE_SCRIPT, plan.dir, plan.data["wago"]
    ):
        print("registered in .scripts/wago_compare.py")
    return 0


if __name__ == "__main__":
    sys.exit(main())
