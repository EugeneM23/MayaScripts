"""Unreal's assets in Maya's chat: a card that says where they open, and no button of ours."""
import unittest

import tests  # noqa: F401
from maya_chat import files, look, records


class UnrealFiles(unittest.TestCase):
    F = {"id": "f1", "name": "AS_Combo +3.ustash", "kind": "unreal", "bytes": 2048, "zip": 1024}

    def test_the_file_is_read_and_named(self):
        f = records.file(self.F)
        self.assertEqual(f["kind"], "unreal")
        self.assertEqual(look.file_tag(f), "UE")
        self.assertIn(u"ассеты Unreal", look.file_line(f))
        self.assertTrue(files.is_unreal(f))
        self.assertFalse(files.is_card(f) or files.is_image(f))

    def test_no_button_and_a_hint(self):
        from maya_chat import window
        self.assertEqual(window.FILE_ACTIONS["unreal"], ())
        self.assertIn("Unreal", window.UNREAL_HINT)


if __name__ == "__main__":
    unittest.main()
