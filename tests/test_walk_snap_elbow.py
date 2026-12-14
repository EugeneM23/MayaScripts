"""Snap weapon's elbow keeps one place on its clavicle (2026-12-14).

The animator's backward run (M_Neutral_Run_Loop_B) under a preset whose rig pose snapped a Titan Axe onto the
right shoulder: the right forearm turned 71 deg in one frame (110 after the Run block). The snapped hand rides
its clavicle, but the arm was rebuilt bending toward the FRAMES' swinging elbow, projected onto the new
shoulder-hand line - and twice a stride that elbow ran almost along the line (170 deg, the projection 0.15), so
the elbow jumped round it. The hand rides the clavicle, so the elbow keeps one place on it too.
"""

import math
import unittest

import numpy as np

from tests import test_walk_snap_weapon as S

sw = S.sw


def _angle(a, b):
    return math.degrees(math.acos(max(-1.0, min(1.0, float(np.dot(a, b))))))


class SteadyElbow(S.Base):

    def elbow_on_clavicle(self, out):
        """The elbow's way off the shoulder-hand line, in the clavicle's frame, every frame."""
        idx = self.walk.index
        dirs = []
        for f in range(out.shape[1]):
            C = sw._rigid(out[idx["clavicle_r"], f])
            sh = out[idx["upperarm_r"], f, 3, :3]
            el = out[idx["lowerarm_r"], f, 3, :3]
            ha = out[idx["hand_r"], f, 3, :3]
            e = sw._unit(ha - sh)
            b = sw._unit((el - sh) - np.dot(el - sh, e) * e)
            dirs.append(sw._unit(b @ np.linalg.inv(C[:3, :3])))
        return dirs

    def test_the_frames_elbow_swings_on_the_clavicle(self):
        """The control: the walker's own elbow does move on its clavicle, so the gate below can fail."""
        d = self.elbow_on_clavicle(self.worlds)
        self.assertGreater(max(_angle(d[0], x) for x in d), 5.0)

    def test_the_snapped_elbow_keeps_one_place_on_the_clavicle(self):
        out, info = sw.apply(self.walk, self.worlds, self.snap())
        d = self.elbow_on_clavicle(out)
        self.assertLess(max(_angle(d[0], x) for x in d), 0.5)

    def test_a_two_handed_snap_keeps_both_elbows(self):
        out, info = sw.apply(self.walk, self.worlds, self.snap(two_hands=True))
        d = self.elbow_on_clavicle(out)
        self.assertLess(max(_angle(d[0], x) for x in d), 0.5)


if __name__ == "__main__":
    unittest.main()
