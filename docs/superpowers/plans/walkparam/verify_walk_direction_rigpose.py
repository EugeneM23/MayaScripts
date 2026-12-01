"""A rig pose per travel direction on a whole clip (2026-12-01) - mayapy standalone.

    mayapy verify_walk_direction_rigpose.py <settings.json> <out.json> <clip.fbx>

The clip (a Box: forward, then a side step) keyed through Walk Builder three times onto a Manny UE5 skeleton, In
place, Whole clip:
  none   no rig pose at all;
  base   a cycle rig pose turning the head 20 deg in its neck, no directions;
  dirs   that pose as the forward one, and a left one with no turn.
(A turn, not the pelvis: a whole clip lays the walk's change over its own hips and legs, so a pelvis edit does not
reach it 1:1 - that is the whole-clip road's, not the directions'.)
Gates: base turns the head ~20 deg on every walking frame; dirs follows the travel - ~20 deg where the clip runs
forward, ~0 where it steps left, its turn tracking the forward weight; and dirs equals base on the forward frames.
"""

import json
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import diag_walk_batch as diag     # noqa: E402  (setup, key_range)

TURN = 20.0


def head_locals(cmds, top, frames):
    """The head's matrix in its parent's frame on every frame (3x3)."""
    import maya.api.OpenMaya as om
    joints = cmds.listRelatives(top, allDescendents=True, type="joint", fullPath=True) or []
    head = [j for j in joints if j.split("|")[-1].split(":")[-1] == "head"][0]
    parent = cmds.listRelatives(head, parent=True, fullPath=True)[0]
    out = []
    for f in frames:
        cmds.currentTime(f)
        m = om.MMatrix(cmds.getAttr(head + ".worldMatrix")) * om.MMatrix(cmds.getAttr(parent + ".worldMatrix")).inverse()
        out.append(np.array([[m.getElement(r, c) for c in range(3)] for r in range(3)]))
    return out


def angles(a, b):
    """Degrees between each pair of rotations."""
    out = []
    for x, y in zip(a, b):
        d = x @ y.T
        out.append(np.degrees(np.arccos(np.clip((np.trace(d) - 1.0) / 2.0, -1.0, 1.0))))
    return np.array(out)


def main():
    settings_path, out_path, fbx = sys.argv[1:4]
    cmds = diag.setup(settings_path)
    from maya_uebridge import rigimport, skeletonimport
    from maya_scenesetup import catalog
    from maya_walk import panel, scene as ws, keyposes as kp, wholeclip
    from maya_startstop import model as ss
    name = os.path.splitext(os.path.basename(fbx))[0]
    ns, info, source = rigimport.import_source(fbx, name, 30.0, True)
    src_top = cmds.ls(source, long=True)[0]
    a, b = diag.key_range(cmds, src_top)
    before = set(cmds.ls(cmds.ls(type="joint", long=True) or [], uuid=True) or [])
    line, failure, _top = skeletonimport.onto_skeleton(catalog.character_for("Manny", "skeleton"), ns, info, source,
                                                       name, (0.0, 0.0, 0.0), decide=skeletonimport.choose_for)
    if failure:
        raise SystemExit(failure)
    new = [j for j in cmds.ls(type="joint", long=True) if (cmds.ls(j, uuid=True) or [""])[0] not in before]
    root = [j for j in new if j.endswith("|root") and not cmds.listRelatives(j, parent=True, type="joint")][0]
    ru = cmds.ls(root, uuid=True)[0]
    walk = panel._own_for(root)

    def edit(deg):
        e = ws.empty_edits(walk)
        if deg:
            c, s_ = np.cos(np.radians(deg)), np.sin(np.radians(deg))
            inc = kp.empty_key()
            inc["rot"] = {"head": np.array([[1.0, 0.0, 0.0], [0.0, c, -s_], [0.0, s_, c]])}
            e["keys"] = kp.add(kp.empty(), kp.CYCLE, inc)
        return e

    up_e, down_e = edit(TURN), edit(0.0)
    dirs_e = dict(up_e, directions={"fwd": up_e, "left": down_e})
    params = ws.normal_params(dict(panel.card_params(), in_place=1.0))
    frames = list(range(int(a), int(b) + 1))
    runs, lines = {}, {}
    for tag, edits in (("none", ws.empty_edits(walk)), ("base", up_e), ("dirs", dirs_e)):
        top = cmds.ls(ru, long=True)[0]
        # what a preset's Pick writes onto a whole clip's walker: the base and every direction's own beside it
        ws.set_edits(top, ws.parse_edits(ws.dump_edits(edits), walk=walk))
        _r, _info, text = ws.apply(top, walk, panel.values(), None, panel.chosen_parts(),
                                   pose_card=panel.chosen_card(), params=params, whole=True)
        runs[tag] = head_locals(cmds, cmds.ls(ru, long=True)[0], frames)
        lines[tag] = text
        print(tag, text[:200], flush=True)

    raw, _data = ws._raw_clip(walk)
    w = wholeclip.direction_weights(raw, ws.load_walk(walk)[0].up)
    n = min(len(frames), len(w["fwd"]))
    fwd, left = np.asarray(w["fwd"][:n]), np.asarray(w["left"][:n])
    d_base = angles(runs["base"], runs["none"])[:n]
    d_dirs = angles(runs["dirs"], runs["none"])[:n]
    walking = d_base > 2.0                             # frames the walk's change reaches (the stance is not)
    fwd_f = walking & (fwd > 0.95)
    left_f = walking & (left > 0.95)
    gates = []

    def gate(name, ok, detail):
        gates.append({"gate": name, "ok": bool(ok), "detail": detail})
        print(("PASS" if ok else "FAIL"), name, detail, flush=True)

    gate("base turns the head on the walking frames", walking.any() and abs(np.median(d_base[walking]) - TURN) < 2.0,
         "median %.2f deg over %d frames" % (float(np.median(d_base[walking])) if walking.any() else 0, walking.sum()))
    gate("dirs turns it where the clip runs forward", fwd_f.any() and abs(np.median(d_dirs[fwd_f]) - TURN) < 2.0,
         "median %.2f deg over %d forward frames" % (float(np.median(d_dirs[fwd_f])) if fwd_f.any() else 0,
                                                     fwd_f.sum()))
    gate("dirs leaves it where the clip steps left", left_f.any() and float(np.median(d_dirs[left_f])) < 2.0,
         "median %.2f deg over %d left frames" % (float(np.median(d_dirs[left_f])) if left_f.any() else 0,
                                                  left_f.sum()))
    r = float(np.corrcoef(d_dirs[walking], fwd[walking])[0, 1]) if walking.sum() > 3 else 0.0
    gate("dirs' turn follows the forward weight", r > 0.9, "r = %.3f" % r)
    gate("dirs equals base on the forward frames",
         fwd_f.any() and float(np.max(np.abs(d_dirs[fwd_f] - d_base[fwd_f]))) < 1.0,
         "worst %.3f deg" % (float(np.max(np.abs(d_dirs[fwd_f] - d_base[fwd_f]))) if fwd_f.any() else -1))
    gate("dirs names the left set", "left" in lines["dirs"], lines["dirs"][:300])
    json.dump({"clip": name, "gates": gates, "lines": lines,
               "share": {"fwd": float(fwd.mean()), "left": float(left.mean())}}, open(out_path, "w"), indent=1)
    print("failed", sum(1 for g in gates if not g["ok"]), "of", len(gates), flush=True)
    os._exit(0)


if __name__ == "__main__":
    main()
