"""Foot flat asked shorter than a walk's own foot-flat (2026-12-14): a walk's preset carried onto a run asks the
run's heel strikes for a negative foot-flat - the foot is flat at the strike, and a sample landing exactly on a
strike must not divide by the zero that leaves."""

import unittest

from tests import test_walkmodel as tw


class FootFlatAtOnce(unittest.TestCase):

    def setUp(self):
        # the synthetic walker lands flat (no foot-flat of its own): give each strike a run's short one,
        # 1.5 source frames - what a run's heel strike measures (M_Neutral_Run_Loop: 0.6-2.1)
        self.w = tw.walk()
        for side in "lr":
            self.w.flat_after[side] = [1.5 for _ in self.w.contact[side]]

    def strike(self, side):
        return self.w.contact[side][0][0], self.w.flat_after[side][0]

    def pitch(self, side, hs, u):
        fo = self.w.index["foot_" + side]
        return self.w.sole_pitch(side, self.w.wrot(fo, hs + u))

    def test_a_sample_on_the_strike_is_the_foot_flat_at_once(self):
        for side in "lr":
            hs, F = self.strike(side)
            got = self.w._flat_stretch(side, hs, -(F + 3.0), 1.0)
            self.assertAlmostEqual(got, self.pitch(side, hs, F) - self.pitch(side, hs, 0.0), places=9)

    def test_it_meets_the_sample_just_after_the_strike(self):
        hs, F = self.strike("r")
        at = self.w._flat_stretch("r", hs, -(F + 3.0), 1.0)
        after = self.w._flat_stretch("r", hs + 1e-6, -(F + 3.0), 1.0)
        self.assertAlmostEqual(at, after, delta=1e-4)

    def test_exactly_its_own_foot_flat_taken_away(self):
        hs, F = self.strike("r")
        got = self.w._flat_stretch("r", hs, -F, 1.0)
        self.assertAlmostEqual(got, self.pitch("r", hs, F) - self.pitch("r", hs, 0.0), places=9)


if __name__ == "__main__":
    unittest.main()
