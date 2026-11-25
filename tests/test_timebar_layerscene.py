"""The layer panel's reads and writes (2026-10-18) on a fake cmds.
Spec: docs/superpowers/specs/2026-10-18-time-bar-layer-panel-design.md"""
import unittest

from maya_timebar import layerscene as S


class FakeCmds(object):
    """Just enough of maya.cmds for animation and display layers."""

    def __init__(self):
        self.attrs = {"BaseAnimation.mute": False, "BaseAnimation.lock": False,
                      "A.mute": False, "A.solo": False, "A.lock": False, "A.weight": 0.5, "A.override": False,
                      "B.mute": True, "B.solo": False, "B.lock": False, "B.weight": 1.0, "B.override": True,
                      "lay1.visibility": True, "lay1.hideOnPlayback": False, "lay1.displayType": 1,
                      "lay1.color": 13, "lay1.overrideRGBColors": False, "lay1.displayOrder": 1}
        self.selected = {"A": False, "B": True}
        self.selection = ["cube"]
        self.chunks = []
        self.calls = []
        self.root = "BaseAnimation"
        self.tree = {"BaseAnimation": ["A", "B"]}
        self.colour = [1.0, 0.0, 0.0]
        self.kids = {"cube": ["cubeShape"]}         # a transform's shapes
        self.layer_members = {"lay1": ["cube"]}     # a display layer's own

    def animLayer(self, name=None, q=False, e=False, **kw):
        self.calls.append(("animLayer", name, kw))
        if q and kw.get("root"):
            return self.root
        if q and kw.get("children"):
            return self.tree.get(name, [])
        if q and kw.get("selected"):
            return self.selected.get(name, False)
        if q and kw.get("attribute"):
            return ["cube.translateX"] if name in ("A", "B") else []
        if q and "findCurveForPlug" in kw:
            if name == "BaseAnimation":
                return {"cube.translateX": ["base_tx"]}.get(kw["findCurveForPlug"])
            return {"A": ["A_tx"], "B": ["B_tx"]}.get(name)
        if e and "selected" in kw:
            self.selected[name] = kw["selected"]
        return name or kw.get("name")

    def getAttr(self, plug):
        return self.attrs[plug]

    def setAttr(self, plug, value):
        self.calls.append(("setAttr", plug, value))
        self.attrs[plug] = value

    #  the base layer's graph (2026-10-18 final review): (source node, destination plug)
    edges = ()
    kinds = {}

    def listConnections(self, objs, source=True, destination=False, type=None, connections=False, plugs=False):
        self.calls.append(("listConnections", objs, type, connections))
        objs = [objs] if isinstance(objs, str) else list(objs)
        out = []
        for src, dst in self.edges:
            node = dst.split(".")[0]
            if dst not in objs and node not in objs:
                continue
            kind = self.kinds.get(src, "")
            if type == "animCurve" and not kind.startswith("animCurve"):
                continue
            if type == "animBlendNodeBase" and not kind.startswith("animBlendNode"):
                continue
            out.extend([dst, src] if connections else [src])
        return out

    def ls(self, *a, **kw):
        if isinstance(kw.get("type"), (list, tuple)):
            return [n for n in (a[0] if a else []) if self.kinds.get(n) in kw["type"]]
        if kw.get("type") == "displayLayer":
            return ["defaultLayer", "lay1"]
        if kw.get("selection"):
            return list(self.selection)
        if a and (kw.get("long") or kw.get("shapes")):      # ls(node, long=True) / (path, shapes=True)
            names = list(a[0]) if isinstance(a[0], (list, tuple)) else [a[0]]
            if kw.get("shapes"):
                return [n for n in names if n in self._shapes()]
            return names
        return []

    def _shapes(self):
        return set(s for kids in self.kids.values() for s in kids)

    def listRelatives(self, path, shapes=False, parent=False, fullPath=False):
        if shapes:
            return list(self.kids.get(path, []))
        if parent:
            return [t for t, kids in self.kids.items() if path in kids]
        return []

    def editDisplayLayerMembers(self, name, *a, **kw):
        if kw.get("q"):
            return list(self.layer_members.get(name, []))
        self.calls.append(("editDisplayLayerMembers", name, a))
        return None

    def colorIndex(self, index, q=False):
        return self.colour

    def keyframe(self, curve, q=True, timeChange=True):
        times = {"A_tx": [0.0, 10.0], "B_tx": [5.0], "base_tx": [0.0, 20.0], "base_ty": [3.0],
                 "driven": [-1.0]}
        if isinstance(curve, (list, tuple)):
            return [t for c in curve for t in times.get(c, [])]
        return times.get(curve, [])

    def undoInfo(self, **kw):
        self.chunks.append(kw)

    def delete(self, *nodes):
        self.calls.append(("delete", nodes))

    def select(self, *a, **kw):
        self.calls.append(("select", a, kw))

    def attributeQuery(self, attr, node=None, exists=False):
        return (node + "." + attr) in self.attrs


class Reads(unittest.TestCase):

    def setUp(self):
        self.cmds = FakeCmds()
        self.old = S.cmds
        S.cmds = self.cmds
        self.addCleanup(setattr, S, "cmds", self.old)

    def test_animation_layers_newest_first_base_last(self):
        rows = S.anim_layers()
        self.assertEqual([r["name"] for r in rows], ["B", "A", "BaseAnimation"])
        b, a, base = rows
        self.assertEqual((b["mode"], b["mute"], b["active"]), ("ovr", True, True))
        self.assertEqual((a["mode"], a["weight"]), ("add", 0.5))
        self.assertTrue(base["base"])

    def test_a_tab_root_is_the_root_and_reads_base_animation(self):
        self.cmds.root = "BaseAnimation"
        self.cmds.tree = {"BaseAnimation": ["tab_x:AnimLayerRoot"], "tab_x:AnimLayerRoot": ["A", "B"]}
        self.cmds.attrs["tab_x:AnimLayerRoot.mute"] = False
        self.cmds.attrs["tab_x:AnimLayerRoot.lock"] = False
        rows = S.anim_layers()
        self.assertEqual([r["name"] for r in rows], ["B", "A", "tab_x:AnimLayerRoot"])
        self.assertEqual(rows[-1]["label"], "BaseAnimation")
        self.assertTrue(rows[-1]["base"])
        self.assertTrue(S.set_flag("tab_x:AnimLayerRoot", "mute", True)[0])
        self.assertFalse(S.set_flag("tab_x:AnimLayerRoot", "solo", True)[0])

    def test_display_layers_without_the_default(self):
        rows = S.display_layers()
        self.assertEqual([r["name"] for r in rows], ["lay1"])
        self.assertEqual((rows[0]["visible"], rows[0]["playback"], rows[0]["type"]), (True, True, 1))
        self.assertEqual(rows[0]["colour"], "#ff0000")

    def test_an_unknown_index_colour_reads_empty(self):
        self.cmds.colour = None
        self.assertEqual(S.display_layers()[0]["colour"], "")

    def test_keys_of_the_selection_in_each_layer(self):
        self.assertEqual(S.keys_by_layer(["A", "B"]), {"A": [0.0, 10.0], "B": [5.0]})

    def test_the_layers_the_selection_belongs_to(self):
        """2026-10-29: «подсвечивать зелененьким имена анимационных слоев которым он
        принадлежит» - Maya's own membership, the layer's `attribute` list."""
        self.assertEqual(S.members_of(["B", "A", "BaseAnimation"]), ["B", "A"])

    def test_another_object_belongs_to_none_of_them(self):
        self.cmds.selection = ["sphere"]
        self.assertEqual(S.members_of(["B", "A", "BaseAnimation"]), [])

    def test_nothing_selected_belongs_nowhere(self):
        self.cmds.selection = []
        self.assertEqual(S.members_of(["B", "A", "BaseAnimation"]), [])

    def test_base_animation_holds_a_selection_with_a_plain_curve(self):
        """A channel no layer holds: one listConnections answers, no findCurveForPlug."""
        c = self.cmds
        c.kinds = {"base_ty": "animCurveTL"}
        c.edges = (("base_ty", "cube.translateY"),)
        self.assertEqual(S.members_of(["BaseAnimation"]), ["BaseAnimation"])
        self.assertFalse([e for e in c.calls if e[0] == "animLayer" and "findCurveForPlug" in e[2]])

    def test_base_animation_holds_it_through_a_layer_s_blend(self):
        c = self.cmds
        c.kinds = {"base_tx": "animCurveTL", "A_tx": "animCurveTL",
                   "blendA": "animBlendNodeAdditiveDL"}
        c.edges = (("blendA", "cube.translateX"), ("base_tx", "blendA.inputA"), ("A_tx", "blendA.inputB"))
        self.assertEqual(S.members_of(["BaseAnimation"]), ["BaseAnimation"])

    def test_a_driven_key_is_no_base_curve(self):
        c = self.cmds
        c.kinds = {"driven": "animCurveUL"}
        c.edges = (("driven", "cube.translateZ"),)
        self.assertEqual(S.members_of(["BaseAnimation"]), [])

    def test_one_odd_layer_does_not_cost_the_others(self):
        real = self.cmds.animLayer

        def animLayer(name=None, q=False, e=False, **kw):
            if name == "A" and kw.get("attribute"):
                raise RuntimeError("no")
            return real(name, q=q, e=e, **kw)
        self.cmds.animLayer = animLayer
        self.assertEqual(S.members_of(["B", "A"]), ["B"])

    def test_the_display_layers_the_selection_belongs_to(self):
        """2026-10-29: Maya's own members, what Add / Remove selection write."""
        self.assertEqual(S.display_members_of(["lay1"]), ["lay1"])

    def test_a_selected_shape_belongs_where_its_transform_is(self):
        self.cmds.selection = ["cubeShape"]
        self.assertEqual(S.display_members_of(["lay1"]), ["lay1"])

    def test_a_selected_transform_belongs_where_its_shape_is(self):
        self.cmds.layer_members = {"lay1": ["cubeShape"]}
        self.assertEqual(S.display_members_of(["lay1"]), ["lay1"])

    def test_another_object_belongs_to_no_display_layer(self):
        self.cmds.selection = ["sphere"]
        self.assertEqual(S.display_members_of(["lay1"]), [])

    def test_nothing_selected_belongs_to_no_display_layer(self):
        self.cmds.selection = []
        self.assertEqual(S.display_members_of(["lay1"]), [])

    def test_the_base_layer_s_keys_in_a_few_calls(self):
        """2026-10-18 final review: the base layer's curves gathered with listConnections
        over the selection (an unlayered channel's own curve; a layered channel's base
        curve through the root, one findCurveForPlug per LAYERED channel, never per
        keyable attribute) and read with one keyframe call; a driven key is no time."""
        c = self.cmds
        c.kinds = {"base_ty": "animCurveTL", "driven": "animCurveUL", "base_tx": "animCurveTL",
                   "A_tx": "animCurveTL", "B_tx": "animCurveTL",
                   "blendA": "animBlendNodeAdditiveDL", "blendB": "animBlendNodeAdditiveDL"}
        c.edges = (("base_ty", "cube.translateY"), ("driven", "cube.translateZ"),
                   ("blendB", "cube.translateX"), ("blendA", "blendB.inputA"), ("B_tx", "blendB.inputB"),
                   ("base_tx", "blendA.inputA"), ("A_tx", "blendA.inputB"))
        keys = S.keys_by_layer(["BaseAnimation"])
        self.assertEqual(keys, {"BaseAnimation": [0.0, 3.0, 20.0]})
        finds = [e for e in c.calls if e[0] == "animLayer" and "findCurveForPlug" in e[2]]
        self.assertEqual([e[2]["findCurveForPlug"] for e in finds], ["cube.translateX"])
        self.assertEqual(len([e for e in c.calls if e[0] == "listConnections"]), 2)


class Writes(Reads):

    def test_a_flag_is_one_undo_chunk(self):
        ok, _msg = S.set_flag("A", "mute", True)
        self.assertTrue(ok)
        self.assertTrue(self.cmds.attrs["A.mute"])
        self.assertEqual([c.get("openChunk") or c.get("closeChunk") for c in self.cmds.chunks], [True, True])

    def test_base_animation_has_no_solo_and_no_delete(self):
        self.assertFalse(S.set_flag("BaseAnimation", "solo", True)[0])
        self.assertFalse(S.delete_anim("BaseAnimation")[0])

    def test_merge_down_onto_the_base_merges_into_it(self):
        seen = []
        old = S.merge_selected
        S.merge_selected = lambda names: seen.append(names) or (True, "")
        self.addCleanup(setattr, S, "merge_selected", old)
        self.assertTrue(S.merge_down("A")[0])
        self.assertEqual(seen, [["BaseAnimation", "A"]])

    def test_a_second_begin_weight_closes_the_first_chunk(self):
        S._WEIGHT["open"] = False
        S.begin_weight()
        S.begin_weight()
        S.end_weight()
        opens = [bool(c.get("openChunk")) for c in self.cmds.chunks]
        self.assertEqual(opens, [True, False, True, False])

    def test_display_flags(self):
        S.set_display("lay1", "playback", False)
        self.assertTrue(self.cmds.attrs["lay1.hideOnPlayback"])
        S.set_display("lay1", "type", 2)
        self.assertEqual(self.cmds.attrs["lay1.displayType"], 2)


class Selection(Reads):
    """Several layers selected, Merge selected, the lanes' keys (2026-10-19)."""

    def test_rows_say_which_layers_are_selected(self):
        self.cmds.selected = {"A": True, "B": True, "BaseAnimation": False}
        rows = dict((r["name"], r) for r in S.anim_layers())
        self.assertTrue(rows["A"]["selected"] and rows["B"]["selected"])
        self.assertFalse(rows["BaseAnimation"]["selected"])

    def test_select_layers_writes_maya_s_selection(self):
        S.select_layers(["A", "BaseAnimation"], "A")
        self.assertEqual(self.cmds.selected, {"A": True, "B": False, "BaseAnimation": True})
        edits = [c for c in self.cmds.calls if c[0] == "animLayer" and "preferred" in c[2]]
        self.assertEqual(dict((c[1], c[2]["preferred"]) for c in edits),
                         {"BaseAnimation": False, "A": True, "B": False})

    def test_merge_selected_needs_two_layers(self):
        ok, msg = S.merge_selected(["A"])
        self.assertFalse(ok)
        self.assertIn("two layers", msg)

    def test_the_lanes_curves_are_the_layers_curves_of_the_selection(self):
        self.assertEqual(S.curves_of(["A", "B"]), ["A_tx", "B_tx"])

    def test_a_lane_key_op_acts_on_those_curves_only(self):
        seen = []
        self.cmds.cutKey = lambda *a, **kw: seen.append((a, kw))
        ok, _msg = S.lane_keys("delete", ["A"], (10, 20), 5.0)
        self.assertTrue(ok)
        self.assertEqual(seen[0][0], (["A_tx"],))
        self.assertTrue(seen[0][1]["clear"])
        self.assertAlmostEqual(seen[0][1]["time"][1], 21 - 1e-3)

    def test_set_key_on_a_layer_keys_its_channels_of_the_selection(self):
        seen = []
        self.cmds.setKeyframe = lambda *a, **kw: seen.append((a, kw))
        S.lane_set_key("A")
        self.assertEqual(seen, [((["cube.translateX"],), {"animLayer": "A"})])


class Names(unittest.TestCase):

    def test_the_plainest_free_name(self):
        self.assertEqual(S.free_name("AnimLayer", ["AnimLayer1", "AnimLayer3"]), "AnimLayer2")
        self.assertEqual(S.free_name("Merged_Layer", [], first=0), "Merged_Layer")
        self.assertEqual(S.free_name("Merged_Layer", ["Merged_Layer"], first=0), "Merged_Layer1")



class TabCmds(FakeCmds):
    """A scene tab: the panel's BaseAnimation is `tab_x:AnimLayerRoot`, a layer under
    Maya's own root, and the base curves hang under Maya's root."""

    def __init__(self):
        super(TabCmds, self).__init__()
        self.tree = {"BaseAnimation": ["tab_x:AnimLayerRoot"], "tab_x:AnimLayerRoot": ["A", "B"]}
        self.attrs.update({"tab_x:AnimLayerRoot.mute": False, "tab_x:AnimLayerRoot.lock": False})
        self.selected = {"A": False, "B": False, "tab_x:AnimLayerRoot": True, "BaseAnimation": False}
        self.preferred = {"tab_x:AnimLayerRoot": True}
        self.edges = (("blend1", "cube.translateX"),)
        self.kinds = {"blend1": "animBlendNodeAdditiveDL", "base_tx": "animCurveTL"}

    def animLayer(self, name=None, q=False, e=False, **kw):
        if q and kw.get("preferred"):
            return self.preferred.get(name, False)
        if e and "preferred" in kw:
            self.preferred[name] = kw["preferred"]
        return super(TabCmds, self).animLayer(name, q=q, e=e, **kw)

    def ls(self, *a, **kw):
        if kw.get("type") == "animLayer":
            return ["BaseAnimation", "tab_x:AnimLayerRoot", "A", "B"]
        return super(TabCmds, self).ls(*a, **kw)

    def objExists(self, name):
        return True


class TabBase(unittest.TestCase):
    """2026-10-19: «Ключи сейчас не ставятся на базовый слой» - in a scene tab."""

    def setUp(self):
        self.cmds = TabCmds()
        self.old = S.cmds
        S.cmds = self.cmds
        self.addCleanup(setattr, S, "cmds", self.old)
        S._KEY_FLAGS.clear()

    def test_the_base_is_the_tab_s_root(self):
        self.assertEqual(S.active_layer(), ("tab_x:AnimLayerRoot", "tab_x:AnimLayerRoot"))

    def test_the_base_s_curves_are_under_maya_s_root(self):
        self.assertEqual(S.active_curves(), ["base_tx"])

    def test_a_key_with_the_base_active_goes_to_maya_s_root_and_the_flags_come_back(self):
        before = (dict(self.cmds.selected), dict(self.cmds.preferred))
        self.assertTrue(S.before_key())
        self.assertTrue(self.cmds.selected["BaseAnimation"] and self.cmds.preferred["BaseAnimation"])
        self.assertFalse(self.cmds.selected["tab_x:AnimLayerRoot"] or self.cmds.preferred["tab_x:AnimLayerRoot"])
        self.assertTrue(S.after_key())
        self.assertEqual(self.cmds.selected, before[0])
        self.assertEqual({k: v for k, v in self.cmds.preferred.items() if v}, {k: v for k, v in before[1].items() if v})

    def test_set_key_on_the_base_lane_keys_maya_s_root(self):
        seen = []
        self.cmds.setKeyframe = lambda *a, **kw: seen.append(kw)
        self.cmds.listAttr = lambda node, keyable=True: ["translateX"]
        S.lane_set_key("tab_x:AnimLayerRoot")
        self.assertEqual(seen, [{"animLayer": "BaseAnimation"}])


class PlainBase(unittest.TestCase):
    """2026-11-25, «чому не ставляться ключі в ФК моді»: a plain file, BaseAnimation selected but
    not preferred after a Merge - Maya keyed the muted _3P_Upper_Body. S makes it preferred."""

    def setUp(self):
        self.cmds = TabCmds()
        self.cmds.tree = {"BaseAnimation": ["A", "B"]}
        self.cmds.selected = {"A": False, "B": False, "BaseAnimation": True}
        self.cmds.preferred = {}
        self.cmds.ls = lambda *a, **kw: (["BaseAnimation", "A", "B"] if kw.get("type") == "animLayer"
                                         else FakeCmds.ls(self.cmds, *a, **kw))
        self.old = S.cmds
        S.cmds = self.cmds
        self.addCleanup(setattr, S, "cmds", self.old)
        S._KEY_FLAGS.clear()

    def test_a_key_with_the_base_selected_but_not_preferred_makes_it_preferred(self):
        self.assertEqual(S.active_layer(), ("BaseAnimation", "BaseAnimation"))
        self.assertTrue(S.before_key())
        self.assertTrue(self.cmds.preferred.get("BaseAnimation"))
        S.after_key()
        self.assertTrue(self.cmds.preferred.get("BaseAnimation"))   # it stays: it is the animator's base

    def test_the_base_preferred_is_left_alone(self):
        self.cmds.preferred = {"BaseAnimation": True}
        self.assertFalse(S.before_key())


class GraphCmds(object):
    """A knot's graph (2026-11-18, the 1P chest): FKSpine3's rotateX through a layer's blend to
    Maya's pairBlend, whose input 2 is the knot's constraint; its blendParent1 through the layer
    to the knot's `attach`; a plain keyed channel; a channel a constraint drives directly."""

    edges = {
        "spine.rotateX": "spine_rotate_Lay.outputX",
        "spine_rotate_Lay.inputAX": "pairBlend1.outRotateX",
        "pairBlend1.inRotateX2": "spine_parentConstraint1.constraintRotateX",
        "spine.blendParent1": "spine_blendParent1_Lay.output",
        "spine_blendParent1_Lay.inputA": "Chest_1P_ctrl.attach",
        "arm.rotateX": "arm_rotate_Lay.outputX",
        "arm_rotate_Lay.inputAX": "arm_rotateX.output",
        "extra.translateX": "extra_parentConstraint1.constraintTranslateX",
        "cube.blendParent1": "cube_blendParent1.output",
    }
    kinds = {"spine_rotate_Lay": "animBlendNodeAdditiveRotation", "pairBlend1": "pairBlend",
             "spine_parentConstraint1": "parentConstraint", "spine_blendParent1_Lay": "animBlendNodeAdditiveDA",
             "Chest_1P_ctrl": "transform", "arm_rotate_Lay": "animBlendNodeAdditiveRotation",
             "arm_rotateX": "animCurveTA", "extra_parentConstraint1": "parentConstraint",
             "cube_blendParent1": "animCurveTU"}

    def __init__(self):
        self.removed = []

    def listConnections(self, plug, source=True, destination=False, plugs=False, skipConversionNodes=False):
        found = self.edges.get(plug)
        if not found:
            return []
        return [found] if plugs else [found.split(".")[0]]

    def nodeType(self, node):
        return self.kinds[node]

    def objectType(self, node, isAType=None):
        kind = self.kinds[node]
        return {"constraint": kind.endswith("Constraint"), "animCurve": kind.startswith("animCurve")}[isAType]

    def animLayer(self, name=None, q=False, e=False, **kw):
        if q and kw.get("attribute"):
            return ["spine.rotateX", "spine.blendParent1", "arm.rotateX", "extra.translateX",
                    "cube.blendParent1"]
        if e and "removeAttribute" in kw:
            self.removed.append(kw["removeAttribute"])


class HeldPlugs(unittest.TestCase):
    """A layer never stands between a constraint and its channel: a merge into the base would bake
    the constraint away (the 1P chest knot lost FKSpine3_M that way)."""

    def setUp(self):
        self.cmds = GraphCmds()
        self.old = S.cmds
        S.cmds = self.cmds
        self.addCleanup(setattr, S, "cmds", self.old)

    def test_a_constraint_s_channels_and_its_switch_are_held_keys_are_not(self):
        held = S.held_plugs(["spine.rotateX", "spine.blendParent1", "arm.rotateX", "extra.translateX",
                             "cube.blendParent1"])
        self.assertEqual(held, ["spine.rotateX", "spine.blendParent1", "extra.translateX"])

    def test_release_takes_them_off_the_layer(self):
        self.assertEqual(S.release_held(["Lay"]), 3)
        self.assertEqual(self.cmds.removed, ["spine.rotateX", "spine.blendParent1", "extra.translateX"])

    def test_the_words_count_them(self):
        self.assertEqual(S._held_words(0), "")
        self.assertEqual(S._held_words(1), " (1 channel a constraint drives left out)")
        self.assertEqual(S._held_words(31), " (31 channels a constraint drives left out)")


if __name__ == "__main__":
    unittest.main()
