"""Connections: pick, then press (2026-10-29).

The animator: «нужно сделать консистентно что бы перепекание происходило по
нажатию кнопки а не по разному в каждом разделе». A press of a segment, a chip
or a parent menu records a pick and bakes NOTHING; the row's check, or the
tab's Apply all, is what bakes.

Spec: docs/superpowers/specs/2026-10-29-connections-pick-then-apply-design.md
"""

import unittest

from maya_scenesetup import connections as cx
from maya_scenesetup import pending

from tests.test_scenesetup_connections import FakeMenuCmds


class Rig(object):
    namespace = "Manny_Rig"


class LimbPicks(unittest.TestCase):
    """The Body tab: a press records, the row's check bakes."""

    def setUp(self):
        pending.clear()
        self.addCleanup(pending.clear)
        self.baked = []
        self.real = (cx.cmds, cx.refresh, cx.maya_rigs.current_rig,
                     cx.read_scheme, cx.switch_limb, cx.toggle_world,
                     cx._limb_modes)
        self.fake = FakeMenuCmds()
        cx.cmds = self.fake
        cx.refresh = lambda *a: ""
        cx.maya_rigs.current_rig = lambda: (Rig(), "")
        cx.read_scheme = lambda *a, **k: {"L": None, "R": None}
        #  the scene a press CHANGES: both arms and legs IK, none in world.
        #  A press that is refused leaves it as it was, so the settle rule (a
        #  pick that came true drops, a refused one stays) is testable.
        self.modes = {cx.fkik.ARM: {"R": "IK", "L": "IK"},
                      cx.fkik.LEG: {"R": "IK", "L": "IK"}}
        self.worlds = {cx.fkik.ARM: [], cx.fkik.LEG: []}
        self.refuse = set()

        def limb_modes(rig, kind, worlds=None):
            if worlds is not None:
                worlds.extend(self.worlds[kind])
            return dict(self.modes[kind])

        def switch(side, mode, rig=None, highlight=None, kind=cx.fkik.ARM,
                   world=False):
            self.baked.append(("switch", kind, side, mode, world))
            if (kind, side) in self.refuse:
                return "%s is retargeting" % cx.fkik.LABEL[kind].format(side)
            self.modes[kind][side] = mode
            if world and side not in self.worlds[kind]:
                self.worlds[kind].append(side)
            return "baked"

        def world_toggle(side, rig=None, highlight=None, kind=cx.fkik.ARM):
            self.baked.append(("world", kind, side))
            if side in self.worlds[kind]:
                self.worlds[kind].remove(side)
            else:
                self.worlds[kind].append(side)
                self.modes[kind][side] = cx.fkik.IK
            return "baked"

        cx._limb_modes = limb_modes
        cx.switch_limb = switch
        cx.toggle_world = world_toggle
        cx.hubstyle.take_marks()
        cx.build_panel()
        self.marks = dict((m.name, m) for m in cx.hubstyle.take_marks())

    def tearDown(self):
        (cx.cmds, cx.refresh, cx.maya_rigs.current_rig, cx.read_scheme,
         cx.switch_limb, cx.toggle_world, cx._limb_modes) = self.real

    def test_a_press_of_fk_bakes_nothing_and_records_the_pick(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.assertEqual(self.baked, [])
        self.assertEqual(cx.picks(Rig()),
                         {pending.limb_key(cx.fkik.ARM, "R"): "FK"})

    def test_a_press_of_the_mode_it_already_is_records_nothing(self):
        self.fake.press_box(cx.fkik_box("R", "IK"))
        self.assertEqual(self.baked, [])
        self.assertEqual(cx.picks(Rig()), {})

    def test_the_row_s_check_bakes_that_limb_only(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.fake.press_button(cx.LIMB_APPLY.format(cx.fkik.ARM, "R"))
        self.assertEqual(self.baked, [("switch", cx.fkik.ARM, "R", "FK", False)])
        self.assertEqual(cx.picks(Rig()), {})

    def test_the_w_chip_records_and_asks_for_ik(self):
        self.fake.press_check(cx.W_BOX.format(cx.fkik.ARM, "L"), True)
        self.assertEqual(self.baked, [])
        #  the arm IS IK, so only the world pick is a change
        self.assertEqual(cx.picks(Rig()),
                         {pending.world_key(cx.fkik.ARM, "L"): True})

    def test_the_check_of_a_limb_asked_into_world_toggles_it(self):
        self.fake.press_check(cx.W_BOX.format(cx.fkik.ARM, "L"), True)
        self.fake.press_button(cx.LIMB_APPLY.format(cx.fkik.ARM, "L"))
        self.assertEqual(self.baked, [("world", cx.fkik.ARM, "L")])
        self.assertEqual(cx.picks(Rig()), {})

    def test_world_already_reached_before_apply_is_not_toggled_back(self):
        kind = cx.fkik.ARM
        self.fake.press_check(cx.W_BOX.format(kind, "L"), True)
        self.worlds[kind].append("L")
        self.fake.press_button(cx.LIMB_APPLY.format(kind, "L"))
        self.assertEqual(self.baked, [])
        self.assertEqual(cx.picks(Rig()), {})
        self.fake.press_check(cx.W_BOX.format(kind, "L"), False)
        self.worlds[kind].clear()
        self.fake.press_button(cx.APPLY_ALL["body"])
        self.assertEqual(self.baked, [])
        self.assertEqual(cx.picks(Rig()), {})

    def test_a_stale_mode_pick_does_not_rebake_or_hide_an_outstanding_world_pick(self):
        kind = cx.fkik.ARM
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.modes[kind]["R"] = "FK"
        self.fake.press_button(cx.LIMB_APPLY.format(kind, "R"))
        self.assertEqual(self.baked, [])
        self.assertFalse(cx.picks(Rig()))
        self.fake.press_check(cx.W_BOX.format(kind, "R"), True)
        self.modes[kind]["R"] = "IK"
        self.fake.press_button(cx.APPLY_ALL["body"])
        self.assertEqual(self.baked, [("world", kind, "R")])
        self.assertFalse(cx.picks(Rig()))

    def test_a_replaced_rig_with_the_same_namespace_does_not_inherit_picks(self):
        rig = Rig()
        rig.main = "|Manny_Rig:Main"
        self.fake.ls = lambda node, uuid: ["first"]
        cx.remember(rig, {pending.limb_key(cx.fkik.ARM, "R"): "FK"})
        self.assertTrue(cx.picks(rig))
        self.fake.ls = lambda node, uuid: ["replacement"]
        self.assertEqual(cx.picks(rig), {})

    def test_a_limb_asked_to_ik_and_into_world_is_one_switch(self):
        self.modes[cx.fkik.ARM]["R"] = "FK"
        self.fake.press_check(cx.W_BOX.format(cx.fkik.ARM, "R"), True)
        self.assertEqual(cx.picks(Rig()),
                         {pending.world_key(cx.fkik.ARM, "R"): True,
                          pending.limb_key(cx.fkik.ARM, "R"): "IK"})
        self.fake.press_button(cx.LIMB_APPLY.format(cx.fkik.ARM, "R"))
        self.assertEqual(self.baked, [("switch", cx.fkik.ARM, "R", "IK", True)])
        self.assertEqual(cx.picks(Rig()), {})

    def test_picking_fk_drops_a_pending_w(self):
        self.fake.press_check(cx.W_BOX.format(cx.fkik.ARM, "R"), True)
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.assertEqual(cx.picks(Rig()),
                         {pending.limb_key(cx.fkik.ARM, "R"): "FK"})

    def test_the_legs_have_their_own_rows(self):
        self.fake.press_box(cx.fkik_box("L", "FK", cx.fkik.LEG))
        self.assertEqual(cx.picks(Rig()),
                         {pending.limb_key(cx.fkik.LEG, "L"): "FK"})
        self.fake.press_button(cx.LIMB_APPLY.format(cx.fkik.LEG, "L"))
        self.assertEqual(self.baked, [("switch", cx.fkik.LEG, "L", "FK", False)])

    def test_the_rows_are_one_limb_each_with_a_chip_and_a_check(self):
        self.assertEqual(self.marks[cx.W_BOX.format(cx.fkik.ARM, "R")].role,
                         "chip")
        self.assertEqual(self.marks[cx.LIMB_APPLY.format(cx.fkik.ARM, "R")].role,
                         "tool")
        boxes = [c[1][0] for c in self.fake.calls
                 if c[0] == "iconTextCheckBox" and not c[2].get("edit")]
        self.assertEqual(boxes[:4],
                         [cx.fkik_box("R", "FK"), cx.fkik_box("R", "IK"),
                          cx.fkik_box("L", "FK"), cx.fkik_box("L", "IK")])

    def test_no_w_among_the_segments(self):
        self.assertNotIn(cx.fkik_box("R", "W"), self.fake.boxes)

    def test_another_rig_s_picks_are_dropped(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        other = Rig()
        other.namespace = "Creep_Rig"
        cx.maya_rigs.current_rig = lambda: (other, "")
        self.assertEqual(cx.picks(other), {})
        self.assertEqual(pending.for_rig("Manny_Rig"), {})

    def test_a_refused_press_keeps_its_pick(self):
        self.refuse.add((cx.fkik.ARM, "R"))
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.fake.press_button(cx.LIMB_APPLY.format(cx.fkik.ARM, "R"))
        self.assertEqual(self.baked, [("switch", cx.fkik.ARM, "R", "FK", False)])
        self.assertEqual(cx.picks(Rig()),
                         {pending.limb_key(cx.fkik.ARM, "R"): "FK"})

    def test_a_check_with_nothing_picked_bakes_nothing(self):
        self.fake.press_button(cx.LIMB_APPLY.format(cx.fkik.ARM, "R"))
        self.assertEqual(self.baked, [])


class SpineAndBody(LimbPicks):
    """The spine's own check, and the tab's Apply all - one undo chunk."""

    def setUp(self):
        LimbPicks.setUp(self)
        self.spine = "FK"
        saved = (cx.switch_spine, cx._spine_state)
        self.addCleanup(setattr, cx, "switch_spine", saved[0])
        self.addCleanup(setattr, cx, "_spine_state", saved[1])
        cx._spine_state = lambda rig: (self.spine, False)

        def switch_spine(mode, rig=None, highlight=None):
            self.baked.append(("spine", mode))
            self.spine = mode
            return "baked"

        cx.switch_spine = switch_spine

    def test_a_press_of_the_spine_records_only(self):
        self.fake.press_box(cx.FKIK_BOX_SPINE.format("IK"))
        self.assertEqual(self.baked, [])
        self.assertEqual(cx.picks(Rig()), {pending.SPINE: "IK"})

    def test_the_spine_s_check_bakes_it(self):
        self.fake.press_box(cx.FKIK_BOX_SPINE.format("IK"))
        self.fake.press_button(cx.SPINE_APPLY)
        self.assertEqual(self.baked, [("spine", "IK")])
        self.assertEqual(cx.picks(Rig()), {})

    def test_apply_all_takes_the_limbs_and_the_spine_in_one_chunk(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.fake.press_box(cx.FKIK_BOX_SPINE.format("IK"))
        self.fake.press_button(cx.APPLY_ALL["body"])
        self.assertEqual(self.baked,
                         [("switch", cx.fkik.ARM, "R", "FK", False),
                          ("spine", "IK")])
        self.assertEqual(cx.picks(Rig()), {})
        chunks = [c[2].get("chunkName") for c in self.fake.calls
                  if c[0] == "undoInfo" and c[2].get("openChunk")]
        self.assertEqual(chunks.count("Connections: Apply all"), 1)

    def test_the_count_is_on_the_button(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.fake.press_box(cx.FKIK_BOX_SPINE.format("IK"))
        self.assertEqual(self.fake.label_of(cx.APPLY_ALL["body"]),
                         "Apply all · 2")

    def test_with_nothing_picked_the_button_reads_plain_and_bakes_nothing(self):
        self.assertEqual(self.fake.label_of(cx.APPLY_ALL["body"]), "Apply all")
        self.fake.press_button(cx.APPLY_ALL["body"])
        self.assertEqual(self.baked, [])

    def test_a_limb_s_w_counts_with_its_mode(self):
        self.modes[cx.fkik.ARM]["R"] = "FK"
        self.fake.press_check(cx.W_BOX.format(cx.fkik.ARM, "R"), True)
        self.assertEqual(self.fake.label_of(cx.APPLY_ALL["body"]),
                         "Apply all · 1")


class WeaponPicks(unittest.TestCase):
    """The parents and the aim: a pick leaves the scene's state lit."""

    def setUp(self):
        pending.clear()
        self.addCleanup(pending.clear)
        self.done = []
        self.real = (cx.cmds, cx.refresh, cx.maya_rigs.current_rig,
                     cx.read_scheme, cx.apply, cx.aim_mode, cx._limb_modes,
                     cx.weapon_of, cx.weaponaim.is_aimed)
        self.fake = FakeMenuCmds()
        cx.cmds = self.fake
        cx.refresh = lambda *a: ""
        cx.maya_rigs.current_rig = lambda selection=None: (Rig(), "")
        cx._limb_modes = lambda rig, kind, worlds=None: {}
        #  the scene: the weapon in the right hand, the left hand free, no aim
        self.scheme = {"L": None, "R": cx.HOLDS}
        self.aimed = False
        cx.read_scheme = lambda *a, **k: dict(self.scheme)
        cx.weapon_of = lambda *a, **k: "LongSwordMesh"
        cx.weaponaim.is_aimed = lambda weapon: self.aimed

        def apply_scheme(wanted, rig=None, weapon=None):
            self.done.append(("apply", wanted))
            self.scheme = dict(wanted)
            return "applied"

        def aim(rig=None, weapon=None, on=True):
            self.done.append(("aim", on))
            self.aimed = on
            return "aimed"

        cx.apply = apply_scheme
        cx.aim_mode = aim
        cx.hubstyle.take_marks()
        cx.build_panel()
        self.marks = dict((m.name, m) for m in cx.hubstyle.take_marks())

    def tearDown(self):
        (cx.cmds, cx.refresh, cx.maya_rigs.current_rig, cx.read_scheme,
         cx.apply, cx.aim_mode, cx._limb_modes, cx.weapon_of,
         cx.weaponaim.is_aimed) = self.real

    def test_a_parent_pick_bakes_nothing_and_leaves_the_state_lit(self):
        self.fake.pick("L", cx.WEAPON)
        self.assertEqual(self.done, [])
        self.assertEqual(cx.picks(Rig()), {pending.parent_key("L"): "Weapon"})
        #  the collection still shows the scene: the left hand is Free
        self.assertEqual(cx.menus()["L"], "Free")
        self.assertEqual(cx.wanted_menus(Rig())["L"], "Weapon")

    def test_the_row_s_apply_bakes_that_row_only(self):
        self.fake.pick("L", cx.WEAPON)
        self.fake.press_button(cx.ROW_APPLY.format("L"))
        self.assertEqual(self.done, [("apply", {"L": cx.FOLLOWS, "R": cx.HOLDS})])
        self.assertEqual(cx.picks(Rig()), {})

    def test_the_aim_is_a_row_and_a_pick(self):
        self.fake.pick_aim(cx.AIM_ON)
        self.assertEqual(self.done, [])
        self.assertEqual(cx.picks(Rig()), {pending.AIM: True})
        self.fake.press_button(cx.AIM_APPLY)
        self.assertEqual(self.done, [("aim", True)])
        self.assertEqual(cx.picks(Rig()), {})

    def test_the_aim_it_already_is_records_nothing(self):
        self.aimed = True
        self.fake.pick_aim(cx.AIM_ON)
        self.assertEqual(cx.picks(Rig()), {})

    def test_apply_all_takes_the_parents_then_the_aim_in_one_chunk(self):
        self.fake.pick("L", cx.WEAPON)
        self.fake.pick_aim(cx.AIM_ON)
        self.assertEqual(self.fake.label_of(cx.APPLY_ALL["weapon"]),
                         "Apply all · 2")
        self.fake.press_button(cx.APPLY_ALL["weapon"])
        self.assertEqual([d[0] for d in self.done], ["apply", "aim"])
        self.assertEqual(cx.picks(Rig()), {})
        chunks = [c[2].get("chunkName") for c in self.fake.calls
                  if c[0] == "undoInfo" and c[2].get("openChunk")]
        self.assertEqual(chunks.count("Connections: Apply all"), 1)

    def test_apply_all_with_nothing_picked_bakes_nothing(self):
        self.fake.press_button(cx.APPLY_ALL["weapon"])
        self.assertEqual(self.done, [])

    def test_the_aim_is_segments_and_a_check_not_two_buttons(self):
        self.assertFalse(hasattr(cx, "AIM_BUTTON"))
        self.assertFalse(hasattr(cx, "DEFAULT_BUTTON"))
        self.assertEqual([label for _n, label in self.fake.segments[cx.AIM_MENU]],
                         ["Default", "Aim Mode"])
        self.assertEqual(self.marks[cx.AIM_SEGMENT.format(cx.AIM_ON)].role,
                         "segment")
        self.assertEqual(self.marks[cx.AIM_APPLY].role, "tool")

    def test_the_hotkey_rows_still_act_at_once(self):
        cx._press_aim_mode()
        cx._press_aim_default()
        self.assertEqual(self.done, [("aim", True), ("aim", False)])


class CameraPicks(unittest.TestCase):
    """The camera's parent, its Position only and its aim: picks too."""

    def setUp(self):
        pending.clear()
        self.addCleanup(pending.clear)
        self.done = []
        self.real = (cx.cmds, cx.refresh, cx.maya_rigs.current_rig,
                     cx.read_scheme, cx.camera_parent, cx.camera_aim,
                     cx._camera_state, cx._limb_modes)
        self.fake = FakeMenuCmds()
        cx.cmds = self.fake
        cx.refresh = lambda *a: ""
        cx.maya_rigs.current_rig = lambda selection=None: (Rig(), "")
        cx._limb_modes = lambda rig, kind, worlds=None: {}
        cx.read_scheme = lambda *a, **k: {"L": None, "R": None}
        #  the scene: the camera under Main, whole, not aimed
        self.state = ["Main", False, False]
        cx._camera_state = lambda: tuple(self.state)

        def parent(choice, position_only=False):
            self.done.append(("parent", choice, position_only))
            self.state[0], self.state[1] = choice, position_only
            return "moved"

        def aim(on=True):
            self.done.append(("aim", on))
            self.state[2] = on
            return "aimed"

        cx.camera_parent = parent
        cx.camera_aim = aim
        cx.hubstyle.take_marks()
        cx.build_panel()
        self.marks = dict((m.name, m) for m in cx.hubstyle.take_marks())

    def tearDown(self):
        (cx.cmds, cx.refresh, cx.maya_rigs.current_rig, cx.read_scheme,
         cx.camera_parent, cx.camera_aim, cx._camera_state,
         cx._limb_modes) = self.real

    def test_a_parent_pick_bakes_nothing(self):
        self.fake.pick_camera("Chest")
        self.assertEqual(self.done, [])
        self.assertEqual(cx.picks(Rig()), {pending.CAMERA: "Chest"})
        self.assertEqual(cx.wanted_camera(Rig()), ("Chest", False))

    def test_the_parent_it_already_is_records_nothing(self):
        self.fake.pick_camera("Main")
        self.assertEqual(cx.picks(Rig()), {})

    def test_position_only_is_a_pick_of_the_same_change(self):
        self.fake.pick_camera("Chest")
        self.fake.press_check(cx.CAMERA_POSITION, True)
        self.assertEqual(self.done, [])
        self.assertEqual(pending.count(cx.picks(Rig())), 1)
        self.assertEqual(self.fake.label_of(cx.APPLY_ALL["camera"]),
                         "Apply all · 1")
        self.fake.press_button(cx.CAMERA_APPLY)
        self.assertEqual(self.done, [("parent", "Chest", True)])
        self.assertEqual(cx.picks(Rig()), {})

    def test_the_camera_aim_is_a_row(self):
        self.fake.pick_camera_aim(cx.AIM_ON)
        self.assertEqual(self.done, [])
        self.assertEqual(cx.picks(Rig()), {pending.CAMERA_AIM: True})
        self.fake.press_button(cx.CAMERA_AIM_APPLY)
        self.assertEqual(self.done, [("aim", True)])
        self.assertEqual(cx.picks(Rig()), {})

    def test_apply_all_takes_the_parent_before_the_aim(self):
        self.fake.pick_camera("Head")
        self.fake.pick_camera_aim(cx.AIM_ON)
        self.fake.press_button(cx.APPLY_ALL["camera"])
        self.assertEqual([d[0] for d in self.done], ["parent", "aim"])
        self.assertEqual(cx.picks(Rig()), {})
        chunks = [c[2].get("chunkName") for c in self.fake.calls
                  if c[0] == "undoInfo" and c[2].get("openChunk")]
        self.assertEqual(chunks.count("Connections: Apply all"), 1)

    def test_apply_all_with_nothing_picked_bakes_nothing(self):
        self.fake.press_button(cx.APPLY_ALL["camera"])
        self.assertEqual(self.done, [])

    def test_the_camera_buttons_are_gone_and_the_hotkeys_act(self):
        self.assertFalse(hasattr(cx, "CAMERA_AIM_BUTTON"))
        self.assertFalse(hasattr(cx, "CAMERA_DEFAULT_BUTTON"))
        cx._press_camera_aim_mode()
        cx._press_camera_default()
        self.assertEqual(self.done, [("aim", True), ("aim", False)])


class RefreshKeepsThePicks(LimbPicks):
    """A refresh fires on every selection change, undo and press: it must
    re-read the scene AND lay the picks back on top."""

    def setUp(self):
        LimbPicks.setUp(self)
        #  not `refresh`: LimbPicks.tearDown puts the real one back, and an
        #  addCleanup here would run AFTER it and leave the stub behind
        saved = (cx.bones_of, cx.weapons_of, cx.chosen_weapon, cx._spine_state)
        self.addCleanup(setattr, cx, "bones_of", saved[0])
        self.addCleanup(setattr, cx, "weapons_of", saved[1])
        self.addCleanup(setattr, cx, "chosen_weapon", saved[2])
        self.addCleanup(setattr, cx, "_spine_state", saved[3])
        cx.bones_of = lambda rig: {}
        cx.weapons_of = lambda rig, bones=None: []
        cx.chosen_weapon = lambda rig, bones=None, weapons=None: None
        cx._spine_state = lambda rig: ("FK", False)
        cx.refresh = self.real[1]              # the real one, from here on

    def test_a_refresh_repaints_the_state_and_keeps_the_pick(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        cx.refresh()
        self.assertEqual(cx.picks(Rig()),
                         {pending.limb_key(cx.fkik.ARM, "R"): "FK"})
        #  the thumb is the scene's (IK), the pick is the overlay
        self.assertTrue(self.fake.boxes[cx.fkik_box("R", "IK")]["value"])
        self.assertFalse(self.fake.boxes[cx.fkik_box("R", "FK")]["value"])

    def test_a_refresh_keeps_the_count_on_the_button(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.fake.press_box(cx.fkik_box("L", "FK"))
        cx.refresh()
        self.assertEqual(self.fake.label_of(cx.APPLY_ALL["body"]),
                         "Apply all · 2")

    def test_the_status_names_every_pick(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        self.fake.press_box(cx.fkik_box("L", "FK"))
        text = [c[2]["label"] for c in self.fake.calls
                if c[0] == "text" and c[1] == (cx.STATUS,)][-1]
        self.assertIn("Arm R to FK", text)
        self.assertIn("Arm L to FK", text)
        self.assertIn("Press the row's check", text)

    def test_reading_another_rig_drops_the_picks(self):
        self.fake.press_box(cx.fkik_box("R", "FK"))
        other = Rig()
        other.namespace = "Creep_Rig"
        cx.maya_rigs.current_rig = lambda selection=None: (other, "")
        cx.refresh()
        self.assertEqual(pending.PICKS, {})


class ObjectTab(unittest.TestCase):
    """BakeAcross and Release act on any selected objects, not on the body:
    their own tab since 2026-10-29."""

    def setUp(self):
        self.real = (cx.cmds, cx.refresh)
        self.fake = FakeMenuCmds()
        cx.cmds, cx.refresh = self.fake, (lambda *a: "")
        cx.hubstyle.take_marks()
        cx.build_panel()
        self.marks = dict((m.name, m) for m in cx.hubstyle.take_marks())

    def tearDown(self):
        (cx.cmds, cx.refresh) = self.real

    def test_four_tabs(self):
        self.assertEqual([t[0] for t in cx.TABS],
                         ["body", "weapon", "camera", "object"])
        self.assertIn("object", cx.TAB_COLUMN)
        self.assertEqual([label for _n, label in
                          self.fake.segments[cx.TAB_COLLECTION]],
                         ["Body", "Weapon", "Camera", "Object"])

    def test_bake_across_and_release_stand_in_the_object_tab(self):
        columns = [i for i, c in enumerate(self.fake.calls)
                   if c[0] == "columnLayout" and c[1]
                   and c[1][0] == cx.TAB_COLUMN["object"]]
        self.assertEqual(len(columns), 1)
        after = self.fake.calls[columns[0]:]
        self.assertEqual([c[2].get("label") for c in after
                          if c[0] == "button"], ["BakeAcross", "Release"])
        body = [i for i, c in enumerate(self.fake.calls)
                if c[0] == "columnLayout" and c[1]
                and c[1][0] == cx.TAB_COLUMN["body"]][0]
        inside_body = self.fake.calls[body:columns[0]]
        self.assertNotIn("BakeAcross", [c[2].get("label") for c in inside_body
                                        if c[0] == "button"])

    def test_the_object_tab_has_no_apply_all(self):
        self.assertNotIn("object", cx.APPLY_ALL)
        self.assertEqual(pending.of_tab({"limb:Arm:R": "FK"}, "object"), {})

    def test_show_tab_knows_it(self):
        cx.show_tab("object")
        self.assertEqual(cx.current_tab(), "object")
        cx.show_tab("body")
