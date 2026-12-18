"""Prove the rigged bow in the pipeline: Add Weapon on the plugin's own rig (mayapy standalone).

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/verify_bow_weapon.py

2026-12-03, spec `2026-12-03-bow-rig-design.md`: in the left hand the bow stands where the game's
`weapon_l_socket` puts it and drives `weapon_l`; in the right hand («а чего лук нельзя взять в
правую руку?») it stands as that placement's mirror and drives `weapon_r`; the UE bridge never takes
it for the character, and Remove leaves the scene as it was, either hand.
"""
import math
import os
import sys

import maya.standalone

maya.standalone.initialize(name="python")
import maya.api.OpenMaya as om  # noqa: E402
import maya.cmds as cmds  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
PLUGIN = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(HERE))), "SkeldarAnim")
sys.path.insert(0, PLUGIN)
for plugin in ("fbxmaya", "matrixNodes", "quatNodes"):
    cmds.loadPlugin(plugin, quiet=True)

from maya_overrig import active  # noqa: E402
from maya_scenesetup import (attach, bonedrive, bowdata, bowrig, catalog, character,  # noqa: E402
                             equip, skeleton, weaponspace)
from maya_uebridge import animexport  # noqa: E402

FAILED = []
COUNT = [0]


def gate(ok, text, detail=""):
    COUNT[0] += 1
    print("{0} {1:02d} {2}{3}".format("PASS" if ok else "FAIL", COUNT[0], text,
                                      " - " + detail if detail else ""))
    if not ok:
        FAILED.append(COUNT[0])


def world(node):
    return om.MMatrix(cmds.getAttr(node + ".worldMatrix[0]"))


def max_diff(a, b):
    return max(abs(a[i] - b[i]) for i in range(16))


def main():
    cmds.file(new=True, force=True)
    text = character.add_character(catalog.default_rig())
    root = skeleton.current_root()
    bone = skeleton.resolve_bone(root, "weapon_l")
    hand = attach.parent_bone(bone)
    gate(bool(root and bone and hand), "the rig added, weapon_l and its hand resolved",
         "{0} / {1}".format(bone, hand))
    before = set(cmds.ls())
    bone_before = world(bone)

    # 2
    bow = catalog.by_key("Sparrow_Bow")
    said = equip.to_hand(root, "L", bow)
    weapon = bonedrive.driving_weapon(bone)
    gate(bool(weapon) and weaponspace.holding_hand(weapon) == hand and "left" in said.lower()
         and cmds.getAttr(weapon + "." + bowrig.HAND_ATTR) == "L",
         "Add to the left hand: the bow drives weapon_l, held as L",
         "{0!r} -> {1}".format(said, weapon))
    if not weapon:
        return
    ns = attach.rigged_namespace(weapon)
    base = bowrig.joint(ns, "bow_base")

    # 3
    err = max_diff(world(weapon), world(bone))
    gate(err < 1e-4, "zero grip: Bow_CTRL stands exactly on weapon_l", "{0:.2e}".format(err))
    err = max_diff(bone_before, world(bone))
    gate(err < 1e-4, "weapon_l did not move when the bow arrived", "{0:.2e}".format(err))

    # 4  the bow's root at the game's socket
    q = bowdata.SOCKET_QUATERNION
    socket = om.MTransformationMatrix()
    socket.setRotation(om.MQuaternion(*q))
    socket.setTranslation(om.MVector(*bowdata.SOCKET_TRANSLATE), om.MSpace.kTransform)
    want = socket.asMatrix() * world(bone)
    err = max_diff(world(base), want)
    gate(err < 1e-3, "bow_base stands at weapon_l_socket x weapon_l", "{0:.2e}".format(err))

    # 5  where the hand ends up in the bow's space: Atone's bow plan measured hand_l at
    # (2.86, -7.68, -1.68) cm in bow_base space on the approved Full Draw 1P (Unreal's axes, so
    # +7.68 here). The rig's own weapon_l sits in the hand as that pose's does, not as the
    # skeleton's reference pose (bow_ue.json: 2.75 cm away) - and the socket lands it exactly.
    m = world(hand) * world(base).inverse()
    got = (m[12], m[13], m[14])
    game = (2.86, 7.68, -1.68)
    miss = math.sqrt(sum((a - b) ** 2 for a, b in zip(got, game)))
    gate(miss < 0.05, "hand_l in bow_base space where the game's approved Full Draw has it",
         "ours ({0:.3f}, {1:.3f}, {2:.3f}), game {3}, {4:.3f} cm".format(got[0], got[1], got[2], game, miss))

    # 6  the animator moves the bow: weapon_l follows
    cmds.setAttr(weapon + ".rotateZ", 25.0)
    cmds.setAttr(weapon + ".translateY", 4.0)
    err = max_diff(world(weapon), world(bone))
    gate(err < 1e-3, "moving Bow_CTRL: weapon_l follows it", "{0:.2e}".format(err))

    # 7  the skin rides once when the whole character moves
    skin = cmds.ls(ns + ":*", type="skinCluster")[0]
    shape = cmds.ls(cmds.skinCluster(skin, query=True, geometry=True)[0], long=True)[0]
    fn = om.MFnMesh(om.MSelectionList().add(shape).getDagPath(0))
    tip = bowrig.joint(ns, "bow_string_top")
    tip_at = om.MPoint(cmds.xform(tip, q=True, ws=True, t=True))
    points = fn.getPoints(om.MSpace.kWorld)
    index = min(range(len(points)), key=lambda i: (points[i] - tip_at).length())
    was = points[index] * world(tip).inverse()
    top = "|" + cmds.ls(root, long=True)[0].split("|")[1]      # the character's group, locked
    plugs = [top + "." + c + a for c in ("translate", "rotate") for a in "XYZ"] +         [top + ".translate", top + ".rotate"]
    was_locked = [p for p in plugs if cmds.getAttr(p, lock=True)]
    for plug in was_locked:
        cmds.setAttr(plug, lock=False)
    cmds.setAttr(top + ".translate", 120.0, 0.0, 40.0)
    cmds.setAttr(top + ".rotateY", 70.0)
    now = fn.getPoints(om.MSpace.kWorld)[index] * world(tip).inverse()
    moved = (om.MPoint(cmds.xform(tip, q=True, ws=True, t=True)) - tip_at).length()
    gate((now - was).length() < 0.01 and moved > 50.0,
         "moving the character: the bow's skin rides its bones once",
         "{0:.5f} cm off its bone, the bone moved {1:.1f} cm".format((now - was).length(), moved))
    cmds.setAttr(top + ".translate", 0.0, 0.0, 0.0)
    cmds.setAttr(top + ".rotateY", 0.0)
    for plug in was_locked:
        cmds.setAttr(plug, lock=True)

    # 8  the bridge never takes the bow for the character
    cmds.select(weapon)
    picked = animexport.resolve_root()
    gate(picked.split("|")[-1].split(":")[-1] != "bow_base",
         "Bow_CTRL selected: the export target is the character, not the bow", picked)
    cmds.select(clear=True)
    gate(all("bow_base" not in r for r in active.character_roots()),
         "the bow is not one more character", ", ".join(r.split("|")[-1] for r in active.character_roots()))

    # 9
    said = equip.take_off(root, "L")
    # What any weapon leaves, by design: the palette's shared shader (reused by the next weapon of
    # that colour) and weapon_l's own track, baked back from the moves gate 7 gave the bow.
    left = sorted(n for n in set(cmds.ls()) - before
                  if not n.startswith(("skeldarColour_", "materialInfo", "weapon_l_")))
    constraints = cmds.listRelatives(bone, type="constraint") or []
    gate(not cmds.namespace(exists=":" + ns) and not left and not constraints,
         "Remove: no namespace, no node left, weapon_l free", "{0!r} {1}".format(said, left))

    # ---- the right hand: the mirror of the game's placement, on a fresh rig - gate 7 moved the left
    # bow and its Remove baked that move back onto weapon_l, which the mirror reads (grips.sockets)
    cmds.file(new=True, force=True)
    character.add_character(catalog.default_rig())
    root = skeleton.current_root()
    before = set(cmds.ls())
    bone_r = skeleton.resolve_bone(root, "weapon_r")
    hand_r = attach.parent_bone(bone_r)
    said = equip.to_hand(root, "R", bow)
    weapon = bonedrive.driving_weapon(bone_r)
    gate(bool(weapon) and weaponspace.holding_hand(weapon) == hand_r and "right" in said.lower()
         and cmds.getAttr(weapon + "." + bowrig.HAND_ATTR) == "R",
         "Add to the right hand: the bow drives weapon_r, held as R", "{0!r} -> {1}".format(said, weapon))
    if not weapon:
        return
    ns = attach.rigged_namespace(weapon)
    base = bowrig.joint(ns, "bow_base")
    err = max_diff(world(weapon), world(bone_r))
    gate(err < 1e-4, "zero grip: Bow_CTRL stands exactly on weapon_r", "{0:.2e}".format(err))
    m = world(hand_r) * world(base).inverse()
    got = (m[12], m[13], m[14])
    want = (-2.86, 7.68, -1.68)            # the left hand's place, across the bow's plane
    miss = math.sqrt(sum((a - b) ** 2 for a, b in zip(got, want)))
    gate(miss < 0.05, "hand_r in bow_base space: the mirror of where the left hand holds it",
         "ours ({0:.3f}, {1:.3f}, {2:.3f}), want {3}, {4:.3f} cm".format(got[0], got[1], got[2], want, miss))
    det = om.MTransformationMatrix(world(base)).scale(om.MSpace.kWorld)
    gate(min(det) > 0.999 and max(det) < 1.001 and world(base).det4x4() > 0,
         "the right-hand bow is turned, not reflected (a proper frame, scale 1)",
         "scale {0}, det {1:.4f}".format([round(v, 4) for v in det], world(base).det4x4()))
    cmds.setAttr(bowrig.parts(weapon)["string"] + ".draw", 0.5)
    nock = world(bowrig.joint(ns, "arrow_nock")) * world(base).inverse()
    origin = om.MVector(nock[12], nock[13], nock[14])
    axis = om.MVector(nock[8], nock[9], nock[10]).normal()
    rest = om.MVector(-bowdata.REST_POINT[0], bowdata.REST_POINT[1], bowdata.REST_POINT[2])
    offset = rest - origin
    miss = (offset - axis * (offset * axis)).length()
    gate(miss < 0.05, "right hand: the arrow rests on the other side of the riser (R mirrored)",
         "{0:.4f} cm".format(miss))
    cmds.setAttr(bowrig.parts(weapon)["string"] + ".draw", 0.0)
    cmds.setAttr(weapon + ".rotateY", 12.0)
    err = max_diff(world(weapon), world(bone_r))
    gate(err < 1e-3, "moving the right-hand Bow_CTRL: weapon_r follows it", "{0:.2e}".format(err))
    said = equip.take_off(root, "R")
    left = sorted(n for n in set(cmds.ls()) - before
                  if not n.startswith(("skeldarColour_", "materialInfo", "weapon_l_", "weapon_r_")))
    gate(not cmds.namespace(exists=":" + ns) and not left and not (cmds.listRelatives(bone_r, type="constraint") or []),
         "Remove from the right hand: no namespace, no node left, weapon_r free", "{0!r} {1}".format(said, left))


try:
    main()
except Exception:
    import traceback
    traceback.print_exc()
    FAILED.append("exception")
finally:
    print("{0} of {1} gates failed".format(len(FAILED), COUNT[0]))
    sys.stdout.flush()
    maya.standalone.uninitialize()
    os._exit(1 if FAILED else 0)
