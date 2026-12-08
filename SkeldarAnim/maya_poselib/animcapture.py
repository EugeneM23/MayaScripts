"""The Pose Library's Save of an ANIMATION (2026-10-03): a card's header and frames read off the
scene, the source's key times, objects' curves, and the preview sheet a card plays on hover.

The animator: «теперь давай добавим возможность сохранять анимации. Все правила которые работают
для поз должны работать и для анимаций». So a CHARACTER animation card is a pose card per frame -
`capture.character_pose`'s rules over a range:

- the selection names ONE character, by any part of it (`scene.resolve`), and its member bones
  and regions as for a pose (`scene.members_of`, `capture.region_members`); two characters are
  refused, objects selected beside one are left out and said;
- each bone's STATIC half - parent, canonical name, rest, rotate order - is read ONCE, by
  `scene.skeleton` at the current frame (one rest for the whole skeleton, trap 209), into the
  header's `bones`; the header holds no world;
- the per-frame half is ONE time walk over the range (`timewalk.Walk(fresh=False)`: a read
  switches no evaluation; the animator's tweaks are read first and set back after, the time put
  back): every bone's `worldMatrix[0]` and, on a rig, the unrolled limb bones' drive
  (`rigsolve.drive_matrices`), each as seven numbers (`animdata.encode`), into the arrays of
  `frames.json.gz` - every bone of the skeleton, helpers too, in the skeleton's order;
- `key_times` are the source's own keys inside the range, rounded to whole frames, both ends of
  the range always in - the keys of a rig's CONTROLS (its ControlSet: what the animator keyed;
  its game bones are constrained and its helper bones carry a bake on every frame) or of a
  skeleton's joints, looked for through the animation layers' blend nodes. The «Source keys»
  paste keys only there.

An OBJECTS card (nothing of a character selected) holds each selected transform's keyable scalar
unlocked channels as CURVES (`object_curves`): a channel keyed by a plain time curve keeps that
curve's keys inside the range with their tangents - read off a DUPLICATE given a shape-keeping key
at each end of the range (`setKeyframe -insert`), never off the scene's curve; a channel a layer,
a constraint or anything else feeds is sampled on every frame, all of them in one time walk
(`_sampled`: a real time change, never `getAttr(time=)`); a free one is a static value.

The ORIGINAL curves (2026-10-28, `build_clip`): `curvecapture` reads a character's controls' or
joints' curves layer by layer into `curves.json.gz`, an objects channel in layers keeps its layers
beside its sampled keys, and the header's `curves` block names the layers.

Frames are WHOLE frames: a range's ends are rounded half up ONCE (`_whole`, `animdata`'s rule:
Python's round() goes to even) and every count, walk and preview frame comes from those two ints.
The header carries them as the floats the card's shape names (`"start": 0.0`).

**The preview** (`preview`) is the thumbnail's machinery over the range - its pieces are
`capture`'s, called here, not copied (fix round 1): the panel the animator looks at
(`maya_vpstudio.active_panel`) at its port's size, `capture.HIDDEN`'s editor flags off for the
blasts and put back (`capture.shown_flags`, `set_flags`), the first frame blasted until two
blasts agree (trap 120, `capture.settle` over `capture.blast_file`, `capture.pump` between), then
ONE playblast of the preview's frames (`look.preview_frames`: at most 60, every `step`-th) with
the thumbnail's options (`capture.blast_options`) into a temporary folder; each frame
centre-cropped square and scaled to 320 px (`capture.square_scaled`), painted into one SPRITE
SHEET (`paint_sheet`, `look.sheet_cell`) and written as the thumbnail is (`capture.save_jpg`);
the tweaks and the time put back. Batch mode, no panel or no Qt: no preview, and the card shows
its still.

**A Save is no step of the animator's undo queue.** It runs outside any undo chunk, so the walk
and the preview's blasts run with the queue off (`_unrecorded`), and so do the duplicates
`object_curves` reads curves off.

`progress` (a `timewalk.Progress`) is stepped once per frame read and once per preview cell
painted; a cancel saves nothing (`CANCELLED`, which the window tells apart from «no preview»).

Measured (2026-10-03, mayapy standalone, Maya 2027):
- `duplicate` of an animCurve is an UNCONNECTED copy; `setKeyframe -insert -time t` on it makes a
  key on the curve's value there with FIXED tangents (the neighbours' facing sides turned fixed
  too, so the shape holds), answers 0 where a key already stands, and past the last key makes one
  on the post-infinity's value; the scene's curve keeps every key;
- read RECORDED, that duplicate leaves steps on the undo queue: the animator's next Ctrl+Z brought
  the deleted duplicate back (`prop_translateX1`) instead of their own last step - unrecorded
  (`_unrecorded`), one Ctrl+Z takes their step back and no curve is left over;
- a walk, and a preview's blasts, throw an unkeyed tweak away, and `keys.Tweaks.restore` sets it
  back with autoKey turned off and on around it - TWO steps of the queue (fix round 1: a
  locator's tx keyed 0/10 and set to 99 by hand at frame 0, autoKey then turned on; after a Save
  over 0-6 the first Ctrl+Z switched autoKey off, the second on, the third off again, tx 99 all
  along - where a scene with no Save took the setAttr back on the second); with the walk and the
  blasts unrecorded the queue is the no-Save scene's, step for step (since task 10 the restore
  switches autoKey through the API, which is no step either way);
- `keyframe -q -breakdown -time (a, b)` answers the TIMES of the breakdown keys in the span;
- `getAttr(plug, time=t)` on a LAYERED channel reads the composite - base plus layer - exactly as
  a time change shows it (frames 0, 3, 5, 7 and 10 compared) - but on a prop held by an IK hand,
  read frame after frame, 1.25e-4 cm off at frame 10 (task 10's verify): `_sampled` walks;
- an animation layer's blend node feeds each channel by itself (`animBlendNodeAdditiveDL.output ->
  translateY`, `...DA.output -> rotateX`), and so does a QUATERNION layer's
  (`animBlendNodeAdditiveRotation.outputX -> rotateX`), whose blend node also takes the node's own
  `rotateOrder` as an input - a walk up a blend node takes curves and blend nodes, nothing else;
- on Manny_Rig a frame of the walk reads 93 bone worlds in 1.5 ms and the eight drives in 6.5 ms.

Spec: docs/superpowers/specs/2026-10-03-pose-library-animation-design.md ("What an animation card
is", "Save")
"""

import contextlib
import math
import os
import re
import shutil
import tempfile
import traceback
from collections import OrderedDict, namedtuple

import maya.api.OpenMayaAnim as oma
import maya.cmds as cmds

from maya_poselib import animdata
from maya_poselib import capture
from maya_poselib import curvecapture
from maya_poselib import curvedata
from maya_poselib import helpers
from maya_poselib import keys
from maya_poselib import objects as objs
from maya_poselib import look
from maya_poselib import scene
from maya_poselib.scene import heal_markers as _heal_markers
from maya_poselib import store
from maya_poselib import timewalk

NAME = "Anim"                      # a new animation card's name before the animator types one
SHEET_QUALITY = 85                 # the preview sheet's JPG quality (the spec's)
BLAST_BASE = "frame"               # the preview's playblast writes <BLAST_BASE>.<frame>.png
FRAME_PADDING = 4
SAMPLED = "spline"                 # the tangents of a channel sampled on every frame

MANY = "pick one character for an animation"
CURVES_LOST = "original curves not kept: %s"
NOTHING = scene.NOTHING
CANCELLED = "cancelled - nothing saved"
EMPTY = "the range %d-%d holds no frame"
NO_BONE = "no bone of %s in the animation of %s"
NO_VIEWPORT = "no viewport for a preview"

#  What a Save reads (2026-10-28): the header, the frames (a character card), the original curves
#  (`curves.json.gz`'s content, or None) and the line
Clip = namedtuple("Clip", "header frames curves note")

_TANGENTS = ("inTangentType", "outTangentType", "inAngle", "inWeight", "outAngle", "outWeight")


# ------------------------------------------------------------------ whole frames

def _whole(value):
    """A time as a whole frame, rounded half UP - `animdata`'s rule (its `_frame`): Python's
    round() goes to even, and a range must not end on 12 for 12.5 and on 14 for 13.5."""
    return int(math.floor(float(value) + 0.5))


def _frames_text(start, end):
    """«48 frames (0-47)»; «1 frame (5)»."""
    count = end - start + 1
    span = "%d" % start if start == end else "%d-%d" % (start, end)
    return "%d frame%s (%s)" % (count, "" if count == 1 else "s", span)


def _span(start, end):
    """The header's range: the whole source frames as the floats the card's shape names, and
    their count."""
    return {"start": float(start), "end": float(end), "frames": end - start + 1}


# ------------------------------------------------------------------ the undo queue

@contextlib.contextmanager
def _unrecorded():
    """Undo recording off for the block, without the flush `undoInfo(state=False)` does, and
    back as it was after, whatever ends the block (`apply._unrecorded`'s rule): a Save is no
    step of the animator's. Around the duplicates `object_curves` reads curves off, and around
    the walk (`_walk`) and the preview's blasts (`_blast`), whose tweak set-back
    (`keys.Tweaks.restore`) puts the animator's tweaks back: it switches autoKey through
    `MAnimControl` (no step of the queue, measured - through `cmds` each toggle WAS one, and the
    animator's next Ctrl+Z switched autoKey off instead of taking their last step back: fix
    round 1), but a plug the API cannot reach goes back through `setAttr`, a recorded step - so
    the queue stays off around all of it. A save runs outside any undo chunk - toggled inside
    one, the recording breaks that chunk (trap 145)."""
    was = bool(cmds.undoInfo(query=True, state=True))
    if was:
        cmds.undoInfo(stateWithoutFlush=False)
    try:
        yield
    finally:
        if was:
            cmds.undoInfo(stateWithoutFlush=True)


# ------------------------------------------------------------------ the range

def _highlight():
    """(start, end + 1) highlighted on the time slider - `overrig.slider_selection`, which
    answers only a highlight spanning more than one frame - or None: nothing highlighted, batch
    mode, or a slider that cannot be read. Imported here, late: a seam."""
    try:
        from maya_overrig import overrig
        return overrig.slider_selection()
    except Exception:                                        # noqa: BLE001 - no slider here
        return None


def default_range():
    """(start, end) whole frames: the time slider's highlight when the animator dragged one over
    more than a frame (the slider answers [start, end + 1)), else the playback range."""
    highlight = _highlight()
    if highlight and len(highlight) == 2 and highlight[1] - highlight[0] > 1:
        return _whole(highlight[0]), _whole(highlight[1]) - 1
    return (_whole(cmds.playbackOptions(query=True, minTime=True)),
            _whole(cmds.playbackOptions(query=True, maxTime=True)))


# ------------------------------------------------------------------ the key times

def _time_curves(nodes):
    """Every time curve (`keys.TIME_CURVES`) feeding a KEYABLE channel of `nodes`, each once, in
    the order met: the channel's own curve (unit conversions looked through), and for a channel
    in animation layers every curve behind its blend nodes - a layer's blend node takes the base
    curve, or the blend node below it, as one input and the layer's curve as another; its
    weights come from the layer, which is no curve. A driven-key curve (`animCurveU*`: its x axis
    is a driver's value), a curve feeding a channel the node does not key and a node that is not
    there add nothing."""
    curves, seen, kinds = [], set(), {}

    def kind_of(node):
        if node not in kinds:
            try:
                kinds[node] = cmds.nodeType(node) or ""
            except (RuntimeError, ValueError):
                kinds[node] = ""
        return kinds[node]

    def take(node):
        kind = kind_of(node)
        if node in seen:
            return
        if kind in keys.TIME_CURVES:
            seen.add(node)
            curves.append(node)
        elif kind.startswith("animBlendNode"):
            seen.add(node)
            for source in cmds.listConnections(node, source=True, destination=False,
                                               skipConversionNodes=True) or []:
                take(source)

    for node in nodes or ():
        try:
            keyable = set(cmds.listAttr(node, keyable=True) or [])
            pairs = cmds.listConnections(node, source=True, destination=False,
                                         connections=True, plugs=True,
                                         skipConversionNodes=True) or []
        except (RuntimeError, ValueError):
            continue
        for plug, source in zip(pairs[0::2], pairs[1::2]):
            if plug.split(".", 1)[-1] in keyable:
                take(source.split(".")[0])
    return curves


def key_times(nodes, start, end):
    """Sorted whole frames, as floats: every key time inside [start, end] of every time curve
    feeding a keyable channel of `nodes` (`_time_curves`: directly, or through animBlendNode
    chains - a layered take), each rounded to a whole frame (`_whole`), the two ends always in
    (a paste on the source's keys starts and ends with the clip). An empty range has none."""
    start, end = _whole(start), _whole(end)
    if end < start:
        return []
    found = set([start, end])
    for curve in _time_curves(nodes):
        for time in cmds.keyframe(curve, query=True, time=(start, end), timeChange=True) or []:
            found.add(_whole(time))
    return [float(frame) for frame in sorted(found)]


def _timing_nodes(ref, bones):
    """The nodes whose keys are a character's key times: a rig's CONTROLS (the members of its
    ControlSet, long paths), a skeleton's joints. `cmds.ls` is never handed an empty list."""
    if ref.kind == "rig" and ref.rig is not None:
        members = cmds.sets(ref.rig.control_set, query=True) or []
        return (cmds.ls(members, long=True) or []) if members else []
    return [bone["path"] for bone in bones.values()]


# ------------------------------------------------------------------ a character's frames

def _common(kind):
    """The header's common fields: the pose card's (`capture._common`: the author, the time it
    was made, the scene's file name, the time unit) as an animation's - `skeldar.anim`, named
    «Anim», and no `frame` (an animation is a range)."""
    data = capture._common(kind)
    data.pop("frame", None)
    data.update({"format": store.ANIM_FORMAT, "version": store.VERSION, "name": NAME})
    return data


def _static(bone):
    """A bone's STATIC half, as the header keeps it: `scene.skeleton`'s answer without its
    path, world, drive, joint orient or rotate axis."""
    return {"parent": bone["parent"], "canonical": bone["canonical"], "rest": bone["rest"],
            "rotateOrder": bone["rotateOrder"]}


def _drive_matrices(rig):
    """`rigsolve.drive_matrices(rig)` ({game leaf: 16 floats} of the unrolled limb bones) -
    imported on first use: the solver pulls the retarget modules in, and a skeleton's or objects'
    save never needs them. A seam."""
    from maya_poselib import rigsolve
    return rigsolve.drive_matrices(rig)


def _walk(ref, bones, start, end, progress=None):
    """The per-frame half of a character card - `{"bones": [leaf...], "world": [[7 floats per
    bone] per frame], "drive": {leaf: [[7 floats] per frame]}}` - read in ONE time walk over
    `start`..`end` (`timewalk.Walk(fresh=False)`), or None when the animator cancelled.

    Per frame: every bone's `worldMatrix[0]` in `bones`' order (the skeleton's), encoded
    (`animdata.encode`) one after another into a flat row; on a rig the drives
    (`_drive_matrices`) of the bones the FIRST frame answered for, which are the rig's structure
    and the same every frame - so every drive series holds one entry a frame, as the world rows
    do; then `progress.step`. A cancel leaves the walk at once (the time goes back with it).

    The walk runs with the undo queue off (`_unrecorded`), its exit included: the walk throws
    the animator's unkeyed tweaks away and its exit sets them back (`keys.Tweaks.restore`: autoKey
    switched through the API, no step - but a plug the API cannot reach is set through
    `setAttr`, which the queue would record, a loose step the animator's next Ctrl+Z replays)."""
    order = list(bones)
    paths = [bones[name]["path"] for name in order]
    rig = ref.rig if ref.kind == "rig" else None
    world, drive, driven = [], {}, None
    count = end - start + 1
    with _unrecorded(), timewalk.Walk(fresh=False) as walk:
        for index, frame in enumerate(range(start, end + 1)):
            walk.go(frame)
            row = []
            for path in paths:
                row.extend(animdata.encode(cmds.getAttr(path + ".worldMatrix[0]")))
            world.append(row)
            if rig is not None:
                matrices = _drive_matrices(rig)
                if driven is None:
                    driven = [leaf for leaf in matrices if leaf in bones]
                for leaf in driven:
                    drive.setdefault(leaf, []).append(animdata.encode(matrices[leaf]))
            if progress is not None and not progress.step(
                    "frame %d (%d of %d)" % (frame, index + 1, count)):
                return None
    return {"bones": order, "world": world, "drive": drive}


def character_animation(ref, nodes, regions, start, end, progress=None):
    """(header, frames, note) of the character `ref` over `start`..`end` (whole frames) as
    `nodes` (the selection's parts of it) name its bones, narrowed by `regions` when given;
    (None, None, why) when no member is left or the animator cancelled. The static half is read
    at the CURRENT frame before the walk; the members and regions as for a pose
    (`capture.character_pose`)."""
    notes = []
    bones, convention = scene.skeleton(ref, notes)
    members = capture.region_members(bones, scene.members_of(ref, nodes, bones), regions)
    if not members:
        return None, None, NO_BONE % (", ".join(regions or ()) or "the selection", ref.label)
    frames = _walk(ref, bones, start, end, progress)
    if frames is None:
        return None, None, CANCELLED
    header = _common("character")
    header.update(_span(start, end))
    header.update({
        "key_times": key_times(_timing_nodes(ref, bones), start, end),
        "character": scene.identity(ref, convention),
        "bones": dict((name, _static(bone)) for name, bone in bones.items()),
        "members": members,
        "regions": scene.regions_of(bones, members),
        "rig_source": bool(frames["drive"]),
        "objects": [],
    })
    line = "%s: %s, %d of %d bones" % (scene.describe([ref], []), _frames_text(start, end),
                                       len(members), len(bones))
    if header["regions"]:
        line += " - " + ", ".join(header["regions"])
    return header, frames, " | ".join([line] + notes)


# ------------------------------------------------------------------ objects' curves

def _number(value):
    """A channel's value as a float (a bool and an enum's int too), None for anything that is no
    number."""
    if isinstance(value, (bool, int, float)):
        return float(value)
    return None


def _copied(curve, start, end):
    """The CURVE of a plain time curve over [start, end]: `{"keys": [[t, v, in type, out type,
    in angle, in weight, out angle, out weight]...], "weighted", "breakdown": [t...]}` - its
    keys there with their tangents, read off a DUPLICATE given a shape-keeping key at each end
    (`setKeyframe -insert`: a clip cut out of the curve plays as the curve did), so the scene's
    curve is never touched. The duplicate is deleted whatever happens; the caller holds the undo
    queue off."""
    duplicate = cmds.duplicate(curve)[0]
    try:
        for frame in (start, end):
            cmds.setKeyframe(duplicate, insert=True, time=frame)
        span = (start, end)
        pairs = cmds.keyframe(duplicate, query=True, time=span, timeChange=True,
                              valueChange=True) or []
        columns = [cmds.keyTangent(duplicate, query=True, time=span, **{flag: True}) or []
                   for flag in _TANGENTS]
        weighted = bool((cmds.keyTangent(duplicate, query=True, weightedTangents=True)
                         or [False])[0])
        breakdown = [float(time) for time in
                     cmds.keyframe(duplicate, query=True, time=span, breakdown=True) or []]
    finally:
        cmds.delete(duplicate)
    out = []
    for index, (time, value) in enumerate(zip(pairs[0::2], pairs[1::2])):
        in_type, out_type, in_angle, in_weight, out_angle, out_weight = (
            column[index] for column in columns)
        out.append([float(time), float(value), str(in_type), str(out_type), float(in_angle),
                    float(in_weight), float(out_angle), float(out_weight)])
    return {"keys": out, "weighted": weighted, "breakdown": breakdown}


def _sampled(plugs, start, end):
    """{plug: CURVE} of the channels no plain curve holds - a layer's blend node, a constraint,
    an expression or a driven key feeds them: each one's value on every frame of [start, end] as
    spline keys, all of them read in ONE time walk (`timewalk.Walk(fresh=False)`), each value
    after a REAL time change. A channel that answers no number on some frame is left out.

    Not `getAttr(time=)` (task 10's verify, mayapy 2027): read frame after frame that way, a
    locator parent-constrained to Manny_Rig's IK hand answered 1.25e-4 cm off what the scene
    shows at frame 10 (one such read alone agreed to 1e-13 - consecutive context evaluations
    carry the IK chain's state from one to the next), and in a GUI Maya trap 69 saw it not pull a
    constraint riding an IK chain at all (0.000 against a real 10.000). The walk reads what the
    animator sees, as the character's walk does; its exit sets the tweaks it threw away back."""
    rows = OrderedDict((plug, []) for plug in plugs or ())
    if not rows:
        return {}
    with timewalk.Walk(fresh=False) as walk:
        for frame in range(start, end + 1):
            walk.go(frame)
            for plug in list(rows):
                try:
                    value = _number(cmds.getAttr(plug))
                except (RuntimeError, ValueError, TypeError):
                    value = None
                if value is None:
                    del rows[plug]
                    continue
                rows[plug].append([float(frame), value, SAMPLED, SAMPLED, 0.0, 1.0, 0.0, 1.0])
    return dict((plug, {"keys": out, "weighted": False, "breakdown": []})
                for plug, out in rows.items())


SAMPLE = "sample"                  # `_channel`'s answer for a channel `_sampled` reads


def _channel(plug, start, end):
    """One channel's CURVE over [start, end] by what feeds it (`keys.feed_of`): a plain time
    curve copied (`_copied`), nothing at all a static value (`{"static": v}`), anything else
    `SAMPLE` - read with every other such channel in one walk (`_sampled`); None for a plug that
    is missing or holds no number."""
    kind, node = keys.feed_of(plug)
    if kind == "missing":
        return None
    if kind == "free":
        value = _number(cmds.getAttr(plug))
        return None if value is None else {"static": value}
    if kind == "curve":
        return _copied(node, start, end)
    return SAMPLE


def _lost(error):
    """The Save line's note for original curves that could not be read: the error's first line.
    The traceback is printed - the card is saved without them (the bones' frames are the card)."""
    traceback.print_exc()
    lines = str(error).strip().splitlines()
    return CURVES_LOST % (lines[0] if lines else type(error).__name__)


def object_curves(nodes, start, end, own=(), layers=None, problems=None):
    """[{name, path, attrs: {attr: CURVE}}] of the transforms `nodes` name (a shape or a
    component names its transform; each once, in selection order): per object its leaf name
    without the namespace, its long path, and the CURVE of each keyable scalar unlocked
    attribute over [start, end] (whole frames) - a plain time curve copied through a duplicate,
    a free one static, a layered or otherwise fed channel sampled every frame (`_channel`) -
    every object's fed channels in ONE time walk (`_sampled`), none when no channel is fed. A
    channel that cannot be read is left out; an object with no channel keeps an empty record
    (the apply pairs objects by order too). The duplicates are made, read and deleted, and the
    walk walked, with the undo queue off (`_unrecorded`). `layers` (`curvecapture.stack()`) given,
    a channel in animation layers also keeps its curve on each layer, `"layers"` beside its sampled
    keys (spec 2026-10-28); a layered read that fails leaves the layers out and adds a note
    to `problems` (a list, or None)."""
    start, end = _whole(start), _whole(end)
    objects, seen, fed, own = [], set(), [], set(own or ())

    def read(node, attrs):
        for attr in objs.channel_names(node, cmds):
            plug = node + "." + attr
            try:
                curve = _channel(plug, start, end)
            except (RuntimeError, ValueError, TypeError):
                continue
            if curve is SAMPLE:
                fed.append((attrs, attr, plug))
                attrs[attr] = None             # its place kept, filled after the walk
            elif curve is not None:
                attrs[attr] = curve
    with _unrecorded():
        for node in nodes or ():
            path = scene.dag_object(node)
            if path is None or path in seen:
                continue
            seen.add(path)
            attrs, shape_attrs = OrderedDict(), OrderedDict()
            read(path, attrs)
            shape = objs.shape_of(path, cmds)
            if shape:
                read(shape, shape_attrs)          # a camera's focal length, keyed on its shape
            objects.append({"name": scene.leaf(path), "path": path, "attrs": attrs,
                            "shape": shape_attrs, "own": path in own})
        found = _sampled([plug for _attrs, _attr, plug in fed], start, end)
        layered = {}
        if layers is not None and len(layers) > 1:          # a scene without layers has none
            fed_layered = [plug for _attrs, _attr, plug in fed if keys.input_of(plug) == "layer"]
            if fed_layered:
                try:
                    layered = curvecapture.channel_curves(fed_layered, start, end, _copied,
                                                          layers)[0]
                except Exception as error:
                    layered = {}
                    if problems is not None:
                        problems.append(_lost(error))
    for attrs, attr, plug in fed:
        if plug in found:
            attrs[attr] = found[plug]
            if layered.get(plug):
                attrs[attr] = dict(found[plug], layers=dict(layered[plug]))
        else:
            del attrs[attr]
    for record in objects:
        record["attrs"] = dict(record["attrs"])
        record["shape"] = dict(record["shape"])
    return objects


# ------------------------------------------------------------------ the card

def _character_curves(ref, header, start, end, layers):
    """(the card's `curves.json.gz` content or None, the note) of the character `ref`: its
    controls' or joints' curves (`curvecapture.node_curves` over `character_nodes`), None when
    none holds a key - statics alone say nothing the frames do not."""
    bones = scene.skeleton(ref, [])[0]
    nodes = curvecapture.character_nodes(ref, bones, header.get("members") or ())
    with _unrecorded():
        found, driven = curvecapture.node_curves(nodes, start, end, _copied, layers)
    note = curvecapture.driven_note(driven)
    pers = [per for node in found for per in node["attrs"].values()]
    if not curvedata.has_keys(pers):
        return None, note
    return {"version": curvedata.VERSION, "nodes": found}, note


def _layered(record):
    """[{card layer: CURVE}] of an objects record's channels that sat in layers."""
    out = []
    for attrs in (record.get("attrs") or {}, record.get("shape") or {}):
        for curve in attrs.values():
            if isinstance(curve, dict) and isinstance(curve.get("layers"), dict):
                out.append(curve["layers"])
    return out


def _summarize(header, layers, curves, first_person=False):
    """The header's `curves` block (`curvedata.summary`) when the card keeps original curves -
    its controls' (`curves`) or an objects channel's layers: the layers used, base first, and how
    many nodes keep curves - saved off a rig in 1P (`helpers.first_person`), said. Nothing written
    otherwise: an older card's paste stays as it was."""
    objects = list(header.get("objects") or [])
    for weapon in header.get("weapons") or ():       # a weapon's controls are objects too
        objects.extend(weapon.get("controls") or ())
    layered = [(record, _layered(record)) for record in objects]
    layered = [(record, pers) for record, pers in layered if pers]
    if curves is None and not layered:
        return
    pers = [per for node in (curves or {}).get("nodes", []) for per in node["attrs"].values()]
    pers += [per for _record, found in layered for per in found]
    count = len((curves or {}).get("nodes", [])) + len(layered)
    header["curves"] = curvedata.summary(curvecapture.used_records(layers, pers), count,
                                         first_person)
    return header["curves"]


def build_clip(selection=None, regions=None, start=None, end=None, progress=None, weapons=False):
    """`Clip(header, frames, curves, note)` of the selection over [start, end] - each end `default_range`'s
    when None, both made whole once (`_whole`): a CHARACTER card when the selection touches
    exactly one character (`character_animation`), else an OBJECTS card of its transforms
    (frames None: an objects card keeps its curves in the header), else `Clip(None, None, None, why)` - an
    empty range, two characters, nothing selected, no member left, a cancel (`CANCELLED`).
    `progress` (a `timewalk.Progress`, or None) is stepped once per frame of a character's walk
    - `end - start + 1` steps; an objects card steps nothing (it walks the time only for the
    channels it samples, `_sampled`)."""
    _heal_markers()
    if start is None or end is None:
        first, last = default_range()
        start = first if start is None else start
        end = last if end is None else end
    start, end = _whole(start), _whole(end)
    if end < start:
        return Clip(None, None, None, EMPTY % (start, end))
    refs, nodes, loose_owned = scene.split(selection)
    loose = [path for path, _owner in loose_owned]
    if len(refs) > 1:
        return Clip(None, None, None, MANY)
    layers = curvecapture.stack()
    if refs:
        header, frames, note = character_animation(refs[0], nodes, regions, start, end,
                                                   progress)
        if header is None:
            return Clip(None, None, None, note)
        problems = []
        try:
            curves, said = _character_curves(refs[0], header, start, end, layers)
        except Exception as error:
            curves, said = None, ""
            problems.append(_lost(error))
        if loose:
            own = [path for path, owner in loose_owned if scene.owned(refs[0], owner)]
            header["objects"] = object_curves(loose, start, end, own, layers, problems)
            note += " | + %s" % scene.describe([], loose)
        if weapons:                                  # «With weapons» (2026-12-08)
            from maya_poselib import weapons as weapon_cards
            header["weapons"] = weapon_cards.capture(
                refs[0], lambda nodes: object_curves(nodes, start, end, (), layers, problems))
            note += " | " + weapon_cards.saved_line(header["weapons"])
        if _summarize(header, layers, curves, helpers.first_person(refs[0])) and curves is None:
            curves = {"version": curvedata.VERSION, "nodes": []}
        for text in [said] + problems:
            if text:
                note += " | " + text
        return Clip(header, frames, curves, note)
    if loose:
        header = _common("objects")
        header.update(_span(start, end))
        problems = []
        header["objects"] = object_curves(loose, start, end, layers=layers, problems=problems)
        _summarize(header, layers, None)
        return Clip(header, None, None,
                    " | ".join(["%s: %s" % (scene.describe([], loose), _frames_text(start, end))]
                               + problems))
    return Clip(None, None, None, NOTHING)


def build_animation(selection=None, regions=None, start=None, end=None, progress=None,
                    weapons=False):
    """(header, frames, note) - `build_clip`'s card without its curves file: the callers that
    write no `curves.json.gz` (a verify, an older script). The header still carries its `curves`
    block when the card has them."""
    clip = build_clip(selection, regions, start, end, progress, weapons)
    return clip.header, clip.frames, clip.note


# ------------------------------------------------------------------ the preview

def _panel():
    """The model panel the animator looks at (`maya_vpstudio.active_panel`), or None. A seam."""
    import maya_vpstudio
    return maya_vpstudio.active_panel()


def _qt():
    """Qt as one namespace (`maya_hubqt.qt()`), or None without it. A seam."""
    import maya_hubqt
    return maya_hubqt.qt()


def _blast(qt, panel, width, height, frames, folder):
    """(blasts taken at the first frame, settled): the first of `frames` blasted until two blasts
    in a row agree (`capture.settle` over `capture.blast_file`, idle events pumped between by
    `capture.pump` - trap 120), then ONE playblast of `frames` into `folder` as
    `<BLAST_BASE>.<frame>.jpg` - the thumbnail's own options (`capture.blast_options`: the
    port's size, offscreen), only where the frames go added.

    Around it, in this order: the editor flags read (`capture.shown_flags`) and the animator's
    tweaks read (`keys.Tweaks`: a playblast steps the time, which throws away unkeyed tweaks on
    keyed channels), the time remembered, the flags off (`capture.set_flags`); after it,
    whatever happened: the flags back, the time back (`MAnimControl`, unrecorded), the tweaks
    set back. All of it with the undo queue off (`_unrecorded`): a preview is no step of the
    animator's - the flags are `modelEditor` edits and a tweak the API cannot reach goes back
    through `setAttr`, both recorded otherwise (autoKey is switched through the API, no step).
    A playblast that fails raises, after all of that."""
    options = capture.blast_options(panel, width, height)
    first = folder + "/first.png"
    with _unrecorded():
        shown = capture.shown_flags(panel)
        tweaks = keys.Tweaks()
        here = oma.MAnimControl.currentTime()
        try:
            capture.set_flags(panel, dict((flag, False) for flag in shown))
            with capture.backdrop("anim"):           # an animation's preview: on blue
                _picture, count, settled = capture.settle(
                    lambda: capture.blast_file(options, frames[0], first),
                    lambda: capture.pump(qt))
                cmds.playblast(frame=list(frames), filename=folder + "/" + BLAST_BASE,
                               framePadding=FRAME_PADDING, **options)
        finally:
            capture.set_flags(panel, shown)
            try:
                oma.MAnimControl.setCurrentTime(here)
            finally:
                tweaks.restore()
    return count, settled


def blasted(folder, base=BLAST_BASE):
    """[(number, path)] of the image sequence a playblast wrote into `folder` as
    `<base>.<number>.png/jpg` (any padding, a negative number included: `frame.-001.jpg`),
    sorted by number; [] for a folder that is not there. For a `frame` list the number is the
    image's place in the list, not its frame (`preview`)."""
    pattern = re.compile(r"^%s\.(-?\d+)\.(?:png|jpe?g)$" % re.escape(base), re.IGNORECASE)
    try:
        names = os.listdir(folder)
    except OSError:
        return []
    root = folder.replace("\\", "/").rstrip("/")
    found = []
    for name in names:
        match = pattern.match(name)
        if match:
            found.append((int(match.group(1)), root + "/" + name))
    return sorted(found)


def paint_sheet(qt, pictures, path, size=look.PREVIEW_SIZE, progress=None):
    """(ok, note): `pictures` (image paths, in play order) painted into ONE sprite sheet at
    `path` - each centre-cropped square and scaled to `size` px with smooth filtering as the
    thumbnail is (`capture.square_scaled`), into its cell (`look.sheet_cell`:
    `look.sheet_columns` cells to a row, left to right, top to bottom; a short last row stays
    black) - and written as a JPG (SHEET_QUALITY) the thumbnail's way (`capture.save_jpg`:
    through `path + ".part"` and `os.replace`, so a reader never sees half a sheet).
    `progress.step` once per cell; a cancel (False, CANCELLED) and a picture that cannot be read
    write nothing. `qt` is `maya_hubqt.qt()` (a QImage needs no QApplication)."""
    if not pictures:
        return False, "no frame for a preview"
    gui = qt.QtGui
    columns = look.sheet_columns(len(pictures))
    rows = int(math.ceil(len(pictures) / float(columns)))
    sheet = gui.QImage(columns * size, rows * size, gui.QImage.Format_RGB32)
    sheet.fill(gui.QColor(0, 0, 0))
    painter = gui.QPainter(sheet)
    try:
        for index, picture in enumerate(pictures):
            image = gui.QImage(picture)
            if image.isNull():
                return False, "the playblast wrote nothing readable for cell %d" % index
            x, y, _w, _h = look.sheet_cell(index, columns, size)
            painter.drawImage(qt.QtCore.QPoint(x, y), capture.studio(
                qt, capture.square_scaled(qt, image, size), "anim"))
            if progress is not None and not progress.step(
                    "preview %d of %d" % (index + 1, len(pictures))):
                return False, CANCELLED
    finally:
        painter.end()
    return capture.save_jpg(sheet, path, SHEET_QUALITY)


def _asked(progress):
    """Has the animator pressed Esc in `progress` (`timewalk.Progress.asked`: no step taken)?
    False for no progress, or one that cannot be asked."""
    ask = getattr(progress, "asked", None)
    if ask is None:
        return False
    try:
        return bool(ask())
    except Exception:                                    # noqa: BLE001 - a cancel never raises
        return False


def _first_line(error):
    """The first line of an error, short enough for a status line."""
    lines = str(error).strip().splitlines()
    return (lines[0] if lines else type(error).__name__)[:80]


def preview(sheet_path, start, end, progress=None):
    """(ok, note, info): the active panel blasted over `look.preview_frames(start, end)` (whole
    frames: at most PREVIEW_MAX, every `step`-th) and painted into a sprite sheet JPG at
    `sheet_path` (`paint_sheet`); `info` = {"frames", "columns", "size", "step"} - the header's
    `preview`. The HIDDEN flags off and back, the first frame settled (trap 120), the tweaks and
    the time put back (`_blast`); the playblast's frames go to a temporary folder, removed after.

    No preview: (False, why, None) - batch mode, no model panel, a hidden port (smaller than
    `capture.SMALLEST_PORT`, trap 105), no Qt, an empty range, a playblast that failed or wrote
    a frame short; and (False, CANCELLED, None) when the animator cancelled while the cells were
    painted - nothing written then. `progress.step` once per cell painted."""
    if cmds.about(batch=True):
        return False, NO_VIEWPORT, None
    panel = _panel()
    port = capture._port(panel) if panel else None
    if not port:
        return False, NO_VIEWPORT, None
    width, height = port
    if width < capture.SMALLEST_PORT or height < capture.SMALLEST_PORT:
        return False, "the viewport is %dx%d - too small for a preview" % (width, height), None
    qt = _qt()
    if qt is None:
        return False, "no Qt for a preview", None
    start, end = _whole(start), _whole(end)
    frames, step = look.preview_frames(start, end)
    if not frames:
        return False, EMPTY % (start, end), None
    folder = tempfile.mkdtemp(prefix="skeldar_anim_preview_").replace("\\", "/")
    try:
        try:
            count, settled = _blast(qt, panel, width, height, frames, folder)
            failed = None
        except (RuntimeError, OSError) as error:
            failed = error
        # Esc during the playblast stops it short (or makes it raise): asked FIRST, it is the
        # animator's cancel - never «a preview that could not be made», which a Save answers
        # by saving the card without one (the final review, S1)
        if _asked(progress):
            return False, CANCELLED, None
        if failed is not None:
            return False, "no preview - " + _first_line(failed), None
        #  a playblast of a `frame` LIST numbers its images by their place in the list, not by
        #  frame (measured 2026-10-15, Maya 2027: frames 5..39 wrote frame.0000..0034) - read
        #  by frame, every clip not starting at 0 with every frame kept was saved without a
        #  preview. Paired with the frames asked, in order.
        written = blasted(folder)
        if len(written) != len(frames):
            return False, "the playblast wrote %d of %d frames" % (
                min(len(written), len(frames)), len(frames)), None
        ok, note = paint_sheet(qt, [path for _number, path in written], sheet_path,
                               look.PREVIEW_SIZE, progress)
    finally:
        shutil.rmtree(folder, ignore_errors=True)
    if not ok:
        return False, note, None
    info = {"frames": len(frames), "columns": look.sheet_columns(len(frames)),
            "size": look.PREVIEW_SIZE, "step": step}
    every = "" if step == 1 else ", every %d frames" % step
    return True, "preview from %s: %d cells%s (%dx%d, %d blast%s%s)" % (
        panel, len(frames), every, width, height, count, "" if count == 1 else "s",
        "" if settled else ", textures still loading"), info
