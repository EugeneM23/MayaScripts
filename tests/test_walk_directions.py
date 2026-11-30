"""Walk Builder's per-direction settings (2026-11-20): a preset's base set plus the parameters each travel direction
sets for itself; a whole clip mixes the sets by its travel against the body. The synthetic walker of
test_walkmodel. Runs under mayapy."""
import json
import os
import shutil
import tempfile
import unittest

import numpy as np

from maya_startstop import model as ss
from maya_walk import wholeclip as wcl
from maya_walk import scene, presets, panel
from tests.test_walkmodel import rot_y
from tests.test_walk_wholeclip import tiled, loop_clip, turned, local_rot

gait = scene.gait


def angle_between(a, b):
    return float(np.degrees(np.arccos(np.clip((np.trace(a @ b.T) - 1) / 2, -1, 1))))


def body_turned(clip, deg):
    """The clip with its body turned `deg` about up through its root on every frame, the root's path kept: the
    body faces away from where it travels."""
    w = clip.worlds.copy()
    top = clip.parents.index(-1)
    turn = np.eye(4)
    turn[:3, :3] = rot_y(deg)
    for f in range(clip.F):
        at = np.eye(4)
        at[3, :3] = clip.worlds[top, f, 3, :3]
        back = np.eye(4)
        back[3, :3] = -clip.worlds[top, f, 3, :3]
        w[:, f] = clip.worlds[:, f] @ back @ turn @ at
    return ss.Clip(clip.names, clip.parents, w, clip.fps, clip.name)


def leftward():
    """A turn that takes the body's left (+X) onto the travel (+Z)."""
    for deg in (90.0, -90.0):
        if np.allclose(np.array([1.0, 0.0, 0.0]) @ rot_y(deg), [0.0, 0.0, 1.0], atol=1e-9):
            return deg
    raise AssertionError("no quarter turn takes +X onto +Z")


class Params(unittest.TestCase):
    def test_an_older_params_carries_no_direction(self):
        p = scene.normal_params({"changes": {"width": ["ratio", 1.2]}})
        self.assertEqual(p["directions"], {})
        self.assertFalse(scene.has_directions(p))

    def test_unknown_directions_and_keys_are_dropped(self):
        p = scene.normal_params({"directions": {"left": {"width": ["ratio", 0.6], "nope": ["ratio", 2]},
                                                "up": {"width": ["ratio", 0.5]}, "back": {}}})
        self.assertEqual(p["directions"], {"left": {"width": ("ratio", 0.6)}})

    def test_plain_params_round_trip_through_json(self):
        p = scene.normal_params({"changes": {"width": ("ratio", 1.2)},
                                 "directions": {"right": {"step": ("offset", -4.0)}}})
        back = scene.normal_params(json.loads(json.dumps(scene.plain_params(p))))
        self.assertEqual(back["directions"], p["directions"])
        self.assertEqual(back["changes"], p["changes"])

    def test_a_direction_reads_the_base_with_its_own_on_top(self):
        p = scene.normal_params({"changes": {"width": ("ratio", 1.2), "bounce": ("ratio", 1.5)}, "pins": ["bounce"],
                                 "directions": {"left": {"width": ("ratio", 0.6)}}})
        left = scene.direction_params(p, "left")
        self.assertEqual(left["changes"]["width"], ("ratio", 0.6))
        self.assertEqual(left["changes"]["bounce"], ("ratio", 1.5))
        self.assertIn("width", left["pins"])
        self.assertEqual(left["directions"], {})
        fwd = scene.direction_params(p, "fwd")
        self.assertEqual(fwd["changes"], p["changes"])
        self.assertEqual(scene.direction_params(p, "all")["changes"], p["changes"])

    def test_a_two_sided_parameter_set_whole_for_a_direction_drops_the_bases_sides(self):
        sided = [q.name for q in gait.PARAMS if q.sided][0]
        p = scene.normal_params({"changes": {sided + "_l": ("offset", 1.0), sided + "_r": ("offset", 2.0)},
                                 "directions": {"back": {sided: ("offset", 5.0)}}})
        back = scene.direction_params(p, "back")["changes"]
        self.assertEqual(back.get(sided), ("offset", 5.0))
        self.assertNotIn(sided + "_l", back)
        self.assertNotIn(sided + "_r", back)


class Weights(unittest.TestCase):
    def test_an_angle_is_shared_by_its_two_neighbours(self):
        self.assertAlmostEqual(wcl.angle_weights(0.0)["fwd"], 1.0)
        self.assertAlmostEqual(wcl.angle_weights(90.0)["left"], 1.0)
        self.assertAlmostEqual(wcl.angle_weights(-90.0)["right"], 1.0)
        self.assertAlmostEqual(wcl.angle_weights(180.0)["back"], 1.0)
        self.assertAlmostEqual(wcl.angle_weights(-180.0)["back"], 1.0)
        diag = wcl.angle_weights(45.0)
        self.assertAlmostEqual(diag["fwd"], 0.5)
        self.assertAlmostEqual(diag["left"], 0.5)
        back_right = wcl.angle_weights(-135.0)
        self.assertAlmostEqual(back_right["back"], 0.5)
        self.assertAlmostEqual(back_right["right"], 0.5)
        for a in np.linspace(-200, 200, 41):
            self.assertAlmostEqual(sum(wcl.angle_weights(a).values()), 1.0)

    def test_a_forward_walk_is_forward(self):
        w = wcl.direction_weights(tiled())
        moving = slice(14, -2)
        self.assertGreater(float(np.min(w["fwd"][moving])), 0.9)
        self.assertEqual(wcl.dominant(w), "fwd")

    def test_a_body_travelling_toward_its_left_is_left(self):
        clip = body_turned(tiled(), leftward())
        angles, moving = wcl.travel_angles(clip)
        self.assertTrue(np.all(np.abs(angles[moving] - 90.0) < 15.0), angles[moving])
        w = wcl.direction_weights(clip)
        self.assertEqual(wcl.dominant(w), "left")

    def test_the_weights_sum_to_one_and_change_smoothly(self):
        a, b = tiled(), body_turned(tiled(), leftward())
        cut = a.F // 2
        clip = ss.Clip(a.names, a.parents, np.concatenate([a.worlds[:, :cut], b.worlds[:, cut:]], axis=1), 30.0, "x")
        w = wcl.direction_weights(clip)
        total = sum(w.values())
        np.testing.assert_allclose(total, 1.0, atol=1e-9)
        self.assertLess(float(np.max(np.abs(np.diff(w["left"])))), 0.35)

    def test_a_still_clip_is_forward(self):
        a = tiled()
        still = ss.Clip(a.names, a.parents, np.repeat(a.worlds[:, :1], 20, axis=1), 30.0, "still")
        w = wcl.direction_weights(still)
        np.testing.assert_allclose(w["fwd"], 1.0)


class Mixing(unittest.TestCase):
    def test_one_set_whole_is_that_set_exactly(self):
        loop = loop_clip()
        changed = turned(loop, "upperarm_l", 20.0)
        mix = wcl.Mixture(loop, [ss.Cycle(loop), ss.Cycle(changed)], np.array([[0.0, 1.0], [1.0, 0.0]]))
        np.testing.assert_array_equal(mix.at(0, 3.5), ss.Cycle(changed).sample(3.5))
        np.testing.assert_array_equal(mix.at(1, 3.5), ss.Cycle(loop).sample(3.5))

    def test_half_and_half_is_half_way(self):
        loop = loop_clip()
        changed = turned(loop, "upperarm_l", 20.0)
        mix = wcl.Mixture(loop, [ss.Cycle(loop), ss.Cycle(changed)], np.array([[0.5], [0.5]]))
        got = mix.at(0, 5.0)
        base = ss.Cycle(loop).sample(5.0)
        turn = angle_between(local_rot(got[:, None], loop, "upperarm_l", 0),
                             local_rot(base[:, None], loop, "upperarm_l", 0))
        self.assertAlmostEqual(turn, 10.0, places=4)

    def test_no_sets_is_the_build_as_before(self):
        raw, loop = tiled(), loop_clip()
        result = turned(loop, "upperarm_l", 20.0)
        before, _ = wcl.build(raw, loop, result)
        same, _ = wcl.build(raw, loop, result, sets=[])
        unused, _ = wcl.build(raw, loop, result, sets=[(turned(loop, "upperarm_r", 30.0), np.zeros(raw.F))])
        np.testing.assert_array_equal(same, before)
        np.testing.assert_array_equal(unused, before)

    def test_a_set_holding_every_frame_is_that_result(self):
        raw, loop = tiled(), loop_clip()
        other = turned(loop, "upperarm_l", 20.0)
        alone, _ = wcl.build(raw, loop, other)
        mixed, info = wcl.build(raw, loop, loop, sets=[(other, np.ones(raw.F))])
        np.testing.assert_allclose(mixed, alone, atol=1e-9)
        self.assertAlmostEqual(info["set_shares"][1], 1.0)

    def test_a_set_reaches_only_its_frames(self):
        raw, loop = tiled(), loop_clip()
        other = turned(loop, "upperarm_l", 20.0)
        weight = np.zeros(raw.F)
        weight[raw.F // 2:] = 1.0
        mixed, info = wcl.build(raw, loop, loop, sets=[(other, weight)])
        plain, _ = wcl.build(raw, loop, loop)
        for t0, t1 in info["walking"]:
            for f in range(t0, t1):
                turn = angle_between(local_rot(mixed, raw, "upperarm_l", f), local_rot(plain, raw, "upperarm_l", f))
                self.assertAlmostEqual(turn, 0.0 if f < raw.F // 2 else 20.0, places=4)


class Groups(unittest.TestCase):
    def test_the_base_serves_every_direction_with_no_set_or_no_travel(self):
        F = 10
        weights = {"fwd": np.ones(F), "back": np.zeros(F), "left": np.zeros(F), "right": np.zeros(F)}
        p = {"directions": {"back": {"width": ("ratio", 0.5)}}}
        groups = scene.direction_groups(p, weights)
        self.assertEqual(len(groups), 1)
        self.assertEqual(sorted(groups[0][1]), sorted(scene.DIRECTIONS))

    def test_directions_with_the_same_set_share_one_evaluation(self):
        F = 10
        weights = {"fwd": np.full(F, 0.5), "back": np.zeros(F), "left": np.full(F, 0.25), "right": np.full(F, 0.25)}
        p = {"directions": {"left": {"width": ("ratio", 0.6)}, "right": {"width": ("ratio", 0.6)}}}
        groups = scene.direction_groups(p, weights)
        self.assertEqual(len(groups), 2)
        self.assertEqual(sorted(groups[1][1]), ["left", "right"])
        self.assertEqual(groups[1][0]["changes"]["width"], ("ratio", 0.6))
        self.assertIn("left", scene.direction_line(weights, groups))


class Card(unittest.TestCase):
    def test_a_value_set_for_a_direction_is_kept_and_its_base_value_drops_it(self):
        out = panel.set_override({}, "left", "width", ("ratio", 0.6), 20.0, 12.0)
        self.assertEqual(out, {"left": {"width": ("ratio", 0.6)}})
        back = panel.set_override(out, "left", "width", ("ratio", 1.0), 20.0, 20.0)
        self.assertEqual(back, {})

    def test_a_two_sided_value_set_whole_drops_the_directions_sides(self):
        sided = [q.name for q in gait.PARAMS if q.sided][0]
        start = {"back": {sided + "_l": ("offset", 1.0), sided + "_r": ("offset", 2.0)}}
        out = panel.set_override(start, "back", sided, ("offset", 3.0), 0.0, 3.0)
        self.assertEqual(out, {"back": {sided: ("offset", 3.0)}})

    def test_the_mark_shows_a_parameter_some_direction_sets(self):
        directions = {"left": {"width": ("ratio", 0.6)}, "back": {"bob": ("ratio", 2.0)}}
        self.assertEqual(panel.overridden_keys(directions, "all"), {"width", "bob"})
        self.assertEqual(panel.overridden_keys(directions, "left"), {"width"})
        self.assertEqual(panel.overridden_keys(directions, "right"), set())
        label = panel._label(gait.P["width"], "both", set(), set(), {"width"})
        self.assertIn(panel.DIR_MARK, label)
        self.assertNotIn(panel.DIR_MARK, panel._label(gait.P["width"], "both", set(), set(), set()))


class Presets(unittest.TestCase):
    def setUp(self):
        self.folder = tempfile.mkdtemp(prefix="skeldar_dir_presets_")

    def tearDown(self):
        shutil.rmtree(self.folder, ignore_errors=True)

    def test_a_preset_keeps_its_directions(self):
        params = scene.plain_params({"changes": {"width": ("ratio", 1.2)},
                                     "directions": {"left": {"width": ("ratio", 0.6)}}})
        presets.save(self.folder, "Box", params)
        stored, _parts, _card = presets.fields(presets.get(self.folder, "Box"))
        self.assertEqual(scene.normal_params(stored)["directions"], {"left": {"width": ("ratio", 0.6)}})

    def test_an_older_preset_reads_as_the_base_alone(self):
        with open(os.path.join(self.folder, presets.FILE), "w") as handle:
            json.dump({"version": 1, "presets": {"Old": {"params": {"changes": {"width": ["ratio", 1.2]}},
                                                         "parts": [], "pose_card": ""}}}, handle)
        stored, _parts, _card = presets.fields(presets.get(self.folder, "Old"))
        params = scene.normal_params(stored)
        self.assertEqual(params["directions"], {})
        self.assertEqual(scene.direction_params(params, "left")["changes"], params["changes"])


if __name__ == "__main__":
    unittest.main()
