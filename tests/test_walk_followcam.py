"""Follow cam callback lifetime, playback and viewport state without a Maya window."""
import sys
import unittest
from unittest.mock import Mock, patch

from maya_walk import followcam as cam


class FollowCamera(unittest.TestCase):
    def setUp(self):
        self.cmds, self.om = Mock(), Mock()
        for context in (patch.object(sys, "_skeldar_followcam", {}, create=True),
                        patch.object(cam, "_cmds", return_value=self.cmds),
                        patch.object(cam, "_om", return_value=self.om)):
            context.start()
            self.addCleanup(context.stop)
        self.cmds.listRelatives.side_effect = lambda path, **kw: (
            ["|persp|perspShape"] if kw.get("shapes") else ["|r|ns:pelvis"])
        self.cmds.ls.return_value = ["|persp"]
        self.cmds.getPanel.return_value = "panel"
        self.cmds.modelPanel.return_value = "persp"
        self.cmds.objectType.return_value = "transform"
        self.cmds.objExists.return_value = True
        self.cmds.tumbleCtx.side_effect = lambda *a, **kw: 2 if kw.get("localTumble") else True
        self.cmds.getAttr.side_effect = lambda plug, **kw: (
            [(4, 5, 6)] if plug.endswith("tumblePivot") else [0] * 12 + list(self.position) + [1])
        self.position = (10, 80, 12)
        self.om.MDGMessage.addTimeChangeCallback.return_value = 77
        self.om.MVector.side_effect = lambda *v: v
        self.move = self.om.MFnTransform.return_value.translateBy
        self.pivot = self.om.MFnDependencyNode.return_value.findPlug.return_value.child.return_value.setDouble

    def test_scrub_sets_a_new_origin_and_playback_only_moves_in_the_ground_plane(self):
        cam.start("|r")
        self.assertTrue(cam.active())
        self.assertEqual(cam._state()["target"], "|r|ns:pelvis")
        self.cmds.play.return_value = False
        self.position = (40, 85, 30)
        cam._on_time()
        self.move.assert_not_called()
        self.cmds.play.return_value = True
        self.position = (42, 73, 29)
        event = Mock()
        event.asUnits.return_value = 3.5
        cam._on_time(event)
        self.cmds.getAttr.assert_called_with("|r|ns:pelvis.worldMatrix[0]", time=3.5)
        self.move.assert_called_once_with((2, 0, -1), self.om.MSpace.kWorld)
        cam._on_time()
        self.assertEqual(self.move.call_count, 1)

    def test_stop_is_idempotent_and_restores_the_old_pivot_and_tumble_mode(self):
        cam.start("|r", "|persp")
        cam.stop()
        cam.stop()
        self.om.MMessage.removeCallback.assert_called_once_with(77)
        self.assertEqual([c.args[0] for c in self.pivot.call_args_list[-3:]], [4, 5, 6])
        self.cmds.tumbleCtx.assert_any_call(cam.TUMBLE, edit=True, localTumble=2)
        self.cmds.tumbleCtx.assert_any_call(cam.TUMBLE, edit=True, autoSetPivot=True)
        self.assertFalse(cam.active())

    def test_a_failed_registration_rolls_back_the_tumble_tool(self):
        self.om.MDGMessage.addTimeChangeCallback.side_effect = RuntimeError("busy")
        with self.assertRaisesRegex(RuntimeError, "busy"):
            cam.start("|r", "|persp")
        self.assertFalse(cam.active())
        self.assertIsNone(cam._state()["tumble"])
        self.assertEqual([c.args[0] for c in self.pivot.call_args_list[-3:]], [4, 5, 6])

    def test_disappearing_target_stops_the_callback(self):
        cam.start("|r")
        self.cmds.objExists.side_effect = lambda path: path == "|persp"
        cam._on_time()
        self.assertFalse(cam.active())
        self.move.assert_not_called()

    def test_restart_releases_previous_callback_and_missing_camera_is_refused(self):
        cam.start("|r")
        self.cmds.listRelatives.side_effect = lambda *a, **kw: []
        with self.assertRaisesRegex(RuntimeError, "viewport camera"):
            cam.start("|other", "|missing")
        self.om.MMessage.removeCallback.assert_called_once_with(77)
        self.assertFalse(cam.active())
        self.assertEqual(cam.target_of("|other"), "|other")

    def test_camera_shape_resolves_to_the_parent_transform(self):
        self.cmds.getPanel.side_effect = lambda **kw: (
            "channelBox" if kw.get("withFocus") else ["view"] if kw.get("visiblePanels")
            else "modelPanel" if kw.get("typeOf") == "view" else "other")
        self.cmds.objectType.return_value = "camera"
        self.cmds.listRelatives.side_effect = lambda *a, **kw: ["|persp"]
        self.assertEqual(cam.viewport_camera(), "|persp")
        self.cmds.modelPanel.assert_called_once_with("view", query=True, camera=True)
