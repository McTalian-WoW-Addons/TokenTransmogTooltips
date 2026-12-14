"""Offline tests for token_gen.py and ingame_parse.py. Run with `make scripts_test`."""

import json
import re
import tempfile
import unittest
from pathlib import Path

import ingame_parse
import token_gen
import wago_seed

HERE = Path(__file__).resolve().parent
DATA = HERE / "testdata"
RAIDS = token_gen.RAIDS_DIR


def token_ids(folder):
    text = (Path(folder) / "tokens.lua").read_text(encoding="utf-8")
    return {int(i) for i in re.findall(r"^\s*\[(\d+)\]\s*=", text, re.M)}


def gear(folder):
    return {
        key: {int(a): sorted(m) for a, m in apps.items()}
        for key, apps in wago_seed.read_existing(folder).items()
    }


def write(plan, out):
    for rel, text in token_gen.render(token_gen.Plan(plan)).items():
        path = Path(out) / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")


class RaidRenderTest(unittest.TestCase):
    def test_venomous_abyss_matches_checked_in_files(self):
        plan = json.loads(
            (DATA / "venomous_abyss_plan.json").read_text(encoding="utf-8")
        )
        files = token_gen.render(token_gen.Plan(plan))
        checked_in = sorted(
            p.relative_to(RAIDS / "VenomousAbyss").as_posix()
            for p in (RAIDS / "VenomousAbyss").rglob("*.*")
        )
        self.assertEqual(sorted(files), checked_in)
        for rel, text in files.items():
            expected = (RAIDS / "VenomousAbyss" / rel).read_text(encoding="utf-8")
            self.assertEqual(text.rstrip("\n"), expected.rstrip("\n"), rel)

    def test_missing_slot_is_rejected(self):
        plan = json.loads(
            (DATA / "venomous_abyss_plan.json").read_text(encoding="utf-8")
        )
        del plan["gear"]["MAGE"]["HEROIC"]["HELM"]
        with self.assertRaises(SystemExit) as caught:
            token_gen.Plan(plan)
        self.assertIn("MAGE HEROIC: no data for HELM", str(caught.exception))


class InGameParseTest(unittest.TestCase):
    """Each fixture is the pasted output from a retired token record."""

    cases = [
        (
            "forbidden_reach.txt",
            "ForbiddenReach",
            [
                "--pattern",
                "armor",
                "--source-key",
                "THE_FORBIDDEN_REACH",
                "--label",
                "The Forbidden Reach",
            ],
        ),
        ("benthic.txt", "Benthic", ["--pattern", "armor", "--source-key", "NAZJATAR"]),
        ("midnight_season1.txt", "MidnightSeason1", ["--pattern", "raid"]),
    ]

    def test_fixtures_rebuild_checked_in_data(self):
        for fixture, folder, flags in self.cases:
            with self.subTest(folder), tempfile.TemporaryDirectory() as tmp:
                plan_path = Path(tmp) / "plan.json"
                ingame_parse.main(
                    [str(DATA / fixture), "--dir", folder, "-o", str(plan_path)] + flags
                )
                out = Path(tmp) / folder
                write(json.loads(plan_path.read_text(encoding="utf-8")), out)
                self.assertEqual(gear(out), gear(RAIDS / folder))
                self.assertEqual(token_ids(out), token_ids(RAIDS / folder))

    def test_audit_marks_override_the_template_pick(self):
        audit = (
            "## AUDIT\n### MAGE - Set - Heroic - HELM\n"
            "[ ] sourceIndex=1, setID=1, appearanceID=10, modID=100, name=A\n"
            "[X] sourceIndex=2, setID=1, appearanceID=11, modID=110, name=B\n"
            "### MAGE - Set - Heroic - CLOAK\nNo sources found\n"
        )
        text, found = ingame_parse.split_audit(
            "### MAGE - Set - Heroic\nHELM, 10, 100\n" + audit
        )
        self.assertNotIn("AUDIT", text)
        self.assertEqual(
            ingame_parse.parse_audit(found), {("MAGE", "Heroic", "HELM"): {"11": [110]}}
        )
        with self.assertRaises(SystemExit):
            ingame_parse.parse_audit(found.replace("[X]", "[ ]"))

    def test_conflicting_armor_blocks_need_a_label(self):
        with tempfile.TemporaryDirectory() as tmp:
            with self.assertRaises(SystemExit) as caught:
                ingame_parse.main(
                    [
                        str(DATA / "forbidden_reach.txt"),
                        "--dir",
                        "X",
                        "--pattern",
                        "armor",
                        "--source-key",
                        "K",
                        "-o",
                        str(Path(tmp) / "p.json"),
                    ]
                )
            self.assertIn("--label", str(caught.exception))


class RegistrationTest(unittest.TestCase):
    def test_xml_include_goes_last_or_after_anchor(self):
        with tempfile.TemporaryDirectory() as tmp:
            xml = Path(tmp) / "_raids.xml"
            xml.write_text(
                '<Ui>\n  <Include file="A/_index.xml"/>\n  <Include file="B/_index.xml"/>\n</Ui>\n'
            )
            self.assertTrue(token_gen.register_xml(xml, "C"))
            self.assertTrue(token_gen.register_xml(xml, "D", after="A"))
            self.assertFalse(token_gen.register_xml(xml, "C"))
            includes = re.findall(r'file="(\w)/', xml.read_text())
            self.assertEqual(includes, ["A", "D", "B", "C"])

    def test_compare_entry_appended_once(self):
        with tempfile.TemporaryDirectory() as tmp:
            script = Path(tmp) / "wago_compare.py"
            script.write_text('RAIDS = [\n    ("A", "A raid", []),\n]\n\nX = 1\n')
            wago = {"set_group": "New Raid", "instances": []}
            self.assertTrue(token_gen.register_compare(script, "NewRaid", wago))
            self.assertFalse(token_gen.register_compare(script, "NewRaid", wago))
            self.assertIn('    ("NewRaid", "New Raid", []),\n]', script.read_text())


class GroupNameTest(unittest.TestCase):
    def test_most_common_first_word_names_the_group(self):
        tokens = [
            {"name": "Voidwoven Fanatical Nullcore", "classes": [4, 7, 8]},
            {"name": "Voidwoven Hungering Nullcore", "classes": [4, 7, 8]},
            {"name": "Alnwoven Riftbloom", "classes": [4, 7, 8]},
        ]
        self.assertEqual(wago_seed.group_names(tokens), {(4, 7, 8): "Voidwoven"})
        self.assertEqual(
            wago_seed.group_names(tokens, {"Voidwoven": "Woven"}), {(4, 7, 8): "Woven"}
        )

    def test_dir_name_drops_leading_article(self):
        self.assertEqual(wago_seed.dir_name("The Venomous Abyss"), "VenomousAbyss")
        self.assertEqual(wago_seed.dir_name("Nerub-ar Palace"), "NerubArPalace")


if __name__ == "__main__":
    unittest.main()
