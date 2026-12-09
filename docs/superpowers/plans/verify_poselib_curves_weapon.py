"""verify_poselib_curves_weapon.py - an animation card pasted as Original curves keys the weapon in
the hand too (2026-12-09). mayapy standalone, scratch MAYA_APP_DIR. Prints a RESULT line per
(«With weapons» on/off) x (retarget/curves); every diff must read 0.0000 and keyed=True."""
import os, sys, tempfile, traceback
import maya.standalone; maya.standalone.initialize(name="python")
import maya.api.OpenMaya as om, maya.cmds as cmds
PLUGIN = os.environ.get("POSELIB_PLUGIN") or os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "SkeldarAnim"); sys.path.insert(0, PLUGIN)
for p in ("matrixNodes","quatNodes","fbxmaya"): cmds.loadPlugin(p, quiet=True)
cmds.currentUnit(time="ntsc"); cmds.undoInfo(state=True, infinity=True); cmds.autoKeyframe(state=False)
import maya_rigs
from maya_scenesetup import catalog, character, equip
from maya_poselib import animapply, animcapture, store
def add():
    before=set(r.namespace for r in maya_rigs.rigs())
    character.add_character(catalog.character_by_key("Manny_Rig")); cmds.select(clear=True)
    return [r for r in maya_rigs.rigs() if r.namespace not in before][0]
def W(n): return om.MMatrix(cmds.getAttr(n+".worldMatrix[0]"))
def d(a,b): return max(abs(x-y) for x,y in zip(a,b))
KEYS=os.environ.get("KEYS","every")
try:
    cmds.file(new=True, force=True)
    A=add(); equip.to_hand(A.skeleton_root,"R",catalog.by_key("LongSword_02"))
    sa,_=equip.occupant(A.skeleton_root,"R")
    cmds.setKeyframe(A.namespace+":FKShoulder_R.rotateZ", time=0, value=0)
    cmds.setKeyframe(A.namespace+":FKShoulder_R.rotateZ", time=10, value=40)
    for t,v in ((0,0),(10,60)): cmds.setKeyframe(sa+".rotateX", time=t, value=v)
    for t,v in ((0,0),(10,8)): cmds.setKeyframe(sa+".translateY", time=t, value=v)
    for chip in (False, True):
        clip=animcapture.build_clip([A.main], start=0, end=10, weapons=chip)
        lib=tempfile.mkdtemp(); path=store.write(lib,"","C%d"%chip, clip.header, frames=clip.frames, curves=clip.curves)
        hdr, fr = store.read(path), store.read_frames(path)
        try: cur=store.read_curves(path)
        except Exception as e: cur=None; print("no curves", e)
        for mode in ("retarget","curves"):
            cmds.currentTime(0)
            B=add(); equip.to_hand(B.skeleton_root,"R",catalog.by_key("LongSword_02"))
            sb,_=equip.occupant(B.skeleton_root,"R")
            ok,line=animapply.apply_onto(hdr, fr, B.skeleton_root, options={"paste_as":mode,"mode":"replace_all","keys":KEYS}, curves=cur)
            worst=0
            for t in (0,5,10):
                cmds.currentTime(t)
                worst=max(worst, d(W(sa)*W(A.namespace+":hand_r").inverse(), W(sb)*W(B.namespace+":hand_r").inverse()))
            print("RESULT chip=%s mode=%s sword-in-hand diff=%.4f keyed=%s | %s" % (chip, mode, worst, bool(cmds.listConnections(sb+".rx",s=True,d=False)), line))
except Exception: traceback.print_exc()
os._exit(0)
