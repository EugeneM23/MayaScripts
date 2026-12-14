"""The Run block of Walk Builder (2026-12-10): Run Builder's model laid on Walk Builder's result before it is
keyed, so the two are one tool - no kept source, no second set of keys.

`knobs()` reads the card's Run controls (or what they last remembered); `process` takes Walk Builder's frames
(one {leaf: world MMatrix} a frame) and gives them back rebuilt, with a line for the status.
"""

import numpy as np

from . import model

OPTION = "skeldarRun_"

GROUPS = (
    ("Flight", (
        ("air_time", "Air time, x", 0.01, "How long both feet stay off the ground: the flight's own time slowed"),
        ("jump_time", "Jump time, x", 0.01, "The whole jump - the push, the flight, the landing - slowed or sped"),
        ("jump_height", "Jump height, cm", 0.1, "The body lifted over the jump; planted feet stay planted"),
        ("jump_length", "Jump length, x", 0.01, "The feet in the air spread further fore and aft of the pelvis"),
    )),
    ("Landing", (
        ("dip", "Pelvis dip, cm", 0.1, "The pelvis sinks further after each landing (negative: less)"),
        ("dip_time", "Dip length, fr", 0.1, "How many frames the dip takes to come back"),
    )),
    ("Left fingers", (
        ("fingers_l", "Strength, x", 0.01, "The left fingers' own motion: 0 still, 1 the clip's, 2 twice as much"),
        ("fingers_random", "Random", 0.01, "Each stride its own finger strength, at random"),
    )),
    ("Head", (
        ("head_look", "Gaze lock", 0.01, "How much the head keeps looking at one point ahead while the body bobs, "
                                         "sways and twists: 0 the clip's head, 1 locked"),
        ("look_distance", "Look ahead, cm", 1.0, "How far ahead of the run's line the point is"),
        ("look_height", "Look height, cm", 0.5, "The point above (or below) the head's own height"),
    )),
    ("Loop and randomness", (
        ("strides", "Strides", 1.0, "How many strides the loop runs, rounded to a whole number of the clip's own "
                                    "so every seam is the clip's (0: as many as the clip has)"),
        ("variation", "Variation", 0.01, "Every stride a little different - arms, spine, pelvis height, foot "
                                         "placement; never the timing. 0 none, 1 broken"),
        ("body_drift", "Body drift, cm", 0.1, "The body holds a line for a few strides, then steps to another while a "
                                              "foot is down; planted feet stay where they land"),
        ("foot_angle", "Foot angle, deg", 0.1, "Each foot set down turned its own way about up, up to this many "
                                               "degrees"),
        ("spine_twist", "Spine twist, deg", 0.1, "The spine twisted and bent its own way each stride, about up, "
                                                 "forward and side"),
        ("head_tilt", "Head tilt, deg", 0.1, "The head (and neck) tilted, nodded and turned its own way each "
                                             "stride - on top of the gaze below"),
        ("random_hold", "Random hold, strides", 1.0, "How many strides each random state holds before it eases "
                                                     "into the next (over one stride): 1 a new state every stride, "
                                                     "higher - calmer, less floating"),
        ("seed", "Seed", 1.0, "Another set of random strides"),
    )),
)


def _cmds():
    import maya.cmds as cmds
    return cmds


def control(name):
    return OPTION + name + "Slider"


def stored(name, default, cmds=None):
    cmds = cmds or _cmds()
    key = OPTION + name
    return cmds.optionVar(q=key) if cmds.optionVar(exists=key) else default


def knobs(cmds=None):
    """The Run controls where the card stands (and remembered), else what they last remembered. `cmds`: the
    caller's (Walk Builder's tests hand theirs a fake)."""
    cmds = cmds or _cmds()
    if not (hasattr(cmds, "floatSliderGrp") and hasattr(cmds, "optionVar")):
        return dict(model.DEFAULTS)            # a caller's stand-in with no UI: the Run block changes nothing
    out = {}
    for name, default in model.DEFAULTS:
        if cmds.floatSliderGrp(control(name), exists=True):
            value = cmds.floatSliderGrp(control(name), q=True, value=True)
            cmds.optionVar(floatValue=(OPTION + name, value))
        else:
            value = stored(name, default, cmds)
        out[name] = float(value)
    return out


def reset(cmds=None):
    cmds = cmds or _cmds()
    for name, default in model.DEFAULTS:
        cmds.optionVar(floatValue=(OPTION + name, default))
        if cmds.floatSliderGrp(control(name), exists=True):
            cmds.floatSliderGrp(control(name), e=True, value=default)


def neutral(k):
    """True where the Run block changes nothing: every knob at its default."""
    d = dict(model.DEFAULTS)
    return all(abs(float(k.get(n, d[n])) - d[n]) < 1e-9 for n in d if n != "seed")


def build_rows(changed, cmds=None):
    """The Run block's controls into the current layout: a heading and its sliders per group."""
    import maya_hubstyle as hubstyle
    cmds = cmds or _cmds()
    defaults = dict(model.DEFAULTS)
    for heading, rows in GROUPS:
        hubstyle.mark(cmds.text(label=heading, align="left"), "caption")
        for name, label, step, tip in rows:
            low, high = model.RANGES[name]
            whole = name in ("strides", "seed", "random_hold")
            cmds.floatSliderGrp(control(name), label=label, field=True, minValue=low, maxValue=high,
                                fieldMinValue=low, fieldMaxValue=high, step=step, precision=0 if whole else 2,
                                value=float(stored(name, defaults[name], cmds)),
                                columnWidth3=hubstyle.pick((92, 44, 100), (100, 50, 150)), adjustableColumn=3,
                                height=hubstyle.height("small", 22), annotation=tip, changeCommand=changed)


def process(frames, written, bones, k, parts=None):
    """Walk Builder's frames rebuilt by the run model. Returns (frames, line); frames unchanged (and a line
    saying why) where the model cannot read the walk."""
    import maya.api.OpenMaya as om
    if neutral(k) or not frames:
        return frames, ""
    names = [n for n in written if n in frames[0]]
    present = set(names)          # never `names` itself: a list reads empty while it is being sorted
    depth = {}

    def deep(n):
        if n not in depth:
            p = bones[n]["parent"]
            depth[n] = deep(p) + 1 if p in present else 0
        return depth[n]

    names = sorted(names, key=lambda n: (deep(n), n))
    index = dict((n, i) for i, n in enumerate(names))
    parents = [index.get(bones[n]["parent"], -1) for n in names]
    W = np.array([[list(f[n]) for f in frames] for n in names], float).reshape(len(names), len(frames), 4, 4)
    W, step = without_travel(W)
    try:
        analysis = model.Analysis(model.Clip(names, parents, W))
    except model.Refusal as error:
        return frames, "Run: %s" % error
    result = model.evaluate(analysis, k, parts=parts)
    worlds = with_travel(result.worlds, step)
    out = [dict((n, om.MMatrix([float(v) for v in worlds[i, f].reshape(16)])) for i, n in enumerate(names))
           for f in range(worlds.shape[1])]
    line = "Run: " + model.line(result)
    if float(np.linalg.norm(step)) > 1e-6:
        line += " (travelling %.1f cm a frame)" % float(np.linalg.norm(step))
    return out, line


def without_travel(W):
    """A travelling cycle (In place off) as the run model reads it: its last frame is its first moved by the
    walk's travel, so that travel, spread evenly over the frames, is taken off every joint. Returns (worlds, the
    travel a frame); an in-place cycle comes back as it was with a zero step."""
    J, F = W.shape[:2]
    if F < 2:
        return W, np.zeros(3)
    moved = W[:, -1, 3, :3] - W[:, 0, 3, :3]
    step = np.median(moved, axis=0) / (F - 1)
    turned = np.abs(W[:, -1, :3, :3] - W[:, 0, :3, :3]).max()
    if float(np.linalg.norm(step)) < 1e-9 or turned > 1e-3 or np.abs(moved - step * (F - 1)).max() > 0.05:
        return W, np.zeros(3)                 # in place, or not a straight travel: left as it is
    out = W.copy()
    out[:, :, 3, :3] -= np.arange(F)[None, :, None] * step[None, None, :]
    return out, step


def with_travel(W, step):
    """The travel put back at the same speed a frame, over however many frames the run made."""
    if float(np.linalg.norm(step)) < 1e-12:
        return W
    out = W.copy()
    out[:, :, 3, :3] += np.arange(W.shape[1])[None, :, None] * step[None, None, :]
    return out
