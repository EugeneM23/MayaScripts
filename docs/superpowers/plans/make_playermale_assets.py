"""Build the PlayerMale assets: the textures, the source, the rig, the skeleton and the clothing.

    mayapy make_playermale_assets.py textures      SkeldarAnim/assets/PlayerMale/*.jpg
    mayapy make_playermale_assets.py source        sources/playermale/PlayerMale_Source.mb
    (rebuild_playermale_rig.py, LIVE in a disposable GUI Maya -> sources/playermale/PlayerMale_RigBuilt.mb)
    mayapy make_playermale_assets.py rig           SkeldarAnim/assets/PlayerMale_Rig.ma
    mayapy make_playermale_assets.py skeleton      SkeldarAnim/assets/PlayerMale_Skeleton.ma
    mayapy make_playermale_assets.py armor <key>   SkeldarAnim/assets/Armor/<key>.ma
    mayapy make_playermale_assets.py after-rig     rig, skeleton and every armor row, a process each

2026-12-09 (spec: docs/superpowers/specs/2026-12-09-playermale-native-design.md).  The Lugal hero,
`PlayerMale_v6.fbx` from the Unity project, on HIS OWN skeleton (Unity's Humanoid avatar maps it by
bone name): 57 joints `Root > Hip > Spine1..4 ...`, 17.5 units tall (Unity imports it at
`globalScale 10`).  In Maya he stands at x10 (175 cm), so every tool that thinks in centimetres
reads a human; the Unity export divides by 10 again (`maya_uebridge.fbxlayout`, layout "unity").

- **source**: the FBX imported, every joint's translate x10 (scale 1 everywhere, every mesh transform
  at identity - measured), each skinned mesh copied at its bind, its points x10, bound again to the
  same joints with its own weights vertex for vertex (`make_playerchar_assets.copy_mesh` /
  `bind_like`), the joint attributes Unity's exporter left (blendParent*, blendOrient*) deleted;
  **weapon_r / weapon_l** added under the hands where Manny's stand against his own hand, index and
  pinky knuckles and thumb, in UE's axes (the grip line along +Z / -Z) - the Manny relation carried
  across exactly (`socket`), so a catalog weapon at zero grip stands in his fist as in Manny's.
- **rig**: the built AS rig with Body and the three heads in `Group|Geometry`, a head switch on Main
  (`Main.head`, enum Head 1..3, not keyable, Head 1 by default), Body + heads in their Unity textures.
- **clothing** (PIECES): every hair set, outfit set and detail of the FBX as a skinned armor row.
"""
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.normpath(os.path.join(HERE, "..", "..", ".."))
PLUGIN = os.path.join(REPO, "SkeldarAnim")
ASSETS = os.path.join(PLUGIN, "assets").replace("\\", "/")
SRC_DIR = os.path.join(REPO, "sources", "playermale").replace("\\", "/")
FBX = SRC_DIR + "/PlayerMale_v6.fbx"
SOURCE = SRC_DIR + "/PlayerMale_Source.mb"
BUILT = SRC_DIR + "/PlayerMale_RigBuilt.mb"
RIG = ASSETS + "/PlayerMale_Rig.ma"
SKELETON = ASSETS + "/PlayerMale_Skeleton.ma"
UNITY = "C:/!!!Work/Lugal/work/Assets/Game/3d/Characters/Male Character/All_Textures/"
MAPS = "PlayerMale/"
SCALE = 10.0
GROUP = "PlayerMale_Character_Meshes"
HEADS = ("HEAD1", "HEAD2", "HEAD3")

# the FBX's material -> (key, colour, normal or None) - read off the Unity .mat files the FBX's .meta
# maps them to (the custom shader's _Base_Map / _Normal_Map)
MATERIALS = {
    "Body_1": ("Body", "Textures_Body_VS_Trusy/Body__Base_color.png", "Textures_Body_VS_Trusy/Body__Normal_OpenGL.png"),
    "Head_2": ("Head1", "Head1_Hair2_Cloth2/Head_1/Head_1_Base_color.png", "Head1_Hair2_Cloth2/Head_1/Head_1_Normal_OpenGL.png"),
    "Head4": ("Head2", "Head2_Hair3_Cloth3/Head2/Head2_Base_color.png", "Head2_Hair3_Cloth3/Head2/Head2_Normal_OpenGL.png"),
    "Head5": ("Head3", "Head3_Hair4_Cloth4/Head3/Head3_Base_Color.tga", "Head3_Hair4_Cloth4/Head3/Head3_Normal_OpenGL.tga"),
    "Hair_5": ("Hair1", "Head1_Hair1_Cloth1/Hair1/Hair1_Base_Color.tga", None),
    "Hair_6": ("Hair2", "Head1_Hair2_Cloth2/Hair2/Hair2_BaseColor.tga", None),
    "Hair_7": ("Hair3", "Head2_Hair3_Cloth3/Hair3/hair3_Albedo.tga", None),
    "Hair_8": ("Hair4", "Head3_Hair4_Cloth4/Hair4/hair4_Base_Color.tga", None),
    "Cloth_4": ("Outfit1", "Head1_Hair1_Cloth1/Cloth1/Cloth1_BaseColor.tga", None),
    "Cloth5": ("Outfit2", "Head1_Hair2_Cloth2/Cloth2/Cloth2_BaseColor.tga", None),
    "Cloth_3_verh1": ("Outfit3_Top", "Head2_Hair3_Cloth3/Coth3_verh/cloth3_verh_Albedo.tga", None),
    "Cloth_3_niz1": ("Outfit3_Bottom", "Head2_Hair3_Cloth3/Cloth3_niz/cloth3_niz_Albedo.tga", None),
    "Cloth4_Verh1": ("Outfit4_Top", "Head3_Hair4_Cloth4/Cloth4_verh/cloth4_verh_Base_Color.tga", None),
    "Cloth4_Niz1": ("Outfit4_Bottom", "Head3_Hair4_Cloth4/Cloth4_niz/cloth4_niz_Base_Color.tga", None),
    "Detales1": ("Details", "Detales_textures/Detales_Base_Color.tga", None),
    "Shypy_Varvar_Cloth5": ("Spikes", "Textures_cloth_varvar/Cloth2/Cloth2_Base_Color.tga", None),
    "Shypy_Varvar_Cloth6": ("Spikes", "Textures_cloth_varvar/Cloth2/Cloth2_Base_Color.tga", None),
    "Shypy_Varvar_Cloth7": ("Spikes", "Textures_cloth_varvar/Cloth2/Cloth2_Base_Color.tga", None),
}
BODY_SIZE = 2048          # the body and the heads
CLOTH_SIZE = 1024         # every clothing map (colour only, as every clothing row)

# armor key -> the source pieces (FBX group, or "<group>|<mesh>") it is made of
PIECES = {
    "PlayerMale_Hair1": ["HAIR1"],
    "PlayerMale_Hair2": ["HAIR2"],
    "PlayerMale_Hair3": ["HAIR3"],
    "PlayerMale_Hair4": ["HAIR4"],
    "PlayerMale_Outfit1": ["CLOTH1"],
    "PlayerMale_Outfit2": ["CLOTH2"],
    "PlayerMale_Outfit3": ["CLOTH3"],
    "PlayerMale_Outfit4": ["CLOTH4"],
    "PlayerMale_Skirt": ["Jubka_dla_pereodevanija"],
    "PlayerMale_Pants": ["DETALES|Trusy_DETALES"],
    "PlayerMale_Pants2": ["DETALES|Trusy_DETALES_v2"],
    "PlayerMale_PantsSmall": ["DETALES|Trusy_small_DETALES"],
    "PlayerMale_Turban": ["DETALES|Turban_DETALES"],
    "PlayerMale_Helmet": ["DETALES|Shlem_DETALES"],
    "PlayerMale_Headband": ["DETALES|Powjazka_green_DETALES"],
    "PlayerMale_Crown": ["DETALES|Korona_DETALES"],
    "PlayerMale_FaceScarf": ["DETALES|Sharfik_face_DETALES"],
    "PlayerMale_ChestScarf": ["DETALES|Sharf_grud_DETALES"],
}


def texture_file(key, normal=False):
    return "PlayerMale_%s_%s.jpg" % (key, "Normal" if normal else "Color")


def drive(steps):
    for step in steps:
        print("=" * 20, " ".join(step))
        sys.stdout.flush()
        code = subprocess.call([sys.executable, os.path.abspath(__file__)] + step)
        if code:
            raise SystemExit("step %s failed (%d)" % (" ".join(step), code))


# ------------------------------------------------------------------ textures (no Maya)
def build_textures():
    os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
    import numpy as np
    from PySide6.QtGui import QImage
    from PySide6.QtWidgets import QApplication
    app = QApplication.instance() or QApplication([])  # noqa: F841

    def load(path):
        img = QImage(path)
        if img.isNull():
            raise RuntimeError("cannot read " + path)
        img = img.convertToFormat(QImage.Format_RGB888)
        w, h = img.width(), img.height()
        raw = np.frombuffer(img.constBits(), dtype=np.uint8, count=img.sizeInBytes())
        return raw.reshape(h, img.bytesPerLine())[:, :w * 3].reshape(h, w, 3).astype(np.float64) / 255.0

    def shrink(a, size):
        f = a.shape[0] // size
        if f <= 1:
            return a
        return a.reshape(size, f, size, f, a.shape[2]).mean(axis=(1, 3))

    def lin(c):
        return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)

    def srgb(c):
        c = np.clip(c, 0.0, 1.0)
        return np.where(c <= 0.0031308, c * 12.92, 1.055 * np.power(c, 1 / 2.4) - 0.055)

    def save(rgb, name):
        data = np.ascontiguousarray(np.round(np.clip(rgb, 0, 1) * 255).astype(np.uint8))
        h, w = data.shape[:2]
        img = QImage(data.tobytes(), w, h, w * 3, QImage.Format_RGB888).copy()
        path = os.path.join(ASSETS, MAPS, name)
        assert img.save(path, "JPG", 95), path
        print("  %-36s %dx%d %.2f MB" % (name, w, h, os.path.getsize(path) / 1e6))

    os.makedirs(os.path.join(ASSETS, MAPS), exist_ok=True)
    done = set()
    for key, colour_map, normal_map in MATERIALS.values():
        if key in done:
            continue
        done.add(key)
        size = BODY_SIZE if normal_map else CLOTH_SIZE
        c = load(UNITY + colour_map)
        size = min(size, c.shape[0])
        assert c.shape[0] == c.shape[1] and c.shape[0] % size == 0, (colour_map, c.shape)
        save(srgb(shrink(lin(c), size)), texture_file(key))
        if normal_map:                       # *_OpenGL: Maya's convention already
            n = shrink(load(UNITY + normal_map) * 2.0 - 1.0, size)
            n /= np.maximum(np.linalg.norm(n, axis=2, keepdims=True), 1e-8)
            save(n * 0.5 + 0.5, texture_file(key, True))


if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "textures":
    build_textures()
    raise SystemExit(0)
if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "after-rig":
    drive([["rig"], ["skeleton"]] + [["armor", k] for k in PIECES])
    raise SystemExit(0)

sys.path.insert(0, HERE)
sys.path.insert(0, PLUGIN)
import make_playerchar_assets as pc  # noqa: E402  (initializes maya.standalone)
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402
import maya.api.OpenMaya as om  # noqa: E402
import asset_dress  # noqa: E402
from maya_scenesetup import colour  # noqa: E402

BANNED = pc.BANNED + ("srcPM:", "Lugal", "photo_2024", "PMhold_", "asHeldName")
TEMPLATE = os.path.join(ASSETS, "manny_skeleton_template.json")
SIDES = (("r", "Right_"), ("l", "Left_"))


def _v(m, row):
    return om.MVector(m.getElement(row, 0), m.getElement(row, 1), m.getElement(row, 2))


def _triad(hand, index, pinky, thumb):
    """(rotation rows g, n, e as an MMatrix, the knuckle reach): g the grip line pinky -> index, n the palm
    normal on the thumb's side, e = g x n."""
    g = (index - pinky).normal()
    n = (index - hand) ^ (pinky - hand)
    if (thumb - hand) * n < 0:
        n = -n
    n = (n - g * (n * g)).normal()
    e = g ^ n
    m = om.MMatrix()
    for r, axis in enumerate((g, n, e)):
        for c in range(3):
            m.setElement(r, c, axis[c])
    return m, ((index + pinky) * 0.5 - hand).length()


def socket(side_ue, his):
    """weapon_<side>'s world matrix for PlayerMale: Manny's weapon bone against Manny's hand triad,
    carried onto his (rotation exactly, the place scaled by the knuckle reach)."""
    tmpl = dict((j["name"], j) for j in json.load(open(TEMPLATE))["joints"])
    P = lambda n: om.MVector(om.MMatrix(tmpl[n]["world_matrix"]).getElement(3, 0),
                             om.MMatrix(tmpl[n]["world_matrix"]).getElement(3, 1),
                             om.MMatrix(tmpl[n]["world_matrix"]).getElement(3, 2))
    s = "_" + side_ue
    A, L = _triad(P("hand" + s), P("index_01" + s), P("pinky_01" + s), P("thumb_01" + s))
    W = om.MMatrix(tmpl["weapon" + s]["world_matrix"])
    R = om.MTransformationMatrix(W)
    R.setTranslation(om.MVector(), om.MSpace.kTransform)
    Q = R.asMatrix() * A.inverse()                      # the weapon's axes in the triad
    rel = P("weapon" + s) - P("hand" + s)
    d = om.MVector(rel * _v(A, 0), rel * _v(A, 1), rel * _v(A, 2)) / L
    A2, L2 = _triad(*his)
    rot = Q * A2
    place = his[0] + (_v(A2, 0) * d.x + _v(A2, 1) * d.y + _v(A2, 2) * d.z) * L2
    out = om.MTransformationMatrix(rot)
    out.setTranslation(place, om.MSpace.kTransform)
    return out.asMatrix()


def _piece_name(mesh_path):
    return "_".join(mesh_path.strip("|").split("|"))


def _mirror_rows():
    """Manny's behaviour mirror of weapon_r onto weapon_l: the world mirrored in X, then the one axis
    flip (diag) that puts Manny's mirrored weapon_r on his weapon_l - read off the template, never assumed."""
    tmpl = dict((j["name"], j) for j in json.load(open(TEMPLATE))["joints"])
    wr, wl = om.MMatrix(tmpl["weapon_r"]["world_matrix"]), om.MMatrix(tmpl["weapon_l"]["world_matrix"])
    best = None
    for flip in ((-1, 1, 1), (1, -1, 1), (1, 1, -1), (-1, -1, -1)):
        n = om.MMatrix()
        for i in range(3):
            n.setElement(i, i, flip[i])
        cand = _mirror_world(n * wr)
        q = om.MTransformationMatrix(cand).rotation(asQuaternion=True)
        ql = om.MTransformationMatrix(wl).rotation(asQuaternion=True)
        ang = 2 * __import__("math").degrees(__import__("math").acos(min(1.0, abs((q.inverse() * ql).w))))
        if best is None or ang < best[0]:
            best = (ang, n)
    print("  weapon_l = weapon_r mirrored, axis flip %s (Manny's own weapon_l %.2f deg off it)"
          % ([best[1].getElement(i, i) for i in range(3)], best[0]))
    return best[1]


def _mirror_world(m):
    s = om.MMatrix()
    s.setElement(0, 0, -1.0)
    return m * s


def mirrored(m):
    return _mirror_world(_mirror_rows() * m)


# ------------------------------------------------------------------ source
def build_source():
    asset_dress.begin()
    mel.eval("FBXResetImport")
    mel.eval("FBXImportMode -v add")
    cmds.FBXImport("-f", FBX)
    root = cmds.ls("|Root", type="joint", long=True)[0]
    joints = cmds.ls(root, dag=True, type="joint", long=True)
    assert len(joints) == 57, len(joints)
    names = dict((pc.leaf(j), j) for j in joints)
    tops = [t for t in cmds.ls(assemblies=True, long=True) if t not in ("|persp", "|top", "|front", "|side", "|Root")]
    meshes = []
    for t in tops:
        for shape in cmds.ls(t, dag=True, type="mesh", long=True, noIntermediate=True):
            meshes.append(cmds.listRelatives(shape, parent=True, fullPath=True)[0])
    worst = max(pc.bind_error(pc.skin_of(m)) for m in meshes)
    print("imported: %d joints, %d skinned meshes, skin off its bind %.1e" % (len(joints), len(meshes), worst))
    assert worst < 1e-3
    # copies at the bind, before anything moves
    copies = []
    for m in meshes:
        piece = _piece_name(m)
        sgs = cmds.listConnections(cmds.listRelatives(m, shapes=True, noIntermediate=True, fullPath=True)[0],
                                   type="shadingEngine") or []
        mats = sorted(set(x for s in sgs for x in (cmds.listConnections(s + ".surfaceShader") or [])))
        assert len(mats) == 1 and mats[0] in MATERIALS, (m, mats)
        copy, kept = pc.copy_mesh(m, piece)
        copies.append((m, copy, kept, mats[0], cmds.getAttr(m + ".visibility") and all(
            cmds.getAttr(p + ".visibility") for p in cmds.listRelatives(m, allParents=True, fullPath=True) or [])))
    src_points = dict((m, pc.mfn(m).getPoints(om.MSpace.kWorld)) for m, *_ in copies)
    # the skeleton x10
    for j in joints:
        t = cmds.getAttr(j + ".translate")[0]
        cmds.setAttr(j + ".translate", *(v * SCALE for v in t))
    for a in cmds.ls(joints):
        for attr in cmds.listAttr(a, userDefined=True) or []:
            if attr.startswith(("blendParent", "blendOrient")):
                cmds.deleteAttr(a + "." + attr)
    # the weapon sockets
    P = lambda n: om.MVector(cmds.xform(names[n], q=True, ws=True, t=True))
    right = socket("r", (P("Right_Hand"), P("Right_Finger1"), P("Right_Pinky1"), P("Right_Thumb1")))
    for side_ue, pre in SIDES:
        m = right if side_ue == "r" else mirrored(right)
        j = cmds.createNode("joint", name="weapon_" + side_ue, parent=names[pre + "Hand"], skipSelect=True)
        j = cmds.ls(j, long=True)[0]
        cmds.xform(j, worldSpace=True, matrix=list(m))
        cmds.makeIdentity(j, apply=True, rotate=True)       # the turn into jointOrient
        cmds.setAttr(j + ".radius", cmds.getAttr(names[pre + "Hand"] + ".radius"))
        got = om.MMatrix(cmds.getAttr(j + ".worldMatrix[0]"))
        assert max(abs(a - b) for a, b in zip(list(got), list(m))) < 1e-6
        grip = (P(pre + "Finger1") - P(pre + "Pinky1")).normal()
        local = om.MVector(grip * _v(got, 0), grip * _v(got, 1), grip * _v(got, 2))
        print("  weapon_%s under %s: the grip line in its axes %s, %.2f cm from the hand"
              % (side_ue, pre + "Hand", [round(c, 3) for c in local], (om.MVector(m.getElement(3, 0), m.getElement(3, 1), m.getElement(3, 2)) - P(pre + "Hand")).length()))
    # the copies x10, bound again
    names = dict((pc.leaf(j), j) for j in cmds.ls("|Root", dag=True, type="joint", long=True))
    group = cmds.createNode("transform", name="MESH", skipSelect=True)
    made = []
    for m, copy, kept, mat, shown in copies:
        cmds.setAttr(copy + ".scale", SCALE, SCALE, SCALE)
        cmds.makeIdentity(copy, apply=True, scale=True)
        cmds.setAttr(copy + ".visibility", 1)
        for shape in cmds.listRelatives(copy, shapes=True, fullPath=True) or []:
            cmds.setAttr(shape + ".visibility", 1)     # a hidden source's shape is hidden too: no skin on it
        sk = pc.bind_like(copy, kept, m, names, pc.leaf(copy))
        copy = cmds.ls(cmds.parent(copy, "|MESH")[0], long=True)[0]
        cmds.addAttr(copy, longName="skeldarSourceMaterial", dataType="string")
        cmds.setAttr(copy + ".skeldarSourceMaterial", mat, type="string")
        cmds.setAttr(copy + ".visibility", 1)
        made.append((m, copy, kept, sk))
    for m, copy, kept, sk in made:
        cmds.dgdirty(copy)
        now = pc.mfn(copy).getPoints(om.MSpace.kWorld)
        off = max(now[k].distanceTo(src_points[m][v] * SCALE) for k, v in enumerate(kept))
        assert off < 1e-3 and pc.bind_error(sk) < 1e-4, (copy, off, pc.bind_error(sk))
    for t in tops:
        if cmds.objExists(t):
            cmds.delete(t)
    for shape in cmds.ls("|MESH", dag=True, type="mesh", long=True, noIntermediate=True):
        cmds.sets(shape, edit=True, forceElement="initialShadingGroup")
    pc.drop_unused(["|Root", "|MESH"])
    pc.whole_bind_pose("|Root", [s for *_x, s in made])
    for _m, c, _k, _s in made:
        u = pc.uid(c)
        want = _piece_name(_m)
        if pc.leaf(c) != want:
            cmds.rename(c, want)
        shape = cmds.listRelatives(pc.path(u), shapes=True, noIntermediate=True, fullPath=True)[0]
        cmds.rename(shape, want + "Shape")
    body = cmds.ls("|MESH|Body", long=True)[0]
    print("  height %.1f cm; pieces %s; assemblies %s" % (
        max(p.y for p in pc.mfn(body).getPoints(om.MSpace.kWorld)),
        len(cmds.listRelatives("|MESH", children=True)), cmds.ls(assemblies=True)))
    cmds.file(rename=SOURCE)
    cmds.file(save=True, type="mayaBinary", force=True)
    print("saved %s (%.1f MB)" % (SOURCE, os.path.getsize(SOURCE) / 1e6))


# ------------------------------------------------------------------ materials
_MADE = {}


def _material(key):
    if key not in _MADE:
        _MADE[key] = _make_material(key)
    return _MADE[key]


def _make_material(key):
    for k, colour_map, normal_map in MATERIALS.values():
        if k == key:
            if normal_map:
                return asset_dress.material(MAPS, "PlayerMale_" + key, texture_file(key), texture_file(key, True))
            mat, engine = colour.make_textured_material(MAPS + texture_file(key), "PlayerMale_" + key)
            f = cmds.listConnections(mat + ".color", type="file")[0]
            f = cmds.rename(f, "PlayerMale_%s_color" % key)
            cmds.rename(cmds.listConnections(f + ".uvCoord")[0], "PlayerMale_%s_color_place2d" % key)
            asset_dress.mark(f, MAPS + texture_file(key), raw=False)
            return mat, engine
    raise KeyError(key)


def _images(keys):
    out = []
    for key in sorted(set(keys)):
        normal = [n for k, _c, n in MATERIALS.values() if k == key][0]
        out.append(texture_file(key))
        if normal:
            out.append(texture_file(key, True))
    return out


# ------------------------------------------------------------------ rig
# 2026-12-09, «у рига очень маленькие контроллеры»: AdvancedSkeleton drew his controls at the fit's
# own size (the file's 1/10), 0.05-0.12 of Manny's. Each is scaled about its own pivot to the size of
# Manny_Rig's control of the same name (its drawing's largest world extent, cm, measured on the shipped
# asset); a control Manny has none of takes the spine's factor. One drawing already near Manny's (Main,
# the FK/IK switches, the finger dials, the IK feet) is left: `SIZE_LEFT` of Manny's or more.
MANNY_SIZE = {
    "FKAnkle": 24.80, "FKElbow": 21.29, "FKHead": 19.32, "FKHip": 26.47, "FKKnee": 25.60,
    "FKNeck": 20.71, "FKRoot": 30.42, "FKScapula": 24.42, "FKShoulder": 23.88, "FKSpine1": 30.42,
    "FKSpine2": 30.42, "FKSpine3": 30.42, "FKToes": 21.59, "FKWrist": 19.49, "HipSwinger": 16.12,
    "IKArm": 15.70, "IKSpine1": 30.55, "IKSpine2": 36.50, "IKSpine3": 30.55, "IKToes": 14.17,
    "IKcvSpine1": 31.93, "IKcvSpine2": 31.93, "IKcvSpine3": 31.93, "IKhybridSpine1": 30.51,
    "IKhybridSpine2": 30.51, "IKhybridSpine3": 30.51, "PoleArm": 21.28, "PoleLeg": 21.81,
    "RollHeel": 18.34, "RollToesEnd": 14.71, "RollToes": 14.71, "RootX": 48.59,
    "FKIndexFinger1": 5.99, "FKIndexFinger2": 6.01, "FKIndexFinger3": 5.87,
    "FKMiddleFinger1": 5.91, "FKMiddleFinger2": 5.81, "FKMiddleFinger3": 5.95,
    "FKRingFinger1": 5.65, "FKRingFinger2": 5.66, "FKRingFinger3": 5.74,
    "FKPinkyFinger1": 5.05, "FKPinkyFinger2": 5.19, "FKPinkyFinger3": 5.22,
    "FKThumbFinger1": 5.37, "FKThumbFinger2": 5.77, "FKThumbFinger3": 5.77,
}
SIZE_LEFT = 0.5
OWN_SIZE = {"AimEye_M": 25.0, "AimEye_L": 8.0, "AimEye_R": 8.0}    # the eyes' aim, Manny has none
SIZE_OTHER = 30.42 / 3.31          # FKSpine1's factor, for a control Manny has none of


def _extent(shapes):
    bb = cmds.exactWorldBoundingBox(shapes)
    return max(bb[3] - bb[0], bb[4] - bb[1], bb[5] - bb[2])


def size_controls():
    """Every control of ControlSet drawn at Manny's size, scaled about its own pivot."""
    done = []
    for ctrl in cmds.sets("ControlSet", query=True) or []:
        shapes = cmds.listRelatives(ctrl, shapes=True, type="nurbsCurve", fullPath=True) or []
        if not shapes:
            continue
        name = pc.leaf(ctrl)
        base = name.rsplit("_", 1)[0]
        now = _extent(shapes)
        if name in OWN_SIZE:
            factor = OWN_SIZE[name] / now
        elif base in MANNY_SIZE:
            if now >= SIZE_LEFT * MANNY_SIZE[base]:
                continue
            factor = MANNY_SIZE[base] / now
        elif base in ("Main", "FKIKArm", "FKIKLeg", "FKIKSpine", "Fingers", "IKLeg"):
            continue
        else:
            factor = SIZE_OTHER
        pivot = cmds.xform(ctrl, query=True, worldSpace=True, rotatePivot=True)
        for shape in shapes:
            cmds.scale(factor, factor, factor, shape + ".cv[*]", pivot=pivot, relative=True)
        done.append((name, round(now, 2), round(_extent(shapes), 2)))
    print("controls sized: %d" % len(done))
    for row in done:
        print("   %-20s %6.2f -> %6.2f" % row)
    return done


def build_rig():
    asset_dress.begin()
    cmds.file(BUILT, open=True, force=True, executeScriptNodes=False)
    for node in cmds.ls(type="UsdDefaultSettings") or []:
        if node != "UsdDefaultSettings" and cmds.objExists(node):
            cmds.lockNode(node, lock=False)
            cmds.delete(node)
    held = cmds.ls("PMhold_*", long=True)       # the constraints made while the names were held
    for node in sorted(held, key=lambda n: -n.count("|")):
        cmds.rename(node, node.split("|")[-1].replace("PMhold_", ""))
    print("renamed %d nodes named while held" % len(held))
    main = cmds.ls("|Group|MotionSystem|MainSystem|Main", long=True)[0]
    geo = "|Group|Geometry"
    group = cmds.ls(geo, long=True)[0]
    meshes = dict((pc.leaf(t), t) for t in cmds.listRelatives(group, children=True, fullPath=True) or [])
    print("Geometry:", sorted(meshes))
    keys = []
    for leaf, t in meshes.items():
        key = MATERIALS[cmds.getAttr(t + ".skeldarSourceMaterial")][0]
        keys.append(key)
        _m, engine = _material(key)
        cmds.sets(cmds.listRelatives(t, shapes=True, noIntermediate=True, fullPath=True), edit=True, forceElement=engine)
    # the head switch: every head mesh shown by its number
    cmds.addAttr(main, longName="head", attributeType="enum", enumName="Head 1:Head 2:Head 3", defaultValue=0,
                 keyable=False)
    cmds.setAttr(main + ".head", channelBox=True)
    for i, head in enumerate(HEADS):
        for leaf, t in meshes.items():
            if leaf.startswith(head + "_"):
                cond = cmds.createNode("condition", name=leaf + "_headCondition", skipSelect=True)
                cmds.connectAttr(main + ".head", cond + ".firstTerm")
                cmds.setAttr(cond + ".secondTerm", i)
                cmds.setAttr(cond + ".colorIfTrueR", 1.0)
                cmds.setAttr(cond + ".colorIfFalseR", 0.0)
                cmds.connectAttr(cond + ".outColorR", t + ".visibility", force=True)
    for i, head in enumerate(HEADS):
        cmds.setAttr(main + ".head", i)
        shown = sorted(l for l, t in meshes.items() if l.startswith("HEAD") and cmds.getAttr(t + ".visibility"))
        assert shown and all(l.startswith(head + "_") for l in shown), (head, shown)
    cmds.setAttr(main + ".head", 0)
    size_controls()
    for t in meshes.values():
        for a in ("tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"):
            cmds.setAttr(t + "." + a, lock=True)
    gone = asset_dress.unused_shading()
    print("shading taken out:", sorted(set(t for _n, t in gone)))
    for n in cmds.ls(type="displayLayer"):
        pass
    print("images:", asset_dress.check_images(MAPS, _images(keys)))
    print("assemblies:", cmds.ls(assemblies=True))
    pc.save_ascii(RIG, BANNED)


# ------------------------------------------------------------------ skeleton
def build_skeleton():
    asset_dress.begin()
    cmds.file(RIG, open=True, force=True, executeScriptNodes=False)
    for node in cmds.ls(type="UsdDefaultSettings") or []:
        if node != "UsdDefaultSettings" and cmds.objExists(node):
            cmds.lockNode(node, lock=False)
            cmds.delete(node)
    for node in cmds.ls(type="file"):
        if cmds.attributeQuery(colour.ASSET_IMAGE, node=node, exists=True):
            space = cmds.getAttr(node + ".colorSpace")
            cmds.setAttr(node + ".fileTextureName", cmds.getAttr(node + "." + colour.ASSET_IMAGE), type="string")
            cmds.setAttr(node + ".colorSpace", space, type="string")
    root = cmds.ls("|Root", type="joint", long=True)[0]
    joints = sorted(cmds.ls(root, dag=True, type="joint", long=True), key=lambda j: j.count("|"))
    world = [(pc.uid(j), pc.wm(j)) for j in joints]
    cmds.delete(cmds.listRelatives(root, allDescendents=True, type="constraint", fullPath=True) or [])
    cmds.delete(cmds.listRelatives(root, children=True, type="constraint", fullPath=True) or [])
    for u, m in world:
        j = pc.path(u)
        for a in ("tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"):
            cmds.setAttr(j + "." + a, lock=False)
        cmds.xform(j, worldSpace=True, matrix=list(m))
    drift = max(max(abs(a - b) for a, b in zip(list(m), list(pc.wm(pc.path(u))))) for u, m in world)
    keep = cmds.createNode("transform", name=GROUP, skipSelect=True)
    heads = []
    for t in cmds.listRelatives("|Group|Geometry", children=True, fullPath=True) or []:
        leaf = pc.leaf(t)
        for plug in cmds.listConnections(t + ".visibility", s=True, d=False, plugs=True) or []:
            cmds.disconnectAttr(plug, t + ".visibility")
        cmds.setAttr(t + ".visibility", not leaf.startswith(("HEAD2", "HEAD3")))
        cmds.parent(t, "|" + GROUP)
    cmds.delete("|Group")
    kinds = pc.drop_unused(["|Root", "|" + GROUP])
    print("deleted by type:", sorted(kinds.items(), key=lambda kv: -kv[1])[:12])
    root = cmds.ls("|Root", type="joint", long=True)[0]
    assert len(cmds.ls(root, dag=True, type="joint")) == 59
    assert not cmds.listRelatives(root, allDescendents=True, type="constraint")
    skins = cmds.ls(type="skinCluster")
    worst = max(pc.bind_error(sc) for sc in skins)
    print("bones re-seated, drift %.2e; %d skins off their bind %.2e" % (drift, len(skins), worst))
    assert worst < 1e-4
    keys = [MATERIALS[cmds.getAttr(t + ".skeldarSourceMaterial")][0]
            for t in cmds.listRelatives("|" + GROUP, children=True, fullPath=True)]
    print("images:", asset_dress.check_images(MAPS, _images(keys)))
    print("assemblies:", cmds.ls(assemblies=True))
    pc.save_ascii(SKELETON, BANNED + ('createNode transform -n "Group"', "ControlSet", "FitSkeleton", "MoCapConstraints"))


# ------------------------------------------------------------------ armor
def build_armor(key):
    asset_dress.begin()
    cmds.file(SOURCE, open=True, force=True, executeScriptNodes=False)
    joints = dict((pc.leaf(j), j) for j in cmds.ls("|Root", dag=True, type="joint", long=True))
    pieces = []
    for spec in PIECES[key]:
        prefix = spec.replace("|", "_")
        pieces += [t for t in cmds.listRelatives("|MESH", children=True, fullPath=True)
                   if pc.leaf(t) == prefix or ("|" not in spec and pc.leaf(t).startswith(prefix + "_"))]
    assert pieces, key
    keep = cmds.createNode("transform", name=key, skipSelect=True)
    made = []
    for src in pieces:
        name = pc.leaf(src)
        mat_key = MATERIALS[cmds.getAttr(src + ".skeldarSourceMaterial")][0]
        mesh, kept = pc.copy_mesh(src, name + "_tmp")
        sk = pc.bind_like(mesh, kept, src, joints, name)
        made.append((pc.uid(mesh), pc.uid(sk), name, mat_key))
    cmds.delete("|MESH")
    keys = []
    for mesh_id, skin_id, name, mat_key in made:
        mesh = cmds.rename(pc.path(mesh_id), name)
        cmds.rename(cmds.listRelatives(pc.path(mesh_id), shapes=True, fullPath=True, noIntermediate=True)[0], name + "Shape")
        cmds.rename(cmds.ls(skin_id)[0], name + "_skinCluster")
        cmds.parent(pc.path(mesh_id), "|" + key)
        cmds.setAttr(pc.path(mesh_id) + ".inheritsTransform", 0)
        for a in ("tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"):
            cmds.setAttr(pc.path(mesh_id) + "." + a, lock=True)
        _m, engine = _material(mat_key)
        cmds.sets(cmds.listRelatives(pc.path(mesh_id), shapes=True, fullPath=True, noIntermediate=True),
                  edit=True, forceElement=engine)
        keys.append(mat_key)
    pc.drop_unused(["|Root", "|" + key])
    skins = [cmds.ls(s)[0] for _m, s, _n, _k in made]
    pc.whole_bind_pose(cmds.ls("|Root", long=True)[0], skins)
    worst = max(pc.bind_error(sc) for sc in skins)
    assert worst < 1e-4, worst
    assert sorted(cmds.ls(assemblies=True)) == sorted(["persp", "top", "front", "side", "Root", key]), cmds.ls(assemblies=True)
    print("  %s: %d meshes, skin off its bind %.1e, images %s" % (key, len(made), worst, _images(keys)))
    asset_dress.check_images(MAPS, _images(keys))
    pc.save_ascii(ASSETS + "/Armor/" + key + ".ma", BANNED)


if __name__ == "__main__":
    step = sys.argv[1]
    {"source": build_source, "rig": build_rig, "skeleton": build_skeleton}.get(
        step, lambda: build_armor(sys.argv[2]) if step == "armor" else (_ for _ in ()).throw(SystemExit(step)))()
    import maya.standalone
    maya.standalone.uninitialize()
