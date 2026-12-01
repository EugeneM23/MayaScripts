"""A Walk Builder preset keeps a rig pose per travel direction (2026-12-01): each working walker's own under the
direction its loop runs in; a loop walker takes its direction's, a whole clip keeps them all and mixes them."""

import unittest
from unittest import mock

import numpy as np

from maya_walk import panel
from maya_walk import scene


def _edits(walk="", posture=False, turn=None):
    e = scene.empty_edits(walk)
    e["posture"] = posture
    if turn is not None:                     # a real cycle entry: the pelvis moved `turn` cm up
        from maya_walk import keyposes as kp
        inc = kp.empty_key()
        inc["pelvis"] = np.array([0.0, float(turn), 0.0])
        e["keys"] = kp.add(kp.empty(), kp.CYCLE, inc)
    return e


class JsonForm(unittest.TestCase):
    def test_directions_survive_a_round_trip(self):
        e = _edits("asd", turn=0.1)
        e["directions"] = {"back": _edits(posture=True), "left": _edits(turn=0.3)}
        out = scene.parse_edits(scene.dump_edits(e), walk="dw")
        self.assertEqual(sorted(out["directions"]), ["back", "left"])
        self.assertTrue(out["directions"]["back"]["posture"])
        self.assertEqual(out["directions"]["left"]["walk"], "dw")
        self.assertNotIn("directions", out["directions"]["left"])

    def test_an_edits_without_directions_has_none(self):
        out = scene.parse_edits(scene.dump_edits(_edits("asd")))
        self.assertEqual(scene.edit_directions(out), {})
        self.assertNotIn("directions", scene.dump_edits(out))

    def test_unknown_directions_are_dropped(self):
        raw = scene.dump_edits(_edits())
        raw["directions"] = {"up": scene.dump_edits(_edits(posture=True))}
        self.assertEqual(scene.edit_directions(scene.parse_edits(raw)), {})

    def test_only_direction_edits_are_not_empty(self):
        e = _edits()
        e["directions"] = {"back": _edits(posture=True)}
        self.assertFalse(scene.edits_empty(e))


class EditsFor(unittest.TestCase):
    def setUp(self):
        self.e = _edits("asd", turn=0.1)
        self.e["directions"] = {"back": _edits(posture=True)}

    def test_a_direction_of_its_own_takes_its_rig_pose(self):
        out = scene.edits_for(self.e, "back")
        self.assertTrue(out["posture"])
        self.assertEqual(out["walk"], "asd")
        self.assertNotIn("directions", out)

    def test_a_direction_without_one_takes_the_base(self):
        out = scene.edits_for(self.e, "left")
        self.assertFalse(out["posture"])
        self.assertNotIn("directions", out)

    def test_none_is_the_base(self):
        self.assertEqual(scene.edits_for(self.e, None)["keys"], self.e["keys"])


class Plan(unittest.TestCase):
    def _w(self, **shares):
        return dict((d, np.array([shares.get(d, 0.0)] * 4)) for d in scene.DIRECTIONS)

    def test_no_override_is_one_base_set(self):
        plan = scene.direction_plan(None, {}, self._w(fwd=1.0))
        self.assertEqual(plan, [(None, False, list(scene.DIRECTIONS))])

    def test_a_travelled_direction_with_its_rig_pose_gets_a_set(self):
        edirs = {"left": _edits(posture=True), "back": _edits(posture=True)}
        plan = scene.direction_plan(None, edirs, self._w(fwd=0.5, left=0.5))
        self.assertEqual(plan[0][2], ["fwd", "back", "right"])      # back never travelled: the base
        self.assertEqual(plan[1], (None, True, ["left"]))

    def test_the_same_rig_pose_is_one_set(self):
        same = _edits(posture=True)
        plan = scene.direction_plan(None, {"left": same, "right": same}, self._w(left=0.5, right=0.5))
        self.assertEqual(len(plan), 2)
        self.assertEqual(plan[1][2], ["left", "right"])

    def test_parameters_and_rig_pose_both_split(self):
        params = {"directions": {"left": {"height": ["offset", 5.0]}}}
        edirs = {"right": _edits(posture=True)}
        plan = scene.direction_plan(params, edirs, self._w(left=0.5, right=0.5))
        self.assertEqual([p[2] for p in plan[1:]], [["left"], ["right"]])
        self.assertEqual([p[1] for p in plan[1:]], [False, True])


class Onto(unittest.TestCase):
    def setUp(self):
        e = _edits(turn=0.1)
        e["directions"] = {"fwd": _edits(turn=0.1), "back": _edits(posture=True)}
        self.dumped = scene.dump_edits(e)

    def test_a_loop_takes_its_own_direction_s_at_the_top(self):
        with mock.patch.object(scene, "walk_travel", return_value=("back", False)):
            out = scene.edits_onto(self.dumped, "own:1")
        self.assertTrue(out["posture"])
        self.assertNotIn("directions", out)
        self.assertEqual(out["walk"], "own:1")

    def test_a_whole_clip_keeps_them_all(self):
        with mock.patch.object(scene, "walk_travel", return_value=("fwd", True)):
            out = scene.edits_onto(self.dumped, "own:1", whole=True)
        self.assertEqual(sorted(out["directions"]), ["back", "fwd"])
        self.assertFalse(out["posture"])

    def test_edits_without_directions_go_on_as_they_are(self):
        with mock.patch.object(scene, "walk_travel") as travel:
            out = scene.edits_onto(scene.dump_edits(_edits(posture=True)), "own:1")
        travel.assert_not_called()
        self.assertTrue(out["posture"])


class Save(unittest.TestCase):
    def test_each_working_walker_under_its_direction_the_forward_one_the_base(self):
        edits = {"|F": _edits(turn=0.1), "|B": _edits(posture=True), "|L": _edits(turn=0.4)}
        dirs = {"wF": "fwd", "wB": "back", "wL": "left"}
        memos = {"|B": {"walk": "wB"}, "|F": {"walk": "wF"}, "|L": {"walk": "wL"}}
        with mock.patch.object(scene, "working", return_value=["|B", "|F", "|L"]), \
                mock.patch.object(scene, "memo_of", side_effect=lambda r: memos[r]), \
                mock.patch.object(scene, "walk_travel", side_effect=lambda w, g=None, whole=False: (dirs[w], False)), \
                mock.patch.object(scene, "edits_of", side_effect=lambda r: edits[r]):
            dumped, root = panel._preset_edits()
        self.assertEqual(root, "|F")
        self.assertEqual(sorted(dumped["directions"]), ["back", "fwd", "left"])
        self.assertTrue(dumped["directions"]["back"]["posture"])
        self.assertFalse(dumped["posture"])

    def test_one_direction_keeps_no_directions(self):
        with mock.patch.object(scene, "working", return_value=["|F", "|G"]), \
                mock.patch.object(scene, "memo_of", return_value={"walk": "w"}), \
                mock.patch.object(scene, "walk_travel", return_value=("fwd", False)), \
                mock.patch.object(scene, "edits_of", return_value=_edits(posture=True)):
            dumped, root = panel._preset_edits()
        self.assertNotIn("directions", dumped)
        self.assertEqual(root, "|F")


if __name__ == "__main__":
    unittest.main()
