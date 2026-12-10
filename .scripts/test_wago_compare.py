"""Offline tests for known exceptions and the all-raid compare."""

import http.client
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import wago_compare
import wago_seed


class CheckTokensTest(unittest.TestCase):
    def test_listed_mismatch_passes_and_is_printed(self):
        lines, passed = wago_seed.check_tokens({1, 2}, {1}, {2: "58"})
        self.assertTrue(passed)
        self.assertIn("known missing tokens (#58): [2]", lines)

    def test_unlisted_mismatch_fails(self):
        self.assertFalse(wago_seed.check_tokens({1, 2, 3}, {1}, {2: "58"})[1])
        self.assertFalse(wago_seed.check_tokens({1}, {1, 2}, {})[1])

    def test_stale_entry_fails(self):
        for found, checked_in in (({1, 2}, {1, 2}), ({1}, {1})):
            lines, passed = wago_seed.check_tokens(found, checked_in, {2: "58"})
            self.assertFalse(passed)
            self.assertIn("remove from wago_exceptions.json: [2]", lines[-1])


class ExceptionsFileTest(unittest.TestCase):
    def test_every_raid_listed_is_compared(self):
        listed = json.loads(wago_seed.EXCEPTIONS.read_text(encoding="utf-8"))
        compared = {directory for directory, _, _ in wago_compare.RAIDS}
        self.assertLessEqual(set(listed), compared)

    def test_exceptions_are_per_raid(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "exceptions.json"
            path.write_text('{"Aberrus": {"missing_tokens": {"1": [2]}}}')
            with mock.patch.object(wago_seed, "EXCEPTIONS", path):
                self.assertEqual(wago_seed.load_missing_tokens("Aberrus"), {2: "1"})
                self.assertEqual(wago_seed.load_missing_tokens("ManaforgeOmega"), {})


class CompareAllTest(unittest.TestCase):
    def run_main(self, argv=(), downloaded=True, statuses=None):
        with (
            mock.patch.object(wago_compare, "download", return_value=downloaded),
            mock.patch.object(wago_seed, "main", side_effect=statuses),
            mock.patch("sys.stdout", new_callable=io.StringIO),
            mock.patch("sys.stderr", new_callable=io.StringIO),
        ):
            return wago_compare.main(list(argv))

    def test_one_failing_raid_fails_the_run(self):
        count = len(wago_compare.RAIDS)
        self.assertEqual(self.run_main(statuses=[0] * count), 0)
        self.assertEqual(self.run_main(statuses=[1] + [0] * (count - 1)), 1)
        lookup_error = [SystemExit("No journal instance")] + [0] * (count - 1)
        self.assertEqual(self.run_main(statuses=lookup_error), 1)

    def test_unavailable(self):
        self.assertEqual(self.run_main(downloaded=False), 2)
        self.assertEqual(self.run_main(["--allow-unavailable"], downloaded=False), 0)

    def test_cut_off_download_is_retried_then_reported(self):
        tables = mock.Mock()
        tables.rows.side_effect = http.client.IncompleteRead(b"")
        with mock.patch("sys.stdout", new_callable=io.StringIO):
            self.assertFalse(wago_compare.download(tables, delay=0))
        self.assertEqual(tables.rows.call_count, 3)


if __name__ == "__main__":
    unittest.main()
