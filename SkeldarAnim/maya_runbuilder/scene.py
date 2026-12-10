"""Run Builder in the scene: the skeleton's own keys kept on its top joint the first time, every press rebuilt
from them with the knobs and keyed back (one undo step), Restore giving them back.

Start/Stop Builder's capture / write roads are reused (maya_startstop.scene); the source is kept under an
attribute of this tool's own, so the two never take each other's.
"""

import json
import math
import sys
import time

import numpy as np

from . import model

SOURCE_ATTR = "skeldarRunSource"
MARKER = "skeldarRun"
RANGE_ATTR = "skeldarRunRange"

Refusal = model.Refusal


def _cmds():
    import maya.cmds as cmds
    return cmds


def _ss():
    from maya_startstop import scene as ss
    return ss


def _state():
    st = getattr(sys, "_skeldar_runbuilder", None)
    if st is None or st.get("model") is not model:
        st = {"model": model, "entries": {}}
        sys._skeldar_runbuilder = st
    return st


def top_of(node):
    ss = _ss()
    try:
        return ss.top_of(node)
    except ss.Refusal as error:
        raise Refusal(str(error))


def selected_tops():
    return _ss().selected_tops()


def has_source(root):
    return bool(_cmds().attributeQuery(SOURCE_ATTR, node=root, exists=True))


def built():
    cmds = _cmds()
    found = cmds.ls("*." + SOURCE_ATTR, recursive=True, objectsOnly=True, long=True, type="joint") or []
    try:
        from maya_scenetabs import scope
        found = scope.active_only(found)
    except Exception:                                   # noqa: BLE001
        pass
    return sorted(set(found))


def label(root):
    return _ss().label(root)


def keep_source(root):
    """The source on the skeleton: kept from its keys the first time, then read from the attribute."""
    ss, cmds = _ss(), _cmds()
    if has_source(root):
        return ss.unpack(cmds.getAttr(root + "." + SOURCE_ATTR))
    try:
        data = ss.capture(root)
    except ss.Refusal as error:
        raise Refusal(str(error))
    cmds.addAttr(root, longName=SOURCE_ATTR, dataType="string")
    cmds.setAttr(root + "." + SOURCE_ATTR, ss.pack(data), type="string")
    if not cmds.attributeQuery(RANGE_ATTR, node=root, exists=True):
        cmds.addAttr(root, longName=RANGE_ATTR, dataType="string")
    cmds.setAttr(root + "." + RANGE_ATTR, json.dumps([cmds.playbackOptions(q=True, min=True),
                                                       cmds.playbackOptions(q=True, max=True),
                                                       cmds.playbackOptions(q=True, ast=True),
                                                       cmds.playbackOptions(q=True, aet=True)]), type="string")
    return data


class Entry(object):
    def __init__(self, root, data):
        ss, cmds = _ss(), _cmds()
        joints = ss._joints(root)
        index = dict((p, i) for i, p in enumerate(joints))
        parents = []
        for path in joints:
            above = cmds.listRelatives(path, parent=True, fullPath=True)
            parents.append(index.get(above[0], -1) if above else -1)
        names = [ss._leaf(p) for p in joints]
        self.joint_statics = [ss.joint_statics(p) for p in joints]
        top = ss._parent_world(root)
        worlds = ss.fk_worlds(parents, ss.locals_of(data, names, self.joint_statics), top)
        self.clip = model.Clip(names, parents, worlds, float(data.get("fps") or 30.0), top)
        self.start = int(data["start"])
        self.joints = joints
        self.analysis = model.Analysis(self.clip)


def entry_of(root):
    keep_source(root)
    text = _cmds().getAttr(root + "." + SOURCE_ATTR)
    uuid = (_cmds().ls(root, uuid=True) or [root])[0]
    cache = _state()["entries"]
    hit = cache.get(uuid)
    if hit and hit[0] == hash(text):
        return hit[1]
    entry = Entry(root, _ss().unpack(text))
    cache[uuid] = (hash(text), entry)
    return entry


def _write(entry, worlds, memo):
    ss, cmds = _ss(), _cmds()
    from maya_walk import scene as ws
    shim = type("E", (), {})()
    shim.joints = entry.joints
    shim.joint_statics = entry.joint_statics
    shim.clip = entry.clip
    values = ss.channel_values(shim, worlds)
    bonedrive, links = ss._weapon_links(shim)
    root = entry.joints[0]
    with ws._Chunk("Run Builder"):
        for bone, _weapon in links:
            bonedrive.unlink(bone)
        _written, held = ws.write_curves(values, {}, entry.start)
        for bone, weapon in links:
            bonedrive.relink(weapon, bone)
        if not cmds.attributeQuery(MARKER, node=root, exists=True):
            cmds.addAttr(root, longName=MARKER, dataType="string")
        cmds.setAttr(root + "." + MARKER, json.dumps(memo), type="string")
        last = entry.start + worlds.shape[1] - 1
        cmds.playbackOptions(min=entry.start, max=last, ast=entry.start, aet=last)
    return held, links


def apply(root, k):
    began = time.time()
    entry = entry_of(root)
    result = model.evaluate(entry.analysis, k)
    held, links = _write(entry, result.worlds, {"knobs": dict(k)})
    line = "%s: %s" % (label(root), model.line(result))
    if held:
        line += " | left to their drivers: %s" % ", ".join(sorted(held))
    return line + " (%.1f s)" % (time.time() - began)


def memo(root):
    cmds = _cmds()
    if not cmds.attributeQuery(MARKER, node=root, exists=True):
        return None
    try:
        return json.loads(cmds.getAttr(root + "." + MARKER) or "{}")
    except ValueError:
        return None


def restore(root):
    """The kept keys written back, the range back, the attributes removed (one undo step)."""
    ss, cmds = _ss(), _cmds()
    from maya_walk import scene as ws
    if not has_source(root):
        raise Refusal("%s was not built by Run Builder" % label(root))
    data = ss.unpack(cmds.getAttr(root + "." + SOURCE_ATTR))
    values = {}
    for path in ss._joints(root):
        ch = data["channels"].get(ss._leaf(path))
        if not ch:
            continue
        values[path] = dict((c, [math.radians(v) if c in ss.ROT else v for v in ch[c]]) for c in ss.CHANNELS)
    rng = None
    if cmds.attributeQuery(RANGE_ATTR, node=root, exists=True):
        try:
            rng = json.loads(cmds.getAttr(root + "." + RANGE_ATTR))
        except ValueError:
            rng = None
    with ws._Chunk("Run Builder restore"):
        ws.write_curves(values, {}, int(data["start"]))
        for attr in (SOURCE_ATTR, MARKER, RANGE_ATTR):
            if cmds.attributeQuery(attr, node=root, exists=True):
                cmds.deleteAttr(root + "." + attr)
        if rng:
            cmds.playbackOptions(min=rng[0], max=rng[1], ast=rng[2], aet=rng[3])
    _state()["entries"].pop((cmds.ls(root, uuid=True) or [root])[0], None)
    return "%s: its own keys back" % label(root)


def take_again(root):
    """Forget the kept keys and keep what the skeleton carries now (after Walk Builder re-keyed it)."""
    cmds = _cmds()
    for attr in (SOURCE_ATTR, MARKER, RANGE_ATTR):
        if cmds.attributeQuery(attr, node=root, exists=True):
            cmds.deleteAttr(root + "." + attr)
    _state()["entries"].pop((cmds.ls(root, uuid=True) or [root])[0], None)
    entry = entry_of(root)
    a = entry.analysis
    return "%s: its keys taken - %d strides, %d frames a loop, flights at %s" % (
        label(root), len(a.strides), a.period, ", ".join("%g-%g" % (b, l - 1) for b, l in a.flights))
