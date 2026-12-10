"""Offline tests for the appearance data check. Run with `make scripts_test`."""

import contextlib
import io
import tempfile
import unittest
from pathlib import Path

import wago_validate

DATA = """\
ns._Gear.bf["PALADIN"] = {
    ["HEROIC"] = {
        ["HELM"] = { [100] = { 1, 2 } },
        --[[ [999] = { 999 }, ]]
        ["LEGGINGS"] = {
            [200] = {
                3, -- trailing comment
            },
        },
    },
}
"""


class FindEntriesTest(unittest.TestCase):
    def test_single_and_multiline_entries_with_comments(self):
        self.assertEqual(
            list(wago_validate.find_entries(DATA)),
            [(3, 100, [1, 2]), (6, 200, [3])],
        )

    def test_token_tables_are_not_entries(self):
        text = "[202621] = {\n  Difficulties = {\n    [Enum.X] = GEAR,\n  },\n},"
        self.assertEqual(list(wago_validate.find_entries(text)), [])


class ValidateTest(unittest.TestCase):
    def test_reports_wrong_appearance_and_missing_mod(self):
        with tempfile.TemporaryDirectory() as directory:
            Path(directory, "paladin.lua").write_text(DATA, encoding="utf-8")
            checked, errors = wago_validate.validate(directory, {1: 100, 2: 101})
        self.assertEqual(checked, 3)
        self.assertEqual(
            [(line, message) for _, line, message in errors],
            [
                (3, "modID 2 belongs to appearance 101, not 100"),
                (6, "modID 3 does not exist"),
            ],
        )


class Unreachable:
    def rows(self, name):
        raise OSError("offline")

    def discard(self, name):
        pass


class LoadAppearancesTest(unittest.TestCase):
    def test_gives_up_after_retries(self):
        with contextlib.redirect_stdout(io.StringIO()) as output:
            result = wago_validate.load_appearances(Unreachable(), delay=0)
        self.assertIsNone(result)
        self.assertEqual(output.getvalue().count("could not load"), 3)


if __name__ == "__main__":
    unittest.main()
