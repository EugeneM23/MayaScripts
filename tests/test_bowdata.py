"""bowdata: the bow's measured numbers and the maths on them, no Maya."""
import subprocess
import sys
import unittest

from maya_scenesetup import bowdata

from tests import _PLUGIN as PLUGIN


class Tension(unittest.TestCase):

    def test_rest_pulls_nothing(self):
        self.assertEqual(bowdata.tension((0.0, 0.0, 0.0)), 0.0)

    def test_a_sideways_pinch_pulls_nothing(self):
        # AS_BowRig_Draw's first frame: the string 4 cm aside and pushed in, limbs straight.
        self.assertEqual(bowdata.tension((-3.9985, -3.4701, -0.195)), 0.0)

    def test_the_full_draw_is_the_full_tension(self):
        self.assertAlmostEqual(bowdata.tension(bowdata.FULL_DRAW), bowdata.FULL_TENSION, places=6)
        self.assertAlmostEqual(bowdata.FULL_TENSION, 59.786, places=2)


class Bend(unittest.TestCase):

    def test_no_pull_no_bend(self):
        self.assertEqual(bowdata.bend(0.0), [0.0] * 18)

    def test_a_knot_is_itself(self):
        pull, values = bowdata.KNOTS[6]
        for got, want in zip(bowdata.bend(pull), values):
            self.assertAlmostEqual(got, want, places=9)

    def test_between_two_knots_is_their_mean(self):
        (t0, v0), (t1, v1) = bowdata.KNOTS[7], bowdata.KNOTS[8]
        for got, a, b in zip(bowdata.bend((t0 + t1) / 2.0), v0, v1):
            self.assertAlmostEqual(got, (a + b) / 2.0, places=9)

    def test_past_the_last_knot_it_holds(self):
        self.assertEqual(bowdata.bend(2 * bowdata.MAX_TENSION), list(bowdata.KNOTS[-1][1]))

    def test_full_draw_is_the_game_full_draw(self):
        # AS_BowRig_Draw's last frame, measured: top 01 X -11.931, bottom 02 X -14.320.
        got = bowdata.bend(bowdata.FULL_TENSION)
        self.assertAlmostEqual(got[bowdata.channel("bow_shaft_top_01", "X")], -11.931, delta=0.05)
        self.assertAlmostEqual(got[bowdata.channel("bow_shaft_bott_02", "X")], -14.320, delta=0.05)

    def test_every_row_has_every_channel(self):
        for _pull, values in bowdata.KNOTS:
            self.assertEqual(len(values), len(bowdata.LIMBS) * 3)

    def test_extreme_keeps_the_sign(self):
        self.assertAlmostEqual(bowdata.extreme(bowdata.channel("bow_shaft_bott_02", "X")), -14.367)
        self.assertAlmostEqual(bowdata.extreme(bowdata.channel("bow_shaft_bott_02", "Z")), 0.481)
        self.assertEqual(bowdata.extreme(bowdata.channel("bow_shaft_top_01", "Y")), 0.0)


class Pair(unittest.TestCase):

    def test_a_bow_clip_pairs(self):
        self.assertEqual(bowdata.pair_name("AS_Bow_Draw"), "AS_BowRig_Draw")
        self.assertEqual(bowdata.pair_name("AS_Bow_QuickShotHold"), "AS_BowRig_QuickShotHold")

    def test_an_overlay_pairs_with_its_action(self):
        self.assertEqual(bowdata.pair_name("AS_Bow_Ready_Overlay"), "AS_BowRig_Ready")

    def test_a_first_person_clip_does_not(self):
        self.assertEqual(bowdata.pair_name("AS_Bow_Draw_1P"), "")
        self.assertEqual(bowdata.pair_refusal("AS_Bow_Draw_1P"), "a 1P clip shares its 3P clip's bow")

    def test_other_clips_do_not(self):
        for clip in ("AS_Sword_Idle", "AS_BowRig_Draw", "AS_Bow_", "Draw"):
            self.assertEqual(bowdata.pair_name(clip), "", clip)
        self.assertEqual(bowdata.pair_refusal("AS_Sword_Idle"), "the clip is not AS_Bow_<Action>")

    def test_the_package_is_in_the_bow_folder(self):
        self.assertEqual(bowdata.pair_package("AS_Bow_Draw"),
                         "/Game/Prototype/Weapons/Bow/Animation/Bow/AS_BowRig_Draw")
        self.assertEqual(bowdata.pair_package("AS_Sword_Idle"), "")


class Purity(unittest.TestCase):

    def test_imports_without_maya(self):
        code = "import sys; from maya_scenesetup import bowdata; sys.exit('maya' in sys.modules)"
        done = subprocess.run([sys.executable, "-c", code], cwd=PLUGIN)
        self.assertEqual(done.returncode, 0)


if __name__ == "__main__":
    unittest.main()
