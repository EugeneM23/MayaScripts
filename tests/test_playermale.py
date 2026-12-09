"""PlayerMale (2026-12-09): the Unity layout's pure rule and the rig solver's aliases."""
import unittest
from unittest import mock

try:
    import maya.cmds  # noqa: F401
    HAVE_MAYA = True
except Exception:                                                     # noqa: BLE001
    HAVE_MAYA = False


@unittest.skipUnless(HAVE_MAYA, "needs mayapy")
class UnitySkeleton(unittest.TestCase):
    def test_root_with_a_hip_is_unity(self):
        from maya_uebridge import fbxlayout
        self.assertTrue(fbxlayout.is_unity_skeleton(["Root", "Hip", "Spine1"]))

    def test_a_ue_skeleton_is_not(self):
        from maya_uebridge import fbxlayout
        self.assertFalse(fbxlayout.is_unity_skeleton(["root", "pelvis", "spine_01"]))
        self.assertFalse(fbxlayout.is_unity_skeleton(["Root", "pelvis"]))
        self.assertFalse(fbxlayout.is_unity_skeleton([]))

    def test_the_export_asks_the_scene_only_for_a_root_named_root(self):
        from maya_uebridge import animexport
        with mock.patch.object(animexport, "cmds") as cmds:
            self.assertFalse(animexport.unity_skeleton("|G|root"))
            cmds.objExists.assert_not_called()


@unittest.skipUnless(HAVE_MAYA, "needs mayapy")
class Aliases(unittest.TestCase):
    RAW = {"Root": "|Root", "Hip": "|Root|Hip", "Spine1": "|Root|Hip|Spine1",
           "Right_Arm": "|Root|Hip|Spine1|Right_Arm", "Left_Thigh": "|Root|Hip|Left_Thigh",
           "Jaw": "|Root|Hip|Spine1|Jaw", "weapon_r": "|Root|Hip|Spine1|Right_Arm|weapon_r"}
    DRIVERS = {"|Root|Hip": "|R:Root_M", "|Root|Hip|Spine1": "|R:Spine1_M",
               "|Root|Hip|Spine1|Right_Arm": "|R:Shoulder_R", "|Root|Hip|Left_Thigh": "|R:Hip_L",
               "|Root|Hip|Spine1|Jaw": "|R:Jaw_M"}

    def _rig(self):
        rig = mock.Mock()
        rig.skeleton_root = "|Root"
        return rig

    def test_his_bones_speak_ue_through_the_as_joint_they_follow(self):
        from maya_poselib import rigsolve
        with mock.patch.object(rigsolve, "_driver", lambda p: self.DRIVERS.get(p)):
            alias = rigsolve.aliases(self._rig(), dict(self.RAW))
        self.assertEqual(alias, {"Root": "root", "Hip": "pelvis", "Spine1": "spine_01",
                                 "Right_Arm": "upperarm_r", "Left_Thigh": "thigh_l"})

    def test_a_ue_skeleton_has_none(self):
        from maya_poselib import rigsolve
        self.assertEqual(rigsolve.aliases(self._rig(), {"root": "|root", "pelvis": "|root|pelvis"}), {})

    def test_game_bones_are_ue_leaves_and_carry_the_alias(self):
        from maya_poselib import rigsolve
        with mock.patch.object(rigsolve, "_driver", lambda p: self.DRIVERS.get(p)), \
                mock.patch.object(rigsolve, "_raw_game", lambda rig: dict(self.RAW)):
            game = rigsolve.game_bones(self._rig())
        self.assertEqual(game["upperarm_r"], "|Root|Hip|Spine1|Right_Arm")
        self.assertEqual(game["Jaw"], "|Root|Hip|Spine1|Jaw")
        self.assertEqual(game["weapon_r"], "|Root|Hip|Spine1|Right_Arm|weapon_r")
        self.assertEqual(game.alias["Hip"], "pelvis")


if __name__ == "__main__":
    unittest.main()
