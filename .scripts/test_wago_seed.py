"""Offline tests for the wago seed script. Run with `make scripts_test`."""

import http.client
import io
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import wago
import wago_seed


class SlotFromSpellTest(unittest.TestCase):
    def test_wording_used_by_each_modern_raid(self):
        cases = {
            "Create a soulbound Vault of the Incarnates Class Hands item "
            "appropriate for your class.": "GAUNTLETS",
            "Synthesize a soulbound Emerald Dream Class Head item appropriate "
            "for your class.": "HELM",
            "Synthesize a soulbound Nerub-ar Palace set leg item appropriate "
            "for your class.": "LEGGINGS",
            "Synthesize a soulbound set shoulder item appropriate for your "
            "class.": "SHOULDERS",
        }
        for description, slot in cases.items():
            self.assertEqual(wago_seed.slot_from_spell(description), slot)

    def test_older_token_wording_is_not_a_token(self):
        self.assertIsNone(
            wago_seed.slot_from_spell(
                "Create a class set item appropriate for your loot specialization."
            )
        )


class ClassMaskTest(unittest.TestCase):
    def test_decodes_mask(self):
        names = [wago_seed.CLASSES[i][0] for i in wago_seed.classes_in_mask(400)]
        self.assertEqual(names, ["PRIEST", "MAGE", "WARLOCK"])

    def test_any_class_is_empty(self):
        self.assertEqual(wago_seed.classes_in_mask(-1), [])


class PickSourceTest(unittest.TestCase):
    def test_prefers_set_name_over_lookalike(self):
        candidates = [
            {"source_id": 1, "name": "Violent Gravemask"},
            {"source_id": 2, "name": "Lurking Specter's Visage"},
            {"source_id": 3, "name": "Lurking Specter's Visage"},
        ]
        picked = wago_seed.pick_source(candidates, "Lurking Specter's Shadeweave")
        self.assertEqual(picked["source_id"], 2)


class ParseGearFileTest(unittest.TestCase):
    def test_bracket_syntax_and_multiline_entries(self):
        text = """
ns._Gear.bf["PALADIN"] = {
    ["HEROIC"] = {
        ["LEGGINGS"] = {
            [23002] = {
                67305, -- comment
            },
        },
    },
}
"""
        self.assertEqual(
            wago.parse_gear_file(text),
            ("PALADIN", {"HEROIC": {"LEGGINGS": {23002: [67305]}}}),
        )

    def test_dot_syntax(self):
        text = (
            'ns._Gear.NAP.MAGE = {\n["NORMAL"] = { ["HELM"] = { [1] = { 2, 3 } } },\n}'
        )
        self.assertEqual(
            wago.parse_gear_file(text),
            ("MAGE", {"NORMAL": {"HELM": {1: [2, 3]}}}),
        )

    def test_token_group_files_are_ignored(self):
        text = 'ns._Gear.Aberrus["DREADFUL"] = {\n["HELM"] = deathknight["HELM"],\n}'
        self.assertIsNone(wago.parse_gear_file(text))


class DownloadTest(unittest.TestCase):
    def test_short_body_is_not_cached(self):
        class Socket:
            def makefile(self, *args):
                return io.BytesIO(b"HTTP/1.1 200 OK\r\nContent-Length: 100\r\n\r\nID")

        response = http.client.HTTPResponse(Socket())
        response.begin()
        with tempfile.TemporaryDirectory() as cache:
            with mock.patch("urllib.request.urlopen", return_value=response):
                with self.assertRaises(http.client.IncompleteRead):
                    wago.Tables(cache).path("Item")
            self.assertFalse((Path(cache) / "latest" / "Item.csv").exists())


def full_token(item_id, slot):
    return {"id": item_id, "slot": slot, "classes": list(range(13))}


class CoverageProblemsTest(unittest.TestCase):
    def setUp(self):
        self.tokens = [full_token(i, slot) for i, slot in enumerate(wago_seed.SLOTS)]

    def test_full_coverage(self):
        self.assertEqual(wago_seed.coverage_problems(self.tokens), [])

    def test_missing_slot(self):
        self.assertEqual(
            wago_seed.coverage_problems(self.tokens[:-1]),
            ["LEGGINGS: no token (missing --instance?)"],
        )

    def test_missing_class_in_slot(self):
        self.tokens[0]["classes"] = list(range(12))
        self.assertEqual(
            wago_seed.coverage_problems(self.tokens), ["EVOKER HELM: no token"]
        )


class CompareExitStatusTest(unittest.TestCase):
    def run_compare(self, generated_ids, slots=wago_seed.SLOTS, shared=None):
        # One checked-in token ID, repeated across slots for full coverage.
        tokens = [full_token(i, slot) for i in generated_ids for slot in slots]
        counts = {"exact": 1, "appearance": 0, "different": 0}
        with tempfile.TemporaryDirectory() as raid:
            (Path(raid) / "tokens.lua").write_text("  [1] = {},\n", encoding="utf-8")
            with (
                mock.patch.multiple(
                    wago_seed,
                    find_instances=mock.Mock(return_value={}),
                    find_tokens=mock.Mock(return_value=(tokens, [])),
                    find_sets=mock.Mock(),
                    find_set_sources=mock.Mock(),
                    build_gear=mock.Mock(return_value=({}, [])),
                    read_existing=mock.Mock(return_value={"key": {}}),
                    compare=mock.Mock(return_value=(counts, [])),
                ),
                mock.patch("sys.stdout", new_callable=io.StringIO),
                mock.patch("sys.stderr", new_callable=io.StringIO),
            ):
                argv = ["Raid", "--compare", raid]
                if shared:
                    path = Path(raid) / "shared.lua"
                    path.write_text(f"  [{shared}] = {{}},\n", encoding="utf-8")
                    argv += ["--shared-tokens", str(path)]
                return wago_seed.main(argv)

    def test_matching_tokens_pass(self):
        self.assertEqual(self.run_compare([1]), 0)

    def test_missing_slot_fails(self):
        self.assertEqual(self.run_compare([1], wago_seed.SLOTS[:-1]), 1)

    def test_token_mismatch_fails(self):
        self.assertEqual(self.run_compare([1, 2]), 1)
        self.assertEqual(self.run_compare([2]), 1)

    def test_shared_tokens_count_as_checked_in(self):
        self.assertEqual(self.run_compare([1, 2], shared=2), 0)
        self.assertEqual(self.run_compare([1], shared=2), 1)


class CompareTest(unittest.TestCase):
    def test_classifies_matches(self):
        def source(appearance, source_id):
            return ({"appearance_id": appearance, "source_id": source_id}, [])

        gear = {
            (7, "NORMAL"): {
                "HELM": source(1, 10),
                "CHEST": source(2, 20),
                "LEGGINGS": source(3, 30),
            }
        }
        existing = {
            ("MAGE", "NORMAL", "HELM"): {1: [10]},
            ("MAGE", "NORMAL", "CHEST"): {2: [21]},
            ("MAGE", "NORMAL", "LEGGINGS"): {4: [30]},
        }
        counts, differences = wago_seed.compare(gear, existing)
        self.assertEqual(counts, {"exact": 1, "appearance": 1, "different": 1})
        self.assertEqual(len(differences), 2)

    def test_extra_appearance_is_a_difference(self):
        gear = {(7, "NORMAL"): {"HELM": ({"appearance_id": 1, "source_id": 10}, [])}}
        existing = {("MAGE", "NORMAL", "HELM"): {1: [10], 2: [20]}}
        counts, differences = wago_seed.compare(gear, existing)
        self.assertEqual(counts, {"exact": 0, "appearance": 0, "different": 1})
        self.assertEqual(
            differences, ["MAGE NORMAL HELM: extra appearances checked in [2]"]
        )


if __name__ == "__main__":
    unittest.main()
