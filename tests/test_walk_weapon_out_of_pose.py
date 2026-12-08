"""The Weapon tab processes an arm out of the pose (2026-12-08).

The animator: one arm switched off the additive pose (its Arm chip) made the Weapon knobs dead on that arm,
which is the arm holding the weapon when the other hand is the one taken out of the grip. The chip now takes
the arm out of the POSE only: the tab treats it as an arm with no pose - Hold where the scene gives it a
weapon, and Overlap / Inherit through that hold.
"""

import unittest

import numpy as np

from tests import test_walkmodel as T
from tests.test_walk_one_arm import prepared

wm = T.wm
wp = T.load("pose")

SWORD = {"l": {"grip": (2.0, -3.0, 1.0), "tip": (2.0, -3.0, 116.0)}}
KNOBS = {"pose": 1.0, "balance": 0.0, "arm_drag": 0.0, "torso_drag": 0.0, "head_drag": 0.0,
         "arm_overlap": 0.0, "elbow_overlap": 0.0, "hand_overlap": 0.0}


def sided(**knobs):
    out = dict(KNOBS)
    for name, value in knobs.items():
        out[name] = out[name + "_l"] = out[name + "_r"] = value
    return out


class OutOfPose(unittest.TestCase):

    def setUp(self):
        self.walk, prep = prepared()
        self.pose = wp.filtered(dict(prep, grip=True), [p for p in wp.ALL_PARTS if p != "arm_l"])
        self.hand = self.walk.index["hand_l"]

    def hand_moved(self, a, b):
        return float(np.abs(a.worlds[self.hand, :, 3, :3] - b.worlds[self.hand, :, 3, :3]).max())

    def test_hold_takes_the_armed_hand_out_of_the_pose(self):
        held = self.walk.evaluate(sided(weapon_hold=1.0), self.pose, weapons=SWORD)
        self.assertIn("l", held.info["arms"]["overlap"]["hold"])

    def test_overlap_moves_the_armed_hand_out_of_the_pose(self):
        quiet = self.walk.evaluate(sided(weapon_hold=1.0), self.pose, weapons=SWORD)
        late = self.walk.evaluate(sided(weapon_hold=1.0, weapon_overlap=3.0), self.pose, weapons=SWORD)
        self.assertGreater(self.hand_moved(quiet, late), 0.1)

    def test_with_no_weapon_the_arm_out_of_the_pose_still_plays_the_cycle(self):
        quiet = self.walk.evaluate(sided(weapon_hold=1.0), self.pose)
        self.assertNotIn("l", quiet.info["arms"]["overlap"]["hold"])
        late = self.walk.evaluate(sided(weapon_hold=1.0, weapon_overlap=3.0), self.pose)
        self.assertLess(self.hand_moved(quiet, late), 1e-6)


if __name__ == "__main__":
    unittest.main()
