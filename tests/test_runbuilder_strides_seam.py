"""The Run block's Strides: every seam the clip's own (2026-12-14).

The animator's backward run has 8 strides and Strides was 20: the block went round them 8 + 8 + 4, and the
loop's own seam came back from the clip's 4th stride to its 1st - source frame 43 to 8. Both clavicles
jumped 52 deg in one frame (at 114, where the rolled loop put the seam) and the pelvis 4.8 cm, against the
clip's 25 deg and 1.4 cm. A whole number of the clip's strides keeps every seam the clip's own.
"""

import math
import unittest

import numpy as np

from maya_runbuilder import model as m
from tests.test_runbuilder_model import _runner


def two_stride_clip():
    """Two strides that differ: the tiny runner twice, the whole body drifting sideways over the long loop
    (3 cm each way), so the first stride's end is not the first stride's start."""
    base = _runner()
    W1 = base.worlds
    W = np.concatenate([W1[:, :24], W1[:, :24], W1[:, :1]], axis=1).copy()
    for f in range(W.shape[1]):
        W[1:, f, 3, 0] += 3.0 * math.sin(2.0 * math.pi * f / 48.0)
    return m.Clip(base.names, base.parents, W, 30.0)


def worst_step(worlds, j):
    p = worlds[j, :, 3, :3]
    return float(np.max(np.linalg.norm(p[1:] - p[:-1], axis=1)))


class StridesSeam(unittest.TestCase):

    def setUp(self):
        self.a = m.Analysis(two_stride_clip())

    def test_the_clip_has_two_strides(self):
        self.assertEqual(len(self.a.strides), 2)

    def test_strides_go_round_the_clip_whole(self):
        for asked, got in ((0, 2), (1, 2), (2, 2), (3, 4), (4, 4), (5, 6), (20, 20)):
            self.assertEqual(m.Plan(self.a, m.knobs(strides=asked)).count, got, asked)

    def test_every_seam_is_the_clip_s_own(self):
        own = worst_step(self.a.clip.worlds, 1)
        for asked in (3, 5, 7):
            r = m.evaluate(self.a, {"strides": asked})
            self.assertLess(worst_step(r.worlds, 1), own + 1e-6, asked)

    def test_the_line_says_what_was_asked(self):
        r = m.evaluate(self.a, {"strides": 3})
        self.assertIn("4 strides", m.line(r))
        self.assertIn("3 asked", m.line(r))
        self.assertNotIn("asked", m.line(m.evaluate(self.a, {"strides": 4})))


if __name__ == "__main__":
    unittest.main()
