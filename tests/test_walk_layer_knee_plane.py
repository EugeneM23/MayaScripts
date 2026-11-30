"""The rig pose's layer over a leg the walk left STRAIGHT (2026-11-30: «на скелете Fighter_Skeleton_Character в 114
кадре ломается левая нога»).

The key poses' layer (keyposes.correct - the rig pose's `cycle` entry and the four keys) solves every leg again
from its new hip onto its foot. It bent the new knee toward the OLD thigh (`k0 - h0`) and carried the bones by the
plane each leg makes per instant (meanpose._leg_turns). Where the walk's own leg stands straight - its result
does, wherever the model stretches it to its reach - the old thigh lies along the old hip-ankle line, so its part
across the NEW line is only how far the hip moved, and the old plane is float noise: the knee was bent toward
wherever the edit moved the hip. Measured on the animator's walker (a 15 deg pelvis tilt in the rig pose): the
left thigh and calf turned 93.6 deg in one frame and back on the next, the knee's plane 158 deg, at the two frames
a cycle its leg was straight (bend 1.9 and 0.0 deg) - the model's result, the retarget and the knee pop fix all
measured innocent. The layer now reads where each leg bends once a cycle, as model._knee_planes and
target._knee_planes do (meanpose.knee_planes), and bends toward that.

mayapy: the synthetic walker of tests.test_walkmodel.
"""

import math
import unittest

import numpy as np

from tests import test_walkmodel as T
from tests.test_walk_knee_plane import STRAIGHT, straightened

wm = T.wm
kp = T.load("keyposes")
mp = T.load("meanpose")
SIDE = "l"


def _unit(v):
    return np.asarray(v, float) / max(float(np.linalg.norm(v)), 1e-12)


def _turn(a, b):
    """The angle between two world rotations (deg)."""
    return math.degrees(float(np.linalg.norm(wm.log_rot(wm.orthonormal(a[:3, :3].T @ b[:3, :3])))))


def entry(rot=None, pelvis=None, knee=None):
    out = kp.empty_key()
    out["rot"] = dict(rot or {})
    if pelvis is not None:
        out["pelvis"] = np.array(pelvis, float)
    for side, value in (knee or {}).items():
        out["knee"][side] = value
    return out


class Fixture(unittest.TestCase):
    """The walker with its left leg dead straight on STRAIGHT, read as a walk (as the layer reads a result)."""

    def setUp(self):
        self.c = straightened(T.clip())
        self.w = wm.analyse(self.c)
        self.index = self.w.index
        self.legs = [self.index["%s_%s" % (b, SIDE)] for b in ("thigh", "calf", "foot")]

    def corrected(self, e):
        return kp.correct(self.w.clip, {kp.CYCLE: e}, None, self.w).worlds

    def turns(self, worlds, j):
        """The bone's world turn a frame (deg), frame by frame over the cycle."""
        n = worlds.shape[1] - 1
        return [_turn(worlds[j, f - 1], worlds[j, f]) for f in range(1, n + 1)]

    def knee_side(self, worlds, f):
        """Where the knee stands off its hip-ankle line at frame f (a unit vector), or None when on it."""
        hip, knee, ankle = (worlds[j, f, 3, :3] for j in self.legs)
        e = _unit(ankle - hip)
        b = (knee - hip) - np.dot(knee - hip, e) * e
        return _unit(b) if np.linalg.norm(b) > 1e-6 else None


class FixtureTests(Fixture):
    """The leg must really be straight, or every test below passes for nothing."""

    def test_the_leg_is_straight_on_those_frames_and_bent_elsewhere(self):
        W = self.w.clip.worlds
        for f in STRAIGHT:
            self.assertIsNone(self.knee_side(W, f), f)
        self.assertIsNotNone(self.knee_side(W, STRAIGHT[0] - 2))


class LayerTests(Fixture):

    TILT = wm.exp_rot(np.array([math.radians(15.0), 0.0, 0.0]))      # the rig pose's pelvis, tilted
    SWAY = wm.exp_rot(np.array([0.0, 0.0, math.radians(12.0)]))

    def check_bends_its_way(self, e, label):
        """A straight leg the edit makes bend bends where the leg bends on the frames either side of it."""
        before, after = self.w.clip.worlds, self.corrected(e)
        around = self.knee_side(before, STRAIGHT[0] - 1), self.knee_side(before, STRAIGHT[-1] + 1)
        for f in STRAIGHT:
            side = self.knee_side(after, f)
            self.assertIsNotNone(side, "%s: the leg stayed straight at %d" % (label, f))
            for ref in around:
                got = math.degrees(math.acos(max(-1.0, min(1.0, float(np.dot(side, ref))))))
                self.assertLess(got, 30.0, "%s: the knee bent %.0f deg off its leg's way at frame %d"
                                % (label, got, f))

    def test_a_lowered_pelvis_bends_the_straight_leg_the_way_it_bends_around_it(self):
        self.check_bends_its_way(entry(pelvis=[0.0, 0.0, -4.0]), "lowered")

    def test_a_lowered_and_swayed_pelvis_too(self):
        self.check_bends_its_way(entry(pelvis=[0.0, 0.0, -4.0], rot={"pelvis": self.SWAY}), "swayed")

    def test_a_lowered_and_tilted_pelvis_too(self):
        self.check_bends_its_way(entry(pelvis=[0.0, 0.0, -4.0], rot={"pelvis": self.TILT}), "tilted")

    def test_the_bent_leg_turns_no_harder_than_the_walk_s_own(self):
        """Into, through and out of the straight frames the thigh and the calf turn no more a frame than the walk's
        own leg does there, give or take the edit's own few degrees."""
        before = self.w.clip.worlds
        after = self.corrected(entry(pelvis=[0.0, 0.0, -4.0], rot={"pelvis": self.TILT}))
        for j in self.legs[:2]:
            own, got = self.turns(before, j), self.turns(after, j)
            for f in STRAIGHT[1:]:
                self.assertLess(got[f - 1], own[f - 1] + 5.0,
                                "%s turned %.1f deg into frame %d (the walk's own %.1f)"
                                % (self.w.names[j], got[f - 1], f, own[f - 1]))

    def test_a_bent_leg_is_carried_as_it_was(self):
        """Where the leg bends anyway, the layer is the one it was: the knee stands on the side its own does."""
        e = entry(rot={"pelvis": self.TILT})
        before, after = self.w.clip.worlds, self.corrected(e)
        for f in range(self.w.P):
            if f in STRAIGHT:
                continue
            a, b = self.knee_side(before, f), self.knee_side(after, f)
            self.assertGreater(float(np.dot(a, b)), math.cos(math.radians(20.0)), f)

    def test_the_feet_stay_where_they_were(self):
        before, after = self.w.clip.worlds, self.corrected(entry(rot={"pelvis": self.TILT}))
        foot = self.index["foot_" + SIDE]
        for f in range(self.w.P):
            self.assertLess(float(np.linalg.norm(after[foot, f, 3, :3] - before[foot, f, 3, :3])), 1e-6, f)

    def test_a_knee_turn_still_turns_the_knee(self):
        """The cycle entry's knee turn (about the leg's line) still lands on a bent leg."""
        turn = math.radians(20.0)
        before, after = self.w.clip.worlds, self.corrected(entry(knee={SIDE: turn}))
        f = STRAIGHT[0] - 3
        a, b = self.knee_side(before, f), self.knee_side(after, f)
        got = math.degrees(math.acos(max(-1.0, min(1.0, float(np.dot(a, b))))))
        self.assertAlmostEqual(got, 20.0, delta=1.0)


class KneePlanesTests(Fixture):
    """meanpose.knee_planes: where the leg bends, once a cycle, in the thigh's own frame."""

    def test_knee_planes_read_the_bent_frames_and_fill_the_straight_ones(self):
        W = self.w.clip.worlds
        R, P = W[..., :3, :3], W[..., 3, :3]
        th, ca, fo = self.legs
        dirs = mp.knee_planes(R, P, th, ca, fo)
        self.assertEqual(dirs.shape, (W.shape[1] - 1, 3))
        for f in range(W.shape[1] - 1):
            world = dirs[f] @ R[th, f]
            e = _unit(P[fo, f] - P[th, f])
            if f in STRAIGHT:
                ref = self.knee_side(W, STRAIGHT[0] - 1)
                self.assertGreater(float(np.dot(_unit(world - np.dot(world, e) * e), ref)), 0.8, f)
            else:
                self.assertGreater(float(np.dot(_unit(world - np.dot(world, e) * e), self.knee_side(W, f))),
                                   1.0 - 1e-9, f)

    def test_a_leg_never_bent_has_no_planes(self):
        W = np.array(self.w.clip.worlds)
        th, ca, fo = self.legs
        W[ca, :, 3, :3] = W[th, :, 3, :3] + 0.5 * (W[fo, :, 3, :3] - W[th, :, 3, :3])
        self.assertIsNone(mp.knee_planes(W[..., :3, :3], W[..., 3, :3], th, ca, fo))


if __name__ == "__main__":
    unittest.main()
