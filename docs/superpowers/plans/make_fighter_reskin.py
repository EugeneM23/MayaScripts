"""The Fighter's new skin (SK_Brute_proto11) in place of his old mesh, on his own skeleton and rig.

    mayapy make_fighter_reskin.py                  both scenes below, each in its own mayapy (trap 122)
    mayapy make_fighter_reskin.py <scene .mb>      one of them

mayapy STANDALONE, 2026-11-30 (spec: docs/superpowers/specs/2026-11-30-fighter-reskin-design.md). The
animator: «Это новый скин для файтера необходимо заменить тот который у нас сейчас в плагине»; asked,
the weapon sockets stay ours (in the fists). Measured first: the FBX's skeleton IS his (80 joints, the
same parents, every body bone to 0.065 cm), so the rig is not rebuilt; only the mesh changes.

For `sources/fighter/Fighter_Source.mb` (the input of rebuild_fighter_rig.py) and `Fighter_RigBuilt.mb`
(the input of make_fighter_assets.py), at the bind:

- `sources/fighter/SK_Brute_proto11.FBX` imported into a namespace; the bones its skin weights checked
  against ours (places to 0.1 cm);
- **the jaw turned onto the FBX's**: it now carries weight, rides the head with no control, and an
  exported clip writes its local rotation - a bind 4.2 deg off Unreal's would turn the game mesh's jaw
  in every clip;
- a copy of the FBX's mesh at its bind becomes `Fighter_Body`, skinned to our game joints with the FBX's
  weights vertex for vertex, its two slots on two grey materials of ours (`Fighter_Mat0`, `Fighter_Mat1`
  - Add paints a palette colour anyway), the old mesh's parent, layers and locks;
- the old mesh, its skin and history out, the FBX's namespace out, one bind pose over every joint
  (traps 79 / 91), unused shading out.

Refuses (raises) unless every vertex stands where the FBX has it (1e-3 cm), the normals and the hard
edges are the FBX's, and every skin is at its bind. Then: make_fighter_assets.py on Fighter_RigBuilt.mb.
"""
import math
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.normpath(os.path.join(HERE, "..", "..", ".."))
FIGHTER = os.path.join(REPO, "sources", "fighter").replace("\\", "/")
FBX = FIGHTER + "/SK_Brute_proto11.FBX"
SCENES = (FIGHTER + "/Fighter_Source.mb", FIGHTER + "/Fighter_RigBuilt.mb")
MESH = "Fighter_Body"
NS = "reskin"
MATS = ("Fighter_Mat0", "Fighter_Mat1")
GREY = (0.5, 0.5, 0.5)
SOCKETS = ("weapon_r", "weapon_l")
JAW = "jaw"
PLACE_TOL = 0.1          # cm: his left arm stands 0.065 cm off the old file's in the new one
SOLID_AREA = 1e-2        # cm2: the normals are compared on faces at least this big

if __name__ == "__main__" and len(sys.argv) == 1:
    for scene in SCENES:
        print("=" * 20, scene)
        sys.stdout.flush()
        if subprocess.call([sys.executable, os.path.abspath(__file__), scene]):
            raise SystemExit("reskin of %s failed" % scene)
    raise SystemExit(0)

# make_creep2_elbow_cut.py's swap helpers (it brings make_creep2_body_assets.py's and
# make_creep2_assets.py's: standalone, the plug-ins, the empty working folder, bind_error ...)
CUT = os.path.join(HERE, "make_creep2_elbow_cut.py")
E = {"__name__": "creep2_elbow", "__file__": CUT}
exec(compile(open(CUT, encoding="utf-8").read(), CUT, "exec"), E)

import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402
import maya.api.OpenMaya as om  # noqa: E402

leaf, mfn, skin_of, weights_of = E["leaf"], E["mfn"], E["skin_of"], E["weights_of"]
face_materials, world_copy, skin_with, game_of = E["face_materials"], E["world_copy"], E["skin_with"], E["game_of"]
uid, path, wm = E["uid"], E["path"], E["G"]["wm"]
C2 = E["C2"]
whole_bind_pose = E["G"]["whole_bind_pose"]
LOCKABLE = ("translate", "rotate", "scale", "tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz", "v")


def turn(a, b):
    qa = om.MTransformationMatrix(a).rotation(asQuaternion=True)
    qb = om.MTransformationMatrix(b).rotation(asQuaternion=True)
    return math.degrees(2 * math.acos(min(1.0, abs((qa.inverse() * qb).w))))


def place(n):
    return om.MVector(cmds.xform(n, q=True, ws=True, t=True))


def normals(transform):
    """Every face-vertex normal in world space on a face of SOLID_AREA or more, the locked count and the
    hard edges. The FBX's normals are not locked: Maya computes them from the points and the edge flags,
    and on its 1395 sliver faces (1e-8 .. 1e-3 cm2) that sum turns any way at all under a freeze."""
    shape = cmds.listRelatives(transform, shapes=True, fullPath=True, noIntermediate=True)[0]
    fn = mfn(shape)
    arr = fn.getNormals(om.MSpace.kWorld)
    counts, ids = fn.getNormalIds()
    it = om.MItMeshPolygon(om.MSelectionList().add(shape).getDagPath(0))
    solid = []
    while not it.isDone():
        solid.append(it.getArea(om.MSpace.kWorld) >= SOLID_AREA)
        it.next()
    kept, k = [], 0
    for f, c in enumerate(counts):
        kept += [om.MVector(arr[ids[k + j]]) if solid[f] else None for j in range(c)]
        k += c
    locked = sum(1 for i in range(len(arr)) if fn.isNormalLocked(i))
    hard = sum(1 for e in range(fn.numEdges) if not fn.isEdgeSmooth(e))
    return kept, locked, hard


def import_fbx():
    before = set(cmds.ls(long=True))
    if not cmds.namespace(exists=":" + NS):
        cmds.namespace(add=":" + NS)
    cmds.namespace(set=":" + NS)
    try:
        mel.eval("FBXResetImport; FBXImportMode -v add; FBXImportSetMayaFrameRate -v false;")
        mel.eval('FBXImport -f "%s";' % FBX)
    finally:
        cmds.namespace(set=":")
    return [n for n in cmds.ls(long=True) if n not in before]


def drop_namespace():
    for node in cmds.ls(NS + ":*") or []:
        try:
            cmds.lockNode(node, lock=False)
        except Exception:                                                 # noqa: BLE001
            pass
    try:
        cmds.namespace(removeNamespace=":" + NS, deleteNamespaceContent=True)
    except RuntimeError:                                                  # trap 158
        for node in cmds.ls(NS + ":*") or []:
            try:
                cmds.delete(node)
            except Exception:                                             # noqa: BLE001
                pass
        cmds.namespace(removeNamespace=":" + NS, mergeNamespaceWithRoot=True)


def grey_material(name):
    if cmds.objExists(name):
        cmds.rename(name, name + "_old")
    mat = cmds.shadingNode("lambert", asShader=True, name=name)
    cmds.setAttr(mat + ".color", *GREY, type="double3")
    sg = cmds.sets(renderable=True, noSurfaceShader=True, empty=True, name=name + "SG")
    cmds.connectAttr(mat + ".outColor", sg + ".surfaceShader", force=True)
    return sg


def reskin(scene):
    cmds.file(scene, open=True, force=True, executeScriptNodes=False)
    for node in cmds.ls(type="UsdDefaultSettings") or []:                 # trap 121
        if node != "UsdDefaultSettings" and cmds.objExists(node):
            cmds.lockNode(node, lock=False)
            cmds.delete(node)
    old = [t for t in cmds.ls(MESH, long=True) if cmds.listRelatives(t, shapes=True, type="mesh")]
    assert len(old) == 1, old
    old = old[0]
    root, game = game_of(old)
    joints = len(game)
    parent = (cmds.listRelatives(old, parent=True, fullPath=True) or [None])[0]
    layers = cmds.listConnections(old, type="displayLayer") or []
    vis = cmds.listConnections(old + ".visibility", s=True, d=False, plugs=True) or []
    locks = [a for a in LOCKABLE if cmds.attributeQuery(a, node=old, exists=True) and cmds.getAttr(old + "." + a, lock=True)]
    history = [h for h in cmds.listHistory(old) if cmds.nodeType(h) in ("skinCluster", "tweak", "groupParts", "groupId")]
    rest = dict((uid(j), wm(j)) for j in game.values())
    print("%s: %s under %s, skinned to %d of his %d joints, bind off by %.2e"
          % (os.path.basename(scene), old, parent, len(cmds.skinCluster(skin_of(old), q=True, influence=True)),
             joints, C2["bind_error"]()))

    nodes = import_fbx()
    src = [n for n in nodes if cmds.nodeType(n) == "transform" and cmds.listRelatives(n, shapes=True, type="mesh")]
    assert len(src) == 1, src
    src = src[0]
    src_root, src_game = game_of(src)
    names, flat, n = weights_of(src)
    weighted = sorted(set(names[k] for k in range(n) if max(flat[v * n + k] for v in range(len(flat) // n)) > 1e-6))
    assert len(src_game) == 80, len(src_game)
    missing = sorted(set(src_game) - set(game))
    assert not missing, "bones of the FBX he does not have: %s" % missing
    far = sorted(((k, (place(src_game[k]) - place(game[k])).length()) for k in weighted), key=lambda r: -r[1])
    turned = sorted(((k, turn(wm(src_game[k]), wm(game[k]))) for k in weighted), key=lambda r: -r[1])
    print("  the FBX's weighted bones on his: places to %.4f cm (%s), turns to %.4f deg (%s)"
          % (far[0][1], far[0][0], turned[0][1], turned[0][0]))
    assert far[0][1] < PLACE_TOL, "the FBX's skeleton is not his: %s" % far[:5]
    for s in SOCKETS:
        print("  %s kept ours: the FBX's stands %.1f cm away (asked: the sockets stay in the fists)"
              % (s, (place(src_game[s]) - place(game[s])).length()))

    # the jaw onto the FBX's turn (it rides the head; the head is the FBX's to the digit)
    jaw = game[JAW]
    driven = [a for a in ("rotate", "rx", "ry", "rz", "jointOrient", "jox", "joy", "joz")
              if cmds.listConnections(jaw + "." + a, s=True, d=False)]
    assert not driven and not cmds.listRelatives(jaw, children=True, type="constraint"), "the jaw is driven: %s" % driven
    was = turn(wm(src_game[JAW]), wm(jaw))
    for a in ("rotate", "jointOrient"):
        cmds.setAttr(jaw + "." + a, lock=False)
    cmds.setAttr(jaw + ".rotateOrder", cmds.getAttr(src_game[JAW] + ".rotateOrder"))
    cmds.setAttr(jaw + ".jointOrient", *cmds.getAttr(src_game[JAW] + ".jointOrient")[0], type="double3")
    cmds.setAttr(jaw + ".rotate", *cmds.getAttr(src_game[JAW] + ".rotate")[0], type="double3")
    now = turn(wm(src_game[JAW]), wm(jaw))
    print("  the jaw turned onto the FBX's: %.4f deg off -> %.6f" % (was, now))
    assert now < 0.01, now

    pts = [om.MVector(p.x, p.y, p.z) for p in mfn(src).getPoints(om.MSpace.kWorld)]
    src_normals, src_locked, src_hard = normals(src)
    faces = dict((m, sorted(set(ids))) for m, ids in
                 face_materials(cmds.listRelatives(src, shapes=True, fullPath=True, noIntermediate=True)[0]).items())
    cmds.rename(old, MESH + "_Old")
    old = cmds.ls(MESH + "_Old", long=True)[0]
    du_id = world_copy(src, MESH, parent=parent)
    skin = skin_with(du_id, names, flat, n, game, skin_of(src), name=MESH)
    du = path(du_id)
    slots = sorted(faces)
    assert len(slots) == len(MATS), slots
    sgs = []
    for mat_name, slot in zip(MATS, slots):
        sg = grey_material(mat_name)
        cmds.sets(["%s.f[%d]" % (du, f) for f in faces[slot]], edit=True, forceElement=sg)
        sgs.append((slot, mat_name, len(faces[slot])))
    cmds.delete(old)
    cmds.delete([h for h in history if cmds.objExists(h)])
    cmds.rename(skin, MESH + "_skinCluster")
    drop_namespace()
    du = path(du_id)
    for plug in vis:
        cmds.connectAttr(plug, du + ".visibility", force=True)
    for layer in layers:
        cmds.editDisplayLayerMembers(layer, du, noRecurse=True)
    for a in locks:
        cmds.setAttr(du + "." + a, lock=True)
    pose = whole_bind_pose(root, cmds.ls(type="skinCluster"))
    deleted = []
    C2["unused_shading"](deleted)

    du = path(du_id)
    cmds.dgdirty(du)
    got = mfn(du).getPoints(om.MSpace.kWorld)
    off = max((om.MVector(got[i].x, got[i].y, got[i].z) - pts[i]).length() for i in range(len(pts)))
    got_normals, locked, hard = normals(du)
    pairs = [(a, b) for a, b in zip(src_normals, got_normals) if a is not None]
    bent = max(math.degrees(math.acos(max(-1.0, min(1.0, a.normal() * b.normal())))) for a, b in pairs)
    drift = max(max(abs(x - y) for x, y in zip(list(m), list(wm(path(u))))) for u, m in rest.items()
                if leaf(path(u)) != JAW)
    err = C2["bind_error"]()
    left = [x for x in cmds.ls(NS + ":*") or []]
    mats = [m for m in cmds.ls(materials=True) if m not in ("lambert1", "standardSurface1", "particleCloud1", "openPBR_shader1")]
    print("  %s: %d vertices on the FBX's to %.2e cm, normals on %d face-vertices of solid faces to %.4f deg, "
          "%d locked (the FBX %d), %d hard edges (the FBX %d); slots %s; skin off its bind %.2e; bones moved %.2e; "
          "%s with %d members; materials %s; deleted %s"
          % (MESH, len(got), off, len(pairs), bent, locked, src_locked, hard, src_hard, sgs, err, drift, pose,
             len(cmds.dagPose(pose, q=True, members=True) or []), mats, deleted))
    # the copy's points are the FBX's frozen through its -90 X (1.7e-5 cm of float32): on a 1e-2 cm2 face
    # that turns a computed normal by a few hundredths of a degree
    assert len(got) == len(pts) and off < 1e-3 and bent < 0.1 and hard == src_hard and locked == src_locked, \
        "the mesh is not the FBX's"
    assert err < 1e-3 and drift < 1e-6 and not left, (err, drift, left)
    assert len(cmds.ls(root, dag=True, type="joint")) == joints, "the skeleton changed"
    cmds.file(save=True, type="mayaBinary", force=True)
    print("  saved %s (%.1f MB)" % (scene, os.path.getsize(scene) / 1e6))


if __name__ == "__main__":
    reskin(os.path.abspath(sys.argv[1]).replace("\\", "/"))
    import maya.standalone
    maya.standalone.uninitialize()
