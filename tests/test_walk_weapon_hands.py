"""Walk Builder's Weapon tab, a hand at a time, and the elbow's own knobs (2026-12-22).

The animator: «сейчас она не реагирует почему то на изменение ручек ... для случая когда у нас предметы в обеих
руках как два меча или щит и меч мы должны контролировать каждую руку отдельно нужно сделать переключение между
двуручным одноручным и в каждой руке типами оружия. Так же почему-то сейчас гуляет локоть очень сильно и у меня
нету ручки для его контроля».

The synthetic walker is tests.test_walkmodel's, its hands held on the chest (Hold, on by default).
"""

import math
import unittest

import numpy as np

from tests import test_walk_panel as TP
from tests import test_walkmodel as T

wm = T.wm
gait = T.load("gait")
panel = TP.panel
KNOBS = {"pose": 1.0, "arm_drag": 0.0, "torso_drag": 0.0, "head_drag": 0.0, "balance": 0.0, "in_place": 0.0}
SWORD = {"grip": (0.0, 0.0, 0.0), "tip": (0.0, 0.0, 90.0)}


def run(walk, pose="apart", weapons=None, **over):
    ks = dict(KNOBS)
    for name, value in over.items():              # a sided knob on both sides too (trap 317)
        ks[name] = value
        if name in wm.SIDED:
            ks[name + "_l"] = ks[name + "_r"] = value
    held = T.a_grip(walk)
    pose = dict(held, grip=False) if pose == "apart" else held if pose == "grip" else pose
    return walk.evaluate(ks, pose, weapons=weapons)


def place(result, walk, name):
    return np.asarray(result.worlds[walk.index[name], :, 3, :3], float)


def in_chest(result, walk, name):
    chest = np.asarray(result.worlds[walk._chest_joint()], float)
    p = np.c_[place(result, walk, name), np.ones(chest.shape[0])]
    return np.einsum("fi,fij->fj", p, np.linalg.inv(chest))[:, :3]


def orbit(result, walk, side):
    """Degrees the elbow turns about the shoulder-hand line over the cycle, in the chest's frame."""
    s, e, h = (in_chest(result, walk, b + "_" + side) for b in ("upperarm", "lowerarm", "hand"))
    axis = (h - s) / np.linalg.norm(h - s, axis=1)[:, None]
    v = (e - s) - ((e - s) * axis).sum(1)[:, None] * axis
    v /= np.linalg.norm(v, axis=1)[:, None]
    m = v.mean(0) - (axis @ v.mean(0))[:, None] * axis
    return float(np.ptp(np.degrees(np.arctan2((np.cross(m, v) * axis).sum(1), (m * v).sum(1)))))


class ElbowTests(unittest.TestCase):

    def test_the_knobs_are_declared_sided_at_nothing(self):
        for name in ("elbow_steady", "elbow_out"):
            self.assertEqual(wm.DEFAULTS[name], 0.0)
            self.assertIn(name, wm.SIDED)
        self.assertEqual(wm.DEFAULTS["weapon_grip"], 0.0)

    def test_zero_is_the_walk_itself_matrix_for_matrix(self):
        walk = T.walk()
        self.assertTrue(np.array_equal(run(walk).worlds, run(walk, elbow_steady=0.0, elbow_out=0.0).worlds))

    def test_steady_calms_the_elbow_and_leaves_the_hand(self):
        walk = T.walk()
        plain, half, calm = (run(walk, elbow_steady=v) for v in (0.0, 0.5, 1.0))
        for side in ("l", "r"):
            was = orbit(plain, walk, side)
            self.assertGreater(was, 1.0)                                 # or the gate below cannot fail
            self.assertAlmostEqual(orbit(half, walk, side), 0.5 * was, delta=0.1 * was)
            self.assertLess(orbit(calm, walk, side), 0.05 * was)
            self.assertLess(np.abs(place(calm, walk, "hand_" + side) - place(plain, walk, "hand_" + side)).max(), 1e-6)

    def test_out_takes_each_elbow_away_from_the_body(self):
        walk = T.walk()
        plain, out, close = (run(walk, elbow_out=v) for v in (-25.0, 0.0, -50.0))      # the pose holds them out as far as they go
        centre = 0.5 * (place(plain, walk, "upperarm_l") + place(plain, walk, "upperarm_r"))
        for side in ("l", "r"):
            away = place(plain, walk, "upperarm_" + side) - centre
            away /= np.linalg.norm(away, axis=1)[:, None]
            far = [float(((place(r, walk, "lowerarm_" + side) - centre) * away).sum(1).mean()) for r in (close, plain, out)]
            self.assertLess(far[0], far[1])
            self.assertLess(far[1], far[2])
            self.assertLess(np.abs(place(out, walk, "hand_" + side) - place(plain, walk, "hand_" + side)).max(), 1e-6)

    def test_a_hand_alone(self):
        walk = T.walk()
        plain, one = run(walk), walk.evaluate(dict(KNOBS, elbow_steady_r=1.0), dict(T.a_grip(walk), grip=False))
        self.assertLess(np.abs(place(one, walk, "lowerarm_l") - place(plain, walk, "lowerarm_l")).max(), 1e-6)
        self.assertGreater(np.abs(place(one, walk, "lowerarm_r") - place(plain, walk, "lowerarm_r")).max(), 0.01)

    def test_the_bones_keep_their_lengths_and_the_loop_closes(self):
        walk = T.walk()
        plain, r = run(walk), run(walk, elbow_steady=1.0, elbow_out=30.0)
        for a, b in (("upperarm_l", "lowerarm_l"), ("lowerarm_l", "hand_l")):
            length = lambda x: np.linalg.norm(place(x, walk, b) - place(x, walk, a), axis=1)
            self.assertLess(np.abs(length(r) - length(plain)).max(), 1e-6)
        for b in ("lowerarm_l", "lowerarm_r"):
            p = in_chest(r, walk, b)
            self.assertLess(np.abs(p[0] - p[-1]).max(), 1e-6)


    def test_laid_on_ready_frames_it_calms_the_elbow_and_leaves_the_hand(self):
        """Under a rig pose's layer: the frames' own hands, whatever turned them."""
        walk = T.walk()
        plain = run(walk)
        same, deg = walk.steady_elbows(plain.worlds, KNOBS)
        self.assertIs(same, plain.worlds)
        self.assertEqual(deg, {})
        calm, deg = walk.steady_elbows(plain.worlds, dict(KNOBS, elbow_steady_l=1.0, elbow_out_r=-20.0))
        after = wm.Result(calm, plain.frames, plain.info)
        self.assertEqual(sorted(deg), ["l", "r"])
        self.assertLess(orbit(after, walk, "l"), 0.05 * orbit(plain, walk, "l"))
        for side in ("l", "r"):
            j = walk.index["hand_" + side]
            self.assertLess(np.abs(calm[j] - np.asarray(plain.worlds[j], float)).max(), 1e-6)


class GripTests(unittest.TestCase):

    def test_auto_two_hands_that_meet_hold_one_thing_unless_each_has_its_own(self):
        pose = {"grip": True}
        self.assertIs(wm.asked_grip(pose, 0, {}), pose)
        self.assertIs(wm.asked_grip(pose, 0, {"r": SWORD}), pose)
        self.assertFalse(wm.asked_grip(pose, 0, {"r": SWORD, "l": SWORD})["grip"])
        self.assertIsNone(wm.asked_grip(None, 2, {}))

    def test_asked_wins_over_what_the_scene_holds(self):
        two = wm.asked_grip({"grip": False}, 1, {"r": SWORD, "l": SWORD})
        self.assertEqual((two["grip"], two["grip_sides"]), (True, ("l", "r")))
        self.assertFalse(wm.asked_grip({"grip": True}, 2, {})["grip"])
        self.assertNotIn("grip_sides", wm.asked_grip({"grip": False, "arm_sides": ("r",)}, 1, {}))    # one arm in

    def test_separate_lets_one_hand_lag_alone(self):
        walk = T.walk()
        late = dict(KNOBS, weapon_overlap_r=2.0, weapon_grip=2.0)
        plain, one = (walk.evaluate(k, T.a_grip(walk)) for k in (dict(KNOBS, weapon_grip=2.0), late))
        self.assertLess(np.abs(place(one, walk, "hand_l") - place(plain, walk, "hand_l")).max(), 1e-6)
        self.assertGreater(np.abs(place(one, walk, "hand_r") - place(plain, walk, "hand_r")).max(), 0.01)

    def test_two_handed_keeps_the_hands_together(self):
        walk = T.walk()
        r = walk.evaluate(dict(KNOBS, weapon_overlap_r=3.0, weapon_grip=1.0), dict(T.a_grip(walk), grip=False))
        a, b = (np.asarray(r.worlds[walk.index[n]], float) for n in ("hand_l", "hand_r"))
        rel = np.array([x @ np.linalg.inv(y) for x, y in zip(a, b)])
        self.assertLess(np.abs(rel - rel[0]).max(), 1e-6)


class GaitTests(unittest.TestCase):

    def test_old_settings_ask_nothing_new(self):
        walk = T.walk()
        own = gait.own(walk)
        knobs = gait.engine_knobs(walk, own, gait.values(own, {}))
        self.assertEqual(knobs["weapon_grip"], 0.0)
        self.assertEqual([knobs[k] for k in ("elbow_steady_l", "elbow_out_l", "elbow_steady_r", "elbow_out_r")], [0.0] * 4)

    def test_every_type_starts_known_settings_in_their_range(self):
        self.assertEqual(set(gait.WEAPON_STARTS), set(gait.WEAPON_TYPES) - {"Custom"})
        rng = gait.ranges(gait.own(T.walk()), 85.0)
        for start in gait.WEAPON_STARTS.values():
            for name, value in start.items():
                self.assertTrue(gait.P[name].sided)
                self.assertTrue(rng[name][0] <= value <= rng[name][1], name)


class NoteTests(unittest.TestCase):

    def test_a_direction_nobody_travels_in_is_said(self):
        note = panel.direction_note("right", {"Walk_F": "fwd"})
        self.assertIn("Right is lit, but Walk_F walks forward", note)
        for mode, travels in (("all", {"Walk_F": "fwd"}), ("fwd", {"Walk_F": "fwd"}), ("right", {}),
                              ("right", {"a": "fwd", "b": "right"}), ("right", {"a": None})):
            self.assertEqual(panel.direction_note(mode, travels), "")


class HandBlockTests(TP.CardTests):
    """The card: Grip, a block a hand, the types."""

    def tearDown(self):
        panel.direction_changed("all")()
        super(HandBlockTests, self).tearDown()

    def menu(self, name, word, side=None):
        self.fake.values[panel._control(name, side)] = word
        panel.param_changed(name, side)()

    def ready(self):
        panel.build_panel()
        self.fake.selection = ["|root"]
        panel.press_apply()

    def test_grip_shows_one_set_or_a_block_a_hand(self):
        self.ready()
        self.assertEqual((self.fake.managed[panel.WEAPON_BOTH], self.fake.managed[panel.WEAPON_HANDS]), (True, False))
        self.menu("weapon_grip", "Separate")
        self.assertEqual((self.fake.managed[panel.WEAPON_BOTH], self.fake.managed[panel.WEAPON_HANDS]), (False, True))
        self.menu("weapon_grip", "Two-handed")
        self.assertEqual((self.fake.managed[panel.WEAPON_BOTH], self.fake.managed[panel.WEAPON_HANDS]), (True, False))
        self.assertChange(self.params()["changes"]["weapon_grip"], "offset", 1.0)

    def test_a_type_sets_its_own_hand_and_a_slider_after_it_too(self):
        self.ready()
        self.menu("weapon_grip", "Separate")
        self.menu("weapon_type", "Shield", "l")
        changes = self.params()["changes"]
        self.assertChange(changes["elbow_steady_l"], "offset", 1.0)
        self.assertChange(changes["weapon_inherit_l"], "offset", -0.3)
        self.assertFalse([k for k in changes if k.endswith("_r")])
        self.assertEqual(self.fake.values[panel._control("weapon_type", "l")], "Shield")
        self.fake.values[panel._control("elbow_steady", "r")] = 0.4
        panel.param_changed("elbow_steady", "r")()
        self.assertChange(self.params()["changes"]["elbow_steady_r"], "offset", 0.4)
        self.assertAlmostEqual(self.fake.values[panel._control("elbow_steady", "l")], 1.0)
        panel.free_param("elbow_steady", "r")
        self.assertNotIn("elbow_steady_r", self.params()["changes"])
        self.assertIn("elbow_steady_l", self.params()["changes"])

    def test_taking_a_walker_puts_the_direction_back_to_all(self):
        self.ready()
        panel.direction_changed("right")()
        panel.take_settings("|root")
        self.assertEqual(panel.direction_mode(), "all")


for _name in dir(TP.CardTests):                    # the harness alone, not its tests a second time
    if _name.startswith("test_"):
        setattr(HandBlockTests, _name, None)

if __name__ == "__main__":
    unittest.main()
