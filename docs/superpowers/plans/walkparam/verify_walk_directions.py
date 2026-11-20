"""Per-direction settings on a whole clip, measured on a real Box clip (2026-11-20).

    mayapy verify_walk_directions.py <settings.json> <out.json> <clip.fbx> [plugin folder]

The clip from Unreal onto a Manny UE5 skeleton through the batch's own road (diag_walk_batch.setup: the animator's
optionVars and the preset they light), then keyed four ways, each sampled on every frame:

  base      the card as it is (no direction of its own)
  empty     the same params with an override in a direction the clip never travels in - must be `base` exactly
  side      the side directions (left, right) lower: Height -6 cm (offset from the clip's own) there, the base
            elsewhere (the preset's base Height is +4.6)
  narrow    the side directions narrower: Width x0.25 (the preset's base x0.50)
  fwd_same  the forward direction's set equal to the base - must be `base` exactly

`plugin folder` (default this worktree's SkeldarAnim): run once on a HEAD export too and compare the base npz -
the no-override case must be HEAD matrix for matrix. Gates printed; numbers in out.json.
"""
import json
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import diag_walk_batch as diag   # noqa: E402

if len(sys.argv) > 4:
    diag.PLUGIN = sys.argv[4].replace("\\", "/")

BONES = diag.BONES


def every(cmds, top, frames):
    return diag.sample(cmds, top, frames)


def worst(a, b):
    return max(float(np.abs(a[k] - b[k]).max()) for k in a if k in b)


def main():
    settings_path, out_path, fbx = sys.argv[1:4]
    cmds = diag.setup(settings_path)
    from maya_uebridge import rigimport, skeletonimport
    from maya_scenesetup import catalog
    from maya_walk import panel, scene as ws
    from maya_startstop import model as ss
    name = os.path.splitext(os.path.basename(fbx))[0]
    ns, info, source = rigimport.import_source(fbx, name, 30.0, True)
    src_top = cmds.ls(source, long=True)[0]
    a, b = diag.key_range(cmds, src_top)
    frames = list(range(int(a), int(b) + 1))
    src = every(cmds, src_top, frames)
    before = set(cmds.ls(cmds.ls(type="joint", long=True) or [], uuid=True) or [])
    _line, failure, _top = skeletonimport.onto_skeleton(catalog.character_for("Manny", "skeleton"), ns, info, source,
                                                        name, (0.0, 0.0, 0.0), decide=skeletonimport.choose_for)
    if failure:
        raise SystemExit(failure)
    new = [j for j in cmds.ls(type="joint", long=True) if (cmds.ls(j, uuid=True) or [""])[0] not in before]
    root = [j for j in new if j.endswith("|root") and not cmds.listRelatives(j, parent=True, type="joint")][0]
    ru = cmds.ls(root, uuid=True)[0]
    walk = panel._own_for(root)
    panel._preset_onto([root], [walk])
    edits = ws.edits_of(cmds.ls(ru, long=True)[0])
    base = json.loads(json.dumps(ws.plain_params(panel.card_params())))
    base["in_place"] = 1.0
    report = {"clip": name, "frames": [frames[0], frames[-1]], "plugin": diag.PLUGIN, "runs": {}}
    has_directions = hasattr(ws, "direction_params")
    if has_directions:
        from maya_walk import wholeclip
        data = ws.wf.load(ws.walk_path(walk))
        raw = ss.Clip(data["names"], data["parents"], np.asarray(data["worlds"], float), data["fps"], "raw")
        angles, moving = wholeclip.travel_angles(raw)
        weights = wholeclip.direction_weights(raw)
        report["angles"] = [round(float(x), 1) for x in angles]
        report["weights"] = dict((d, [round(float(x), 3) for x in w]) for d, w in weights.items())
    width = base["changes"].get("width")
    runs = {"base": {}}
    if has_directions:
        runs["empty"] = {"back": {"width": ["ratio", 0.5]}} if float(np.max(weights["back"])) < 1e-4 else None
        runs["side"] = {"left": {"height": ["offset", -6.0]}, "right": {"height": ["offset", -6.0]}}
        runs["narrow"] = {"left": {"width": ["ratio", 0.25]}, "right": {"width": ["ratio", 0.25]}}
        runs["fwd_same"] = {"fwd": {"width": width}} if width else None
    samples = {}
    for tag, directions in runs.items():
        if directions is None:
            continue
        top = cmds.ls(ru, long=True)[0]
        ws.set_edits(top, edits)
        params = dict(base, directions=directions) if has_directions else base
        params = ws.normal_params(params)
        _r, _info, text = ws.apply(top, walk, panel.values(), None, panel.chosen_parts(),
                                   pose_card=panel.chosen_card(), params=params, whole=True)
        res = every(cmds, cmds.ls(ru, long=True)[0], frames)
        samples[tag] = res
        report["runs"][tag] = {"line": text, "m": diag.metrics(src, res, (a, b), diag.key_range(cmds, top))}
        np.savez_compressed(os.path.splitext(out_path)[0] + "_%s.npz" % tag, **res)
        print("done", tag, flush=True)
    gates = []
    if "empty" in samples:
        gates.append(("an override in a direction never travelled is the base", worst(samples["empty"],
                                                                                        samples["base"]) < 1e-9,
                      worst(samples["empty"], samples["base"])))
    if "fwd_same" in samples:
        gates.append(("a forward set equal to the base is the base", worst(samples["fwd_same"], samples["base"]) < 1e-9,
                      worst(samples["fwd_same"], samples["base"])))
    if "side" in samples:
        side = np.array(weights["left"]) + np.array(weights["right"])
        fwd = np.array(weights["fwd"]) + np.array(weights["back"])

        def spread(s):
            fl, fr = diag.in_frame(s, "pelvis", "foot_l"), diag.in_frame(s, "pelvis", "foot_r")
            hl, hr = diag.in_frame(s, "pelvis", "thigh_l"), diag.in_frame(s, "pelvis", "thigh_r")
            ax = int(np.argmax(np.abs((hl - hr).mean(0))))
            return np.abs(fl[:, ax] - fr[:, ax])
        n = min(len(side), len(frames))
        side_f = [f for f in range(n) if side[f] > 0.99]
        fwd_f = [f for f in range(n) if fwd[f] > 0.999]
        pb, ps = diag.pos(samples["base"], "pelvis")[:, 1], diag.pos(samples["side"], "pelvis")[:, 1]
        drop = pb - ps
        bones_fwd = max(float(np.abs(samples["side"][k][fwd_f] - samples["base"][k][fwd_f]).max())
                        for k in samples["base"]) if fwd_f else 0.0
        report["side"] = {"side_frames": len(side_f), "fwd_frames": len(fwd_f),
                          "pelvis_lower_side": float(np.median(drop[side_f])), "pelvis_lower_fwd": float(
                              np.abs(drop[fwd_f]).max()) if fwd_f else 0.0, "fwd_bones_moved": bones_fwd,
                          "drop": [round(float(x), 2) for x in drop], "side_weight": [round(float(x), 3) for x in side]}
        gates.append(("the side frames take the side set (pelvis lower)", report["side"]["pelvis_lower_side"] > 3.0,
                      report["side"]["pelvis_lower_side"]))
        # (a foot planted across the turn moves by ONE rigid motion for its whole contact, so a side set reaches back
        # into the forward frames that contact covers: 0.05 cm on Box_F_LR_Rfoot's left foot from frame 0)
        upper = max(float(np.abs(samples["side"][k][fwd_f] - samples["base"][k][fwd_f]).max())
                    for k in samples["base"] if not k.startswith(("thigh", "calf", "foot", "ball")))
        report["side"]["fwd_upper_moved"] = upper
        gates.append(("the forward frames keep the base above the legs (within 0.05 cm)", upper < 0.05, upper))
        # the feet there: a planted contact moves as one rigid motion, so the side set's foot change reaches the
        # forward frames that contact covers (Box_LL_F_Rfoot: 0.8 cm on the left foot planted across the turn)
        report["side"]["fwd_feet_moved"] = bones_fwd
        # the hand-over follows the weights: the pelvis's drop against the side weight, frame by frame
        corr = float(np.corrcoef(drop[:n], side[:n])[0, 1])
        gates.append(("the pelvis's drop follows the side weight", corr > 0.9, corr))
        acc = report["runs"]["side"]["m"]["F_accel_max_src_res_p95_src_res"]
        acc_b = report["runs"]["base"]["m"]["F_accel_max_src_res_p95_src_res"]
        worse = dict((b, (acc_b[b][1], acc[b][1], acc[b][0])) for b in acc)
        report["side"]["accel_base_side_src"] = worse
        gates.append(("no jolt at the switch above the base's or the clip's own (max accel, +15 %)",
                      all(acc[b][1] <= max(acc_b[b][1], acc[b][0]) * 1.15 + 0.05 for b in acc), worse))
        jerk = np.abs(np.diff(drop, 2))
        gates.append(("the hand-over itself is smooth (the drop's 2nd difference under 0.5 cm)",
                      float(jerk.max()) < 0.5, float(jerk.max())))
    if "narrow" in samples:
        sb, sn = spread(samples["base"]), spread(samples["narrow"])
        report["narrow"] = {"spread_base_side": float(np.median(sb[side_f])), "spread_narrow_side": float(
            np.median(sn[side_f])), "spread_fwd_moved": float(np.abs(sb[fwd_f] - sn[fwd_f]).max()) if fwd_f else 0.0}
        # measured, not gated: in a strafe the feet's spread across the hips IS the side step's length, which Width
        # (the feet's width across the travel) does not ask for
    report["gates"] = [(g, bool(ok), v) for g, ok, v in gates]
    for g, ok, v in gates:
        print("%s  %s  %s" % ("OK  " if ok else "FAIL", g, v), flush=True)
    json.dump(report, open(out_path, "w"), indent=1, default=str)
    os._exit(0)


if __name__ == "__main__":
    main()
