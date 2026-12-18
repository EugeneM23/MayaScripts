"""verify_poselib_weapons.py - the Pose Library's cards with the weapons in the hands (2026-12-08),
in mayapy standalone with a scratch MAYA_APP_DIR:

    $env:MAYA_APP_DIR = "<a scratch folder>"
    & 'C:/Program Files/Autodesk/Maya2027/bin/mayapy.exe' verify_poselib_weapons.py <out.txt>

A Manny_Rig (A) holds the Sparrow Bow in its left hand, its Draw keyed 0 -> 1 over 0..10 and its top
limb turned 15 deg at 10. Saved at 10 with «With weapons» a pose card names the bow, the hand, its
controls' values (the bow's own place in the hand left out); without it, no weapons. The card onto:
B, empty hands - the bow added into its left hand, Draw 1, the limb 15, weapon_l in the hand where A's
stands; C, a Long Sword in its left hand - replaced by the bow; B again with Draw moved - no second bow,
Draw back to 1, and ONE Ctrl+Z undoes it; D mirrored - the bow into its RIGHT hand. An animation card
of A over 0..10 through the disk onto E: the bow added, Draw on A's at 0, 5 and 10. Dropped on the
floor: a new Manny_Rig there holding the bow.

Spec: docs/superpowers/specs/2026-12-08-pose-library-weapons-design.md
"""

import collections
import io
import os
import sys
import tempfile
import traceback

import maya.standalone
maya.standalone.initialize(name="python")

import maya.api.OpenMaya as om  # noqa: E402
import maya.cmds as cmds  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
PLUGIN = os.path.normpath(os.environ.get("POSELIB_PLUGIN") or
                          os.path.join(HERE, "..", "..", "..", "SkeldarAnim"))
sys.path.insert(0, PLUGIN)
for _plugin in ("matrixNodes", "quatNodes", "fbxmaya"):
    cmds.loadPlugin(_plugin, quiet=True)
cmds.currentUnit(time="ntsc")
cmds.undoInfo(state=True, infinity=True)
cmds.autoKeyframe(state=False)

import maya_rigs  # noqa: E402
from maya_scenesetup import catalog, character, equip  # noqa: E402
from maya_poselib import animapply, animcapture, capture, store  # noqa: E402
from maya_poselib import apply as ap  # noqa: E402
from maya_poselib import weapons as W  # noqa: E402

OUT = io.open(sys.argv[1], "w", encoding="utf-8") if len(sys.argv) > 1 else None
RESULTS = []
Ref = collections.namedtuple("Ref", "root label")
BOW = "Sparrow_Bow"


def say(*parts):
    line = " ".join(str(p) for p in parts)
    print(line)
    if OUT is not None:
        OUT.write(line + "\n")
        OUT.flush()


def gate(name, ok, value=""):
    RESULTS.append(bool(ok))
    say("%s %s %s" % ("PASS" if ok else "FAIL", name, value))
    return bool(ok)


def go(t):
    cmds.currentTime(t, update=True)


def add():
    before = set(r.namespace for r in maya_rigs.rigs())
    character.add_character(catalog.character_by_key("Manny_Rig"))
    cmds.select(clear=True)
    return [r for r in maya_rigs.rigs() if r.namespace not in before][0]


def held(rig, hand):
    weapon, where = equip.occupant(rig.skeleton_root, hand)
    return (weapon, equip._key(weapon)) if weapon and where == "hand" else (None, "")


def bow_controls(rig, hand="L"):
    weapon, key = held(rig, hand)
    assert key == BOW, "no bow in %s's %s hand" % (rig.namespace, hand)
    return weapon, W.controls_by_name(weapon)


def bows():
    return len([n for n in cmds.namespaceInfo(":", listOnlyNamespaces=True) or [] if BOW in n])


def hand_rel(rig, hand):
    """weapon_<hand> in hand_<hand>'s frame."""
    ns = rig.namespace + ":" if rig.namespace else ""
    w = om.MMatrix(cmds.getAttr(ns + "weapon_" + hand.lower() + ".worldMatrix[0]"))
    h = om.MMatrix(cmds.getAttr(ns + "hand_" + hand.lower() + ".worldMatrix[0]"))
    return w * h.inverse()


def diff(a, b):
    return max(abs(x - y) for x, y in zip(a, b))


def main():
    cmds.file(new=True, force=True)
    A = add()
    say("A", A.namespace, equip.to_hand(A.skeleton_root, "L", catalog.by_key(BOW)))
    bow, controls = bow_controls(A)
    say("bow controls", list(controls))
    limb = controls.get("LimbTop_FK")
    cmds.setKeyframe(controls["String_CTRL"] + ".draw", time=0, value=0.0)
    cmds.setKeyframe(controls["String_CTRL"] + ".draw", time=10, value=1.0)
    cmds.setKeyframe(limb + ".rotateX", time=0, value=0.0)
    cmds.setKeyframe(limb + ".rotateX", time=10, value=15.0)
    go(10)
    a_rel = hand_rel(A, "L")

    data, note = capture.build_pose([A.main], weapons=True)
    say("pose:", note)
    weapons = data.get("weapons") or []
    gate("1 the card names the bow in the left hand",
         [(w["key"], w["hand"]) for w in weapons] == [(BOW, "L")], weapons and weapons[0]["key"])
    records = dict((r["name"], r) for r in (weapons[0]["controls"] if weapons else []))
    marked = records.get(bow.rsplit("|", 1)[-1].split(":")[-1]) or {}
    gate("2 its controls' values, the bow's place in the hand left out",
         abs(records.get("String_CTRL", {}).get("attrs", {}).get("draw", -1) - 1.0) < 1e-6
         and "translateX" not in marked.get("attrs", {})
         and abs(records.get("LimbTop_FK", {}).get("attrs", {}).get("rotateX", -1) - 15.0) < 1e-6,
         sorted(marked.get("attrs", {})))
    plain, _n = capture.build_pose([A.main])
    gate("3 without the chip a card holds no weapons", "weapons" not in plain)

    go(0)
    B = add()
    ok, line = ap.apply_onto(data, B.skeleton_root)
    say("B:", line)
    bb, bc = bow_controls(B)
    go(0)
    gate("4 an empty hand gets the bow, its Draw and limb on the card's",
         abs(cmds.getAttr(bc["String_CTRL"] + ".draw") - 1.0) < 1e-6
         and abs(cmds.getAttr(bc["LimbTop_FK"] + ".rotateX") - 15.0) < 1e-4,
         "draw %.4f limb %.4f" % (cmds.getAttr(bc["String_CTRL"] + ".draw"),
                                  cmds.getAttr(bc["LimbTop_FK"] + ".rotateX")))
    gate("5 the line says the bow was added", "Sparrow Bow into" in line)
    gate("6 weapon_l in the hand where A's stands", diff(hand_rel(B, "L"), a_rel) < 1e-3,
         "%.6f" % diff(hand_rel(B, "L"), a_rel))

    C = add()
    equip.to_hand(C.skeleton_root, "L", catalog.by_key("LongSword_02"))
    ok, line = ap.apply_onto(data, C.skeleton_root)
    say("C:", line)
    gate("7 another weapon in that hand is replaced",
         held(C, "L")[1] == BOW and "replaced Long Sword" in line, held(C, "L")[1])

    count = bows()
    cmds.setAttr(bc["String_CTRL"] + ".draw", 0.2)
    cmds.setKeyframe(bc["String_CTRL"] + ".draw", time=0, value=0.2)
    go(0)
    ok, line = ap.apply_onto(data, B.skeleton_root)   # no time change before the undo: trap 222
    gate("8 a target already holding the bow gets no second one, Draw on the card's",
         bows() == count and abs(cmds.getAttr(bc["String_CTRL"] + ".draw") - 1.0) < 1e-6,
         "bows %d -> %d draw %.4f" % (count, bows(), cmds.getAttr(bc["String_CTRL"] + ".draw")))
    cmds.undo()
    go(1)
    go(0)
    gate("9 one Ctrl+Z puts its Draw back", abs(cmds.getAttr(bc["String_CTRL"] + ".draw") - 0.2) < 1e-6,
         "%.4f" % cmds.getAttr(bc["String_CTRL"] + ".draw"))

    D = add()
    ok, line = ap.apply(data, [D.main], mirror=True)
    say("D:", line)
    gate("10 mirrored the bow goes into the right hand",
         held(D, "R")[1] == BOW and held(D, "L")[1] == "", (held(D, "R")[1], held(D, "L")[1]))

    header, frames, note = animcapture.build_animation([A.main], start=0, end=10, weapons=True)
    say("anim:", note)
    library = tempfile.mkdtemp(prefix="poselib_weapons_")
    path = store.write(library, "", "Draw", header, frames=frames)
    read, read_frames = store.read(path), store.read_frames(path)
    gate("11 the animation card through the disk keeps the bow",
         [(w["key"], w["hand"]) for w in read.get("weapons") or []] == [(BOW, "L")])
    E = add()
    go(0)
    ok, line = animapply.apply_onto(read, read_frames, E.skeleton_root)
    say("E:", line)
    eb, _ec = bow_controls(E)
    worst = 0.0
    for t in (0, 5, 10):
        go(t)
        a_draw = cmds.getAttr(controls["String_CTRL"] + ".draw")
        worst = max(worst, abs(cmds.getAttr(_ec["String_CTRL"] + ".draw") - a_draw))
    gate("12 the animation adds the bow and its Draw plays A's", worst < 1e-4, "%.6f" % worst)

    go(0)
    before = set(r.namespace for r in maya_rigs.rigs())
    ok, line = ap.drop_floor(data, (300.0, 0.0, 0.0))
    say("floor:", line)
    new = [r for r in maya_rigs.rigs() if r.namespace not in before]
    gate("13 dropped on the floor: a new rig holding the bow",
         bool(new) and held(new[0], "L")[1] == BOW, new and held(new[0], "L")[1])


try:
    main()
except Exception:                                            # noqa: BLE001
    say(traceback.format_exc())
    RESULTS.append(False)
say("SUMMARY %d of %d gates failed" % (RESULTS.count(False), len(RESULTS)))
if OUT is not None:
    OUT.close()
os._exit(0 if all(RESULTS) else 1)
