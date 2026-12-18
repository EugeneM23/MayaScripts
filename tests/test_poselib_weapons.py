"""The Pose Library's weapons in a card (2026-12-08): the pure rules, and `ensure` / `matched` /
`capture` on a fake scene - a weapon added to an empty hand, another replaced, one of the same key
kept, the hand swapped when mirrored, the controls paired by leaf name."""

import collections
import sys
import types
import unittest

try:
    import maya.cmds  # noqa: F401
except ImportError:                                          # plain Python: a stand-in package
    maya = types.ModuleType("maya")
    maya.cmds = types.ModuleType("maya.cmds")
    sys.modules.setdefault("maya", maya)
    sys.modules.setdefault("maya.cmds", maya.cmds)

from maya_poselib import weapons as W  # noqa: E402

Ref = collections.namedtuple("Ref", "root label")
Entry = collections.namedtuple("Entry", "key label")
CATALOG = {"Sparrow_Bow": Entry("Sparrow_Bow", "Sparrow Bow"),
           "LongSword_02": Entry("LongSword_02", "Long Sword 02")}


class FakeCmds(object):
    def __init__(self, tree):
        self.tree = tree            # {path: [child paths]}; a path ending "CTRL" has a curve

    def ls(self, node, long=False):
        return [node]

    def listRelatives(self, node, allDescendents=False, shapes=False, type=None, fullPath=False):
        if shapes:
            return [node + "Shape"] if node.endswith("CTRL") else []
        out, todo = [], list(self.tree.get(node, ()))
        while todo:
            path = todo.pop(0)
            out.append(path)
            todo.extend(self.tree.get(path, ()))
        return out


class FakeEquip(object):
    """{(root, hand): key} held; `to_hand` puts the entry there unless the root refuses."""

    def __init__(self, held, refuse=()):
        self.held = dict(held)
        self.refuse = set(refuse)
        self.calls = []

    def occupant(self, root, hand):
        key = self.held.get((root, hand))
        return ("|%s|%s_weapon" % (root.strip("|"), key), "hand") if key else (None, None)

    def _key(self, weapon):
        return weapon.rsplit("|", 1)[-1][:-len("_weapon")]

    def to_hand(self, root, hand, entry):
        self.calls.append((root, hand, entry.key))
        if root in self.refuse:
            return "the left hand follows the Long Sword - release it in Connections first"
        self.held[(root, hand)] = entry.key
        return "%s into %s" % (entry.label, root)


class Case(unittest.TestCase):

    def setUp(self):
        self.saved = (W._equip, W.cmds, W._label)
        W._label = lambda weapon, key="": CATALOG[key].label if key in CATALOG else key

    def tearDown(self):
        W._equip, W.cmds, W._label = self.saved

    def use(self, equip, tree=None):
        W._equip = lambda: equip
        W.cmds = FakeCmds(tree or {})


BOW = {"key": "Sparrow_Bow", "label": "Sparrow Bow", "hand": "L",
       "controls": [{"name": "Sparrow_Bow_weapon", "attrs": {"draw": 0.7}},
                    {"name": "String_CTRL", "attrs": {"translateY": -4.0}}]}


class Pure(unittest.TestCase):

    def test_legacy_draw_curves_join_the_string_without_changing_the_card(self):
        curve = {"times": [0, 3.5], "values": [0.0, 1.0]}
        old = [{"name": "Bow_CTRL", "attrs": {"draw": curve, "stringAim": 0.3, "autoBend": 0.8}},
               {"name": "String_CTRL", "attrs": {"translateY": -2}, "shape": {"visibility": 1}}]
        bow, string = W._string_records(old)
        self.assertEqual(bow["attrs"], {"autoBend": 0.8})
        self.assertEqual(string["attrs"], {"draw": curve, "stringAim": 0.3, "translateY": -2})
        self.assertEqual(string["shape"], {"visibility": 1})
        self.assertIn("draw", old[0]["attrs"])
        self.assertNotIn("draw", old[1]["attrs"])

    def test_legacy_draw_only_card_creates_one_string_record(self):
        records = W._string_records([{"name": "Bow_CTRL", "attrs": {"draw": 0.75}}])
        self.assertEqual(records, [{"name": "String_CTRL", "attrs": {"draw": 0.75}}])
        self.assertEqual(W._string_records(records), records)

    def test_the_hand_is_the_cards_unless_mirrored(self):
        self.assertEqual(W.hand_for("L"), "L")
        self.assertEqual(W.hand_for("L", True), "R")
        self.assertEqual(W.hand_for("R", True), "L")

    def test_the_marked_nodes_place_is_left_out(self):
        record = {"name": "Bow_CTRL", "attrs": {"translateX": 1.0, "rotateY": 2.0, "draw": 0.5,
                                               "visibility": 1.0, "scaleZ": 1.0}}
        self.assertEqual(W.without_place(record)["attrs"], {"draw": 0.5})

    def test_controls_pair_by_leaf_name_and_the_missing_are_named(self):
        pairs, missing = W.pair_controls([{"name": "A"}, {"name": "B"}], {"A": "|x|ns:A"})
        self.assertEqual([path for _r, path in pairs], ["|x|ns:A"])
        self.assertEqual(missing, ["B"])

    def test_a_card_without_weapons_has_none(self):
        self.assertEqual(W.card_weapons({}), [])
        self.assertEqual(W.card_weapons({"weapons": [{"label": "no key"}]}), [])
        self.assertEqual(len(W.card_weapons({"weapons": [BOW]})), 1)

    def test_the_save_line(self):
        self.assertEqual(W.saved_line([]), W.NONE_HELD)
        self.assertEqual(W.saved_line([BOW]), "+ Sparrow Bow (left hand)")


class Ensure(Case):

    def test_an_empty_hand_gets_the_cards_weapon(self):
        equip = FakeEquip({})
        self.use(equip)
        notes = W.ensure({"weapons": [BOW]}, [Ref("|rig|root", "Manny_Rig")])
        self.assertEqual(equip.calls, [("|rig|root", "L", "Sparrow_Bow")])
        self.assertEqual(notes, ["Sparrow Bow into Manny_Rig's left hand"])

    def test_another_weapon_in_that_hand_is_replaced(self):
        equip = FakeEquip({("|rig|root", "L"): "LongSword_02"})
        self.use(equip)
        notes = W.ensure({"weapons": [BOW]}, [Ref("|rig|root", "Manny_Rig")])
        self.assertEqual(equip.held[("|rig|root", "L")], "Sparrow_Bow")
        self.assertEqual(notes, ["Sparrow Bow replaced Long Sword 02 in Manny_Rig's left hand"])

    def test_the_same_weapon_is_kept_and_nothing_imported(self):
        equip = FakeEquip({("|rig|root", "L"): "Sparrow_Bow"})
        self.use(equip)
        self.assertEqual(W.ensure({"weapons": [BOW]}, [Ref("|rig|root", "Manny_Rig")]), [])
        self.assertEqual(equip.calls, [])

    def test_mirrored_it_goes_to_the_other_hand(self):
        equip = FakeEquip({("|rig|root", "L"): "Sparrow_Bow"})
        self.use(equip)
        W.ensure({"weapons": [BOW]}, [Ref("|rig|root", "Manny_Rig")], mirror=True)
        self.assertEqual(equip.calls, [("|rig|root", "R", "Sparrow_Bow")])

    def test_a_refusal_is_named_and_the_others_go_on(self):
        equip = FakeEquip({}, refuse=["|a|root"])
        self.use(equip)
        notes = W.ensure({"weapons": [BOW]}, [Ref("|a|root", "A"), Ref("|b|root", "B")])
        self.assertIn("Sparrow Bow not added to A's left hand: the left hand follows", notes[0])
        self.assertEqual(notes[1], "Sparrow Bow into B's left hand")

    def test_a_card_without_weapons_touches_nothing(self):
        equip = FakeEquip({})
        self.use(equip)
        self.assertEqual(W.ensure({}, [Ref("|rig|root", "Manny_Rig")]), [])
        self.assertEqual(equip.calls, [])


class Matched(Case):

    TREE = {"|rig|root|Sparrow_Bow_weapon": ["|rig|root|Sparrow_Bow_weapon|ns:Socket_GRP"],
            "|rig|root|Sparrow_Bow_weapon|ns:Socket_GRP": [
                "|rig|root|Sparrow_Bow_weapon|ns:Socket_GRP|ns:String_CTRL",
                "|rig|root|Sparrow_Bow_weapon|ns:Socket_GRP|ns:SKM_SparrowBow"]}

    def test_the_cards_controls_land_on_the_held_weapons_controls(self):
        self.use(FakeEquip({("|rig|root", "L"): "Sparrow_Bow"}), self.TREE)
        pairs, notes = W.matched({"weapons": [BOW]}, [Ref("|rig|root", "Manny_Rig")])
        self.assertEqual([path.rsplit("|", 1)[-1] for _r, path in pairs],
                         ["Sparrow_Bow_weapon", "ns:String_CTRL"])
        self.assertEqual(notes, [])

    def test_a_target_without_the_weapon_is_named(self):
        self.use(FakeEquip({}), self.TREE)
        pairs, notes = W.matched({"weapons": [BOW]}, [Ref("|rig|root", "Manny_Rig")])
        self.assertEqual(pairs, [])
        self.assertEqual(notes, ["Manny_Rig's left hand holds no Sparrow Bow - its controls not keyed"])

    def test_a_control_the_weapon_lacks_is_named(self):
        card = dict(BOW, controls=BOW["controls"] + [{"name": "Arrow_CTRL", "attrs": {"rx": 1}}])
        self.use(FakeEquip({("|rig|root", "L"): "Sparrow_Bow"}), self.TREE)
        _pairs, notes = W.matched({"weapons": [card]}, [Ref("|rig|root", "Manny_Rig")])
        self.assertEqual(notes, ["Sparrow Bow has no control Arrow_CTRL"])

    def test_mirrored_reads_the_other_hand_and_says_so(self):
        self.use(FakeEquip({("|rig|root", "R"): "Sparrow_Bow"}), self.TREE)
        pairs, notes = W.matched({"weapons": [BOW]}, [Ref("|rig|root", "M")], mirror=True)
        self.assertEqual(len(pairs), 2)
        self.assertEqual(notes, [])


class Capture(Case):

    def test_a_held_weapons_controls_are_read_without_its_place(self):
        self.use(FakeEquip({("|rig|root", "L"): "Sparrow_Bow"}), Matched.TREE)
        W.cmds.ls = lambda node, long=False: [node]
        read = lambda nodes: [{"name": n.rsplit("|", 1)[-1].split(":")[-1],
                               "attrs": {"translateX": 1.0, "draw": 0.3}} for n in nodes]
        out = W.capture(Ref("|rig|root", "M"), read)
        self.assertEqual([(w["key"], w["hand"]) for w in out], [("Sparrow_Bow", "L")])
        self.assertEqual(out[0]["controls"][0]["attrs"], {"draw": 0.3})        # marked: no place
        self.assertEqual(out[0]["controls"][1]["attrs"], {"translateX": 1.0, "draw": 0.3})

    def test_a_plain_weapon_keeps_its_key_and_hand_alone(self):
        self.use(FakeEquip({("|rig|root", "R"): "LongSword_02"}))
        read = lambda nodes: [{"name": "LongSwordMesh", "attrs": {"rotateX": 0.0}}]
        out = W.capture(Ref("|rig|root", "M"), read)
        self.assertEqual(out, [{"key": "LongSword_02", "label": "Long Sword 02", "hand": "R",
                                "controls": []}])


if __name__ == "__main__":
    unittest.main()
