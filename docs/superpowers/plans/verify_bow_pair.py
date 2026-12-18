"""Prove the bow's paired export (mayapy standalone), then hand Unreal its half.

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/verify_bow_pair.py <out folder>

2026-12-03, spec `2026-12-03-bow-rig-design.md`. The rig is built, `draw` keyed 0 -> 1 over
frames 0..9, and `bowpair.export_bow` writes `<out>/AS_BowRig_Check.fbx`. The file is read back
in a fresh scene: the 13 joints with their plain names, the root as Unreal's own clips stand it,
the string centre at the game's full draw on frame 9, the export copy gone from the rig's scene.
Then `<out>/ue_import_check.py` is written: `uescripts.import_new_script` into a scratch package,
run in the Atone editor by hand (it never touches the real AS_BowRig_* clips).
"""
import os
import sys

import maya.standalone

maya.standalone.initialize(name="python")
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
PLUGIN = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(HERE))), "SkeldarAnim")
sys.path.insert(0, PLUGIN)
for plugin in ("fbxmaya", "matrixNodes", "quatNodes"):
    cmds.loadPlugin(plugin, quiet=True)

from maya_scenesetup import bowdata, bowrig  # noqa: E402
from maya_uebridge import bowpair, uescripts  # noqa: E402

OUT = sys.argv[1] if len(sys.argv) > 1 else HERE
SCRATCH = "/Game/Developers/SkeldarBowCheck/AS_BowRig_Check"
FAILED = []
COUNT = [0]


def gate(ok, text, detail=""):
    COUNT[0] += 1
    print("{0} {1:02d} {2}{3}".format("PASS" if ok else "FAIL", COUNT[0], text,
                                      " - " + detail if detail else ""))
    if not ok:
        FAILED.append(COUNT[0])


def main():
    cmds.file(new=True, force=True)
    cmds.currentUnit(time="ntsc")
    ns = bowrig.free_namespace()
    bow_root, arrow = bowrig.import_bow(os.path.join(PLUGIN, "assets", "Sparrow_Bow.fbx").replace("\\", "/"),
                                        os.path.join(PLUGIN, "assets", "Sparrow_Arrow.fbx").replace("\\", "/"),
                                        ns)
    weapon = cmds.ls(cmds.createNode("transform", name=ns + ":Bow_CTRL"), long=True)[0]
    cmds.setAttr(weapon + ".translate", 30.0, 100.0, -20.0)     # a held bow is never at the origin
    rig = bowrig.build(weapon, bow_root, arrow, ns)
    cmds.setKeyframe(rig["string"], attribute="draw", time=0, value=0.0)
    cmds.setKeyframe(rig["string"], attribute="draw", time=9, value=1.0)
    cmds.playbackOptions(minTime=0, maxTime=9, animationStartTime=0, animationEndTime=9)

    gate(bowpair.find_bow() == rig["joints"]["bow_base"], "find_bow answers the rig's bow_base")
    fbx = os.path.join(OUT, "AS_BowRig_Check.fbx").replace("\\", "/")
    if os.path.exists(fbx):
        os.remove(fbx)
    bowpair.export_bow(fbx, 0, 9)
    gate(os.path.isfile(fbx), "the bow's clip is written", fbx)
    gate(not cmds.namespace(exists=":" + bowpair.TEMP_NAMESPACE)
         and not cmds.ls(bowpair.TEMP_NAMESPACE + ":*"), "the export copy is gone")
    gate(cmds.objExists(rig["joints"]["bow_string_mid"]) and cmds.getAttr(rig["string"] + ".draw") is not None,
         "the rig is untouched")

    # read it back
    cmds.file(new=True, force=True)
    mel.eval("FBXResetImport")
    mel.eval("FBXImportMode -v add")
    mel.eval('FBXImport -f "{0}";'.format(fbx))
    joints = cmds.ls(type="joint", long=True)
    names = sorted(j.split("|")[-1] for j in joints)
    gate(names == sorted(bowdata.JOINTS), "13 joints with their plain names", ", ".join(names) + " | " + ", ".join(cmds.ls(assemblies=True)))
    base = cmds.ls("bow_base", long=True)
    gate(base and base[0].count("|") == 1, "bow_base stands at world level", str(base))
    if base:
        world = cmds.xform(base[0], query=True, matrix=True, worldSpace=True)
        rx = [round(v, 4) for v in world]
        want = [1, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 1]
        gate(max(abs(a - b) for a, b in zip(rx, want)) < 1e-4,
             "the root stands as Unreal's own clips import it (-90 about X, at the origin)", str(rx))
    cmds.currentTime(9)
    mid = cmds.ls("bow_string_mid", long=True)[0]
    t = cmds.getAttr(mid + ".translate")[0]
    want = [a + b for a, b in zip(bowdata.BIND_MID, bowdata.FULL_DRAW)]
    gate(max(abs(a - b) for a, b in zip(t, want)) < 0.01, "frame 9: the string centre at full draw",
         str([round(v, 3) for v in t]))
    top = cmds.ls("bow_shaft_top_01", long=True)[0]
    rx = cmds.getAttr(top + ".rotateX")
    gate(abs(rx - (-11.94)) < 0.1, "frame 9: top limb 01 bent as the game's full draw", "{0:.3f}".format(rx))
    cmds.currentTime(0)
    gate(abs(cmds.getAttr(top + ".rotateX")) < 1e-3, "frame 0: the limb straight")

    out = os.path.join(OUT, "ue_import_check.json").replace("\\", "/")
    with open(os.path.join(OUT, "ue_import_check.py"), "w") as handle:
        handle.write(uescripts.import_new_script(out, SCRATCH, fbx, bowdata.PAIR_SKELETON))
    print("UE script: " + os.path.join(OUT, "ue_import_check.py"))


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
