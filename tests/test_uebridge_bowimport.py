"""bowimport: the bow's game clip after a character's landing, every seam faked (2026-12-03)."""
import unittest

from maya_uebridge import bowimport, records


class AfterLanding(unittest.TestCase):

    def setUp(self):
        self.seen = []

    def asks(self, bow=("|r|Sparrow_Bow:Bow_CTRL", "", ""), **over):
        asks = {
            "bow_of": lambda root: self.seen.append(("bow_of", root)) or bow,
            "fetch": lambda record: self.seen.append(("fetch", record)) or ("C:/t/AS_BowRig_Draw.fbx", 30.0),
            "apply": lambda weapon, ref, name, clip_fps=None, start=None: self.seen.append(
                ("apply", weapon, ref, name, clip_fps, start)) or {
                    "first": 0.0, "last": 75.0,
                    "worst": {"limbs": 0.03, "string": 0.0, "ends": 1.4, "arrow": 1.2, "spread": 0.0}},
        }
        asks.update(over)
        return asks

    def land(self, name="AS_Bow_Draw", **over):
        return bowimport.after_landing(name, "|Manny:root", 0.0, self.asks(**over))

    def test_no_pair_touches_nothing(self):
        self.assertEqual(self.land("walk"), "")
        self.assertEqual(self.seen, [])

    def test_the_pair_lands_on_the_bow(self):
        line = self.land()
        self.assertEqual([s[0] for s in self.seen], ["bow_of", "fetch", "apply"])
        record = self.seen[1][1]
        self.assertEqual((record.name, record.package),
                         ("AS_BowRig_Draw", "/Game/Prototype/Weapons/Bow/Animation/Bow/AS_BowRig_Draw"))
        self.assertFalse(records.is_montage(record))
        self.assertEqual(self.seen[2][1:], ("|r|Sparrow_Bow:Bow_CTRL", "C:/t/AS_BowRig_Draw.fbx",
                                            "AS_BowRig_Draw", 30.0, 0.0))
        self.assertEqual(line, "bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within "
                               "0.03 deg, string 0.00 cm, string ends 1.40 deg, arrow tip 1.20 cm off the game")

    def test_a_montage_asks_for_the_bow_montage_in_its_slot(self):
        self.land("AM_Bow_Shot_UpperBody")
        record = self.seen[1][1]
        self.assertTrue(records.is_montage(record))
        self.assertEqual(records.montage_slot(record), "DefaultSlot")
        self.assertEqual(record.package, "/Game/Prototype/Weapons/Bow/Animation/Bow/AM_BowRig_Shot")

    def test_an_added_bow_is_said_first(self):
        line = self.land(bow=("|r|Sparrow_Bow:Bow_CTRL", "Sparrow Bow into Manny's left hand", ""))
        self.assertTrue(line.startswith("Sparrow Bow into Manny's left hand  |  bow: AS_BowRig_Draw on"), line)

    def test_a_refusal_fetches_nothing(self):
        line = self.land(bow=(None, "", "Sparrow Bow is in the right hand - the game's bow clips are for the left"))
        self.assertEqual(line, "bow: Sparrow Bow is in the right hand - the game's bow clips are for the left")
        self.assertEqual([s[0] for s in self.seen], ["bow_of"])

    def test_a_failed_fetch_is_said(self):
        def boom(record):
            raise RuntimeError("no asset at /Game/.../AS_BowRig_Sprint\nmore")
        line = self.land("AS_Bow_Sprint_Overlay", fetch=boom)
        self.assertEqual(line, "bow: AS_BowRig_Sprint did not come from Unreal - no asset at /Game/.../AS_BowRig_Sprint")

    def test_the_melee_sequence_carries_its_note(self):
        self.assertTrue(self.land("AS_Bow_Melee").endswith(
            "bow: AS_Bow_Melee's bow clip starts 4.8 frames early - import AM_Bow_Melee for the game's timing"))


class WithBow(unittest.TestCase):

    def test_no_pair_is_the_line_itself(self):
        self.assertEqual(bowimport.with_bow("walk retargeted", "walk", "|root", 0.0, asks={}), "walk retargeted")

    def test_the_fragment_follows_the_line(self):
        asks = {"bow_of": lambda root: (None, "", "why")}
        self.assertEqual(bowimport.with_bow("Draw retargeted", "AS_Bow_Draw", "|root", 0.0, asks),
                         "Draw retargeted  |  bow: why")

    def test_a_crash_in_the_bow_half_keeps_the_characters_line(self):
        def boom(root):
            raise RuntimeError("kaboom")
        self.assertEqual(bowimport.with_bow("Draw retargeted", "AS_Bow_Draw", "|root", 0.0, {"bow_of": boom}),
                         "Draw retargeted  |  bow: failed - kaboom")
