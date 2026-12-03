"""Measure the game's limb bend against string tension, in Maya's own axes (mayapy standalone).

2026-12-03, for `maya_scenesetup/bowrig.py` (spec `2026-12-03-bow-rig-design.md`). Imports
`sources/weapons/bow/SKM_SparrowBow.fbx`, merges `AS_BowRig_Draw.fbx` onto its joints, and for
every frame reads:

- the string centre (`bow_string_mid`) in `bow_base` space, and its distance from the bind
  position - the tension;
- every limb bone's rotation RELATIVE to its bind rotation, as XYZ Euler degrees in the bone's
  own frame.

Writes `measure_bow_bend.json` beside itself. Run:

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/measure_bow_bend.py
"""
import json
import os
import sys

import maya.standalone

maya.standalone.initialize(name="python")
import maya.api.OpenMaya as om  # noqa: E402
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
SRC = os.path.join(REPO, "sources", "weapons", "bow").replace("\\", "/")
LIMBS = ["bow_shaft_top_01", "bow_shaft_top_02", "bow_shaft_top_03",
         "bow_shaft_bott_01", "bow_shaft_bott_02", "bow_shaft_bott_03"]
OTHERS = ["bow_string_top", "bow_string_bott", "bow_string_mid", "arrow_nock",
          "rvn_bow_feathers_top", "rvn_bow_feathers_bott"]


def matrix(node, attr="worldMatrix"):
    return om.MMatrix(cmds.getAttr(node + "." + attr + "[0]") if attr == "worldMatrix"
                      else cmds.getAttr(node + "." + attr))


def local_in(node, space):
    return matrix(node) * matrix(space).inverse()


def euler_deg(m):
    e = om.MTransformationMatrix(m).rotation()
    return [round(v * 57.29577951308232, 4) for v in (e.x, e.y, e.z)]


def fit_table(frames):
    """The bend table: tension along the full-draw direction -> each limb channel, decimated.

    Tension is the string centre's displacement PROJECTED on the unit vector from rest to the
    clip's last frame, clamped at 0: the clip's first frames pinch the string 4 cm sideways
    with the limbs still straight, and a plain distance would read that pinch as a pull.
    Knots are kept greedily until linear interpolation reproduces every frame within 0.05 deg.
    """
    full = frames[-1]["delta"]
    length = sum(v * v for v in full) ** 0.5
    unit = [v / length for v in full]
    samples = []
    for row in frames:
        tension = max(0.0, sum(row["delta"][i] * unit[i] for i in range(3)))
        values = [row[n][axis] for n in LIMBS for axis in range(3)]
        samples.append((tension, values))
    samples.sort(key=lambda s: s[0])
    # one sample per tension (the clip holds its last pose for a frame)
    unique = []
    for tension, values in samples:
        if unique and abs(unique[-1][0] - tension) < 1e-3:
            unique[-1] = (tension, values)
        else:
            unique.append((tension, values))
    unique.insert(0, (0.0, [0.0] * len(unique[0][1])))

    def interp(knots, tension):
        for (t0, v0), (t1, v1) in zip(knots, knots[1:]):
            if t0 <= tension <= t1:
                k = 0.0 if t1 == t0 else (tension - t0) / (t1 - t0)
                return [a + (b - a) * k for a, b in zip(v0, v1)]
        return knots[-1][1]

    knots = [unique[0], unique[-1]]
    while True:
        worst, at = 0.0, None
        for tension, values in unique:
            error = max(abs(a - b) for a, b in zip(interp(knots, tension), values))
            if error > worst:
                worst, at = error, (tension, values)
        if worst <= 0.05 or at is None:
            break
        knots.append(at)
        knots.sort(key=lambda s: s[0])
    return {"unit": [round(v, 6) for v in unit], "full_draw": [round(v, 4) for v in full],
            "channels": [n + "." + "XYZ"[axis] for n in LIMBS for axis in range(3)],
            "knots": [[round(t, 3), [round(v, 3) for v in values]] for t, values in knots],
            "max_error_deg": round(worst, 4)}


def rest_point_check(joints):
    """On the game's FULL DRAW the nocked arrow (arrow_nock's +Z) passes through R. Which sign of
    Unreal's Y in Maya's bow_base space makes that true settles the axis conversion for R."""
    mel.eval("FBXResetImport")
    mel.eval("FBXImportMode -v exmerge")
    mel.eval('FBXImport -f "{0}/AS_BowRig_FullDraw.fbx";'.format(SRC))
    keys = cmds.keyframe(list(joints.values()), query=True, timeChange=True) or [0]
    cmds.currentTime(int(round(min(keys))))
    base = joints["bow_base"]
    nock = local_in(joints["arrow_nock"], base)
    origin = om.MVector(nock[12], nock[13], nock[14])
    axis = om.MVector(nock[8], nock[9], nock[10]).normal()
    result = {}
    for label, r in (("unreal_y", (2.1345, 0.0172, 4.3811)), ("flipped_y", (2.1345, -0.0172, 4.3811))):
        offset = om.MVector(*r) - origin
        along = offset * axis
        result[label] = {"miss_cm": round((offset - axis * along).length(), 4), "along_cm": round(along, 3)}
    result["nock_origin"] = [round(v, 4) for v in origin]
    result["nock_axis"] = [round(v, 5) for v in axis]
    return result


def main():
    cmds.file(new=True, force=True)
    cmds.loadPlugin("fbxmaya", quiet=True)
    mel.eval("FBXResetImport")
    mel.eval("FBXImportMode -v add")
    cmds.file(SRC + "/SKM_SparrowBow.fbx", i=True, type="FBX", ignoreVersion=True, options="fbx")
    joints = {j.split("|")[-1]: j for j in cmds.ls(type="joint", long=True)}
    out = {"hierarchy": {n: (cmds.listRelatives(p, parent=True) or [None])[0] for n, p in joints.items()},
           "root_transform": cmds.ls(assemblies=True, long=True)}
    for name, path in joints.items():
        out.setdefault("bind", {})[name] = {"t": list(cmds.getAttr(path + ".translate")[0]),
                                           "r": list(cmds.getAttr(path + ".rotate")[0]),
                                           "jo": list(cmds.getAttr(path + ".jointOrient")[0])}
    base = joints["bow_base"]
    bind_local = {n: om.MMatrix(cmds.xform(joints[n], q=True, m=True, os=True)) for n in LIMBS + OTHERS}
    bind_mid = local_in(joints["bow_string_mid"], base)
    bind_mid_t = [bind_mid[12], bind_mid[13], bind_mid[14]]

    # The clip merges onto the bow's own joints by name. `cmds.file(i=True)` would bring the
    # skeleton and drop every curve (maya_uebridge.animimport.import_command); FBXImport keeps them.
    mel.eval("FBXResetImport")
    mel.eval("FBXImportMode -v exmerge")
    mel.eval("FBXImportFillTimeline -v false")
    mel.eval('FBXImport -f "{0}/AS_BowRig_Draw.fbx";'.format(SRC))
    keys = cmds.keyframe(list(joints.values()), query=True, timeChange=True) or [0]
    start, end = int(round(min(keys))), int(round(max(keys)))
    out["range"] = [start, end]
    out["joints_after_merge"] = len(cmds.ls(type="joint"))
    frames = []
    for f in range(start, end + 1):
        cmds.currentTime(f)
        mid = local_in(joints["bow_string_mid"], base)
        t = [mid[12], mid[13], mid[14]]
        d = [t[i] - bind_mid_t[i] for i in range(3)]
        row = {"frame": f, "mid": [round(v, 4) for v in t],
               "tension": round((d[0] ** 2 + d[1] ** 2 + d[2] ** 2) ** 0.5, 4), "delta": [round(v, 4) for v in d]}
        for n in LIMBS + ["bow_string_top", "bow_string_bott", "arrow_nock"]:
            now = om.MMatrix(cmds.xform(joints[n], q=True, m=True, os=True))
            row[n] = euler_deg(now * bind_local[n].inverse())
            row[n + "_rotate"] = [round(v, 4) for v in cmds.getAttr(joints[n] + ".rotate")[0]]
        frames.append(row)
    out["bind_mid_in_base"] = bind_mid_t
    out["frames"] = frames
    out["table"] = fit_table(frames)
    out["rest_point_check"] = rest_point_check(joints)
    with open(os.path.join(HERE, "measure_bow_bend.json"), "w") as handle:
        json.dump(out, handle, indent=1)
    print("frames", len(frames), "range", start, end)


try:
    main()
finally:
    maya.standalone.uninitialize()
    sys.stdout.flush()
