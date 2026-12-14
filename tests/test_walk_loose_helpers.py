"""A helper bone that does not hold its bone goes back on it (2026-12-14).

The animator's Brute walking backward (`M_Neutral_Walk_Loop_B`) came out of Walk Builder with `weapon_l` and
`interaction` still carrying the clip's own keys, 0-122 under a 0-114 cycle, `weapon_l` five metres off its hand:
the retarget writes only the helpers the walk holds rigidly on a bone, and the clean put back only a helper that
did not LOOP. 620 of the animator's 844 saved walks carry such a helper (Unreal's motion-matching clips keep
`weapon_l` and `interaction` metres from their bones). Now a helper whose relation to its bone (HELPER_BONES) moves
is put back on that bone at their rest relation like one that does not loop - looping or not, smoothed or not -
so the walk holds it and the retarget writes it. A camera's motion against the root is the shot: left as it is.
"""

import math
import unittest

import numpy as np

from tests import test_walkclean as tc

wm, wc, P, IDX = tc.wm, tc.wc, tc.P, tc.IDX


def loose(worlds, name, bone, amplitude=5.0):
    """`name` carried off `bone` by a looping slide along X (0 at frame 0 and at the closing frame)."""
    out = worlds.copy()
    for f in range(P + 1):
        out[IDX[name], f] = out[IDX[bone], f].copy()
        out[IDX[name], f, 3, 0] += amplitude * math.sin(2.0 * math.pi * f / P)
    return out


def held(worlds, name, bone):
    """How far `name` stands off `bone` at their rest relation (matrix elements), over every frame."""
    rest = tc.REST[name] @ np.linalg.inv(tc.REST[bone])
    return float(np.abs(worlds[IDX[name]] - rest[None] @ worlds[IDX[bone]]).max())


class LooseHelpers(unittest.TestCase):

    def test_a_looping_helper_off_its_bone_goes_back_on_it(self):
        broken = loose(tc.walker_worlds(), "ik_foot_l", "foot_l")
        self.assertGreater(held(broken, "ik_foot_l", "foot_l"), 4.0)        # the control: it is off its bone
        out, report = tc.run(broken)
        self.assertIn("helpers", tc.steps(report))
        self.assertIn("ik_foot_l", report.text())
        self.assertLess(held(out.worlds, "ik_foot_l", "foot_l"), 1e-9)
        self.assertLess(held(out.worlds, "ik_foot_r", "foot_r"), 1e-9)       # the other one was on its bone

    def test_the_walk_then_holds_it_so_the_retarget_writes_it(self):
        broken = loose(tc.walker_worlds(), "ik_foot_l", "foot_l")
        before = wm.Walk(tc.clip_of(broken))
        self.assertNotIn(IDX["ik_foot_l"], before.follows)                  # today: not held, not written
        out, _ = tc.run(broken)
        walk = wm.Walk(out)
        self.assertIn(IDX["ik_foot_l"], walk.follows)
        self.assertEqual(walk.names[walk.follows[IDX["ik_foot_l"]][0]], "foot_l")

    def test_a_smoothed_bone_keeps_its_helper(self):
        """Smooth moves the foot and leaves the helper's own keys (a helper is not smoothed): one that held the
        foot in the clip would stand off it after, and the walk would no longer write it."""
        worlds = tc.walker_worlds()
        self.assertLess(held(worlds, "ik_foot_l", "foot_l"), 1e-9)
        out, report = tc.run(worlds, smooth=2.0)
        self.assertLess(held(out.worlds, "ik_foot_l", "foot_l"), 1e-9)
        self.assertIn(IDX["ik_foot_l"], wm.Walk(out).follows)

    def test_a_camera_off_its_root_is_the_shot_and_stays(self):
        broken = loose(tc.walker_worlds(), "camera_root", "root", 20.0)
        out, report = tc.run(broken)
        self.assertNotIn("camera_root", report.text())
        self.assertLess(float(np.abs(out.worlds[IDX["camera_root"]] - broken[IDX["camera_root"]]).max()), 1e-9)

    def test_a_walk_whose_helpers_hold_comes_back_as_it_went_in(self):
        worlds = tc.walker_worlds()
        clip = tc.clip_of(worlds)
        out, report = tc.wc.clean(clip, tc.STATICS, dict(tc.REST), {})
        self.assertIs(out, clip)
        self.assertNotIn("helpers", tc.steps(report))


if __name__ == "__main__":
    unittest.main()
