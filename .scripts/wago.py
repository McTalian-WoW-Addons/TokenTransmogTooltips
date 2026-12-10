"""Shared helpers for working with wago.tools DB2 exports and the addon's Lua data."""

import csv
import re
import urllib.parse
import urllib.request
from pathlib import Path

BASE_URL = "https://wago.tools/db2"
# Seconds without a response. Three attempts in each of the two CI steps have to
# fit in the job's time limit, or a stalled server fails the job.
TIMEOUT = 60
DEFAULT_CACHE = Path(__file__).resolve().parent.parent / ".cache" / "wago"

# Spell descriptions run long; the csv module's default field limit is too small.
csv.field_size_limit(10**7)


class Tables:
    """Lazily downloads DB2 tables as CSV and caches them per build."""

    def __init__(self, cache_dir=DEFAULT_CACHE, build=None, refresh=False):
        self.dir = Path(cache_dir) / (build or "latest")
        self.build = build
        self.refresh = refresh
        self._fetched = set()

    def path(self, name):
        target = self.dir / f"{name}.csv"
        if target.exists() and (not self.refresh or name in self._fetched):
            return target

        url = f"{BASE_URL}/{name}/csv"
        if self.build:
            url += "?" + urllib.parse.urlencode({"build": self.build})
        self.dir.mkdir(parents=True, exist_ok=True)
        partial = target.with_suffix(".part")
        request = urllib.request.Request(url, headers={"User-Agent": "wago-db2-client"})
        # The URL is always BASE_URL (https) plus a table name.
        with urllib.request.urlopen(request, timeout=TIMEOUT) as response:  # nosec B310
            # read() raises IncompleteRead on a short body; chunked copies don't.
            partial.write_bytes(response.read())
        partial.replace(target)
        self._fetched.add(name)
        return target

    def discard(self, name):
        """Drop a table downloaded by this instance that turned out to be bad.

        A copy cached by an earlier run is kept.
        """
        if name in self._fetched:
            (self.dir / f"{name}.csv").unlink(missing_ok=True)
            self._fetched.discard(name)

    def rows(self, name):
        with open(self.path(name), encoding="utf-8", newline="") as handle:
            yield from csv.DictReader(handle)


_LUA_TOKEN = re.compile(
    r"""(?P<comment>--\[\[.*?\]\]|--[^\n]*)
      | (?P<string>"[^"\n]*")
      | (?P<number>\d+)
      | (?P<punct>[{}\[\]=,])
      | (?P<space>\s+)
      | (?P<other>.)""",
    re.VERBOSE | re.DOTALL,
)

# Class files only: token group files use the same shape but reference variables.
_CLASS_NAMES = (
    "WARRIOR|PALADIN|HUNTER|ROGUE|PRIEST|DEATHKNIGHT|SHAMAN|MAGE|WARLOCK|MONK"
    "|DRUID|DEMONHUNTER|EVOKER"
)
# Matches both `ns._Gear.X["MAGE"] =` and `ns._Gear.X.MAGE =`.
_GEAR_ASSIGNMENT = re.compile(
    rf'^ns\._Gear\.\w+(?:\["|\.)({_CLASS_NAMES})(?:"\])?\s*=\s*(?=\{{)',
    re.MULTILINE,
)


def _parse_value(tokens, pos):
    """Parse a number or table literal starting at tokens[pos]."""
    kind, text = tokens[pos]
    if kind == "number":
        return int(text), pos + 1
    if text != "{":
        raise ValueError(f"unsupported Lua value: {text!r}")

    keyed, items = {}, []
    pos += 1
    while tokens[pos][1] != "}":
        if tokens[pos][1] == "[":
            key_kind, key_text = tokens[pos + 1]
            key = int(key_text) if key_kind == "number" else key_text.strip('"')
            # skip "[", key, "]", "="
            keyed[key], pos = _parse_value(tokens, pos + 4)
        else:
            value, pos = _parse_value(tokens, pos)
            items.append(value)
        if tokens[pos][1] == ",":
            pos += 1
    return (keyed if keyed else items), pos + 1


def parse_gear_file(text):
    """Return (CLASS, {difficulty: {slot: {appearanceID: [modID]}}}) or None.

    Only understands the literal class table assignment that the per-class data
    files use.
    """
    match = _GEAR_ASSIGNMENT.search(text)
    if not match:
        return None
    tokens = []
    for token in _LUA_TOKEN.finditer(text, match.end()):
        if token.lastgroup not in ("comment", "space"):
            tokens.append((token.lastgroup, token.group()))
    table, _ = _parse_value(tokens, 0)
    return match.group(1), table
