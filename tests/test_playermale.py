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


class BareFinger(unittest.TestCase):
    """A bare "Finger" beside a named "Middle" is the index (Unity's PlayerMale, 2026-12-09: read as
    the middle it took the middle's motion, his own middle finger left unmapped - 155 deg off)."""

    def test_the_rule(self):
        import maya_skeletonmap as sm
        self.assertEqual(sm.bare_finger({"finger", "middle", "ring", "pinky", "thumb"}), "index")
        self.assertEqual(sm.bare_finger({"finger"}), "middle")
        self.assertEqual(sm.bare_finger({"finger", "index", "middle"}), "middle")

    def test_his_skeleton_reads_index_and_middle_apart(self):
        import json
        import os
        import maya_skeletonmap as sm
        here = os.path.dirname(os.path.abspath(__file__))
        rows = json.load(open(os.path.join(here, "..", "SkeldarAnim", "assets", "character_skeletons.json")))["rows"]
        bones = rows["PlayerMale"]["bones"]
        paths = {}

        def path(leaf):
            if leaf not in paths:
                parent = bones[leaf][0]
                paths[leaf] = (path(parent) if parent else "") + "|" + leaf
            return paths[leaf]
        for leaf in bones:
            path(leaf)
        result = sm.recognize(list(paths.values()), dict((paths[k], tuple(v[1:])) for k, v in bones.items()))
        got = dict((k, v.split("|")[-1]) for k, v in result.mapping.items())
        for side, ue in (("Right_", "_r"), ("Left_", "_l")):
            for i in (1, 2, 3):
                self.assertEqual(got["index_0%d%s" % (i, ue)], "%sFinger%d" % (side, i))
                self.assertEqual(got["middle_0%d%s" % (i, ue)], "%sMiddle%d" % (side, i))


@unittest.skipUnless(HAVE_MAYA, "needs mayapy")
class WeaponOffset(unittest.TestCase):
    """K carries a UE weapon bone's pose in its hand onto ours: identity when the two relations
    are one; the bind relation of ours when the clip's is Manny's."""

    def test_the_same_relation_is_identity(self):
        import maya.api.OpenMaya as om
        from maya_uebridge import skeletonimport as si
        hand = list(om.MEulerRotation(0.3, 0.2, 0.1).asMatrix())
        weapon = om.MMatrix(om.MEulerRotation(0.1, 0.5, 0.0).asMatrix())
        weapon.setElement(3, 0, 5.0)
        k = si.weapon_offset(list(weapon), hand, list(weapon), hand)
        self.assertTrue(om.MMatrix(k).isEquivalent(om.MMatrix(), 1e-9))

    def test_a_ue_skeleton_has_no_ue_rest_of_another_body(self):
        from maya_uebridge import skeletonimport as si
        with mock.patch.object(si, "cmds"):
            self.assertEqual(si.ue_rest(["|Root|Hip", "|Root"]), {})
