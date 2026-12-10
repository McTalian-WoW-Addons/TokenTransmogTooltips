"""Offline tests for the appearance data check. Run with `make scripts_test`."""

import contextlib
import io
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import wago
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

    def test_response_without_rows_is_retried_and_not_cached(self):
        for body in (b"", b"<html>maintenance</html>", b"ID,ItemAppearanceID\n"):
            with tempfile.TemporaryDirectory() as cache:
                with (
                    mock.patch(
                        "urllib.request.urlopen",
                        side_effect=lambda *a, body=body, **k: io.BytesIO(body),
                    ) as urlopen,
                    contextlib.redirect_stdout(io.StringIO()),
                ):
                    tables = wago.Tables(cache, refresh=True)
                    result = wago_validate.load_appearances(tables, delay=0)
                self.assertIsNone(result)
                self.assertEqual(urlopen.call_count, 3)
                self.assertEqual(list(Path(cache).rglob("*.csv")), [])

    def test_offline_run_keeps_the_cached_table(self):
        with tempfile.TemporaryDirectory() as cache:
            cached = Path(cache, "latest", "ItemModifiedAppearance.csv")
            cached.parent.mkdir()
            cached.write_text("ID,ItemAppearanceID\n1,100\n", encoding="utf-8")
            with (
                mock.patch("urllib.request.urlopen", side_effect=OSError("offline")),
                contextlib.redirect_stdout(io.StringIO()),
            ):
                tables = wago.Tables(cache, refresh=True)
                self.assertIsNone(wago_validate.load_appearances(tables, delay=0))
            self.assertTrue(cached.exists())


if __name__ == "__main__":
    unittest.main()
