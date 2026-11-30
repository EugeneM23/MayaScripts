"""A whole clip whose strides do not all look like its loop (2026-11-30, the MotionMatching2 Box clips: forward,
then a side step whose loop it is).

- the phase is anchored on the stride that looks most like the loop, not on the first: matched on a forward stride,
  the side step (the loop's own frames) was read half a stride off, and the free left arm swung three times as hard;
- an arm the pose leaves out plays the clip's own motion with the walk's change OF it (motion_arms)."""
import unittest

import numpy as np

from maya_startstop import model as ss
from maya_walk import wholeclip as wcl
from tests.test_walk_wholeclip import P, TRAVEL, loop_clip, turned
from tests.test_walkmodel import synthetic


def off_first(strides=3, before=12):
    """`before` standing frames, a first stride half a stride off the loop's timing (another gait to the matcher),
    then `strides - 1` strides of the loop itself."""
    names, parents, w = synthetic(P=P, travel=TRAVEL)
    frames = [w[:, 0]] * before
    half = P // 2
    for f in range(P):
        m = w[:, (f + half) % P].copy()
        m[:, 3, 2] += (f - ((f + half) % P)) * TRAVEL / P
        frames.append(m)
    for k in range(1, strides):
        for f in range(P):
            m = w[:, f].copy()
            m[:, 3, 2] += k * TRAVEL
            frames.append(m)
    end = w[:, P].copy()
    end[:, 3, 2] += (strides - 1) * TRAVEL
    frames.append(end)
    return ss.Clip(names, parents, np.stack(frames, axis=1), 30.0, "raw"), before


class Anchor(unittest.TestCase):
    def test_the_loop_s_own_strides_read_the_loop_at_their_frame(self):
        raw, before = off_first(strides=5)
        loop = loop_clip()
        _out, info = wcl.build(raw, loop, loop)
        phases = np.asarray(info["phases"])
        start = before + 3 * P                        # the strides after the odd one, which ARE the loop
        for f in range(start, raw.F - 2):
            want = (f - before) % P
            got = phases[f] % P
            self.assertLess(min(abs(got - want), P - abs(got - want)), 1.01, (f, got, want))


class MotionArms(unittest.TestCase):
    def test_the_walk_s_own_values_give_the_clip_s_arm_back(self):
        raw = loop_clip()
        cyc = ss.Cycle(loop_clip())
        joints = [raw.index["upperarm_l"]]
        got = wcl.motion_arms(raw, cyc, cyc, raw.names, joints)
        own = wcl._local_rots(raw, raw.worlds)[joints[0]]
        np.testing.assert_allclose(got[joints[0]], own, atol=1e-6)

    def test_a_turned_mean_is_turned_on_the_clip(self):
        raw = loop_clip()
        loop = ss.Cycle(loop_clip())
        result = ss.Cycle(turned(loop_clip(), "upperarm_l", 20.0))
        j = raw.index["upperarm_l"]
        turn, ratio = wcl._motion_of(loop, result, raw.names.index("upperarm_l"))
        self.assertAlmostEqual(ratio, 1.0, places=3)
        self.assertAlmostEqual(float(np.degrees(np.linalg.norm(ss.log_rot(turn)))), 20.0, delta=0.5)
        got = wcl.motion_arms(raw, loop, result, raw.names, [j])[j]
        own = wcl._local_rots(raw, raw.worlds)[j]
        for f in range(0, raw.F, 5):
            self.assertAlmostEqual(float(np.degrees(np.linalg.norm(ss.log_rot(got[f] @ own[f].T)))), 20.0, delta=1.0)

    def test_without_a_pose_no_arm_is_free(self):
        raw = loop_clip()
        self.assertEqual(wcl.free_arms(raw, None, None), set())
        self.assertTrue(wcl.free_arms(raw, ["torso", "arm_r"], None))
        self.assertEqual(wcl.free_arms(raw, ["torso", "arm_r"], np.eye(4)), set())


if __name__ == "__main__":
    unittest.main()
