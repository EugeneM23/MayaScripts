"""Build the Main Hero assets: the textures, the source, the rig, the skeleton and the clothing.

    mayapy make_mainhero_assets.py               every step, each in its own mayapy (trap 122)
    mayapy make_mainhero_assets.py textures      SkeldarAnim/assets/MainHero/*.jpg
    mayapy make_mainhero_assets.py source        sources/mainhero/MainHero_Source.mb
    mayapy make_mainhero_assets.py rig           SkeldarAnim/assets/MainHero_Rig.ma
    mayapy make_mainhero_assets.py skeleton      SkeldarAnim/assets/MainHero_Skeleton.ma
    mayapy make_mainhero_assets.py armor <key>   SkeldarAnim/assets/Armor/<key>.ma

2026-11-20, the animator: «взяти актуального головного перонажа з проекту Атон і додати в плагін
Skeldar по всім правилам пайплайну, і скелет і ріг і одяг, наплічники окремо».  The hero is what
Atone's BP_Character wears.  2026-12-10, «заміни Main Hero на актуальну модель разом зі скелетом»:
/Game/Characters/Main_Hero/MainHero/SK_MainHeroProto_Skinned5 on its own skeleton
SK_MainHeroProto_Skinned5_Skeleton - Manny's 93 bones where they stood (to 0.09 cm) plus 117
corrective bones (finger half / in / dip / pip / mcp / palm, metacarpal slides, forearm and
upper-arm correctives) that carry skin weight.  So it is still the Playerchar's road
(make_playerchar_assets.py, whose helpers it uses): Manny_Rig with Manny's meshes out and the hero's
body in, the correctives added under their game bones at the hero's bind (they ride their parents:
nothing in Maya drives them, as Unreal's correctives solver does), its skeleton, and the outfit as
skinned clothing.

Unreal's FBX export drops the six sections that run cloth simulation (cape, skirts, three chain
strands), so sources/mainhero/SK_MainHero_Full.fbx was written from a Geometry Script copy of the
mesh (export_mainhero_from_unreal.py + the full-mesh step): 19 material slots, LOD0, the original
vertex order, the same skeleton.  The three `artefacts_sim_*_proxy` slots are the cloth simulation's
cages (trap 92) and are left out; the bones `joint`, `AB_Armor_Shoulder_L/R` carry no weight and go.

- body (the character, as the Playerchar: «по умолчанию без одягу» is the rule): the head (slot 8),
  eyes (7), the hands and arms (6, textured since Skinned5) and the suit with its boots (9) -- one
  mesh `Body`, four materials: the suit and the hands in their own colour and normal maps, the
  head and the eyes in flat colours (M_HeroBody has no texture).  `Body_1P` the Playerchar's limb
  rule.
- clothing (PIECES): helmet, chainmail (coif + neck chains), chains (the three hanging strands),
  cape, skirt, shoulders -- the three shoulder layers, a piece of their own as asked.
"""
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.normpath(os.path.join(HERE, "..", "..", ".."))
PLUGIN = os.path.join(REPO, "SkeldarAnim")
ASSETS = os.path.join(PLUGIN, "assets").replace("\\", "/")
SRC_DIR = os.path.join(REPO, "sources", "mainhero").replace("\\", "/")
FBX = SRC_DIR + "/SK_MainHero_Full.fbx"
SOURCE = SRC_DIR + "/MainHero_Source.mb"
RIG = ASSETS + "/MainHero_Rig.ma"
SKELETON = ASSETS + "/MainHero_Skeleton.ma"
MAPS = "MainHero/"
# material -> (Unreal's colour map, its normal map, (ScaleU, ScaleV, OffsetV) of its instance, v
# counted from the top there). The scale goes into the mesh's own uvs (scale_uvs): the gear lies on
# two tiles, which a place2dTexture's repeat wraps before it scales
MAPPED = {
    "Boots": ("T_MainHero6_Boots_D", "T_MainHero6_Boots_N", (1.0, 1.0, 0.0)),
    "Gear": ("T_MainHero6_Gear_D", "T_MainHero6_Gear_N", (0.5, 1.0, 0.0)),
    "Shirt": ("T_MainHero6_Shirt_D", "T_MainHero6_Shirt_N", (1.0, 1.0, 0.0)),
    "Cloth": ("T_MainHero6_Cloth_D", "T_MainHero6_Cloth_N", (1.0, 1.0, 0.0)),
    "Cape": ("T_MainHero6_Cape_D", "T_MainHero6_Cape_N", (4.35, 1.88, -0.88)),
    "Hands": ("T_Hero_1PHands_BC", "T_Hero_1PHands_N", (1.0, 1.0, 0.0)),
    "Chains": ("T_MainHero_Chains01_BC", "T_mainHero_chains01_N", (1.0, 1.0, 0.0)),
}
FLAT = {"Skin": (0.62, 0.47, 0.40), "Eyes": (0.40, 0.32, 0.29), "Chainmail": (0.30, 0.30, 0.31)}
GROUP = "SKM_MainHero"
# slot -> its material (Unreal's material slot index on SK_MainHeroProto_Skinned6)
SLOT_COUNT = 22
KIND = {0: "Boots", 1: "Gear", 3: "Cape", 4: "Chains", 6: "Cloth", 7: "Hands", 8: "Eyes", 9: "Skin",
        10: "Chainmail", 11: "Chains", 13: "Cloth", 15: "Cloth", 17: "Cloth", 18: "Shirt",
        20: "Chains", 21: "Chains"}
BODY_SLOTS = (0, 1, 7, 8, 9, 18)
PIECES = {
    "MainHero_Helmet": [11, 4],         # with its chain dreads
    "MainHero_Chainmail": [10],
    "MainHero_Chains": [20],            # the chain dreads of the shoulders
    "MainHero_Cape": [3],
    "MainHero_Skirt": [6, 13, 15, 17],  # the front cloth, the mantle, the ribbon, the sash
    "MainHero_Shoulders": [21],
}
DROPPED = (2, 5, 12, 14, 16, 19)        # the cloth simulation's cages


def colour_of(kind):
    return "MainHero_%s_Color.jpg" % kind


def normal_of(kind):
    return "MainHero_%s_Normal.jpg" % kind


TEXTURES = dict([(colour_of(k), (v[0], False)) for k, v in MAPPED.items()] +
                [(normal_of(k), (v[1], True)) for k, v in MAPPED.items()])
BODY_KINDS = sorted(set(KIND[s] for s in BODY_SLOTS))
BODY_IMAGES = [f(k) for k in BODY_KINDS if k in MAPPED for f in (colour_of, normal_of)]
EXTRA_JOINTS = ("joint", "AB_Armor_Shoulder_L", "AB_Armor_Shoulder_R")
JOINT_COUNT = 287        # under |root: Skinned6's bones less the root and the unweighted three


def drive():
    steps = [["textures"], ["source"], ["rig"], ["skeleton"]] + [["armor", k] for k in PIECES]
    for step in steps:
        print("=" * 20, " ".join(step))
        sys.stdout.flush()
        code = subprocess.call([sys.executable, os.path.abspath(__file__)] + step)
        if code:
            raise SystemExit("step %s failed (%d)" % (" ".join(step), code))


def build_textures():
    """The colour maps as they are, the normal maps (Unreal's DirectX) with green flipped; JPG, 2048 at most."""
    os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
    from PySide6 import QtGui
    QtGui.QImageReader.setAllocationLimit(0)          # the gear map is 8192 x 4096
    app = QtGui.QGuiApplication.instance() or QtGui.QGuiApplication([])  # noqa: F841
    out_dir = ASSETS + "/MainHero"
    os.makedirs(out_dir, exist_ok=True)
    for name, (src, normal) in TEXTURES.items():
        img = QtGui.QImage(SRC_DIR + "/textures/" + src + ".png")
        assert not img.isNull(), src
        img = img.convertToFormat(QtGui.QImage.Format_RGB32)
        if max(img.width(), img.height()) > 2048:
            # 2048 each way: Viewport 2.0 drew the gear map at 4096 x 2048 as dark noise
            from PySide6 import QtCore
            img = img.scaled(min(img.width(), 2048), min(img.height(), 2048),
                             QtCore.Qt.IgnoreAspectRatio, QtCore.Qt.SmoothTransformation)
        if normal:
            import numpy as np
            arr = np.frombuffer(img.bits(), dtype=np.uint8).reshape(img.height(), img.bytesPerLine())
            arr = arr[:, :img.width() * 4].reshape(img.height(), img.width(), 4).copy()
            arr[:, :, 1] = 255 - arr[:, :, 1]                 # BGRA in memory: index 1 is green
            img = QtGui.QImage(arr.data, img.width(), img.height(), img.width() * 4,
                               QtGui.QImage.Format_RGB32).copy()
        assert img.save(out_dir + "/" + name, "JPG", 90), name
        print("%-30s %dx%d %.1f MB" % (name, img.width(), img.height(), os.path.getsize(out_dir + "/" + name) / 1e6))


if __name__ == "__main__" and len(sys.argv) == 1:
    drive()
    raise SystemExit(0)
if __name__ == "__main__" and sys.argv[1] == "textures":
    build_textures()
    raise SystemExit(0)

sys.path.insert(0, HERE)
sys.path.insert(0, PLUGIN)
import make_playerchar_assets as pc  # noqa: E402  (initializes maya.standalone)
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402
import maya.api.OpenMaya as om  # noqa: E402
import asset_dress  # noqa: E402

BANNED = pc.BANNED + ("srcH:", "SK_MainHero_Full", "artefacts_sim")


def slot_faces(transform):
    """{slot index: [face ids]} read off the FBX's shading groups: `<mesh>SG<n>` in slot order, the
    numbers starting at nothing (Skinned4's export) or at 1 (Skinned5's: its materials came out as
    "Default Material"), so a slot is its group's rank."""
    fn = pc.mfn(transform)
    shaders, ids = fn.getConnectedShaders(pc.dag(transform).instanceNumber())
    names = [om.MFnDependencyNode(s).name() for s in shaders]
    numbers = []
    for n in names:
        tail = n.rsplit("SG", 1)[1]
        numbers.append(int(tail) if tail else 0)
    rank = dict((num, i) for i, num in enumerate(sorted(numbers)))
    slot_of = [rank[num] for num in numbers]
    out = {}
    for f, i in enumerate(ids):
        out.setdefault(slot_of[i], []).append(f)
    return out


def scale_uvs(transform, kinds):
    """The uvs of each face moved as its material's instance moves them in Unreal."""
    fn = pc.mfn(transform)
    u, v = fn.getUVs()
    counts, ids = fn.getAssignedUVs()
    of, at = {}, 0
    for f, n in enumerate(counts):
        scale = MAPPED[kinds[f]][2] if kinds[f] in MAPPED else (1.0, 1.0, 0.0)
        for i in range(at, at + n):
            assert of.setdefault(ids[i], scale) == scale, "a uv shared by two scales"
        at += n
    for i, (su, sv, ov) in of.items():
        u[i] *= su
        v[i] = v[i] * sv + 1.0 - sv - ov
    fn.setUVs(u, v)
    fn.updateSurface()


# ------------------------------------------------------------------ source
def build_source():
    asset_dress.begin()
    mel.eval("FBXResetImport")
    mel.eval("FBXImportMode -v add")
    mel.eval('FBXImport -f "%s"' % FBX)
    top = [t for t in cmds.ls(assemblies=True, long=True) if t.endswith("SK_MainHero_Full")][0]
    mesh = cmds.ls(top + "|SK_MainHero_Full", type="transform", long=True)[0]
    skin = pc.skin_of(mesh)
    cmds.skinCluster(skin, e=True, removeUnusedInfluence=True)
    infl = [pc.leaf(j) for j in cmds.skinCluster(skin, q=True, influence=True)]
    assert not set(infl) & set(EXTRA_JOINTS), infl
    slots = slot_faces(mesh)
    assert sorted(slots) == list(range(SLOT_COUNT)), sorted(slots)
    # the skeleton out of the importer's -90 X wrapper, every bone where it stood
    root = cmds.ls(top + "|root", type="joint", long=True)[0]
    joints = sorted(cmds.ls(root, dag=True, type="joint", long=True), key=lambda j: j.count("|"))
    world = [(pc.uid(j), pc.wm(j)) for j in joints]
    root_id = pc.uid(root)
    cmds.parent(root, world=True)
    for u, m in world:
        j = pc.path(u)
        for a in ("tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"):
            cmds.setAttr(j + "." + a, lock=False)
        cmds.xform(j, worldSpace=True, matrix=list(m))
    drift = max(max(abs(a - b) for a, b in zip(list(m), list(pc.wm(pc.path(u))))) for u, m in world)
    assert drift < 1e-6, drift
    for name in EXTRA_JOINTS:
        for j in cmds.ls(name, type="joint", long=True):
            kids = cmds.listRelatives(j, children=True, fullPath=True) or []
            assert not kids, (j, kids)
            cmds.delete(j)
    names = dict((pc.leaf(j), j) for j in cmds.ls("|root", dag=True, type="joint", long=True))
    print("skeleton: %d joints, re-seated (drift %.1e); skin %d influences" % (len(names), drift, len(infl)))
    group = cmds.createNode("transform", name="MESH", skipSelect=True)
    made = []
    # the body: six slots in one mesh, each face's kind kept on it
    body_faces = sorted(f for s in BODY_SLOTS for f in slots[s])
    kinds = dict((f, KIND[s]) for s in KIND for f in slots[s])
    for name, faces, face_kinds in [("Body", body_faces, [kinds[f] for f in body_faces])] + \
            [(key.split("_", 1)[1], fs, [kinds[f] for f in fs]) for key, fs in
             ((k, sorted(f for s in sl for f in slots[s])) for k, sl in PIECES.items())]:
        copy, kept = pc.copy_mesh(mesh, name, faces, tol=1e-3)
        scale_uvs(copy, face_kinds)
        sk = pc.bind_like(copy, kept, mesh, names, name)
        # a piece keeps only the bones that weigh on it: the full mesh's 191 influences include the
        # hands' correctives, and a piece naming them could be worn by nobody but the hero
        cmds.skinCluster(sk, e=True, removeUnusedInfluence=True)
        copy = cmds.ls(cmds.parent(copy, "|MESH")[0], long=True)[0]
        if face_kinds:
            cmds.addAttr(copy, longName="skeldarFaceKinds", dataType="string")
            cmds.setAttr(copy + ".skeldarFaceKinds", json.dumps(face_kinds), type="string")
        made.append((copy, kept, sk))
    src_points = pc.mfn(mesh).getPoints(om.MSpace.kWorld)
    cmds.delete(top)
    for copy, kept, sk in made:
        cmds.dgdirty(copy)
        now = pc.mfn(copy).getPoints(om.MSpace.kWorld)
        still = max(now[k].distanceTo(src_points[v]) for k, v in enumerate(kept))
        print("  %-12s %6d vertices %6d faces, on the FBX's to %.1e cm, skin off its bind %.1e"
              % (pc.leaf(copy), len(kept), pc.mfn(copy).numPolygons, still, pc.bind_error(sk)))
        assert still < 1e-3 and pc.bind_error(sk) < 1e-4
    for shape in cmds.ls("|MESH", dag=True, type="mesh", long=True, noIntermediate=True):
        cmds.sets(shape, edit=True, forceElement="initialShadingGroup")
    kinds_gone = pc.drop_unused(["|root", "|MESH"])
    pc.whole_bind_pose("|root", [s for _c, _k, s in made])
    print("deleted:", sorted(kinds_gone.items(), key=lambda kv: -kv[1])[:10])
    print("assemblies:", cmds.ls(assemblies=True))
    cmds.file(rename=SOURCE)
    cmds.file(save=True, type="mayaBinary", force=True)
    print("saved %s (%.1f MB)" % (SOURCE, os.path.getsize(SOURCE) / 1e6))


def flat_material(key, rgb):
    mat = cmds.shadingNode(pc.colour.SHADER, asShader=True, name=key)
    pc.colour.dress(mat)
    cmds.setAttr(mat + ".color", *rgb, type="double3")
    engine = cmds.sets(renderable=True, noSurfaceShader=True, empty=True, name=mat + "SG")
    cmds.connectAttr(mat + ".outColor", engine + ".surfaceShader", force=True)
    return mat, engine


def engine_of(kind):
    """One of the hero's materials: its colour and normal maps, or a flat colour."""
    if kind in FLAT:
        return flat_material("MainHero_" + kind, FLAT[kind])[1]
    _m, engine = asset_dress.material(MAPS, "MainHero_" + kind, colour_of(kind), normal_of(kind))
    return engine


def dress(meshes_kinds):
    """Each mesh in the hero's own materials, face by face."""
    engines = {}
    for mesh, kinds in meshes_kinds:
        for kind in sorted(set(kinds)):
            if kind not in engines:
                engines[kind] = engine_of(kind)
            faces = [f for f, k in enumerate(kinds) if k == kind]
            whole = len(faces) == len(kinds)
            cmds.sets(mesh if whole else ["%s.f[%d:%d]" % (mesh, a, b) for a, b in pc.runs(faces)],
                      edit=True, forceElement=engines[kind])


# ------------------------------------------------------------------ rig
def build_rig():
    asset_dress.begin()
    asset_dress.open_asset(ASSETS + "/Manny_Rig.ma")
    root = cmds.ls("|root", type="joint", long=True)[0]
    game = dict((pc.leaf(j), j) for j in cmds.ls(root, dag=True, type="joint", long=True))
    assert len(game) == 93, len(game)
    manny = cmds.ls("|SKM_Manny_Simple", long=True)[0]
    history = []
    for shape in cmds.listRelatives(manny, allDescendents=True, type="mesh", fullPath=True) or []:
        history += [h for h in cmds.listHistory(shape) if cmds.nodeType(h) in
                    ("skinCluster", "blendShape", "tweak", "groupParts", "groupId")]
    main = cmds.ls("|Group|MotionSystem|MainSystem|Main", long=True)[0]
    conds = [c for c in cmds.listConnections(main + ".view", source=False, destination=True) or []
             if cmds.nodeType(c) == "condition"]
    cmds.delete(manny)
    cmds.delete([n for n in history + conds if cmds.objExists(n)])
    cmds.deleteAttr(main + ".view")
    for lod in cmds.ls(type="lodGroup"):
        cmds.delete(lod)

    cmds.file(SOURCE, i=True, type="mayaBinary", namespace="srcH", ignoreVersion=True)
    src_body = cmds.ls("srcH:Body", type="transform", long=True)[0]
    src_skin = pc.skin_of(src_body)
    added = add_correctives(game)
    print("correctives added under their game bones: %d (%d game joints now)" % (added, len(game)))
    worst = 0.0
    for idx in cmds.getAttr(src_skin + ".matrix", multiIndices=True):
        joint = cmds.listConnections("%s.matrix[%d]" % (src_skin, idx), s=True, d=False)[0]
        bind = om.MMatrix(cmds.getAttr("%s.bindPreMatrix[%d]" % (src_skin, idx))).inverse()
        worst = max(worst, max(abs(a - b) for a, b in zip(list(bind), list(pc.wm(game[pc.leaf(joint)])))))
    print("the rig's game joints on the hero's bind to %.3f" % worst)
    assert worst < 0.1, worst            # Manny's own calf_l, 0.073 cm
    src_points = pc.mfn(src_body).getPoints(om.MSpace.kWorld)
    kinds = json.loads(cmds.getAttr(src_body + ".skeldarFaceKinds"))

    body, kept = pc.copy_mesh(src_body, pc.BODY)
    cmds.createNode("transform", name=GROUP, skipSelect=True)
    body = cmds.ls(cmds.parent(body, "|" + GROUP)[0], long=True)[0]
    skin = pc.bind_like(body, kept, src_body, game, pc.BODY)
    faces_1p = pc.first_person_faces(src_body)
    body1, kept1 = pc.copy_mesh(src_body, pc.BODY_1P, faces_1p)
    body1 = cmds.ls(cmds.parent(body1, "|" + GROUP)[0], long=True)[0]
    skin1 = pc.bind_like(body1, kept1, src_body, game, pc.BODY_1P)
    pose = pc.whole_bind_pose(root, [skin, skin1])
    for mesh, keep, sc in ((body, kept, skin), (body1, kept1, skin1)):
        cmds.dgdirty(mesh)
        now = pc.mfn(mesh).getPoints(om.MSpace.kWorld)
        still = max(now[k].distanceTo(src_points[v]) for k, v in enumerate(keep))
        print("%s: %d vertices, %d faces, skin off its bind %.2e, on the hero's to %.2e cm, %s"
              % (pc.leaf(mesh), len(keep), pc.mfn(mesh).numPolygons, pc.bind_error(sc), still, pose))
        assert still < 1e-3 and pc.bind_error(sc) < 1e-4
    cmds.namespace(removeNamespace="srcH", deleteNamespaceContent=True)
    dress([(body, kinds), (body1, [kinds[f] for f in faces_1p])])
    for mesh in (body, body1):
        for a in ("tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"):
            cmds.setAttr(mesh + "." + a, lock=True)
    cmds.addAttr(main, longName=pc.VIEW, attributeType="enum", enumName="3P:1P", defaultValue=0, keyable=False)
    cmds.setAttr(main + "." + pc.VIEW, channelBox=True)
    for mesh, value in ((body, 0), (body1, 1)):
        cond = cmds.createNode("condition", name=pc.leaf(mesh) + "_viewCondition", skipSelect=True)
        cmds.connectAttr(main + "." + pc.VIEW, cond + ".firstTerm")
        cmds.setAttr(cond + ".secondTerm", value)
        cmds.setAttr(cond + ".colorIfTrueR", 1.0)
        cmds.setAttr(cond + ".colorIfFalseR", 0.0)
        cmds.connectAttr(cond + ".outColorR", mesh + ".visibility", force=True)
    for value, shown, hidden in ((1, body1, body), (0, body, body1)):
        cmds.setAttr(main + "." + pc.VIEW, value)
        assert cmds.getAttr(shown + ".visibility") and not cmds.getAttr(hidden + ".visibility"), value
    gone = asset_dress.unused_shading()
    print("shading taken out:", sorted(set(t for _n, t in gone)))
    assert sorted(cmds.ls(type="skinCluster")) == sorted([skin, skin1]), cmds.ls(type="skinCluster")
    assert cmds.ls(type="dagPose") == ["bindPose1"], cmds.ls(type="dagPose")
    print("images:", asset_dress.check_images(MAPS, BODY_IMAGES))
    print("assemblies:", cmds.ls(assemblies=True))
    pc.save_ascii(RIG, BANNED)


def add_correctives(game):
    """Every joint of the hero's skeleton the rig's game skeleton lacks, made under its parent with
    the LOCAL matrix it has on the hero's bind (so it rides its game bone; the rig's calf_l stands
    0.07 cm off the hero's, and a corrective keeps its place on it).  `game` gains them."""
    src = dict((pc.leaf(j), j) for j in cmds.ls("srcH:root", dag=True, type="joint", long=True))
    order = sorted(src.values(), key=lambda j: j.count("|"))
    made = 0
    for j in order:
        name = pc.leaf(j).split(":")[-1]
        if name in game:
            continue
        parent = pc.leaf(cmds.listRelatives(j, parent=True, fullPath=True)[0]).split(":")[-1]
        local = pc.wm(j) * pc.wm(cmds.listRelatives(j, parent=True, fullPath=True)[0]).inverse()
        new = cmds.createNode("joint", name=name, parent=game[parent], skipSelect=True)
        new = cmds.ls(new, long=True)[0]
        cmds.setAttr(new + ".rotateOrder", cmds.getAttr(j + ".rotateOrder"))
        cmds.setAttr(new + ".radius", cmds.getAttr(j + ".radius"))
        cmds.xform(new, worldSpace=True, matrix=list(local * pc.wm(game[parent])))
        cmds.makeIdentity(new, apply=True, rotate=True)   # the turn into jointOrient, as the FBX's
        game[name] = new
        made += 1
    return made


# ------------------------------------------------------------------ skeleton
def build_skeleton():
    pc.RIG, pc.SKELETON, pc.GROUP = RIG, SKELETON, GROUP
    pc.MAPS, pc.ATLAS = MAPS, BODY_IMAGES[0]
    pc.BANNED = BANNED
    pc.JOINT_COUNT = JOINT_COUNT
    check = asset_dress.check_images
    asset_dress.check_images = lambda maps, _images: check(maps, BODY_IMAGES)
    pc.build_skeleton()


# ------------------------------------------------------------------ armor
def build_armor(key):
    asset_dress.begin()
    cmds.file(SOURCE, open=True, force=True, executeScriptNodes=False)
    joints = dict((pc.leaf(j), j) for j in cmds.ls("|root", dag=True, type="joint", long=True))
    src = cmds.ls("|MESH|" + key.split("_", 1)[1], type="transform", long=True)[0]
    name = key.split("_", 1)[1]
    kinds = json.loads(cmds.getAttr(src + ".skeldarFaceKinds"))
    mesh, kept = pc.copy_mesh(src, name + "_tmp")
    sk = pc.bind_like(mesh, kept, src, joints, name)
    mesh_id, skin_id = pc.uid(mesh), pc.uid(sk)
    cmds.delete("|MESH")
    mesh = cmds.rename(pc.path(mesh_id), name)
    cmds.rename(cmds.listRelatives(pc.path(mesh_id), shapes=True, fullPath=True, noIntermediate=True)[0],
                name + "Shape")
    cmds.rename(cmds.ls(skin_id)[0], name + "_skinCluster")
    cmds.createNode("transform", name=key, skipSelect=True)
    cmds.parent(pc.path(mesh_id), "|" + key)
    cmds.setAttr(pc.path(mesh_id) + ".inheritsTransform", 0)
    for a in ("tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"):
        cmds.setAttr(pc.path(mesh_id) + "." + a, lock=True)
    for shape in cmds.ls("|" + key, dag=True, type="mesh", long=True, noIntermediate=True):
        cmds.sets(shape, edit=True, forceElement="initialShadingGroup")
    pc.drop_unused(["|root", "|" + key])
    dress([(pc.path(mesh_id), kinds)])
    asset_dress.unused_shading()
    skins = [cmds.ls(skin_id)[0]]
    pc.whole_bind_pose(cmds.ls("|root", long=True)[0], skins)
    worst = max(pc.bind_error(sc) for sc in skins)
    assert worst < 1e-4, worst
    assert sorted(cmds.ls(assemblies=True)) == sorted(["persp", "top", "front", "side", "root", key]), \
        cmds.ls(assemblies=True)
    print("  %s: %d vertices, skin off its bind %.1e" % (key, len(kept), worst))
    pc.save_ascii(ASSETS + "/Armor/" + key + ".ma", BANNED)


if __name__ == "__main__":
    step = sys.argv[1]
    {"source": build_source, "rig": build_rig, "skeleton": build_skeleton}.get(
        step, lambda: build_armor(sys.argv[2]) if step == "armor" else (_ for _ in ()).throw(SystemExit(step)))()
    import maya.standalone
    maya.standalone.uninitialize()
