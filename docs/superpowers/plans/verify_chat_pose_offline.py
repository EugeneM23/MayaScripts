"""Run with mayapy in a scratch MAYA_APP_DIR. No network or installed pose library.

Use real chat sessions with an in-memory transport and independent caches, a
partial hand pose, two characters, a changed selection, and actual Maya undo.
"""
from pathlib import Path
import sys
import tempfile
import unittest

import maya.standalone

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT), str(ROOT / "SkeldarAnim")]


def main():
    from maya import cmds
    from maya_chat import files
    from maya_poselib import animcapture, capture, store
    from maya_scenesetup import character, catalog, droptarget
    from maya_walk import followcam
    from tests.test_chat_files import Inline, FileApi
    import maya_rigs

    class RoundTrip(unittest.TestCase):
        def setUp(self):
            cmds.file(new=True, force=True)
            cmds.currentUnit(time="ntsc")
            cmds.currentTime(15)
            cmds.undoInfo(state=True, infinity=True)
            folder = tempfile.TemporaryDirectory()
            self.addCleanup(folder.cleanup)
            self.library = folder.name
            cmds.optionVar(stringValue=(store.ROOT_VAR, self.library))

        def transfer(self, data, frames=None, curves=None):
            card = store.write(self.library, "", "Поза кисти", data, frames=frames, curves=curves)
            api = FileApi()
            clients = []
            for _ in range(2):
                client = Inline()
                client.setUp()
                self.addCleanup(client.tearDown)
                clients.append(client.ready(api))
            files.send_card(clients[0], "dm", card)
            info = {"kind": files.card_kind(card), "name": Path(card).name, "id": next(iter(api.objects))}
            received = []
            self.assertIsNone(files.local_path(clients[1], info))
            files.fetch(clients[1], info, received.append)
            self.assertEqual(len(received), 1)
            self.assertEqual(store.read(card), store.read(received[0]))
            self.assertNotEqual(card, received[0])
            return received[0]

        def test_partial_pose_on_rig_and_skeleton(self):
            character.add_character(catalog.default_character())
            root = droptarget.characters()[0][0]
            finger = cmds.ls("index_01_r", type="joint", long=True)[0]
            rest = cmds.getAttr(finger + ".rotateZ")
            cmds.setAttr(finger + ".rotateZ", rest + 40)
            data, note = capture.build_pose([root], regions=["Hand R"])
            self.assertIsNotNone(data, note)
            self.assertIn("index_01_r", data["members"])
            self.assertNotIn("index_01_l", data["members"])
            card = self.transfer(data)
            cmds.setAttr(finger + ".rotateZ", rest)
            character.add_character(catalog.character_by_key("Manny_Rig"))
            rig = maya_rigs.rigs()[0]
            rig_finger = maya_rigs.node(rig, "index_01_r")
            before = cmds.getAttr(rig_finger + ".matrix")
            cmds.select(rig.main, replace=True)
            aim = files.selection_target()
            cmds.select(root, replace=True)
            line = files.apply_card(card, aim)
            self.assertIn("keyed", line)
            self.assertNotEqual(cmds.getAttr(rig_finger + ".matrix"), before)
            self.assertAlmostEqual(cmds.getAttr(finger + ".rotateZ"), rest)
            cmds.undo()
            self.assertEqual(cmds.getAttr(rig_finger + ".matrix"), before)
            line = files.apply_card(card, {"kind": "character", "root": root, "uuid": files.character_id(root)})
            self.assertIn("keyed", line)
            self.assertAlmostEqual(cmds.getAttr(finger + ".rotateZ"), rest + 40, delta=0.1)
            cmds.undo()
            self.assertAlmostEqual(cmds.getAttr(finger + ".rotateZ"), rest, delta=0.001)

        def test_clip_on_character_and_stale_drop_after_replacement(self):
            character.add_character(catalog.default_character())
            root = droptarget.characters()[0][0]
            joint = cmds.ls("index_01_r", type="joint", long=True)[0]
            target = {"kind": "character", "root": root, "uuid": files.character_id(root)}
            for time, value in ((1, 10), (3, 40)):
                cmds.setKeyframe(joint, attribute="rotateZ", time=time, value=value)
            clip = animcapture.build_clip([root], regions=["Hand R"], start=1, end=3)
            self.assertIsNotNone(clip.header, clip.note)
            path = self.transfer(clip.header, clip.frames, clip.curves)
            cmds.cutKey(joint, attribute="rotateZ", clear=True)
            cmds.setAttr(joint + ".rotateZ", 0)
            self.assertIn("keyed", files.apply_card(path, target))
            for time, value in ((15, 10), (17, 40)):
                self.assertAlmostEqual(cmds.getAttr(joint + ".rotateZ", time=time), value, delta=0.15)
            cmds.undo()
            self.assertAlmostEqual(cmds.getAttr(joint + ".rotateZ"), 0)
            cmds.file(new=True, force=True)
            character.add_character(catalog.default_character())
            self.assertTrue(cmds.objExists(root))
            with self.assertRaises(ValueError):
                files.apply_card(path, target)

        def test_object_animation_in_header(self):
            cube = cmds.polyCube()[0]
            for time, x in ((1, 3), (3, 12)):
                cmds.setKeyframe(cube, attribute="translateX", time=time, value=x)
            clip = animcapture.build_clip([cube], start=1, end=3)
            self.assertIsNotNone(clip.header, clip.note)
            self.assertIsNone(clip.frames)
            path = self.transfer(clip.header, curves=clip.curves)
            cmds.select(cube)
            target = files.selection_target()
            cmds.cutKey(cube, clear=True)
            cmds.setAttr(cube + ".translateX", 0)
            line = files.apply_card(path, target)
            self.assertAlmostEqual(cmds.getAttr(cube + ".translateX", time=17), 12, msg=line)

        def test_objects_card_survives_rename_between_press_and_download(self):
            cube = cmds.polyCube()[0]
            cmds.setAttr(cube + ".translateX", 7)
            data, note = capture.build_pose([cube])
            self.assertIsNotNone(data, note)
            path = self.transfer(data)
            cmds.setAttr(cube + ".translateX", 0)
            cmds.select(cube)
            target = files.selection_target()
            renamed = cmds.rename(cube, "afterDownload")
            self.assertIn("keyed", files.apply_card(path, target))
            self.assertAlmostEqual(cmds.getAttr(renamed + ".translateX"), 7)
            cmds.delete(renamed)
            cmds.polyCube(name="afterDownload")
            with self.assertRaises(ValueError):
                files.apply_card(path, target)

        def test_follow_camera_restores_the_real_pivot(self):
            root = cmds.joint(name="root")
            cmds.joint(name="pelvis", position=(4, 70, 1))
            camera, shape = cmds.camera()
            pivot = shape + ".tumblePivot"
            before = cmds.getAttr(pivot)
            self.addCleanup(followcam.stop)
            followcam.start(root, camera)
            self.assertTrue(followcam.active())
            self.assertNotEqual(cmds.getAttr(pivot), before)
            followcam.stop()
            self.assertFalse(followcam.active())
            self.assertEqual(cmds.getAttr(pivot), before)

    suite = unittest.defaultTestLoader.loadTestsFromTestCase(RoundTrip)
    return unittest.TextTestRunner(verbosity=2).run(suite).wasSuccessful()


if __name__ == "__main__":
    maya.standalone.initialize()
    try:
        success = main()
    finally:
        maya.standalone.uninitialize()
    sys.exit(0 if success else 1)
