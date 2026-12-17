"""Build PlayerMale's AdvancedSkeleton rig -- LIVE, in a Maya of its own.

    exec'd over a command port in a disposable GUI Maya (AdvancedSkeleton's procs read their own UI),
    IN = sources/playermale/PlayerMale_Source.mb, OUT = sources/playermale/PlayerMale_RigBuilt.mb
    (globals, else these defaults); `make_playermale_assets.py rig` turns OUT into the asset.

2026-12-09 (spec: docs/superpowers/specs/2026-12-09-playermale-native-design.md).  The 2026-09-05
procedure (`as_playermale_rig_procedure.py`, 27/27 on the 17.5-unit FBX) on the x10 source, UNIT 10:
the eight game joints whose names AdvancedSkeleton's fit joints carry held for the fit and the build,
the fit's ends from the bare head and foot, every AS deformation joint driving its game twin by
point + orient + scale -mo, Root <- Main, FK controls on the bones' axes, IK ends on AS's own frames,
the hands on the animator's 2026-09-05 frame, the finger SDK axes calibrated.  Then the house rules:
Main's ring at Manny's size, the meshes in Group|Geometry, the pants left to their armor row.
weapon_r / weapon_l are no AS joint: they ride their hands as Manny's do.
"""
import os
import maya.cmds as cmds
import maya.mel as mel

PLANS = "C:/!!!Work/MayaScripts/docs/superpowers/plans"
SRC = "C:/!!!Work/MayaScripts/sources/playermale"
IN = globals().get("IN", SRC + "/PlayerMale_Source.mb")
OUT = globals().get("OUT", SRC + "/PlayerMale_RigBuilt.mb")
KEEP = ("Body", "HEAD3_", "HAIR3_")    # SK_LugalShort (2026-12-17): the body, the head, the hair

for p in ("matrixNodes", "quatNodes"):
    try:
        cmds.loadPlugin(p, quiet=True)
    except Exception:
        pass
cmds.file(IN, open=True, force=True, executeScriptNodes=False)
gone = [t for t in cmds.listRelatives("|MESH", children=True, fullPath=True)
        if not (t.split("|")[-1] == "Body" or t.split("|")[-1].startswith(KEEP[1:]))]
cmds.delete(gone)
print("// kept for the rig:", sorted(c for c in cmds.listRelatives("|MESH", children=True)))

P = PLANS + "/as_playermale_rig_procedure.py"
g = {"__name__": "playermale_rig", "__file__": P}
exec(compile(open(P, encoding="utf-8").read(), P, "exec"), g)
g["UNIT"] = 10.0
g["HEAD_MESH"] = "|MESH|HEAD3_Head_3"
g["FOOT_MESH"] = "|MESH|Body"
C = PLANS + "/as_creep_rig_procedure.py"
c = {"__name__": "creep_rig_helpers", "__file__": C}
exec(compile(open(C, encoding="utf-8").read(), C, "exec"), c)

state = {"autoKey": cmds.autoKeyframe(q=True, st=True), "em": cmds.evaluationManager(q=True, mode=True)[0]}
cmds.autoKeyframe(st=False)
cmds.evaluationManager(mode="off")
try:
    g["ensure_as_ui"]()
    joints = list(g["game_joints"]().values())
    rest = dict((j, cmds.getAttr(j + ".worldMatrix[0]")) for j in joints)
    print("// hold: %d joints renamed" % g["hold"]())
    placed, worst = g["fit"]()
    print("// fit: %d joints placed, worst %.6f from its bone" % (placed, worst))
    print("// build: %.1f s" % g["build"]())
    print("// constraints: %d" % g["constrain"]())
    n, worst = g["orient_controls"]()
    shapes = g["align_shapes"]()
    signs, probes = g["calibrate_finger_axes"]()
    print("// %d controls oriented (worst %.5f deg), %d curves aligned, finger axes %s -> curl/spread %s"
          % (n, worst, shapes, signs, probes))
    print("// hand frames on the animator's frame: worst %.6f deg" % g["frame_controls"](g["hand_frames"]()))
    print("// release: %d names given back" % g["release"]())
    drift = max(max(abs(a - b) for a, b in zip(m, cmds.getAttr(j + ".worldMatrix[0]"))) for j, m in rest.items())
    print("// bind-pose drift %.9f" % drift)
    print("// skeleton layer %d joints; AS deformation skeleton hidden %d" % (g["skeleton_layer"](), g["as_skeleton_layer"]()))
    print("// Main drawn at Manny's size (x%.4f)" % c["main_size"]())
    geo = "|Group|Geometry"
    for t in cmds.listRelatives("|MESH", children=True, fullPath=True) or []:
        cmds.parent(t, geo)
    cmds.delete("|MESH")
    print("// Geometry:", sorted(cmds.listRelatives(geo, children=True)))
    loose = [j.split("|")[-1] for j in g["game_joints"]().values()
             if not cmds.listRelatives(j, children=True, type="constraint")]
    print("// game joints with no constraint of their own (ride their parent): %s" % sorted(loose))
finally:
    cmds.evaluationManager(mode=state["em"])
    cmds.autoKeyframe(st=state["autoKey"])
    cmds.select(clear=True)
cmds.file(rename=OUT)
cmds.file(save=True, type="mayaBinary", force=True)
print("// saved", OUT)
