"""Prove the bow rig against the game (mayapy standalone, a fresh scene).

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/verify_bow_rig.py

2026-12-03, spec `2026-12-03-bow-rig-design.md`. The bow and arrow assets are imported the way Add
Weapon will (`bowrig.import_bow`), rigged under a plain weapon node, and checked against the game's
own `AS_BowRig_Draw` as `measure_bow_bend.py` read it (`measure_bow_bend.json`: every frame's
string offset and every limb bone's turn from its bind).
"""
import json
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

from maya_scenesetup import bowdata, bowrig  # noqa: E402

FAILED = []
COUNT = [0]


def gate(ok, text, detail=""):
    COUNT[0] += 1
    print("{0} {1:02d} {2}{3}".format("PASS" if ok else "FAIL", COUNT[0], text,
                                      " - " + detail if detail else ""))
    if not ok:
        FAILED.append(COUNT[0])


def local(node):
    return om.MMatrix(cmds.xform(node, query=True, matrix=True, objectSpace=True))


def world(node):
    return om.MMatrix(cmds.getAttr(node + ".worldMatrix[0]"))


def euler(m):
    e = om.MTransformationMatrix(m).rotation()
    return [math.degrees(v) for v in (e.x, e.y, e.z)]


def rel(node, bind):
    return euler(local(node) * bind.inverse())


def angle_between(a, b):
    return math.degrees(om.MVector(*a).angle(om.MVector(*b)))


def main():
    cmds.file(new=True, force=True)
    before = set(cmds.ls())
    data = json.load(open(os.path.join(HERE, "measure_bow_bend.json")))
    ns = bowrig.free_namespace()
    bow_root, arrow = bowrig.import_bow(os.path.join(PLUGIN, "assets", "Sparrow_Bow.fbx").replace("\\", "/"),
                                        os.path.join(PLUGIN, "assets", "Sparrow_Arrow.fbx").replace("\\", "/"),
                                        ns)
    weapon = cmds.ls(cmds.createNode("transform", name=ns + ":Bow_CTRL"), long=True)[0]
    bind = {n: local(bowrig.joint(ns, n)) for n in bowdata.JOINTS}
    top, mid = bowrig.joint(ns, "bow_string_top"), bowrig.joint(ns, "bow_string_mid")
    toward = (om.MPoint(cmds.xform(mid, q=True, ws=True, t=True))
              - om.MPoint(cmds.xform(top, q=True, ws=True, t=True))) * world(top).inverse()
    toward = toward.normal()          # the string's direction in its top end's own bind frame
    rig = bowrig.build(weapon, bow_root, arrow, ns)
    j = rig["joints"]
    string = rig["string"]

    # 1
    names = ("weapon", "string", "limb_top", "limb_bot", "arrow", "rest", "arrow_mesh", "mesh")
    gate(all(cmds.objExists(rig[k]) for k in names), "build returns every control",
         ", ".join(k.split("|")[-1] for k in (rig[n] for n in names)))

    # 2
    worst = max(abs(v) for n in bowdata.LIMBS for v in rel(j[n], bind[n]))
    gate(worst < 1e-3, "draw 0: every limb bone at its bind", "{0:.5f} deg".format(worst))

    # 3
    worst, at = 0.0, None
    for row in data["frames"]:
        cmds.setAttr(string + ".translate", *row["delta"])
        for n in bowdata.LIMBS:
            err = max(abs(a - b) for a, b in zip(rel(j[n], bind[n]), row[n]))
            if err > worst:
                worst, at = err, (row["frame"], n)
    gate(worst < 0.5, "the game's 76 Draw frames: every limb bone within 0.5 deg",
         "worst {0:.4f} deg at {1}".format(worst, at))
    cmds.setAttr(string + ".translate", 0, 0, 0)

    # 4
    cmds.setAttr(weapon + ".draw", 1.0)
    t = cmds.getAttr(j["bow_string_mid"] + ".translate")[0]
    want = [a + b for a, b in zip(bowdata.BIND_MID, bowdata.FULL_DRAW)]
    miss = max(abs(a - b) for a, b in zip(t, want))
    gate(miss < 0.01, "draw 1: the string centre at the game's full draw", "{0:.5f} cm".format(miss))
    full_top = rel(j["bow_shaft_top_01"], bind["bow_shaft_top_01"])[0]
    gate(abs(full_top - (-11.93)) < 0.1, "draw 1: top limb 01 bends as the game's full draw",
         "{0:.3f} deg".format(full_top))

    # 5
    cmds.setAttr(weapon + ".autoBend", 0.0)
    worst = max(abs(v) for n in bowdata.LIMBS for v in rel(j[n], bind[n]))
    gate(worst < 1e-3, "autoBend 0: straight limbs at full draw", "{0:.5f} deg".format(worst))

    # 6
    cmds.setAttr(rig["limb_top"] + ".rotateX", -5.0)
    turns = [rel(j[n], bind[n])[0] for n in bowdata.TOP]
    bottom = max(abs(v) for n in bowdata.BOTTOM for v in rel(j[n], bind[n]))
    gate(all(abs(v + 5.0 / 3.0) < 1e-3 for v in turns) and bottom < 1e-3,
         "LimbTop_FK -5: each top bone -1.667, the bottom untouched",
         ", ".join("{0:.4f}".format(v) for v in turns))
    cmds.setAttr(rig["limb_top"] + ".rotateX", 0.0)
    cmds.setAttr(weapon + ".autoBend", 1.0)

    # 7  the string's top end points where the game's does at full draw (its roll is invisible)
    game = data["frames"][-1]["bow_string_top"]
    ours = rel(j["bow_string_top"], bind["bow_string_top"])
    game_m = om.MEulerRotation(*[math.radians(v) for v in game]).asMatrix()
    ours_m = om.MEulerRotation(*[math.radians(v) for v in ours]).asMatrix()
    off = math.degrees((toward * game_m).angle(toward * ours_m))
    gate(off < 1.5, "stringAim 1: the top string end points as the game's within 1.5 deg",
         "{0:.3f} deg (ours {1}, game {2})".format(off, [round(v, 2) for v in ours], game))
    cmds.setAttr(weapon + ".stringAim", 0.0)
    rest_turn = max(abs(v) for v in rel(j["bow_string_top"], bind["bow_string_top"]))
    gate(rest_turn < 1e-3, "stringAim 0: the string end at its bind", "{0:.5f} deg".format(rest_turn))
    cmds.setAttr(weapon + ".stringAim", 1.0)

    # 8
    base_inv = world(j["bow_base"]).inverse()
    misses = []
    for amount in (0.0, 0.5, 1.0):
        cmds.setAttr(weapon + ".draw", amount)
        nock = world(j["arrow_nock"]) * base_inv
        origin = om.MVector(nock[12], nock[13], nock[14])
        axis = om.MVector(nock[8], nock[9], nock[10]).normal()
        offset = om.MVector(*bowdata.REST_POINT) - origin
        misses.append((offset - axis * (offset * axis)).length())
    gate(max(misses) < 0.05, "arrowRest 1: the arrow's axis through R at draw 0, 0.5, 1",
         ", ".join("{0:.4f}".format(m) for m in misses))
    nock_w, ctrl_w = world(j["arrow_nock"]), world(rig["arrow"])
    lie = math.degrees(om.MVector(nock_w[8], nock_w[9], nock_w[10]).angle(om.MVector(ctrl_w[8], ctrl_w[9], ctrl_w[10])))
    gate(lie < 0.01, "the arrow control's line lies on the arrow (draw 1)", "{0:.5f} deg".format(lie))
    nock = world(j["arrow_nock"]) * base_inv
    roll = math.degrees(om.MVector(nock[0], nock[1], nock[2]).angle(om.MVector(*bowdata.ARROW_ACROSS)))
    gate(roll < 2.0, "full draw: the fletching rolled as the game's (X across the bow)", "{0:.3f} deg".format(roll))
    cmds.setAttr(weapon + ".arrowRest", 0.0)
    cmds.setAttr(rig["arrow"] + ".rotateZ", 30.0)
    a = om.MTransformationMatrix(world(j["arrow_nock"])).rotation(asQuaternion=True)
    b = om.MTransformationMatrix(world(rig["arrow"])).rotation(asQuaternion=True)
    diff = math.degrees(2 * math.acos(min(1.0, abs(sum(x * y for x, y in zip(a, b))))))
    gate(diff < 0.01, "arrowRest 0: the arrow turns with Arrow_CTRL alone", "{0:.5f} deg".format(diff))
    cmds.setAttr(rig["arrow"] + ".rotateZ", 0.0)
    cmds.setAttr(weapon + ".arrowRest", 1.0)
    cmds.setAttr(weapon + ".draw", 0.5)

    # 9  the skin follows the bones once, not twice
    shape = cmds.listRelatives(rig["mesh"], shapes=True, noIntermediate=True, fullPath=True)[0]
    fn = om.MFnMesh(om.MSelectionList().add(shape).getDagPath(0))
    tip = om.MPoint(cmds.xform(j["bow_string_top"], q=True, ws=True, t=True))
    points = fn.getPoints(om.MSpace.kWorld)
    index = min(range(len(points)), key=lambda i: (points[i] - tip).length())
    before_local = points[index] * world(j["bow_string_top"]).inverse()
    cmds.setAttr(weapon + ".translate", 50.0, 20.0, -10.0)
    cmds.setAttr(weapon + ".rotate", 30.0, 45.0, 10.0)
    after_local = fn.getPoints(om.MSpace.kWorld)[index] * world(j["bow_string_top"]).inverse()
    drift = (after_local - before_local).length()
    gate(drift < 0.01, "moving the weapon: the skin rides its bones once", "{0:.5f} cm".format(drift))

    # 10
    a, b = world(rig["arrow_mesh"]), world(j["arrow_nock"])
    off = max(abs(a[i] - b[i]) for i in range(16))
    gate(off < 1e-3, "the arrow mesh sits on arrow_nock", "{0:.6f}".format(off))

    # 11
    gate(bowrig.is_rigged_root(j["bow_base"]) and not bowrig.is_rigged_root(rig["string"]),
         "bow_base carries the rigged-weapon marker")

    # 12
    bowrig.remove(ns)
    left = sorted(set(cmds.ls()) - before)
    gate(not left and not cmds.namespace(exists=":" + ns), "remove: nothing left, no namespace",
         ", ".join(left[:8]))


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
