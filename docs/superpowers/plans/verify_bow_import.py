"""Prove the game's bow clips solve onto the rigged bow's controls (mayapy standalone).

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/verify_bow_import.py <out folder>

2026-12-03, spec `2026-12-03-bow-import-design.md`. A bow is rigged where a hand would hold it, and
`bowimport.apply_clip` puts the game's AS_BowRig_Draw, _FullDraw and _Ready (sources/weapons/bow/) on it.
Every frame: the limb bones within 0.5 deg of the game's, the string centre within 0.1 cm, the arrow's
axis through R; the switches untouched; the clip's skeleton gone. Then the round trip: the solved bow
exported by `bowpair.export_bow` and read back beside the game's file, joint by joint.

With --live the pairs come from the RUNNING Atone editor through the bridge's own export funnel
(`window._export_from_editor`, via `bowimport._editor_fetch`) instead: AS_BowRig_Draw and the montage
AM_BowRig_Draw, each solved onto a freshly rigged bow. Nothing is saved in the project.
"""
import math
import os
import sys
import traceback

LIVE = "--live" in sys.argv
if LIVE:
    sys.argv.remove("--live")
    os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")    # the bridge's window module imports Qt

import maya.standalone

maya.standalone.initialize(name="python")
import maya.api.OpenMaya as om  # noqa: E402
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))      # docs/superpowers/plans -> the repo
PLUGIN = os.path.join(REPO, "SkeldarAnim")
SRC = os.path.join(REPO, "sources", "weapons", "bow").replace("\\", "/")
sys.path.insert(0, PLUGIN)
for plugin in ("fbxmaya", "matrixNodes", "quatNodes"):
    cmds.loadPlugin(plugin, quiet=True)

from maya_scenesetup import bowdata, bowrig, bonedrive, catalog, character, equip, skeleton  # noqa: E402
from maya_uebridge import bowimport, bowpair  # noqa: E402

OUT = sys.argv[1] if len(sys.argv) > 1 else HERE
FAILED = []
COUNT = [0]


def gate(ok, text, detail=""):
    COUNT[0] += 1
    print("{0} {1:02d} {2}{3}".format("PASS" if ok else "FAIL", COUNT[0], text,
                                      " - " + detail if detail else ""))
    if not ok:
        FAILED.append(COUNT[0])


def rigged_bow():
    cmds.file(new=True, force=True)
    cmds.currentUnit(time="ntsc")
    ns = bowrig.free_namespace()
    bow_root, arrow = bowrig.import_bow(os.path.join(PLUGIN, "assets", "Sparrow_Bow.fbx").replace("\\", "/"),
                                        os.path.join(PLUGIN, "assets", "Sparrow_Arrow.fbx").replace("\\", "/"),
                                        ns)
    weapon = cmds.ls(cmds.createNode("transform", name=ns + ":Bow_CTRL"), long=True)[0]
    cmds.setAttr(weapon + ".translate", 30.0, 100.0, -20.0)     # a held bow is never at the origin
    cmds.setAttr(weapon + ".rotate", 10.0, 70.0, -5.0)
    rig = bowrig.build(weapon, bow_root, arrow, ns)
    return weapon, rig


def arrow_miss(rig):
    """The arrow's axis from R, cm, at the current frame."""
    base = om.MMatrix(cmds.getAttr(rig["joints"]["bow_base"] + ".worldMatrix[0]"))
    nock = om.MMatrix(cmds.getAttr(rig["joints"]["arrow_nock"] + ".worldMatrix[0]")) * base.inverse()
    origin = om.MVector(nock[12], nock[13], nock[14])
    axis = om.MVector(nock[8], nock[9], nock[10]).normal()
    offset = om.MVector(*bowdata.REST_POINT) - origin
    return (offset - axis * (offset * axis)).length()


def solve_one(clip, start=None):
    weapon, rig = rigged_bow()
    held = [s[0] for s in bowrig.SWITCHES]
    switches = [cmds.getAttr(weapon + "." + a) for a in held]
    result = bowimport.apply_clip(weapon, "{0}/{1}.fbx".format(SRC, clip), clip, clip_fps=30.0, start=start)
    worst = result["worst"]
    gate(worst["limbs"] < 0.5, clip + ": every limb bone within 0.5 deg of the game's, every frame",
         "{0:.4f} deg (spread {1:.4f})".format(worst["limbs"], worst["spread"]))
    gate(worst["string"] < 0.1, clip + ": the string centre within 0.1 cm of the game's, every frame",
         "{0:.5f} cm".format(worst["string"]))
    gate(worst["string_rot"] < 0.5, clip + ": the string centre turned as the game's within 0.5 deg, every frame",
         "{0:.4f} deg".format(worst["string_rot"]))
    misses = []
    for f in range(int(result["first"]), int(result["last"]) + 1):
        cmds.currentTime(f, update=True)
        misses.append(arrow_miss(rig))
    gate(max(misses) < 0.05, clip + ": the arrow's axis through R on every frame", "{0:.5f} cm".format(max(misses)))
    gate(worst["roll"] < 1.0, clip + ": the fletching rolled as the game's within 1.0 deg, every frame",
         "{0:.4f} deg".format(worst["roll"]))
    gate([cmds.getAttr(weapon + "." + a) for a in held] == switches
         and not cmds.keyframe(weapon, attribute=held, query=True, keyframeCount=True),
         clip + ": the switches untouched and unkeyed")
    gate(not cmds.ls(clip + "*:*", type="joint"), clip + ": the game clip's skeleton is gone")
    print("     ", clip, "string ends", round(worst["ends"], 3), "deg, arrow tip", round(worst["arrow"], 3), "cm")
    return weapon, rig, result


def main():
    weapon, rig, result = solve_one("AS_BowRig_Draw")
    string = rig["string"]
    keys = cmds.keyframe(string, attribute="draw", query=True, timeChange=True) or []
    gate(len(keys) == result["last"] - result["first"] + 1 and abs(cmds.getAttr(string + ".draw", time=result["last"]) - 1.0) < 0.01,
         "Draw: draw keyed on every frame and 1 at its last", "{0} keys".format(len(keys)))
    gate(not cmds.objExists(weapon + ".draw") and not cmds.objExists(weapon + ".stringAim")
         and cmds.objExists(string + ".stringAim"), "the string owns both channels")
    from maya_timebar import scene
    before = cmds.keyframe(string, query=True, valueChange=True)
    origin = cmds.getAttr(weapon + ".translateX")
    for frame, value in ((keys[0], origin), (keys[-1], origin + 20.0)):
        cmds.setKeyframe(weapon, attribute="translateX", time=frame, value=value)
    cmds.currentTime(keys[0])
    cmds.select(weapon, replace=True)
    scene.delete_keys((keys[0], keys[-1]), keys[0])
    gate(not cmds.keyframe(weapon, query=True, keyframeCount=True)
         and cmds.keyframe(string, query=True, valueChange=True) == before
         and cmds.keyframe(string + ".draw", query=True, timeChange=True) == keys,
         "Time Bar Delete on the bow preserves every string key")
    # Maya can retain the last evaluated translate when its curve is removed.
    # Compare two explicit placements at the same frame and the same draw.
    cmds.currentTime(keys[-1])
    cmds.setAttr(weapon + ".translateX", origin)
    start_x = cmds.xform(string, query=True, worldSpace=True, translation=True)[0]
    cmds.setAttr(weapon + ".translateX", origin + 20.0)
    moved = cmds.xform(string, query=True, worldSpace=True, translation=True)[0] - start_x
    cmds.setAttr(weapon + ".translateX", origin)
    gate(abs(moved - 20.0) < 1e-4, "the string still follows the bow in world space", str(moved))

    # round trip: the solved bow back out, beside the game's own file
    fbx = os.path.join(OUT, "AS_BowRig_Draw.roundtrip.fbx").replace("\\", "/")
    if os.path.exists(fbx):
        os.remove(fbx)
    bowpair.export_bow(fbx, result["first"], result["last"], rig["joints"]["bow_base"])
    cmds.file(new=True, force=True)
    for ns, path in (("game", SRC + "/AS_BowRig_Draw.fbx"), ("ours", fbx)):
        cmds.namespace(add=ns)
        cmds.namespace(set=":" + ns)
        mel.eval("FBXResetImport")
        mel.eval("FBXImportMode -v add")
        mel.eval('FBXImport -f "{0}";'.format(path))
        cmds.namespace(set=":")
    worst_limb, worst_mid, worst_roll = 0.0, 0.0, 0.0
    for f in range(int(result["first"]), int(result["last"]) + 1):
        for name in bowdata.LIMBS:
            a = om.MTransformationMatrix(om.MMatrix(cmds.getAttr("game:" + name + ".matrix", time=f))).rotation(asQuaternion=True)
            b = om.MTransformationMatrix(om.MMatrix(cmds.getAttr("ours:" + name + ".matrix", time=f))).rotation(asQuaternion=True)
            dot = abs(a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w)
            worst_limb = max(worst_limb, math.degrees(2.0 * math.acos(min(1.0, dot))))
        ga = om.MMatrix(cmds.getAttr("game:bow_string_mid.worldMatrix[0]", time=f)) * om.MMatrix(cmds.getAttr("game:bow_base.worldMatrix[0]", time=f)).inverse()
        gb = om.MMatrix(cmds.getAttr("ours:bow_string_mid.worldMatrix[0]", time=f)) * om.MMatrix(cmds.getAttr("ours:bow_base.worldMatrix[0]", time=f)).inverse()
        worst_mid = max(worst_mid, (om.MVector(ga[12], ga[13], ga[14]) - om.MVector(gb[12], gb[13], gb[14])).length())
        na = om.MMatrix(cmds.getAttr("game:arrow_nock.worldMatrix[0]", time=f)) * om.MMatrix(cmds.getAttr("game:bow_base.worldMatrix[0]", time=f)).inverse()
        nb = om.MMatrix(cmds.getAttr("ours:arrow_nock.worldMatrix[0]", time=f)) * om.MMatrix(cmds.getAttr("ours:bow_base.worldMatrix[0]", time=f)).inverse()
        xa, xb = om.MVector(na[0], na[1], na[2]).normal(), om.MVector(nb[0], nb[1], nb[2]).normal()
        worst_roll = max(worst_roll, math.degrees(math.acos(max(-1.0, min(1.0, xa * xb)))))
    gate(worst_limb < 0.5 and worst_mid < 0.1 and worst_roll < 1.0, "round trip: the exported bow clip matches the game's file",
         "limbs {0:.4f} deg, string {1:.5f} cm, fletching {2:.4f} deg".format(worst_limb, worst_mid, worst_roll))

    solve_one("AS_BowRig_FullDraw")
    weapon, rig, result = solve_one("AS_BowRig_Ready", start=10)
    gate(result["first"] == 10.0 and min(cmds.keyframe(bowrig.parts(weapon)["string"], attribute="draw", query=True, timeChange=True)) == 10.0,
         "Ready at start 10: its first frame lands on frame 10", str(result["first"]))

    # on the plugin's own rig: no bow -> one added to the left hand and the clip on it
    cmds.file(new=True, force=True)
    character.add_character(catalog.default_rig())
    root = skeleton.current_root()
    draw_fbx = SRC + "/AS_BowRig_Draw.fbx"
    fetched = []
    asks = {"fetch": lambda record: fetched.append(record) or (draw_fbx, 30.0)}
    line = bowimport.with_bow("AS_Bow_Draw retargeted", "AS_Bow_Draw", root, 0.0, asks)
    weapon, _where = equip.occupant(root, "L")
    string = bowrig.parts(weapon)["string"] if weapon else None
    gate(bool(weapon) and cmds.getAttr(weapon + "." + bowrig.HAND_ATTR) == "L"
         and cmds.keyframe(string, attribute="draw", query=True, keyframeCount=True) == 76,
         "no bow: Sparrow Bow added to the left hand, the clip on it", line)
    gate("bow: AS_BowRig_Draw on" in line and "left" in line.lower(), "the line says the bow was added and the clip landed")
    gate(fetched and fetched[0].name == "AS_BowRig_Draw", "the pair asked of the editor is AS_BowRig_Draw")
    # a montage asks for the bow's montage
    fetched[:] = []
    bowimport.with_bow("x", "AM_Bow_Draw_1P", root, 0.0, asks)
    gate(fetched and fetched[0].package.endswith("/AM_BowRig_Draw") and fetched[0].clip == "DefaultSlot",
         "a montage asks for AM_BowRig_Draw in DefaultSlot", str(fetched[:1]))
    # a clip with no pair leaves the bow as it is
    before = cmds.keyframe(string, attribute="draw", query=True, valueChange=True)
    gate(bowimport.with_bow("walk retargeted", "AS_Walk", root, 0.0, asks) == "walk retargeted"
         and cmds.keyframe(string, attribute="draw", query=True, valueChange=True) == before,
         "no pair: the line unchanged, the bow untouched")
    # the bow in the right hand: refused, nothing keyed on it
    equip.take_off(root, "L")
    equip.to_hand(root, "R", catalog.by_key(bowdata.CATALOG_KEY))
    right, _where = equip.occupant(root, "R")
    line = bowimport.with_bow("x", "AS_Bow_Draw", root, 0.0, asks)
    gate(line.endswith(bowdata.RIGHT_HAND) and not cmds.keyframe(bowrig.parts(right)["string"], attribute="draw", query=True,
                                                                  keyframeCount=True),
         "the bow in the right hand: refused, nothing keyed", line)


def live():
    for pair in ("AS_BowRig_Draw", "AM_BowRig_Draw"):
        try:
            ref, fps = bowimport._editor_fetch(bowimport.pair_record(pair))
        except Exception as error:                      # noqa: BLE001
            gate(False, pair + ": fetched from the Atone editor", str(error))
            continue
        gate(bool(ref), pair + ": fetched from the Atone editor", "{0} @ {1} fps".format(ref, fps))
        if not ref:
            continue
        weapon, _rig = rigged_bow()
        result = bowimport.apply_clip(weapon, ref, pair, clip_fps=fps, start=0.0)
        worst = result["worst"]
        gate(worst["limbs"] < 0.5 and worst["string"] < 0.1,
             pair + ": solved within the contract", "limbs {0:.4f} deg, string {1:.5f} cm, frames {2:g}-{3:g}".format(
                 worst["limbs"], worst["string"], result["first"], result["last"]))


try:
    live() if LIVE else main()
except BaseException:                                   # noqa: BLE001 - a crash must fail the run, not vanish
    traceback.print_exc()
    gate(False, "the script crashed", "see the traceback above")
finally:
    print("{0} of {1} gates passed".format(COUNT[0] - len(FAILED), COUNT[0]))
    maya.standalone.uninitialize()
    sys.stdout.flush()
    os._exit(1 if FAILED else 0)
