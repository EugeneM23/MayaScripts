"""A whole clip's posed arm is the walk's own, not a change laid over the clip's arm (2026-11-25).

The dagger hand of a Box / Diamond clip swung 30 cm against the chest at every change of direction: the walk's
difference laid over the clip's own arm let the clip's swing through wherever it moved its arm otherwise than the
loop at that phase."""
import unittest

from maya_walk import wholeclip as wc


class _Clip(object):
    def __init__(self, names, parents):
        self.names = names
        self.parents = parents
        self.index = dict((n, i) for i, n in enumerate(names))
        self.order = list(range(len(names)))


NAMES = ["root", "spine_05", "clavicle_l", "upperarm_l", "hand_l", "clavicle_r", "upperarm_r", "hand_r", "weapon_r"]
PARENTS = [-1, 0, 1, 2, 3, 1, 5, 6, 7]


class PosedArms(unittest.TestCase):
    def setUp(self):
        self.clip = _Clip(NAMES, PARENTS)

    def test_the_right_arm_part_takes_the_right_arm_and_what_hangs_under_it(self):
        got = wc.posed_arms(self.clip, ["torso", "arm_r", "feet"])
        self.assertEqual(sorted(NAMES[i] for i in got), ["clavicle_r", "hand_r", "upperarm_r", "weapon_r"])

    def test_an_arm_left_out_of_the_pose_keeps_the_clip(self):
        got = wc.posed_arms(self.clip, ["torso", "pelvis"])
        self.assertEqual(got, set())

    def test_arms_or_no_parts_take_both(self):
        self.assertEqual(len(wc.posed_arms(self.clip, ["arms"])), 7)
        self.assertEqual(len(wc.posed_arms(self.clip, None)), 7)


if __name__ == "__main__":
    unittest.main()
