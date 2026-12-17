"""Standalone gates for PlayerMale (assets/PlayerMale_Rig.ma, PlayerMale_Skeleton.ma, Armor/PlayerMale_*.ma).

    mayapy verify_playermale.py <a UE clip .fbx>

mayapy STANDALONE, an empty scene, 2026-12-09 (the short-legged SK_LugalShort.fbx since 2026-12-17) (spec docs/superpowers/specs/2026-12-09-playermale-native-design.md):

1. both rows in the catalog and the grid, textured, the portrait; his clothing row (the pants) with its icon;
2. «PlayerMale [rig]» added twice and «Manny [rig]» once, each in its own namespace;
3. his own 57 joints + weapon_r / weapon_l, names and parents as the FBX's, skin at its bind, textured,
   the body, the head and the hair shown;
4. every vertex of the body, the head and the hair x10 of where the FBX puts it, at the bind;
5. the weapon sockets in UE's convention; a Long Sword at zero grip in the right fist, its blade along
   the fist's grip line, driving weapon_r;
6-7. a UE clip through the Retarget button: his limb bones pointing as the clip's, his lengths kept,
   the others unmoved;
8. the Unity export of the take: his bones by name, parent and orient as v6's, translations at 1/10,
   the scene exactly as it was (names back, nothing of the copy left);
9. the Unity export of the bare skeleton row: every joint's rest local as v6's to 1e-4;
10. the pants worn: rewired, its own textures relinked;
11. a Pose Library pose saved off him at a frame and put back onto his second rig at rest;
12. the FK/IK switch on his right arm keeps the hand;
13. Delete character through the body leaves nothing.
"""
import math
import os
import sys
import tempfile

import maya.standalone
maya.standalone.initialize()
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402
import maya.api.OpenMaya as om  # noqa: E402

REPO = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(REPO, "SkeldarAnim"))
for p in ("matrixNodes", "quatNodes", "fbxmaya"):
    try:
        cmds.loadPlugin(p, quiet=True)
    except Exception:                                                   # noqa: BLE001
        pass
CLIP = sys.argv[1].replace("\\", "/")
V6 = os.path.join(REPO, "sources", "playermale", "SK_LugalShort.fbx").replace("\\", "/")
FAILS = []
# his bone for a UE one, for the gates that compare with the clip
HIS = {"upperarm_r": "Right_Arm", "lowerarm_l": "Left_ForeArm", "lowerarm_r": "Right_ForeArm",
       "upperarm_l": "Left_Arm", "thigh_l": "Left_Thigh", "calf_r": "Right_Knee", "thigh_r": "Right_Thigh",
       "calf_l": "Left_Knee", "hand_r": "Right_Hand", "index_01_r": "Right_Finger1", "pinky_01_r": "Right_Pinky1",
       "foot_l": "Left_Ankle", "spine_01": "Spine1"}
NEXT = {"upperarm_r": "lowerarm_r", "lowerarm_l": "hand_l", "lowerarm_r": "hand_r", "upperarm_l": "lowerarm_l",
        "thigh_l": "calf_l", "calf_r": "foot_r", "thigh_r": "calf_r", "calf_l": "foot_l"}
NEXT_HIS = {"Right_Arm": "Right_ForeArm", "Left_ForeArm": "Left_Hand", "Right_ForeArm": "Right_Hand",
            "Left_Arm": "Left_ForeArm", "Left_Thigh": "Left_Knee", "Right_Knee": "Right_Ankle",
            "Right_Thigh": "Right_Knee", "Left_Knee": "Left_Ankle"}


def gate(n, ok, msg):
    print("%s gate %02d: %s" % ("PASS" if ok else "FAIL", n, msg))
    if not ok:
        FAILS.append(n)


def wm(n):
    return om.MMatrix(cmds.getAttr(n + ".worldMatrix[0]"))


def pos(n):
    return om.MVector(cmds.xform(n, q=True, ws=True, t=True))


def points(transform):
    shape = cmds.listRelatives(transform, shapes=True, fullPath=True, noIntermediate=True)[0]
    sel = om.MSelectionList(); sel.add(shape)
    return [om.MVector(p.x, p.y, p.z) for p in om.MFnMesh(sel.getDagPath(0)).getPoints(om.MSpace.kWorld)]


def bind_error(prefix):
    worst, n = 0.0, 0
    for sc in cmds.ls(type="skinCluster"):
        if not sc.startswith(prefix):
            continue
        n += 1
        for idx in cmds.getAttr(sc + ".matrix", multiIndices=True) or []:
            src = cmds.listConnections("%s.matrix[%d]" % (sc, idx), s=True, d=False)
            if src:
                m = om.MMatrix(cmds.getAttr("%s.bindPreMatrix[%d]" % (sc, idx))) * wm(src[0])
                worst = max(worst, max(abs(m.getElement(r, c) - (r == c)) for r in range(4) for c in range(4)))
    return n, worst


def bones_of(root):
    return dict((p.split("|")[-1].split(":")[-1], p)
                for p in [root] + (cmds.listRelatives(root, ad=True, type="joint", fullPath=True) or []))


def turn(a, b):
    qa = om.MTransformationMatrix(wm(a)).rotation(asQuaternion=True)
    qb = om.MTransformationMatrix(wm(b)).rotation(asQuaternion=True)
    d = qa.inverse() * qb
    return math.degrees(2 * math.acos(min(1.0, abs(d.w))))


def palm(hand, idx, pky, mid):
    g = (pos(idx) - pos(pky)).normal()
    return ((pos(mid) - pos(hand)).normal() ^ g).normal()


def hands_and_weapons(S, H):
    """(worst weapon turn against the clip's, worst palm normal angle) over the take: 2026-12-09,
    the sword 152 deg off on the rig and 117 on the skeleton, the palm 92 on the skeleton."""
    weapon = palm_off = 0.0
    for t in range(int(first), int(last) + 1, 6):
        cmds.currentTime(t)
        for side, his in (("r", "Right_"), ("l", "Left_")):
            weapon = max(weapon, turn(S["weapon_" + side], H["weapon_" + side]))
            a = palm(S["hand_" + side], S["index_01_" + side], S["pinky_01_" + side], S["middle_01_" + side])
            b = palm(H[his + "Hand"], H[his + "Finger1"], H[his + "Pinky1"], H[his + "Middle1"])
            palm_off = max(palm_off, math.degrees(math.acos(max(-1.0, min(1.0, a * b)))))
    return weapon, palm_off


def import_fbx(path, ns):
    before = set(cmds.ls(long=True, dag=True))
    cmds.namespace(add=ns)
    cmds.namespace(set=":" + ns)
    mel.eval("FBXResetImport; FBXImportMode -v add; FBXImportSetMayaFrameRate -v false;")
    cmds.FBXImport("-f", path)
    cmds.namespace(set=":")
    return [n for n in cmds.ls(long=True, dag=True) if n not in before]


def drop(nodes, ns):
    cmds.delete([n for n in nodes if cmds.objExists(n) and not cmds.listRelatives(n, parent=True)] or [])
    if cmds.namespace(exists=ns):
        cmds.namespace(removeNamespace=ns, deleteNamespaceContent=True)


def locals_of(B):
    """{leaf: (parent leaf, translate, jointOrient, rotate)}"""
    out = {}
    for k, p in B.items():
        par = cmds.listRelatives(p, parent=True, type="joint")
        out[k] = (par[0].split(":")[-1] if par else None, om.MVector(cmds.getAttr(p + ".translate")[0]),
                  cmds.getAttr(p + ".jointOrient")[0], cmds.getAttr(p + ".rotate")[0])
    return out


cmds.file(new=True, force=True)
from maya_scenesetup import catalog, character, deletion, attach, bonedrive, armor, fkik  # noqa: E402
import maya_rigs  # noqa: E402
import maya_rig_retarget as rr  # noqa: E402
from maya_uebridge import animexport  # noqa: E402

# v6, read once: his names, parents and rest locals (x1)
nodes = import_fbx(V6, "v6")
V = locals_of(bones_of([n for n in nodes if n.split("|")[-1] == "v6:Root"][0]))
v6_points = {}
for n in nodes:
    if cmds.nodeType(n) == "transform" and n.split(":")[-1] in ("Body", "Head_3", "Hair3"):
        v6_points[n.split(":")[-1]] = points(n)
drop(nodes, "v6")

rig_row, skel_row = catalog.character_by_key("PlayerMale_Rig"), catalog.character_by_key("PlayerMale")
clothes = [e for e in catalog.ARMOR if e.key.startswith("PlayerMale_")]
gate(1, rig_row and skel_row and rig_row.textured and skel_row.textured
     and catalog.character_for("PlayerMale", "rig") == rig_row and os.path.isfile(catalog.portrait_path("PlayerMale"))
     and len(clothes) == 1 and all(os.path.isfile(catalog.armor_icon_path(e.key)) for e in clothes)
     and all(os.path.isfile(e.path) and e.texture == catalog.OWN for e in clothes),
     "rows %s / %s textured, the portrait, %d clothing rows with icons" % (
         rig_row and rig_row.label, skel_row and skel_row.label, len(clothes)))

for row in (rig_row, rig_row, catalog.character_by_key("Manny_Rig")):
    print("   ", character.add_character(row).splitlines()[0])
rigs = dict((r.namespace, r) for r in maya_rigs.rigs())
gate(2, set(rigs) == {"PlayerMale_Rig", "PlayerMale_Rig1", "Manny_Rig"}, "three rigs: %s" % sorted(rigs))
c, c2, manny = rigs.get("PlayerMale_Rig"), rigs.get("PlayerMale_Rig1"), rigs.get("Manny_Rig")
H, H2, M = bones_of(c.skeleton_root), bones_of(c2.skeleton_root), bones_of(manny.skeleton_root)
mine = locals_of(H)
same = all(k in mine and mine[k][0] == V[k][0] for k in V)
n_sk, err = bind_error("PlayerMale_Rig:")
files = set(cmds.getAttr(f + ".fileTextureName") for f in cmds.ls("PlayerMale_Rig:*", type="file"))
main = cmds.ls("PlayerMale_Rig:Main")[0]
heads = dict((h, cmds.getAttr(cmds.ls("PlayerMale_Rig:%s_*" % h, type="transform")[0] + ".visibility"))
             for h in ("HEAD3", "HAIR3"))
gate(3, len(H) == 59 and same and "weapon_r" in H and "weapon_l" in H and n_sk == 8 and err < 1e-4
     and len(files) == 6 and all(os.path.isfile(f) for f in files) and not cmds.attributeQuery("head", node=main, exists=True)
     and heads == {"HEAD3": True, "HAIR3": True},
     "%d joints, v6's names and parents: %s; %d skins at their bind (%.1e); %d images on disk; heads %s"
     % (len(H), same, n_sk, err, len(files), heads))

worst = 0.0
for leaf, want in v6_points.items():
    mesh = cmds.ls("PlayerMale_Rig:" + {"Body": "Body", "Head_3": "HEAD3_Head_3", "Hair3": "HAIR3_Hair3"}[leaf],
                   type="transform", long=True)[0]
    got = points(mesh)
    worst = max(worst, max((got[i] - want[i] * 10.0).length() for i in range(len(want))))
gate(4, worst < 1e-3 and len(v6_points) == 3, "the body, the head and the hair x10 of the FBX's, every vertex to %.2e cm" % worst)


def grip(B, side):
    pre = "Right_" if side == "r" else "Left_"
    v = (pos(B[pre + "Finger1"]) - pos(B[pre + "Pinky1"])).normal()
    t = om.MTransformationMatrix(wm(B["weapon_" + side]))
    t.setTranslation(om.MVector(), om.MSpace.kTransform)
    return v * t.asMatrix().inverse()


gr, gl = grip(H, "r"), grip(H, "l")
sword = catalog.by_key("LongSword_02") or catalog.WEAPONS[0]
weapon, _note = attach.attach(sword, H["Right_Hand"], H["weapon_r"], (0, 0, 0), (0, 0, 0))
weapon = cmds.ls(weapon, long=True)[0]
sel = om.MSelectionList(); sel.add(cmds.listRelatives(weapon, shapes=True, fullPath=True, noIntermediate=True)[0])
local = om.MFnMesh(sel.getDagPath(0)).getPoints(om.MSpace.kObject)
axis = max(range(3), key=lambda k: max(p[k] for p in local) - min(p[k] for p in local))
m = wm(weapon)
blade = om.MVector(m.getElement(axis, 0), m.getElement(axis, 1), m.getElement(axis, 2)).normal()
knuckles = (pos(H["Right_Finger1"]) - pos(H["Right_Pinky1"])).normal()
off_line = math.degrees(math.acos(max(-1.0, min(1.0, abs(blade * knuckles)))))
gate(5, gr.z > 0.95 and gl.z < -0.95 and off_line < 20 and bonedrive.driving_weapon(H["weapon_r"]),
     "the grip line in weapon_r %s, weapon_l %s; %s at zero grip %.1f deg off the fist's grip line, driving weapon_r"
     % ([round(v, 3) for v in gr], [round(v, 3) for v in gl], sword.key, off_line))
attach.detach(H["Right_Hand"], H["weapon_r"])

clip_nodes = import_fbx(CLIP, "clip")
src = min((j for j in clip_nodes if cmds.nodeType(j) == "joint" and not cmds.listRelatives(j, parent=True, type="joint")),
          key=lambda j: j.count("|"))
S = bones_of(src)
first, last = cmds.findKeyframe(list(S.values()), which="first"), cmds.findKeyframe(list(S.values()), which="last")
cmds.playbackOptions(min=first, max=last, animationStartTime=first, animationEndTime=last)
rest = dict((n, om.MVector(cmds.getAttr(p + ".translate")[0])) for n, p in H.items())
still = dict((p, wm(p)) for p in list(H2.values()) + list(M.values()))
cmds.select(main, src)
ok, text = rr.run_retarget()
print("   ", text.splitlines()[0][:220])
worst_dir, worst_len, moved, worst_at, len_at = 0.0, 0.0, 0.0, "", ""
for t in range(int(first), int(last) + 1, max(1, int((last - first) / 12))):
    cmds.currentTime(t)
    for k, nxt in NEXT.items():
        if k in S and nxt in S:
            d_src = (pos(S[nxt]) - pos(S[k])).normal()
            his = HIS[k]
            d_his = (pos(H[NEXT_HIS[his]]) - pos(H[his])).normal()
            a = math.degrees(math.acos(max(-1.0, min(1.0, d_src * d_his))))
            if a > worst_dir:
                worst_dir, worst_at = a, "%s at %d" % (his, t)
    for n, p in H.items():
        if n not in ("Root", "Hip", "weapon_r", "weapon_l"):      # the helpers ride the clip's
            d = (om.MVector(cmds.getAttr(p + ".translate")[0]) - rest[n]).length()
            if d > worst_len:
                worst_len, len_at = d, "%s at %d" % (n, t)
    moved = max(moved, max(max(abs(x - y) for x, y in zip(list(mm), list(wm(p)))) for p, mm in still.items()))
gate(6, ok and worst_dir < 2.0 and worst_len < 0.05,
     "the Retarget button (%d..%d): his limbs pointing as the clip's to %.3f deg (worst %s), his lengths kept "
     "to %.5f cm (worst %s)" % (first, last, worst_dir, worst_at, worst_len, len_at))
gate(7, moved < 1e-6, "his second rig and the Manny did not move: %.9f" % moved)
w6, p6 = hands_and_weapons(S, H)
gate(14, w6 < 0.05 and p6 < 2.0, "the Retarget button: his weapon bones turn as the clip's to %.3f deg, his palms "
     "to %.2f deg" % (w6, p6))

# 8: the take to Unity
before = sorted(cmds.ls(long=True))
cmds.currentTime(first + 7)
hip_scene = om.MVector(cmds.getAttr(H["Hip"] + ".translate")[0])
path = os.path.join(tempfile.gettempdir(), "skeldar_playermale_unity.fbx").replace("\\", "/")
info = animexport.export_hierarchy(path, root=c.skeleton_root)
after = sorted(cmds.ls(long=True))
cmds.file(new=True, force=True)
mel.eval("FBXResetImport; FBXImportMode -v add; FBXImportSetMayaFrameRate -v false;")
cmds.FBXImport("-f", path)
tops = [j for j in cmds.ls(type="joint", long=True) if not cmds.listRelatives(j, parent=True)]
E = bones_of(tops[0]) if len(tops) == 1 else {}
loc = locals_of(E) if E else {}
names_ok = sorted(loc) == sorted(list(V) + ["weapon_l", "weapon_r"])
parents_ok = all(loc[k][0] == V[k][0] for k in V) if names_ok else False
orient = max(max(abs(a - b) for a, b in zip(loc[k][2], V[k][2])) for k in V) if names_ok else -1
bones_t = max((loc[k][1] - V[k][1]).length() for k in V if k not in ("Root", "Hip")) if names_ok else -1
cmds.currentTime(first + 7)
hip_file = om.MVector(cmds.getAttr(E["Hip"] + ".translate")[0]) if E else om.MVector()
gate(8, info.get("layout") == "unity" and before == after and len(tops) == 1 and names_ok and parents_ok
     and orient < 1e-3 and bones_t < 2e-3 and (hip_file - hip_scene * 0.1).length() < 1e-3
     and not cmds.ls(type="mesh"),
     "the Unity export (layout %s): top %s, v6's names %s and parents %s, orients to %.1e, bone translations "
     "at v6's to %.1e, Hip at 1/10 of the scene's (%.4f), the scene as it was: %s"
     % (info.get("layout"), [t.split("|")[-1] for t in tops], names_ok, parents_ok, orient, bones_t,
        (hip_file - hip_scene * 0.1).length(), before == after))

# 9: the bare skeleton row to Unity
cmds.file(new=True, force=True)
print("   ", character.add_character(skel_row).splitlines()[0])
root = [r for r in cmds.ls(type="joint", long=True) if r.split("|")[-1].split(":")[-1] == "Root"][0]
info = animexport.export_hierarchy(path, root=root)
cmds.file(new=True, force=True)
cmds.FBXImport("-f", path)
E = bones_of([j for j in cmds.ls(type="joint", long=True) if not cmds.listRelatives(j, parent=True)][0])
loc = locals_of(E)
worst = max(max((loc[k][1] - V[k][1]).length(), max(abs(a - b) for a, b in zip(loc[k][2], V[k][2])),
                max(abs(a - b) for a, b in zip(loc[k][3], V[k][3]))) for k in V)
gate(9, info.get("layout") == "unity" and worst < 1e-3,
     "the skeleton row to Unity: every joint's rest translate / orient / rotate as v6's to %.2e" % worst)

# 10: the pants, worn
cmds.file(new=True, force=True)
character.add_character(rig_row)
rig = maya_rigs.rigs()[0]
outfit = catalog.armor_by_key("PlayerMale_Pants")
line = armor.equip(rig.skeleton_root, outfit)
print("   ", line)
worn = armor.worn(rig.skeleton_root)
images = set()
for n in cmds.ls(type="file"):
    if "Details" in cmds.getAttr(n + ".fileTextureName"):
        images.add(cmds.getAttr(n + ".fileTextureName"))
gate(10, "PlayerMale_Pants" in worn and len(images) == 2 and all(os.path.isfile(i) for i in images),
     "the pants worn (%s), its images on disk: %s" % (sorted(worn), sorted(os.path.basename(i) for i in images)))

# 11: a pose card off him onto his second rig
cmds.file(new=True, force=True)
character.add_character(rig_row)
character.add_character(rig_row)
a_rig, b_rig = sorted(maya_rigs.rigs(), key=lambda r: r.namespace)   # a new scene may number them on
for ctrl, attr, v in (("FKShoulder_R", "rz", 35), ("FKElbow_R", "rz", -40), ("FKSpine2_M", "rx", 12),
                      ("FKNeck_M", "ry", 20)):
    cmds.setAttr("%s:%s.%s" % (a_rig.namespace, ctrl, attr), v)
A, B = bones_of(a_rig.skeleton_root), bones_of(b_rig.skeleton_root)
from maya_poselib import capture as plcapture, apply as plapply  # noqa: E402
data, note = plcapture.build_pose(cmds.ls(a_rig.namespace + ":FK*", type="transform") + [a_rig.main])
print("    card:", note)
ok11, text11 = plapply.apply(data, [b_rig.main]) if data else (False, note)
print("   ", text11)
cmds.currentTime(cmds.currentTime(q=True) + 1)
cmds.currentTime(cmds.currentTime(q=True) - 1)
worst = max((pos(A[k]) - pos(A["Root"]) - (pos(B[k]) - pos(B["Root"]))).length() for k in V if k != "Root")
gate(11, ok11 and worst < 0.05, "a pose off his first rig onto his second: every bone where the card's is to "
     "%.4f cm" % worst)

# 12: FK/IK on his right arm keeps the hand
cmds.file(new=True, force=True)
character.add_character(rig_row)
rig = maya_rigs.rigs()[0]
ns12 = rig.namespace
Hh = bones_of(rig.skeleton_root)
cmds.playbackOptions(min=0, max=10)
for t, v in ((0, 0), (10, 40)):
    cmds.setKeyframe(ns12 + ":FKShoulder_R", attribute="rz", time=t, value=v)
    cmds.setKeyframe(ns12 + ":FKElbow_R", attribute="rz", time=t, value=-v)
track = []
for t in (0, 10):          # on the keys: between them each chain interpolates its own way
    cmds.currentTime(t)
    track.append(pos(Hh["Right_Hand"]))
from maya_scenesetup import connections  # noqa: E402
line = connections.switch_limb("R", fkik.IK, rig=rig)
print("   ", line)
worst = 0.0
for i, t in enumerate((0, 10)):
    cmds.currentTime(t)
    worst = max(worst, (pos(Hh["Right_Hand"]) - track[i]).length())
gate(12, cmds.getAttr(ns12 + ":FKIKArm_R.FKIKBlend") > 9.99 and worst < 0.1,
     "his right arm switched to IK, the hand kept to %.4f cm" % worst)

# 15: the skeleton road (a UE clip onto his bare skeleton): the fingers, the palms, the weapon bones
cmds.file(new=True, force=True)
from maya_uebridge import skeletonimport  # noqa: E402
character.add_character(skel_row)
tgt = [r for r in cmds.ls(type="joint", long=True) if r.split("|")[-1] == "Root"][0]
clip_nodes = import_fbx(CLIP, "clip")
src = min((j for j in clip_nodes if cmds.nodeType(j) == "joint" and not cmds.listRelatives(j, parent=True, type="joint")),
          key=lambda j: j.count("|"))
S, K = bones_of(src), bones_of(tgt)
info15 = skeletonimport.transfer(src, tgt, first, last)
fingers = 0.0
for t in range(int(first), int(last) + 1, 6):
    cmds.currentTime(t)
    for side, ue in (("Right_", "_r"), ("Left_", "_l")):
        for his, u in (("Finger", "index"), ("Middle", "middle"), ("Ring", "ring"), ("Pinky", "pinky")):
            d1 = (pos(K[side + his + "2"]) - pos(K[side + his + "1"])).normal()
            d2 = (pos(S["%s_02%s" % (u, ue)]) - pos(S["%s_01%s" % (u, ue)])).normal()
            fingers = max(fingers, math.degrees(math.acos(max(-1.0, min(1.0, d1 * d2)))))
w15, p15 = hands_and_weapons(S, K)
gate(15, info15.get("rest") == "ueBind" and fingers < 0.05 and w15 < 0.05 and p15 < 2.0,
     "the skeleton road (rest %s): every finger as the clip's to %.3f deg, the weapon bones %.3f, the palms %.2f"
     % (info15.get("rest"), fingers, w15, p15))

# 13: Delete character through the body
cmds.file(new=True, force=True)
character.add_character(rig_row)
ns = maya_rigs.rigs()[0].namespace
cmds.select(cmds.ls(ns + ":Body")[0])
picked, unowned, _paths = deletion.selected_characters()
deletion.execute(deletion.plan(picked), len(unowned))
MAYA_OWN = ("UsdDefaultRenderSettings", "UsdDefaultSettings", "shapeEditorManager", "poseInterpolatorManager")
left = [n for n in cmds.ls(long=True) if "PlayerMale" in n and cmds.nodeType(n) not in MAYA_OWN]
gate(13, not left and not cmds.ls(type="joint") and not cmds.ls(type="mesh"),
     "Delete character through the body leaves nothing: %s" % left[:6])

print("%s - %d gate(s) failed%s" % ("FAILURES" if FAILS else "checks passed", len(FAILS),
                                     (": %s" % FAILS) if FAILS else ""))
maya.standalone.uninitialize()
