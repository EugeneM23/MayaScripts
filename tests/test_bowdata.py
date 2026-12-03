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


class ImportPair(unittest.TestCase):

    def test_a_third_person_clip(self):
        self.assertEqual(bowdata.import_pair("AS_Bow_Draw"), "AS_BowRig_Draw")

    def test_a_first_person_clip_brings_the_bow_too(self):
        self.assertEqual(bowdata.import_pair("AS_Bow_QuickShotHold_1P"), "AS_BowRig_QuickShotHold")

    def test_an_overlay_brings_its_action(self):
        self.assertEqual(bowdata.import_pair("AS_Bow_FullDraw_Overlay"), "AS_BowRig_FullDraw")

    def test_a_montage_in_any_slot_pairs_with_the_bow_montage(self):
        for name in ("AM_Bow_Draw", "AM_Bow_Draw_UpperBody", "AM_Bow_Draw_1P", "AM_Bow_Melee_FullBody",
                     "AM_Bow_Melee_DefaultSlot"):
            want = "AM_BowRig_Melee" if "Melee" in name else "AM_BowRig_Draw"
            self.assertEqual(bowdata.import_pair(name), want, name)

    def test_no_pair(self):
        for name in ("AS_Sword_Idle", "AS_BowRig_Draw", "AM_BowRig_Draw", "AS_Bow_", "AM_Bow_", "walk", ""):
            self.assertEqual(bowdata.import_pair(name), "", name)


class TimingNote(unittest.TestCase):

    def test_the_melee_sequence_is_off_the_game(self):
        self.assertIn("4.8 frames", bowdata.timing_note("AS_Bow_Melee"))
        self.assertIn("AM_Bow_Melee", bowdata.timing_note("AS_Bow_Melee_1P"))

    def test_everything_else_says_nothing(self):
        for name in ("AM_Bow_Melee_UpperBody", "AS_Bow_Draw", "walk"):
            self.assertEqual(bowdata.timing_note(name), "", name)


class StringSolve(unittest.TestCase):

    def test_rest(self):
        draw, rest = bowdata.string_solve((0.0, 0.0, 0.0))
        self.assertEqual(draw, 0.0)
        self.assertEqual(rest, (0.0, 0.0, 0.0))

    def test_the_full_draw_is_draw_one_and_nothing_left(self):
        draw, rest = bowdata.string_solve(bowdata.FULL_DRAW)
        self.assertAlmostEqual(draw, 1.0, places=9)
        for v in rest:
            self.assertAlmostEqual(v, 0.0, places=9)

    def test_half_way_plus_a_sideways_pinch(self):
        side = (1.0, 0.0, 0.0)          # not along the draw: part of it stays on the control
        offset = tuple(0.5 * f + s for f, s in zip(bowdata.FULL_DRAW, side))
        draw, rest = bowdata.string_solve(offset)
        along = sum(s * u for s, u in zip(side, bowdata.DRAW_UNIT)) / bowdata.FULL_TENSION
        self.assertAlmostEqual(draw, 0.5 + along, places=9)
        for got, o, f in zip(rest, offset, bowdata.FULL_DRAW):
            self.assertAlmostEqual(got, o - draw * f, places=9)

    def test_behind_rest_is_draw_zero_and_all_on_the_control(self):
        offset = tuple(-0.1 * f for f in bowdata.FULL_DRAW)
        draw, rest = bowdata.string_solve(offset)
        self.assertEqual(draw, 0.0)
        self.assertEqual(rest, offset)

    def test_past_full_draw_is_draw_one_and_the_rest_on_the_control(self):
        offset = tuple(1.2 * f for f in bowdata.FULL_DRAW)
        draw, rest = bowdata.string_solve(offset)
        self.assertEqual(draw, 1.0)
        for got, f in zip(rest, bowdata.FULL_DRAW):
            self.assertAlmostEqual(got, 0.2 * f, places=9)


class LimbFk(unittest.TestCase):

    def test_an_even_residual_is_three_times_one_bone(self):
        residuals = dict((name, (-1.0, 0.5, 0.0)) for name in bowdata.LIMBS)
        fk, spread = bowdata.limb_fk(residuals)
        self.assertEqual(fk["Top"], (-3.0, 1.5, 0.0))
        self.assertEqual(fk["Bot"], (-3.0, 1.5, 0.0))
        self.assertEqual(spread, 0.0)

    def test_an_uneven_limb_takes_the_mean_and_reports_the_spread(self):
        residuals = dict((name, (0.0, 0.0, 0.0)) for name in bowdata.LIMBS)
        residuals["bow_shaft_top_01"] = (3.0, 0.0, 0.0)
        fk, spread = bowdata.limb_fk(residuals)
        self.assertAlmostEqual(fk["Top"][0], 3.0, places=9)
        self.assertEqual(fk["Bot"], (0.0, 0.0, 0.0))
        self.assertAlmostEqual(spread, 2.0, places=9)


class FletchRoll(unittest.TestCase):

    def test_on_x_is_no_roll(self):
        self.assertAlmostEqual(bowdata.fletch_roll((1.0, 0.0, 0.0)), 0.0, places=9)

    def test_a_quarter_turn(self):
        self.assertAlmostEqual(bowdata.fletch_roll((0.0, 1.0, 0.0)), 90.0, places=9)
        self.assertAlmostEqual(bowdata.fletch_roll((0.0, -2.0, 0.3)), -90.0, places=9)


class ImportLine(unittest.TestCase):

    def test_the_line(self):
        worst = {"limbs": 0.031, "string": 0.0004, "ends": 1.4, "arrow": 1.2}
        self.assertEqual(
            bowdata.import_line("AS_BowRig_Draw", "Sparrow_Bow:Bow_CTRL", 0.0, 75.0, worst),
            "bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within 0.03 deg, "
            "string 0.00 cm, string ends 1.40 deg, arrow tip 1.20 cm off the game")


class Purity(unittest.TestCase):

    def test_imports_without_maya(self):
        code = "import sys; from maya_scenesetup import bowdata; sys.exit('maya' in sys.modules)"
        done = subprocess.run([sys.executable, "-c", code], cwd=PLUGIN)
        self.assertEqual(done.returncode, 0)


if __name__ == "__main__":
    unittest.main()
