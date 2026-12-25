"""Unreal's corrective bones stay out of an exported clip when they only ride (2026-12-10)."""
import sys
import types
import unittest

import tests  # noqa: F401  (puts SkeldarAnim on sys.path)
import maya_skeletonmap as sm


class IsCorrective(unittest.TestCase):
    def test_the_hero_s_correctives(self):
        for name in ("index_01_half_l", "index_02_pip_r", "thumb_01_side_inn_l", "index_01_palm_l",
                     "middle_metacarpal_slide_l", "dread_front_l_01", "belt_flask_l", "lowerarm_fwd_r", "lowerarm_correctiveRoot_l",
                     "upperarm_bicep_l", "lowerarm_wrist_inner_r"):
            self.assertTrue(sm.is_corrective(name), name)

    def test_the_game_bones_are_not(self):
        for name in ("index_02_l", "index_metacarpal_l", "thumb_01_r", "lowerarm_twist_01_l",
                     "upperarm_l", "hand_r", "Palm", "L_Palm", "spine_05", "root", "pelvis"):
            self.assertFalse(sm.is_corrective(name), name)


class FakeCmds(object):
    def __init__(self, tree, driven=()):
        self.tree, self.driven = tree, set(driven)

    def listConnections(self, plugs, source=True, destination=False):
        return ["curve"] if any(p.split(".")[0] in self.driven for p in plugs) else []

    def listRelatives(self, j, children=True, type=None, fullPath=True):
        return [c for c in self.tree if c.rsplit("|", 1)[0] == j]


class RidingCorrectives(unittest.TestCase):
    def setUp(self):
        sys.modules.setdefault("maya", types.ModuleType("maya"))
        from maya_uebridge import animexport
        self.ax = animexport
        self.old = animexport.cmds

    def tearDown(self):
        self.ax.cmds = self.old

    def test_still_correctives_go_and_a_keyed_one_stays(self):
        tree = ["|root", "|root|hand_l", "|root|hand_l|index_01_l", "|root|hand_l|index_01_l|index_01_half_l",
                "|root|lowerarm_correctiveRoot_l", "|root|lowerarm_correctiveRoot_l|lowerarm_fwd_l",
                "|root|hand_l|index_01_l|index_01_mcp_l"]
        self.ax.cmds = FakeCmds(tree, driven=["|root|hand_l|index_01_l|index_01_mcp_l"])
        out = self.ax.riding_correctives(tree)
        self.assertEqual(sorted(out), ["|root|hand_l|index_01_l|index_01_half_l",
                                       "|root|lowerarm_correctiveRoot_l",
                                       "|root|lowerarm_correctiveRoot_l|lowerarm_fwd_l"])

    def test_a_corrective_over_a_game_bone_stays(self):
        tree = ["|root", "|root|index_01_half_l", "|root|index_01_half_l|index_02_l"]
        self.ax.cmds = FakeCmds(tree)
        self.assertEqual(self.ax.riding_correctives(tree), set())


if __name__ == "__main__":
    unittest.main()
