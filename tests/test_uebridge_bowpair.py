"""bowpair: the rigged bow's clip in pair with the character's, every seam faked (2026-12-03)."""
import unittest

from maya_uebridge import bowpair


class AfterCharacter(unittest.TestCase):

    def setUp(self):
        self.seen = []
        self.payload = {"ok": True, "saved": True, "frames": 60, "error": "", "created": False}

    def asks(self, bow="|x|Sparrow_Bow:bow_base", **over):
        asks = {
            "find": lambda: bow,
            "export": lambda fbx, start, end, root: self.seen.append(("export", fbx, start, end, root)),
            "run_script": lambda source, out, project=None: self.seen.append(
                ("script", source, project)) or self.payload,
        }
        asks.update(over)
        return asks

    def pair(self, clip="AS_Bow_Draw", **over):
        return bowpair.after_character(clip, 0, 74, None, "Atone", "C:/tmp", self.asks(**over))

    def test_no_bow_says_nothing(self):
        self.assertEqual(self.pair(bow=None), "")
        self.assertEqual(self.seen, [])

    def test_a_first_person_clip_is_paired(self):
        self.assertIn("AS_BowRig_Draw", self.pair("AS_Bow_Draw_1P"))

    def test_planned_names_the_bow_clip_only_with_a_bow_in_the_scene(self):
        self.assertEqual(bowpair.planned("AS_Bow_Draw_1P", lambda: "|b"), "AS_BowRig_Draw")
        self.assertEqual(bowpair.planned("AS_Bow_Draw_1P", lambda: None), "")
        self.assertEqual(bowpair.planned("AS_Sword_Idle", lambda: "|b"), "")

    def test_another_clip_is_not_paired(self):
        self.assertEqual(self.pair("AS_Sword_Idle"), "bow not paired: the clip is not AS_Bow_<Action>")

    def test_the_bow_clip_is_exported_and_reimported(self):
        line = self.pair()
        export, script = self.seen
        self.assertEqual(export[0], "export")
        self.assertTrue(export[1].replace("\\", "/").endswith("C:/tmp/AS_BowRig_Draw.bow.fbx"), export[1])
        self.assertEqual((export[2], export[3], export[4]), (0, 74, "|x|Sparrow_Bow:bow_base"))
        self.assertIn('"/Game/Prototype/Weapons/Bow/Animation/Bow/AS_BowRig_Draw"', script[1])
        self.assertIn('"/Game/Prototype/Weapons/Bow/Meshes/SK_SparrowBow.SK_SparrowBow"', script[1])
        self.assertEqual(script[2], "Atone")
        self.assertEqual(line, "bow: AS_BowRig_Draw reimported (60 frames)")

    def test_a_new_clip_says_created(self):
        self.payload["created"] = True
        self.assertEqual(self.pair("AS_Bow_Ready_Overlay"), "bow: AS_BowRig_Ready created (60 frames)")

    def test_a_failed_export_is_said(self):
        def boom(*args):
            raise RuntimeError("no joints")
        self.assertEqual(self.pair(export=boom), "bow: AS_BowRig_Draw not exported - no joints")

    def test_a_failed_import_is_said(self):
        self.payload = {"ok": False, "error": "boom"}
        self.assertEqual(self.pair(), "bow: AS_BowRig_Draw failed - boom")


if __name__ == "__main__":
    unittest.main()
