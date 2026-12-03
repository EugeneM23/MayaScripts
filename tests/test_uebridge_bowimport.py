"""bowimport: the bow's game clip after a character's landing, every seam faked (2026-12-03)."""
import unittest
from unittest import mock

from maya_uebridge import bowimport, records


class AfterLanding(unittest.TestCase):

    def setUp(self):
        self.seen = []
        bowimport.forget_unreachable()
        self.addCleanup(bowimport.forget_unreachable)

    def asks(self, found=("|r|Sparrow_Bow:Bow_CTRL", ""), added=("|r|Sparrow_Bow:Bow_CTRL", "added it", ""), **over):
        asks = {
            "find_bow": lambda root: self.seen.append(("find_bow", root)) or found,
            "add_bow": lambda root: self.seen.append(("add_bow", root)) or added,
            "fetch": lambda record: self.seen.append(("fetch", record)) or ("C:/t/AS_BowRig_Draw.fbx", 30.0),
            "apply": lambda weapon, ref, name, clip_fps=None, start=None: self.seen.append(
                ("apply", weapon, ref, name, clip_fps, start)) or {
                    "first": 0.0, "last": 75.0,
                    "worst": {"limbs": 0.03, "string": 0.0, "ends": 1.4, "arrow": 1.2, "spread": 0.0}},
        }
        asks.update(over)
        return asks

    def land(self, name="AS_Bow_Draw", **over):
        return bowimport.after_landing(name, "|Manny:root", 0.0, self.asks(**over))

    def order(self):
        return [s[0] for s in self.seen]

    def test_no_pair_touches_nothing(self):
        self.assertEqual(self.land("walk"), "")
        self.assertEqual(self.seen, [])

    def test_the_pair_lands_on_the_bow(self):
        line = self.land()
        self.assertEqual(self.order(), ["find_bow", "fetch", "apply"])
        record = self.seen[1][1]
        self.assertEqual((record.name, record.package),
                         ("AS_BowRig_Draw", "/Game/Prototype/Weapons/Bow/Animation/Bow/AS_BowRig_Draw"))
        self.assertFalse(records.is_montage(record))
        self.assertEqual(self.seen[2][1:], ("|r|Sparrow_Bow:Bow_CTRL", "C:/t/AS_BowRig_Draw.fbx",
                                            "AS_BowRig_Draw", 30.0, 0.0))
        self.assertEqual(line, "bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within "
                               "0.03 deg, string 0.00 cm, string ends 1.40 deg, arrow tip 1.20 cm off the game")

    def test_a_montage_asks_for_the_bow_montage_in_its_slot(self):
        self.land("AM_Bow_Shot_UpperBody")
        record = self.seen[1][1]
        self.assertTrue(records.is_montage(record))
        self.assertEqual(records.montage_slot(record), "DefaultSlot")
        self.assertEqual(record.package, "/Game/Prototype/Weapons/Bow/Animation/Bow/AM_BowRig_Shot")

    def test_a_bow_is_added_only_after_the_fetch_and_said_first(self):
        line = self.land(found=(None, ""), added=("|r|Sparrow_Bow:Bow_CTRL", "Sparrow Bow into Manny's left hand", ""))
        self.assertEqual(self.order(), ["find_bow", "fetch", "add_bow", "apply"])
        self.assertTrue(line.startswith("Sparrow Bow into Manny's left hand  |  bow: AS_BowRig_Draw on"), line)

    def test_a_refusal_fetches_nothing(self):
        why = "Sparrow Bow is in the right hand - the game's bow clips are for the left"
        self.assertEqual(self.land(found=(None, why)), "bow: " + why)
        self.assertEqual(self.order(), ["find_bow"])

    def test_a_failed_fetch_is_said_and_adds_nothing(self):
        def boom(record):
            raise RuntimeError("no asset at /Game/.../AS_BowRig_Sprint\nmore")
        line = self.land("AS_Bow_Sprint_Overlay", found=(None, ""), fetch=boom)
        self.assertEqual(line, "bow: AS_BowRig_Sprint did not come from Unreal - no asset at /Game/.../AS_BowRig_Sprint")
        self.assertEqual(self.order(), ["find_bow"])

    def test_an_add_that_refuses_is_said(self):
        line = self.land(found=(None, ""), added=(None, "", "Sparrow Bow could not be added - why"))
        self.assertEqual(line, "bow: Sparrow Bow could not be added - why")
        self.assertNotIn("apply", self.order())

    def test_a_failed_apply_keeps_the_added_note(self):
        def boom(*args, **kwargs):
            raise RuntimeError("no keyed skeleton\nmore")
        line = self.land(found=(None, ""), added=("|r|Sparrow_Bow:Bow_CTRL", "Sparrow Bow into the left hand", ""),
                         apply=boom)
        self.assertEqual(line, "Sparrow Bow into the left hand  |  bow: failed - no keyed skeleton")

    def test_the_melee_sequence_carries_its_note(self):
        self.assertTrue(self.land("AS_Bow_Melee").endswith(
            "bow: AS_Bow_Melee's bow clip starts 4.8 frames early - import AM_Bow_Melee for the game's timing"))


class UnreachableEditor(unittest.TestCase):
    """With no editor answering, uelink waits 15 s per ask; the bow remembers it for a minute."""

    def setUp(self):
        bowimport.forget_unreachable()
        self.addCleanup(bowimport.forget_unreachable)
        self.now = [100.0]
        self.asked = []

    def land(self, error):
        def fetch(record):
            self.asked.append(record.name)
            raise error
        asks = {"find_bow": lambda root: ("|bow", ""), "fetch": fetch, "clock": lambda: self.now[0]}
        return bowimport.after_landing("AS_Bow_Draw", "|root", 0.0, asks)

    def test_no_editor_is_remembered_for_sixty_seconds(self):
        from maya_uebridge import uelink
        error = uelink.UeBridgeError(uelink.NO_EDITOR_MESSAGE)
        first = self.land(error)
        self.assertEqual(first, "bow: AS_BowRig_Draw did not come from Unreal - "
                                + uelink.NO_EDITOR_MESSAGE.splitlines()[0])
        self.now[0] += 59.0
        self.assertEqual(self.land(error), first)
        self.assertEqual(self.asked, ["AS_BowRig_Draw"])
        self.now[0] += 2.0
        self.land(error)
        self.assertEqual(self.asked, ["AS_BowRig_Draw", "AS_BowRig_Draw"])

    def test_no_engine_is_remembered_too(self):
        from maya_uebridge import uelink
        error = uelink.UeBridgeError(uelink.NO_ENGINE_MESSAGE)
        self.land(error)
        self.land(error)
        self.assertEqual(len(self.asked), 1)

    def test_an_asset_error_is_not_remembered(self):
        from maya_uebridge import uelink
        error = uelink.UeBridgeError("no asset at /Game/x")
        self.land(error)
        self.land(error)
        self.assertEqual(len(self.asked), 2)


class FindAndAddBow(unittest.TestCase):
    """`find_bow` and `add_bow` with the scene seams faked."""

    def setUp(self):
        import types
        from maya_scenesetup import catalog, connections, equip
        self.held = {"L": None, "R": None}
        self.rigged = set()
        self.to_hand_text = "Sparrow Bow into the left hand"
        saved = [(equip, "occupant", equip.occupant), (equip, "to_hand", equip.to_hand),
                 (connections, "weapon_label", connections.weapon_label),
                 (catalog, "by_key", catalog.by_key),
                 (bowimport, "_held_bow", bowimport._held_bow)]
        for owner, attr, value in saved:
            self.addCleanup(setattr, owner, attr, value)
        equip.occupant = lambda root, side: (self.held[side], "hand")
        connections.weapon_label = lambda weapon: "Sword"
        catalog.by_key = lambda key: types.SimpleNamespace(label="Sparrow Bow")
        bowimport._held_bow = lambda root, side: self.held[side] if self.held[side] in self.rigged else None
        self.to_hand_calls = []

        def to_hand(root, side, entry):
            self.to_hand_calls.append(side)
            if self.to_hand_text.startswith("refused"):
                return self.to_hand_text
            self.held["L"] = "|bow"
            self.rigged.add("|bow")
            return self.to_hand_text
        equip.to_hand = to_hand

    def test_the_left_bow_is_found_and_nothing_added(self):
        self.held["L"] = "|b"
        self.rigged.add("|b")
        self.assertEqual(bowimport.find_bow("|r"), ("|b", ""))
        self.assertEqual(self.to_hand_calls, [])

    def test_a_rigged_bow_in_the_right_hand_is_refused(self):
        self.held["R"] = "|b"
        self.rigged.add("|b")
        weapon, refusal = bowimport.find_bow("|r")
        self.assertIsNone(weapon)
        self.assertTrue(refusal)
        self.assertEqual(self.to_hand_calls, [])

    def test_no_bow_is_neither_found_nor_refused(self):
        self.held["L"] = "|sword"
        self.assertEqual(bowimport.find_bow("|r"), (None, ""))
        self.assertEqual(self.to_hand_calls, [])

    def test_an_empty_hand_gets_the_bow(self):
        self.assertEqual(bowimport.add_bow("|r"), ("|bow", "Sparrow Bow into the left hand", ""))

    def test_a_sword_in_the_left_hand_is_replaced_and_named(self):
        self.held["L"] = "|sword"
        weapon, added, refusal = bowimport.add_bow("|r")
        self.assertEqual((weapon, refusal), ("|bow", ""))
        self.assertEqual(added, "Sparrow Bow into the left hand - replaced Sword")

    def test_to_hand_refusing_leaves_the_sword_and_says_why(self):
        self.held["L"] = "|sword"
        self.to_hand_text = "refused: the hands ride it"
        weapon, added, refusal = bowimport.add_bow("|r")
        self.assertEqual((weapon, added), (None, ""))
        self.assertEqual(refusal, "Sparrow Bow could not be added - refused: the hands ride it")
        self.assertEqual(self.held["L"], "|sword")


class WithBow(unittest.TestCase):

    def setUp(self):
        self.chunks = []
        patcher = mock.patch.object(bowimport.cmds, "undoInfo", create=True,
                                    side_effect=lambda **k: self.chunks.append(k))
        patcher.start()
        self.addCleanup(patcher.stop)

    def test_the_bow_is_one_undo_chunk_closed_even_on_a_crash(self):
        def boom(root):
            raise RuntimeError("kaboom")
        bowimport.with_bow("l", "AS_Bow_Draw", "|root", 0.0, {"find_bow": boom})
        self.assertEqual(self.chunks, [{"openChunk": True, "chunkName": "UE bow clip"}, {"closeChunk": True}])

    def test_no_pair_opens_no_chunk(self):
        bowimport.with_bow("l", "walk", "|root", 0.0, {})
        self.assertEqual(self.chunks, [])

    def test_no_pair_is_the_line_itself(self):
        self.assertEqual(bowimport.with_bow("walk retargeted", "walk", "|root", 0.0, asks={}), "walk retargeted")

    def test_the_fragment_follows_the_line(self):
        asks = {"find_bow": lambda root: (None, "why")}
        self.assertEqual(bowimport.with_bow("Draw retargeted", "AS_Bow_Draw", "|root", 0.0, asks),
                         "Draw retargeted  |  bow: why")

    def test_a_crash_in_the_bow_half_keeps_the_characters_line(self):
        def boom(root):
            raise RuntimeError("kaboom")
        self.assertEqual(bowimport.with_bow("Draw retargeted", "AS_Bow_Draw", "|root", 0.0, {"find_bow": boom}),
                         "Draw retargeted  |  bow: failed - kaboom")
