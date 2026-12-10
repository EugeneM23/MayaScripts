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

    def test_air_time_keeps_the_loop_timing(self):
        base = m.Plan(self.a, m.knobs())
        for k in ({"air_time": 3.0}, {"air_time": 0.5}, {"jump_time": 2.0}):
            plan = m.Plan(self.a, m.knobs(**k))
            self.assertEqual(plan.frames, base.frames)
            self.assertTrue(np.allclose(plan.ends, base.ends))

    def test_air_time_takes_its_time_from_the_ground_phase(self):
        base = m.Plan(self.a, m.knobs())
        longer = m.Plan(self.a, m.knobs(air_time=3.0))
        self.assertGreater(float(np.abs(longer.source - base.source).max()), 0.1)

    def test_more_strides_and_variation_still_loop(self):
        r = m.evaluate(self.a, {"strides": 5, "variation": 1.0})
        self.assertGreater(r.frames, 100)
        self.assertLess(float(np.abs(r.worlds[:, 0] - r.worlds[:, -1]).max()), 1e-9)

    def test_jump_height_lifts_the_pelvis(self):
        base = m.evaluate(self.a, {}).worlds[1, 11, 3, 1]
        up = m.evaluate(self.a, {"jump_height": 10.0}).worlds[1, 11, 3, 1]
        self.assertGreater(up, base + 5.0)

    def test_variation_never_changes_the_timing(self):
        for v in (0.3, 1.0):
            self.assertEqual(m.evaluate(self.a, {"variation": v, "body_drift": 20, "foot_angle": 30}).frames, 24)
        self.assertEqual(m.evaluate(self.a, {"strides": 4, "variation": 1.0}).frames, 96)

    def test_body_drift_moves_the_pelvis_off_its_line(self):
        a = m.evaluate(self.a, {"strides": 4}).worlds[1, :, 3, :]
        b = m.evaluate(self.a, {"strides": 4, "body_drift": 15.0}).worlds[1, :, 3, :]
        moved = np.linalg.norm((b - a)[:, [0, 2]], axis=1)
        self.assertGreater(float(moved.max()), 3.0)
        self.assertLessEqual(float(moved.max()), 15.0 * 1.2)

    def test_foot_angle_turns_the_feet_about_up(self):
        base = m.evaluate(self.a, {"strides": 4}).worlds
        r = m.evaluate(self.a, {"strides": 4, "foot_angle": 30.0}).worlds
        foot = self.a.legs["l"][2]
        turns = []
        for f in range(r.shape[1]):
            d = base[foot, f, :3, :3].T @ r[foot, f, :3, :3]
            turns.append(abs(math.degrees(math.atan2(d[2, 0], d[0, 0]))))
            self.assertAlmostEqual(float(d[1, 1]), 1.0, places=6)          # about up only
        self.assertGreater(max(turns), 3.0)
        self.assertLessEqual(max(turns), 30.0 + 1e-6)

    def test_a_deep_dip_never_puts_a_foot_under_its_floor(self):
        """2026-12-10: Pelvis dip carried a foot not fully planted down with the body - 14 cm under the floor."""
        W = self.a.clip.worlds
        r = m.evaluate(self.a, {"dip": 25.0, "dip_time": 15.0, "strides": 3}).worlds
        for side in ("l", "r"):
            for j in self.a.legs[side][2:]:
                self.assertGreaterEqual(float(r[j, :, 3, 1].min()), float(W[j, :, 3, 1].min()) - 1e-6)

    def test_a_drop_eases_into_the_room_the_foot_has(self):
        self.assertEqual(m._sinks(3.0, 1.0), 3.0)
        self.assertGreater(m._sinks(-50.0, 2.0), -2.0)
        self.assertAlmostEqual(m._sinks(-0.01, 10.0), -0.01, places=4)

    def test_body_drift_holds_a_line_then_steps(self):
        lanes = m.drift_lanes(22, np.random.RandomState(3))
        steps = [i for i, (a, b) in enumerate(lanes) if np.abs(a - b).max() > 1e-12]
        held = [i for i, (a, b) in enumerate(lanes) if np.abs(a - b).max() <= 1e-12]
        self.assertGreater(len(held), len(steps))                  # most strides hold their line
        gaps = np.diff(steps)
        self.assertGreaterEqual(int(gaps.min()), m.HOLD_STRIDES[0])
        self.assertTrue(np.allclose(lanes[-1][1], lanes[0][0]))    # the loop closes on the first line
        for i in range(21):
            self.assertTrue(np.allclose(lanes[i][1], lanes[i + 1][0]))

    def test_body_drift_never_moves_the_body_in_the_air(self):
        """2026-12-10: in the air the body keeps the line it took off on; it steps only with a foot down."""
        ground = np.array([0.0, 0.0, 1.0, 1.0, 0.5, 0.0, 0.0, 1.0, 1.0, 1.0])
        lanes = [(np.array([0.0, 0.0]), np.array([1.0, 0.0]))]
        d = m.lane_track(lanes, [0.0, 10.0], np.arange(10.0), ground)[:, 0]
        self.assertEqual(d[0], d[1])                     # flight: held
        self.assertEqual(d[4], d[5])
        self.assertEqual(d[5], d[6])
        self.assertAlmostEqual(d[-1], 1.0)
        self.assertTrue(np.all(np.diff(d) >= 0.0))

    def test_no_leg_is_ever_straighter_than_the_clip_holds_it(self):
        """2026-12-10, the animator: legs overstretched under Jump length, Variation and Body drift."""
        r = m.evaluate(self.a, {"jump_length": 2.0, "variation": 1.0, "body_drift": 40.0, "strides": 4}).worlds
        for side in ("l", "r"):
            th, ca, fo, ba = self.a.legs[side]
            ratio = np.linalg.norm(r[fo, :, 3, :3] - r[th, :, 3, :3], axis=1) / sum(self.a.length[side])
            self.assertLessEqual(float(ratio.max()), self.a.straight[side] + 1e-9)

    def test_the_soft_limit_eases_and_never_passes(self):
        self.assertEqual(m.soft_length(5.0, 8.0, 10.0), 5.0)
        self.assertLess(m.soft_length(50.0, 8.0, 10.0), 10.0)
        self.assertGreater(m.soft_length(8.1, 8.0, 10.0), 8.0)

    def test_spine_twist_and_head_tilt_turn_only_their_bones(self):
        names = ["root", "pelvis", "spine_01", "spine_02", "neck_01", "head"]
        a = self.a
        base = m.evaluate(a, {"strides": 3}).worlds
        for knob in ("spine_twist", "head_tilt"):
            r = m.evaluate(a, {"strides": 3, knob: 20.0}).worlds
            self.assertLess(float(np.abs(r[1] - base[1]).max()), 1e-9)      # the pelvis untouched
            self.assertLess(float(np.abs(r[:, 0] - r[:, -1]).max()), 1e-9)

    def test_the_turn_onto_takes_one_direction_onto_another(self):
        u, v = np.array([1.0, 0.0, 0.0]), np.array([0.0, 0.6, 0.8])
        self.assertTrue(np.allclose(u @ m._turn_onto(u, v), v))
        self.assertTrue(np.allclose(m._turn_onto(u, u), np.eye(3)))

    def test_a_held_state_stays_then_eases_into_the_next(self):
        ends = np.arange(0.0, 13.0) * 10.0                     # 12 strides of 10 frames
        values = np.array([[0.0], [1.0], [2.0], [3.0]])
        t = np.arange(0.0, 120.0)
        v = m.held_states(values, t, ends, 3)[:, 0]
        self.assertTrue(np.all(v[:20] == 0.0))                 # strides 0-1 hold state 0
        self.assertAlmostEqual(v[29], 1.0, delta=0.05)         # stride 2 eases into state 1
        self.assertTrue(np.all(v[30:50] == 1.0))
        self.assertAlmostEqual(m.held_states(values, np.array([120.0 - 1e-6]), ends, 3)[0, 0], 0.0, delta=1e-3)


    def test_an_arm_filter_off_keeps_its_upper_arm_still_in_the_world(self):
        import types
        names = ["root", "spine_01", "clavicle_l", "upperarm_l", "lowerarm_l"]
        clip = types.SimpleNamespace(names=names, parents=[-1, 0, 1, 2, 3], top=np.eye(4))
        a = types.SimpleNamespace(arms={"l": [2, 3, 4], "r": []})
        F = 3
        before = np.tile(np.eye(4), (5, F, 1, 1))
        for j in range(1, 5):
            before[j, :, 0, 3] = 0.0
            before[j, :, 3, 0] = 10.0
        L = before.copy()
        for f in range(F):                                   # the torso's random: the spine turned each frame
            L[1, f, :3, :3] = m._exp3(np.array([0.0, 0.2 * (f + 1), 0.1]))
        m._arms_hold_world(clip, a, L, before, ["l"], True)
        W0 = m.fk(clip.parents, before, clip.top)
        W1 = m.fk(clip.parents, L, clip.top)
        self.assertLess(float(np.abs(W1[3, :, :3, :3] - W0[3, :, :3, :3]).max()), 1e-9)      # upper arm still
        self.assertGreater(float(np.abs(W1[2, :, :3, :3] - W0[2, :, :3, :3]).max()), 0.05)    # clavicle rides

    def test_every_filter_off_takes_all_the_randomness_away(self):
        k = {"strides": 4, "variation": 0.8, "fingers_random": 0.8, "body_drift": 15, "foot_angle": 15,
             "spine_twist": 15, "head_tilt": 15}
        calm = m.evaluate(self.a, {"strides": 4}).worlds
        none_on = m.evaluate(self.a, k, parts=["knees"]).worlds
        every = m.evaluate(self.a, k).worlds
        self.assertLess(float(np.abs(none_on - calm).max()), 1e-3)
        self.assertGreater(float(np.abs(every - calm).max()), 1.0)

class WalkPassOrder(unittest.TestCase):
    def test_bones_are_ordered_parents_first_whatever_order_they_come_in(self):
        """2026-12-10: the order was read off the list while it was sorted (empty then) - children before
        parents, and the model met a singular matrix."""
        import sys, types
        clip = _runner()
        fake = types.ModuleType("maya.api.OpenMaya")
        fake.MMatrix = lambda vals: np.array(vals, float).reshape(4, 4)
        api = types.ModuleType("maya.api")
        api.OpenMaya = fake
        saved = dict((k, sys.modules.get(k)) for k in ("maya", "maya.api", "maya.api.OpenMaya"))
        if "maya" not in sys.modules:
            sys.modules["maya"] = types.ModuleType("maya")
        sys.modules["maya.api"], sys.modules["maya.api.OpenMaya"] = api, fake
        try:
            from maya_runbuilder import walkpass
            names = clip.names
            bones = dict((n, {"parent": names[p] if p >= 0 else None}) for n, p in zip(names, clip.parents))
            frames = [dict((n, clip.worlds[j, f].reshape(16).tolist()) for j, n in enumerate(names))
                      for f in range(clip.worlds.shape[1])]
            reversed_names = list(reversed(names))           # children first
            out, line = walkpass.process(frames, reversed_names, bones, {"air_time": 2.0})
            self.assertTrue(line.startswith("Run: "), line)
            self.assertEqual(len(out), len(frames))
            moved = max(float(np.abs(np.asarray(list(f0[n]), float).ravel()
                                     - np.asarray(list(f1[n]), float).ravel()).max())
                        for f0, f1 in zip(frames, out) for n in names)
            self.assertGreater(moved, 1e-3)                  # the run model really rebuilt the frames
        finally:
            for k, v in saved.items():
                if v is None:
                    sys.modules.pop(k, None)
                else:
                    sys.modules[k] = v


class Travel(unittest.TestCase):
    def test_a_travelling_cycle_loses_its_travel_and_gets_it_back(self):
        """2026-12-10: with In place off the run block refused every walk ("the clip does not loop")."""
        from maya_runbuilder import walkpass
        W = _runner().worlds
        F = W.shape[1]
        step = np.array([0.0, 0.0, 11.5])
        moving = W.copy()
        moving[:, :, 3, :3] += np.arange(F)[None, :, None] * step
        back, got = walkpass.without_travel(moving)
        self.assertTrue(np.allclose(got, step))
        self.assertLess(float(np.abs(back - W).max()), 1e-9)
        out = walkpass.with_travel(back[:, :10], got)
        self.assertTrue(np.allclose(np.diff(out[1, :, 3, 2]), 11.5 + np.diff(W[1, :10, 3, 2])))

    def test_an_in_place_cycle_is_left_alone(self):
        from maya_runbuilder import walkpass
        W = _runner().worlds
        back, got = walkpass.without_travel(W)
        self.assertEqual(float(np.linalg.norm(got)), 0.0)
        self.assertIs(back, W)


if __name__ == "__main__":
    unittest.main()
