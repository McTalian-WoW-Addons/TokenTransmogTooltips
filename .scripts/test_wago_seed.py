"""Offline tests for the wago seed script. Run with `make scripts_test`."""

import unittest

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


if __name__ == "__main__":
    unittest.main()
