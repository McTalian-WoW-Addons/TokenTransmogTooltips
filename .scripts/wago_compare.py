#!/usr/bin/env python3
"""Run `wago_seed.py --compare` for every raid it supports."""

import argparse
import http.client
import os
import sys
import time
from pathlib import Path

import wago
import wago_seed

RAIDS_DIR = Path(__file__).resolve().parent.parent / "TokenTransmogTooltips" / "Raids"

# (directory under Raids/, transmog set group, journal instances if they differ)
RAIDS = [
    ("VaultOfTheIncarnates", "Vault of the Incarnates", []),
    ("Aberrus", "Aberrus, the Shadowed Crucible", []),
    ("Amirdrassil", "Amirdrassil, the Dream's Hope", []),
    ("NerubArPalace", "Nerub-ar Palace", []),
    ("LiberationOfUndermine", "Liberation of Undermine", []),
    ("ManaforgeOmega", "Manaforge Omega", []),
    (
        "MidnightSeason1",
        "The Voidspire",
        ["The Voidspire", "The Dreamrift", "March on Quel'Danas"],
    ),
    ("VenomousAbyss", "The Venomous Abyss", []),
]

# Raids that also drop the Awakened tokens, whose data lives in its own directory.
AWAKENED_RAIDS = {"VaultOfTheIncarnates", "Aberrus", "Amirdrassil"}
AWAKENED_TOKENS = RAIDS_DIR / "DragonflightAwakened" / "tokens.lua"

TABLES = [
    "ItemEffect",
    "ItemModifiedAppearance",
    "ItemNameDescription",
    "ItemSparse",
    "ItemXItemEffect",
    "JournalEncounter",
    "JournalEncounterItem",
    "JournalInstance",
    "Spell",
    "TransmogSet",
    "TransmogSetGroup",
    "TransmogSetItem",
]


def download(tables, attempts=3, delay=10):
    """Fetch every table, retrying. Returns False if one can't be loaded."""
    for name in TABLES:
        for attempt in range(1, attempts + 1):
            try:
                # A response that isn't the CSV has no ID column.
                next(tables.rows(name))["ID"]
                break
            except (
                OSError,
                http.client.HTTPException,
                KeyError,
                ValueError,
                StopIteration,
            ) as error:
                print(f"attempt {attempt}: could not load {name}: {error!r}")
                tables.discard(name)
                if attempt == attempts:
                    return False
                time.sleep(delay)
    return True


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--build", help="game build, e.g. for PTR data")
    parser.add_argument("--cache-dir", default=wago.DEFAULT_CACHE)
    parser.add_argument(
        "--allow-unavailable",
        action="store_true",
        help="exit 0 with a warning if wago.tools can't be reached",
    )
    args = parser.parse_args(argv)
    in_actions = os.environ.get("GITHUB_ACTIONS") == "true"

    if not download(wago.Tables(args.cache_dir, args.build, refresh=True)):
        message = "wago.tools is unavailable; raid data was not compared"
        if in_actions:
            print(f"::warning::{message}")
        else:
            print(message, file=sys.stderr)
        return 0 if args.allow_unavailable else 2

    failed = []
    for directory, set_group, instances in RAIDS:
        print(f"== {directory}", flush=True)
        command = [set_group, "--cache-dir", str(args.cache_dir)]
        command += ["--compare", str(RAIDS_DIR / directory)]
        if args.build:
            command += ["--build", args.build]
        if directory in AWAKENED_RAIDS:
            command += ["--shared-tokens", str(AWAKENED_TOKENS)]
        for instance in instances:
            command += ["--instance", instance]
        # wago_seed exits with a message when a raid can't be looked up.
        try:
            status = wago_seed.main(command)
        except SystemExit as error:
            print(error)
            status = 1
        if status:
            failed.append(directory)

    if failed:
        message = f"raid data differs from wago.tools: {', '.join(failed)}"
        print(f"::error::{message}" if in_actions else message)
        return 1
    print(f"{len(RAIDS)} raids match")
    return 0


if __name__ == "__main__":
    sys.exit(main())
