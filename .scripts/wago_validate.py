#!/usr/bin/env python3
"""Check every appearanceID/modID pair in the addon data against wago.tools.

Each `[appearanceID] = { modID, ... }` entry must list modIDs that exist in
ItemModifiedAppearance and belong to that appearance.
"""

import argparse
import http.client
import os
import re
import sys
import time
from pathlib import Path

import wago

TABLE = "ItemModifiedAppearance"
DEFAULT_DATA_DIR = (
    Path(__file__).resolve().parent.parent / "TokenTransmogTooltips" / "Raids"
)

# A table holding only numbers. Token and difficulty tables don't match.
ENTRY = re.compile(r"\[(\d+)\]\s*=\s*\{([\d\s,]*\d[\d\s,]*)\}")
LUA_COMMENT = re.compile(r"--\[\[.*?\]\]|--[^\n]*", re.DOTALL)


def find_entries(text):
    """Yield (line number, appearanceID, [modID]) for each entry in a Lua file."""
    # Blank out comments but keep their newlines so line numbers stay right.
    code = LUA_COMMENT.sub(lambda m: "\n" * m.group().count("\n"), text)
    for match in ENTRY.finditer(code):
        line = code.count("\n", 0, match.start()) + 1
        mod_ids = [int(n) for n in re.findall(r"\d+", match.group(2))]
        yield line, int(match.group(1)), mod_ids


def validate(data_dir, appearance_of):
    """Return (pairs checked, [(path, line, message)])."""
    checked, errors = 0, []
    for path in sorted(Path(data_dir).rglob("*.lua")):
        text = path.read_text(encoding="utf-8")
        for line, appearance_id, mod_ids in find_entries(text):
            for mod_id in mod_ids:
                checked += 1
                actual = appearance_of.get(mod_id)
                if actual is None:
                    message = f"modID {mod_id} does not exist"
                elif actual != appearance_id:
                    message = (
                        f"modID {mod_id} belongs to appearance {actual}, "
                        f"not {appearance_id}"
                    )
                else:
                    continue
                errors.append((path, line, message))
    return checked, errors


def load_appearances(tables, attempts=3, delay=10):
    """{modID: appearanceID}, retrying the download."""
    for attempt in range(1, attempts + 1):
        try:
            appearances = {
                int(row["ID"]): int(row["ItemAppearanceID"])
                for row in tables.rows(TABLE)
            }
            if not appearances:
                raise ValueError("no rows")
            return appearances
        # OSError and HTTPException cover network failures, including cut-off
        # downloads; the others a response that isn't the CSV.
        except (OSError, http.client.HTTPException, KeyError, ValueError) as error:
            print(f"attempt {attempt}: could not load {TABLE}: {error}")
            # Don't let a bad response stay in the cache.
            tables.discard(TABLE)
            if attempt < attempts:
                time.sleep(delay)
    return None


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("data_dir", nargs="?", default=DEFAULT_DATA_DIR)
    parser.add_argument("--build", help="game build, e.g. for PTR data")
    parser.add_argument("--cache-dir", default=wago.DEFAULT_CACHE)
    parser.add_argument(
        "--allow-unavailable",
        action="store_true",
        help="exit 0 with a warning if wago.tools can't be reached",
    )
    args = parser.parse_args(argv)
    in_actions = os.environ.get("GITHUB_ACTIONS") == "true"

    # Always fetch: a stale cache would reject data from a newer patch.
    tables = wago.Tables(args.cache_dir, args.build, refresh=True)
    appearance_of = load_appearances(tables)
    if appearance_of is None:
        message = "wago.tools is unavailable; appearance data was not validated"
        if in_actions:
            print(f"::warning::{message}")
        else:
            print(message, file=sys.stderr)
        return 0 if args.allow_unavailable else 2

    checked, errors = validate(args.data_dir, appearance_of)
    for path, line, message in errors:
        shown = os.path.relpath(path)
        if in_actions:
            print(f"::error file={shown},line={line}::{message}")
        else:
            print(f"{shown}:{line}: {message}")
    if not checked:
        print(f"No appearance data found under {args.data_dir}", file=sys.stderr)
        return 1
    print(f"{checked} pairs checked, {len(errors)} wrong")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
