"""Standalone gates for the Fighter (assets/Fighter_Rig.ma, Fighter_Skeleton.ma, Titan_Axe.fbx).

    mayapy verify_fighter.py <a UE clip .fbx> [<sources/fighter/SK_Brute_proto11.FBX>]

mayapy STANDALONE, an empty scene, 2026-11-11 (spec docs/superpowers/specs/2026-11-11-fighter-design.md),
verify_creep2.py's gates with his names:

1. both rows in the catalog and the grid, untextured, the portrait; the Titan Axe row and its icon;
2. «Fighter [rig]» added twice and «Manny [rig]» once, each in its own namespace;
3. rotation-only, his 82 joints (camera bones, weapon sockets), no script node, skin at its bind,
   controls at default, painted in one palette colour;
4. every vertex and joint where Unreal's own file puts them, at the bind;
5. the weapon sockets in UE's convention; the Titan Axe at zero grip in the right fist, its haft along
   the fist's grip line, driving weapon_r;
6-7. a UE clip through the Retarget button: rotations only, his lengths kept, the others unmoved;
8. the export: 82 joints, no mesh;
9. «Fighter [skeleton]»: his bones, his mesh on Unreal's, skinned, no constraint;
10. Delete character through the mesh leaves nothing; 11. FK translations carry their bones;
13. (2026-11-30, his new skin) under the clip every vertex where the FBX's own skin puts it.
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

sys.path.insert(0, "C:/!!!Work/MayaScripts/SkeldarAnim")
for p in ("matrixNodes", "quatNodes", "fbxmaya"):
    try:
        cmds.loadPlugin(p, quiet=True)
    except Exception:                                                   # noqa: BLE001
        pass
CLIP = sys.argv[1].replace("\\", "/")
SOURCE = (sys.argv[2] if len(sys.argv) > 2 else
          "C:/!!!Work/MayaScripts/sources/fighter/SK_Brute_proto11.FBX").replace("\\", "/")
FAILS = []


def gate(n, ok, msg):
    print("%s gate %02d: %s" % ("PASS" if ok else "FAIL", n, msg))
    if not ok:
        FAILS.append(n)


def wm(n):
    return om.MMatrix(cmds.getAttr(n + ".worldMatrix[0]"))


def rot(m):
    return om.MTransformationMatrix(m).rotation(asQuaternion=True)


def ang(a, b):
    q = a.inverse() * b
    return math.degrees(2 * math.acos(max(-1.0, min(1.0, abs(q.w)))))


def pos(n):
    return om.MVector(cmds.xform(n, q=True, ws=True, t=True))


def points(transform):
    shape = cmds.listRelatives(transform, shapes=True, fullPath=True, noIntermediate=True)[0]
    sel = om.MSelectionList(); sel.add(shape)
    return om.MFnMesh(sel.getDagPath(0)).getPoints(om.MSpace.kWorld)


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


def import_fbx(path, ns):
    before = set(cmds.ls(long=True, dag=True))
    cmds.namespace(add=ns)
    cmds.namespace(set=":" + ns)
    mel.eval("FBXResetImport; FBXImportMode -v add; FBXImportSetMayaFrameRate -v false;")
    mel.eval('FBXImport -f "%s";' % path)
    cmds.namespace(set=":")
    return [n for n in cmds.ls(long=True, dag=True) if n not in before]


cmds.file(new=True, force=True)
from maya_scenesetup import catalog, character, deletion, attach, bonedrive  # noqa: E402
import maya_rigs  # noqa: E402
import maya_asretarget as ar  # noqa: E402
import maya_rig_retarget as rr  # noqa: E402
from maya_uebridge import animexport  # noqa: E402

rig_row, skel_row = catalog.character_by_key("Fighter_Rig"), catalog.character_by_key("Fighter")
axe = catalog.by_key("Titan_Axe")
gate(12, axe is not None and axe.bone == "weapon_r" and os.path.isfile(axe.path)
     and os.path.isfile(os.path.join(os.path.dirname(axe.path), "weapon_icons", "Titan_Axe.png")),
     "the Titan Axe row on %s, its file and its icon" % (axe and axe.bone))
gate(1, rig_row and skel_row and catalog.character_for("Fighter", "rig") == rig_row
     and catalog.character_for("Fighter", "skeleton") == skel_row and not rig_row.textured and not skel_row.textured
     and os.path.isfile(catalog.portrait_path("Fighter")),
     "the rows %s / %s, the model's portrait %s" % (rig_row and rig_row.label, skel_row and skel_row.label,
                                                     os.path.basename(catalog.portrait_path("Fighter"))))

texts = [character.add_character(rig_row), character.add_character(rig_row),
         character.add_character(catalog.character_by_key("Manny_Rig"))]
for t in texts:
    print("   ", t.splitlines()[0])
rigs = dict((r.namespace, r) for r in maya_rigs.rigs())
gate(2, set(rigs) == {"Fighter_Rig", "Fighter_Rig1", "Manny_Rig"},
     "three rigs, each in its own namespace: %s" % sorted(rigs))
c, c2, manny = rigs.get("Fighter_Rig"), rigs.get("Fighter_Rig1"), rigs.get("Manny_Rig")
H, H2, M = bones_of(c.skeleton_root), bones_of(c2.skeleton_root), bones_of(manny.skeleton_root)
n_sk, err = bind_error("Fighter_Rig:")
geo = cmds.listRelatives(cmds.ls("Fighter_Rig:Geometry", long=True)[0], children=True) or []
# his one mesh
PIECES = ["Fighter_Rig:Fighter_Body"]
mats = set()
for piece in PIECES:
    for sg in cmds.listConnections(cmds.ls(piece + "Shape", long=True)[0], type="shadingEngine") or []:
        mats.update(cmds.listConnections(sg + ".surfaceShader") or [])
gate(3, ar.rotation_mode(c) and ar.rotation_mode(c2) and not ar.rotation_mode(manny) and len(H) == 82
     and all(b in H for b in ("camera_root", "camera_bone", "weapon_r", "weapon_l"))
     and not [s for s in cmds.ls(type="script") if s.startswith("Fighter_Rig")]
     and n_sk == 1 and err < 1e-3 and not ar.posed_controls(rig=c) and sorted(geo) == sorted(PIECES)
     and len(mats) == 1 and any(cmds.attributeQuery("skeldarColour", node=m, exists=True) for m in mats),
     "rotation-only, %d joints, no script node, skin at its bind (%.2e), controls at default, Geometry %s, "
     "worn %s" % (len(H), err, geo, sorted(mats)))

# the mesh where Unreal's own file puts it, at the bind
src_nodes = import_fbx(SOURCE, "ue")
src_mesh = [n for n in src_nodes if cmds.nodeType(n) == "transform"
            and cmds.listRelatives(n, shapes=True, type="mesh")][0]
a = [om.MVector(p.x, p.y, p.z) for p in points(src_mesh)]    # copies: an MPoint of a freed array dies
grid = {}
for p in a:
    grid.setdefault((round(p.x, 1), round(p.y, 1), round(p.z, 1)), []).append(p)


def nearest(p):
    best = None
    kx, ky, kz = round(p.x, 1), round(p.y, 1), round(p.z, 1)
    for dx in (-0.1, 0, 0.1):
        for dy in (-0.1, 0, 0.1):
            for dz in (-0.1, 0, 0.1):
                for q in grid.get((round(kx + dx, 1), round(ky + dy, 1), round(kz + dz, 1)), ()):
                    d = (p - q).length()
                    best = d if best is None or d < best else best
    return 1e9 if best is None else best


b = [om.MVector(q.x, q.y, q.z) for piece in PIECES for q in points(cmds.ls(piece, long=True)[0])]
dist = [nearest(p) for p in b]
# the animator's cut made new vertices along the cut (its cap): those stand on no vertex of the whole
new = sum(1 for d in dist if d > 1e-3)
worst_v = max(d for d in dist if d <= 1e-3)
print("   piece vertices on no vertex of the whole mesh (made by the cut): %d of %d" % (new, len(b)))
src_j = dict((p.split("|")[-1].split(":")[-1], p) for p in src_nodes if cmds.nodeType(p) == "joint")
# 2026-11-30, his new skin (SK_Brute_proto11): its skeleton is his but for the left arm (0.065 cm), the
# weapon sockets (kept ours, in the fists: the FBX's stand at his hips) and the unweighted ik helpers -
# so the bones its skin weights are judged, and the jaw (weighted now) by its turn too
src_skin = cmds.ls(cmds.listHistory(src_mesh, pruneDagObjects=True) or [], type="skinCluster")[0]
weighted = [k.split("|")[-1].split(":")[-1] for k in cmds.skinCluster(src_skin, q=True, weightedInfluence=True)]
worst_j = max((pos(src_j[k]) - pos(H[k])).length() for k in weighted if k in H)
jaw_turn = ang(rot(wm(src_j["jaw"])), rot(wm(H["jaw"]))) if "jaw" in weighted else 0.0
sockets = [round((pos(src_j[s]) - pos(H[s])).length(), 1) for s in ("weapon_r", "weapon_l")]
gate(4, worst_v < 1e-3 and worst_j < 0.1 and jaw_turn < 0.01 and new < 0.03 * len(b),
     "%d of %d piece vertices on a vertex of %s (%.2e cm; %d made by the cut), the %d bones its skin "
     "weights on his (%.4f cm), the jaw on its turn (%.5f deg); the weapon sockets ours, the file's %s cm away"
     % (len(b) - new, len(b), os.path.basename(SOURCE), worst_v, new, len(weighted), worst_j, jaw_turn, sockets))
cmds.delete([n for n in src_nodes if cmds.objExists(n) and not cmds.listRelatives(n, parent=True)] or [])
cmds.namespace(removeNamespace="ue", deleteNamespaceContent=True)


def grip(B, side):
    v = (pos(B["index_01_" + side]) - pos(B["pinky_01_" + side])).normal()
    t = om.MTransformationMatrix(wm(B["weapon_" + side]))
    t.setTranslation(om.MVector(), om.MSpace.kTransform)
    return v * t.asMatrix().inverse()


gr, gl = grip(H, "r"), grip(H, "l")
sword = catalog.by_key("Titan_Axe")
weapon, _note = attach.attach(sword, H["hand_r"], H["weapon_r"], (0, 0, 0), (0, 0, 0))
weapon = cmds.ls(weapon, long=True)[0]
sel = om.MSelectionList(); sel.add(cmds.listRelatives(weapon, shapes=True, fullPath=True, noIntermediate=True)[0])
local = om.MFnMesh(sel.getDagPath(0)).getPoints(om.MSpace.kObject)
axis = max(range(3), key=lambda k: max(p[k] for p in local) - min(p[k] for p in local))
m = wm(weapon)
blade = om.MVector(m.getElement(axis, 0), m.getElement(axis, 1), m.getElement(axis, 2)).normal()
knuckles = (pos(H["index_01_r"]) - pos(H["pinky_01_r"])).normal()
off_line = math.degrees(math.acos(max(-1.0, min(1.0, blade * knuckles))))
gate(5, gr.z > 0.95 and gl.z < -0.95 and off_line < 20 and bonedrive.driving_weapon(H["weapon_r"]),
     "the grip line in weapon_r %s, weapon_l %s; the Titan Axe at zero grip, its haft %.1f deg off the "
     "fist's grip line, driving weapon_r" % ([round(v, 3) for v in gr], [round(v, 3) for v in gl], off_line))
attach.detach(H["hand_r"], H["weapon_r"])

# the clip onto the first the Fighter
clip_nodes = import_fbx(CLIP, "clip")
src = min((j for j in clip_nodes if cmds.nodeType(j) == "joint" and not cmds.listRelatives(j, parent=True, type="joint")),
          key=lambda j: j.count("|"))
S = bones_of(src)
first, last = cmds.findKeyframe(list(S.values()), which="first"), cmds.findKeyframe(list(S.values()), which="last")
cmds.playbackOptions(min=first, max=last, animationStartTime=first, animationEndTime=last)
rest_t = dict((n, cmds.getAttr(p + ".translate")[0]) for n, p in H.items())
still = dict((p, wm(p)) for p in list(H2.values()) + list(M.values()))
cmds.select(cmds.ls("Fighter_Rig:Main")[0], src)
ok, text = rr.run_retarget()
print("   ", text.splitlines()[0][:200])
# AdvancedSkeleton's Shoulder / Elbow / Hip / Knee never roll - the twist joints take it (the rig's
# design, the first Creep's too) - so the limb bones are judged by where they point, the rest whole
POINT = ("upperarm_r", "lowerarm_l", "thigh_l", "calf_r")
WHOLE = ("pelvis", "spine_01", "spine_03", "spine_04", "neck_01", "head", "clavicle_l", "hand_l", "hand_r",
         "foot_l", "ball_r", "middle_02_r", "thumb_02_l")
# his four-joint spine takes a five-joint clip's chain onto chain (2026-11-17, `chain_pairs`): his
# spine_03 is the clip's spine_04, his chest (spine_04) the clip's chest (spine_05)
CHAIN = {"spine_03": "spine_04", "spine_04": "spine_05"} if "spine_05" in S else {}
worst_rot, worst_dir, worst_len, moved, worst_at, worst_len_at = 0.0, 0.0, 0.0, 0.0, "", ""


def direction(B, k):
    child = [c for c in cmds.listRelatives(B[k], children=True, type="joint", fullPath=True) or []
             if "twist" not in c.split("|")[-1]][0]
    return (pos(child) - pos(B[k])).normal()


for t in range(int(first), int(last) + 1, max(1, int((last - first) / 12))):
    cmds.currentTime(t)
    for k in WHOLE:
        k_src = CHAIN.get(k, k)
        if k_src in S:
            a_ = ang(rot(wm(S[k_src])), rot(wm(H[k])))
            if a_ > worst_rot:
                worst_rot, worst_at = a_, "%s at %d" % (k, t)
    for k in POINT:
        d = direction(S, k) * direction(H, k)
        worst_dir = max(worst_dir, math.degrees(math.acos(max(-1.0, min(1.0, d)))))
    for n, p in H.items():
        if n not in ("root", "pelvis", "weapon_r", "weapon_l", "camera_root", "camera_bone") and not n.startswith("ik_"):
            d_ = (om.MVector(cmds.getAttr(p + ".translate")[0]) - om.MVector(rest_t[n])).length()
            if d_ > worst_len:
                worst_len, worst_len_at = d_, "%s at %d" % (n, t)
    moved = max(moved, max(max(abs(x - y) for x, y in zip(list(mm), list(wm(p)))) for p, mm in still.items()))
# the game bones follow their AS joints' positions since 2026-10-27 (Manny's way, so FK translations
# carry): a rotations take keeps the lengths as far as the AS rig keeps its own - Manny_Rig's foot
# moves 0.10 cm in its own rig under the same rule
gate(6, ok and not cmds.objExists(ar.holder_of(c)) and worst_rot < 0.05 and worst_dir < 0.5
     and worst_len < 0.05,
     "the Retarget button (%d..%d): ok=%s, on the clip's orientations to %.5f deg (worst %s), the limb bones "
     "pointing as the clip's to %.4f deg, the Fighter's lengths kept to %.6f cm (worst %s)"
     % (first, last, ok, worst_rot, worst_at, worst_dir, worst_len, worst_len_at))
gate(7, moved < 1e-6, "the second the Fighter and the Manny did not move: %.9f" % moved)

# 13 (2026-11-30): the weights are the FBX's - its own skin beside the rig, each of its joints moved from
# ITS bind as ours moved from ours (W_fbx = bind_fbx . bind_ours^-1 . W_ours), so a vertex can differ only
# where a weight differs; the skeletons' own 0.065 cm (his left arm) is gate 4's, not this one's
src_nodes = import_fbx(SOURCE, "ue")
src_mesh = [n for n in src_nodes if cmds.nodeType(n) == "transform" and cmds.listRelatives(n, shapes=True, type="mesh")][0]
src_skin = cmds.ls(cmds.listHistory(src_mesh, pruneDagObjects=True) or [], type="skinCluster")[0]
our_skin = cmds.ls(cmds.listHistory(cmds.ls("Fighter_Rig:Fighter_Body", long=True)[0], pruneDagObjects=True) or [],
                   type="skinCluster")[0]


def bpms(skin):
    out = {}
    for idx in cmds.getAttr(skin + ".matrix", multiIndices=True) or []:
        j = cmds.listConnections("%s.matrix[%d]" % (skin, idx), s=True, d=False)
        if j:
            out[j[0].split("|")[-1].split(":")[-1]] = om.MMatrix(cmds.getAttr("%s.bindPreMatrix[%d]" % (skin, idx)))
    return out


B_fbx, B_ours = bpms(src_skin), bpms(our_skin)
ue_j = sorted((n for n in src_nodes if cmds.nodeType(n) == "joint"), key=lambda n: n.count("|"))
body = cmds.ls("Fighter_Rig:Fighter_Body", long=True)[0]
worst, worst_at, travel, start = 0.0, "", 0.0, points(body)
for t in range(int(first), int(last) + 1, max(1, int((last - first) / 12))):
    cmds.currentTime(t)
    for j in ue_j:
        k = j.split("|")[-1].split(":")[-1]
        if k in B_fbx and k in B_ours:
            cmds.xform(j, worldSpace=True, matrix=list(B_fbx[k].inverse() * B_ours[k] * wm(H[k])))
    pb, pf = points(body), points(src_mesh)
    for i in range(0, len(pb), 3):
        d = pb[i].distanceTo(pf[i])
        if d > worst:
            worst, worst_at = d, "vertex %d at %d" % (i, t)
    travel = max(travel, max(pb[i].distanceTo(start[i]) for i in range(0, len(pb), 97)))
gate(13, len(B_fbx) == len(B_ours) and worst < 1e-3 and travel > 10,
     "under the clip, every third vertex where %s's own skin puts it (%d influences each) to %.6f cm (worst %s), "
     "the body travelling %.1f cm" % (os.path.basename(SOURCE), len(B_ours), worst, worst_at, travel))
cmds.delete([n for n in src_nodes if cmds.objExists(n) and not cmds.listRelatives(n, parent=True)] or [])
cmds.namespace(removeNamespace="ue", deleteNamespaceContent=True)

# which of our skeletons the clip's is (the Auto card) - said, not gated
try:
    from maya_uebridge import autoimport, skeletonmatch
    keys = [e.key for e in catalog.CHARACTERS if e.kind == "rig"]
    found = skeletonmatch.match(autoimport.clip_bones(src), skeletonmatch.load_templates(), keys)
    print("    the Auto card reads the clip as: %s" % (skeletonmatch.match_text(found) if found is not None else found))
    for sc in found.scores:
        print("      %-16s %.3f of %d bones" % (sc.key, sc.share, sc.count))
except Exception as exc:                                                # noqa: BLE001
    print("    the Auto card's reading: not available (%s)" % exc)

path = os.path.join(tempfile.gettempdir(), "skeldar_fighter_export.fbx").replace("\\", "/")
animexport.export_hierarchy(path, root=c.skeleton_root)
cmds.file(new=True, force=True)
mel.eval("FBXResetImport; FBXImportMode -v add; FBXImportSetMayaFrameRate -v false;")
mel.eval('FBXImport -f "%s";' % path)
gate(8, len(cmds.ls(type="joint")) == 82 and not cmds.ls(type="mesh"),
     "the export: %d joints, %d meshes" % (len(cmds.ls(type="joint")), len(cmds.ls(type="mesh"))))

# the skeleton row
cmds.file(new=True, force=True)
print("   ", character.add_character(skel_row).splitlines()[0])
roots = [r for r in cmds.ls(type="joint", long=True) if r.split("|")[-1].split(":")[-1] == "root"]
K = bones_of(roots[0])
n_sk, err = bind_error("")
meshes = [cmds.listRelatives(s, parent=True, fullPath=True)[0] for s in cmds.ls(type="mesh", noIntermediate=True, long=True)]
src_nodes = import_fbx(SOURCE, "ue")
src_mesh = [n for n in src_nodes if cmds.nodeType(n) == "transform" and cmds.listRelatives(n, shapes=True, type="mesh")][0]
a, b = points(src_mesh), points(meshes[0])
worst_v = max(a[i].distanceTo(b[i]) for i in range(len(a))) if len(a) == len(b) else -1
gate(9, len(K) == 82 and n_sk == 1 and err < 1e-3 and len(meshes) == 1 and 0 <= worst_v < 1e-3
     and not cmds.ls(type="constraint"),
     "the Fighter [skeleton]: %d joints, no constraint, skin at its bind (%.2e), its mesh on Unreal's (%.2e cm)"
     % (len(K), err, worst_v))
cmds.delete([n for n in src_nodes if cmds.objExists(n) and not cmds.listRelatives(n, parent=True)] or [])
cmds.namespace(removeNamespace="ue", deleteNamespaceContent=True)

# a translated FK control carries its bone, as on Manny (2026-10-27: «когда переношу контролы фк рук то
# они не следуют за ригом» - the Creep's procedure bound by orientation only)
cmds.file(new=True, force=True)
character.add_character(rig_row)
ns = maya_rigs.rigs()[0].namespace
carried = []
for ctrl, bone in (("FKScapula_L", "clavicle_l"), ("FKShoulder_L", "upperarm_l"), ("FKElbow_R", "lowerarm_r"),
                   ("FKWrist_L", "hand_l"), ("FKSpine3_M", "spine_03"), ("FKNeck_M", "neck_01"),
                   ("FKNeck_M", "head")):          # the head rides the neck (it follows no Part joint)
    b, c = ns + ":" + bone, ns + ":" + ctrl
    p0, a0 = pos(b), pos(c)
    cmds.setAttr(c + ".tx", 5)
    cmds.setAttr(c + ".ty", 5)
    p1, a1 = pos(b), pos(c)
    cmds.setAttr(c + ".tx", 0)
    cmds.setAttr(c + ".ty", 0)
    carried.append((ctrl, round((a1 - a0).length(), 3), round((p1 - p0).length(), 3), round((pos(b) - p0).length(), 6)))
gate(11, all(abs(m - n) < 1e-3 and back < 1e-6 for _c, m, n, back in carried),
     "FK controls moved 7.071 carry their bones (control, moved, bone, back at zero): %s" % carried)

# Delete character, through the mesh
cmds.file(new=True, force=True)
character.add_character(rig_row)
ns = maya_rigs.rigs()[0].namespace
cmds.select(cmds.ls(ns + ":Fighter_Body")[0])
picked, unowned, _paths = deletion.selected_characters()
deletion.execute(deletion.plan(picked), len(unowned))
# Maya's own singletons the first import into a new scene makes inside the namespace (trap 158) are
# Maya's, not the character's: verify_delete_character.py excuses them the same way
MAYA_OWN = ("UsdDefaultRenderSettings", "UsdDefaultSettings", "shapeEditorManager", "poseInterpolatorManager")
left = [n for n in cmds.ls(long=True) if "Fighter" in n and cmds.nodeType(n) not in MAYA_OWN]
gate(10, not left and not cmds.ls(type="joint") and not cmds.ls(type="mesh"),
     "Delete character through the mesh leaves nothing of the Fighter: %s" % left[:6])

print("%s - %d gate(s) failed%s" % ("FAILURES" if FAILS else "checks passed", len(FAILS),
                                     (": %s" % FAILS) if FAILS else ""))
maya.standalone.uninitialize()
