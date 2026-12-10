"""Run Builder's model: the pure helpers and a synthetic two-legged run (2026-12-10)."""

import math
import unittest

import numpy as np

from maya_runbuilder import model as m


def _runner(period=24, flight=(10, 13)):
    """A tiny in-place runner: root > pelvis > thigh/calf/foot/ball per side, the pelvis bobbing, each foot
    up in its swing, both feet up over `flight`, the loop closed."""
    names = ["root", "pelvis"]
    parents = [-1, 0]
    for side, x in (("l", 10.0), ("r", -10.0)):
        base = len(names)
        names += ["thigh_" + side, "calf_" + side, "foot_" + side, "ball_" + side]
        parents += [1, base, base + 1, base + 2]
    F = period + 1
    W = np.tile(np.eye(4), (len(names), F, 1, 1))
    for f in range(F):
        u = (f % period) / float(period)
        pel = 90.0 + 4.0 * math.cos(2 * math.pi * u)
        W[1, f, 3, :3] = (0.0, pel, 0.0)
        for s_i, (side, x) in enumerate((("l", 10.0), ("r", -10.0))):
            ph = (u + 0.5 * s_i) % 1.0
            lift = 12.0 * max(0.0, math.sin(2 * math.pi * ph)) if ph < 0.5 else 0.0
            ff = f % period
            if flight[0] <= ff < flight[1]:
                lift = max(lift, 6.0)
            i = names.index("thigh_" + side)
            W[i, f, 3, :3] = (x, pel - 5.0, 0.0)
            ankle = np.array([x, 8.0 + lift, 5.0 * math.sin(2 * math.pi * ph)])
            hip = W[i, f, 3, :3]
            knee = (hip + ankle) / 2.0 + np.array([0.0, 0.0, 12.0])
            W[i + 1, f, 3, :3] = knee
            W[i + 2, f, 3, :3] = ankle
            W[i + 3, f, 3, :3] = ankle + np.array([0.0, -4.0, 12.0])
    W[:, -1] = W[:, 0]
    return m.Clip(names, parents, W, 30.0)


class Knobs(unittest.TestCase):
    def test_defaults_and_clamps(self):
        k = m.knobs(air_time=99, variation=-1, nonsense=3)
        self.assertEqual(k["air_time"], m.RANGES["air_time"][1])
        self.assertEqual(k["variation"], 0.0)
        self.assertNotIn("nonsense", k)


class Helpers(unittest.TestCase):
    def test_stride_values_are_periodic(self):
        vals = np.array([0.0, 1.0, -1.0])
        centres = [5.0, 15.0, 25.0]
        a = m._interp_strides(vals, np.array([0.0]), centres, 30.0)
        b = m._interp_strides(vals, np.array([29.999]), centres, 30.0)
        self.assertAlmostEqual(float(a[0]), float(b[0]), places=3)
        self.assertAlmostEqual(float(m._interp_strides(vals, np.array([15.0]), centres, 30.0)[0]), 1.0)

    def test_scaled_about_the_mean(self):
        mean = m._exp3([0.0, 0.3, 0.0])
        r = m._exp3([0.0, 0.5, 0.0])
        self.assertTrue(np.allclose(m.scaled_about(mean, r, 0.0), mean))
        self.assertTrue(np.allclose(m.scaled_about(mean, r, 2.0), m._exp3([0.0, 0.7, 0.0])))


class Runner(unittest.TestCase):
    def setUp(self):
        self.a = m.Analysis(_runner())

    def test_a_clip_that_does_not_loop_is_refused(self):
        clip = _runner()
        clip.worlds[1, -1, 3, 1] += 5.0
        with self.assertRaises(m.Refusal):
            m.Analysis(clip)

    def test_the_flight_is_found(self):
        self.assertEqual(len(self.a.strides), 1)

    def test_the_defaults_give_the_clip_back(self):
        r = m.evaluate(self.a, {})
        self.assertEqual(r.frames, 24)
        self.assertLess(float(np.abs(r.worlds - self.a.clip.worlds).max()), 1e-6)

    def test_air_time_lengthens_the_loop(self):
        self.assertGreater(m.evaluate(self.a, {"air_time": 3.0}).frames, 24)

    def test_more_strides_and_variation_still_loop(self):
        r = m.evaluate(self.a, {"strides": 5, "variation": 1.0})
        self.assertGreater(r.frames, 100)
        self.assertLess(float(np.abs(r.worlds[:, 0] - r.worlds[:, -1]).max()), 1e-9)

    def test_jump_height_lifts_the_pelvis(self):
        base = m.evaluate(self.a, {}).worlds[1, 11, 3, 1]
        up = m.evaluate(self.a, {"jump_height": 10.0}).worlds[1, 11, 3, 1]
        self.assertGreater(up, base + 5.0)


if __name__ == "__main__":
    unittest.main()
