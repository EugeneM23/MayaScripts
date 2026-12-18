"""The game's bow clip onto the rigged bow, after the character's import (2026-12-03).

Spec `docs/superpowers/specs/2026-12-03-bow-import-design.md`: «экспорт анимации и лука и персонажа из
игры на наш лук и риг». The forward road of `bowpair`. The game's clip is imported as its own skeleton,
read frame by frame in `bow_base` space, and the bow's CONTROLS are solved and keyed so its joints stand
as the game's do - the switches stay as built and are never keyed. The rig is then measured against the
game and the clip's skeleton is deleted.
"""
import math
import time

import maya.api.OpenMaya as om
import maya.cmds as cmds

from maya_scenesetup import bowdata, bowrig

_STRING = ("translateX", "translateY", "translateZ", "rotateX", "rotateY", "rotateZ")
_ROTATE = ("rotateX", "rotateY", "rotateZ")
_ARROW = ("translateX", "translateY", "translateZ", "rotateX", "rotateY", "rotateZ")


def _m(values):
    return om.MMatrix(values)


def _euler(matrix):
    """XYZ degrees of a matrix's rotation - the order every control and `<bone>_REL` uses."""
    e = om.MTransformationMatrix(matrix).rotation()
    return (math.degrees(e.x), math.degrees(e.y), math.degrees(e.z))


def _angle(a, b):
    qa = om.MTransformationMatrix(a).rotation(asQuaternion=True)
    qb = om.MTransformationMatrix(b).rotation(asQuaternion=True)
    dot = abs(qa.x * qb.x + qa.y * qb.y + qa.z * qb.z + qa.w * qb.w)
    return math.degrees(2.0 * math.acos(min(1.0, dot)))


def _origin(matrix):
    return om.MVector(matrix[12], matrix[13], matrix[14])


def _x_angle(a, b):
    """Degrees between two matrices' X axes - the arrow's fletching direction."""
    x = om.MVector(a[0], a[1], a[2]).normal()
    y = om.MVector(b[0], b[1], b[2]).normal()
    return math.degrees(math.acos(max(-1.0, min(1.0, x * y))))


def _tip(matrix):
    return _origin(matrix) + om.MVector(matrix[8], matrix[9], matrix[10]).normal() * bowdata.ARROW_LENGTH


def game_frames(source, start, end):
    """Every frame of the game's clip under its root `source`: the string centre and the nock in
    `bow_base` space, each limb bone and string end in its parent's (the root stands as Unreal's clips
    import it - jointOrient -90 about X - so nothing is read in world)."""
    paths = [source] + (cmds.listRelatives(source, allDescendents=True, type="joint", fullPath=True) or [])
    joints = dict((path.split("|")[-1].split(":")[-1], path) for path in paths)
    missing = [name for name in bowdata.JOINTS if name not in joints]
    if missing:
        raise RuntimeError("the clip has no " + ", ".join(missing))
    frames = []
    for frame in range(int(round(start)), int(round(end)) + 1):
        inverse = _m(cmds.getAttr(joints["bow_base"] + ".worldMatrix[0]", time=frame)).inverse()
        row = {"frame": frame}
        for name in ("bow_string_mid", "arrow_nock"):
            row[name] = _m(cmds.getAttr(joints[name] + ".worldMatrix[0]", time=frame)) * inverse
        for name in bowdata.LIMBS + bowdata.STRING_ENDS:
            row[name] = _m(cmds.getAttr(joints[name] + ".matrix", time=frame))
        frames.append(row)
    return frames


def solve_frame(row, bind, strength):
    """(values, spread) for one game frame: `draw`, String_CTRL's translate and rotate, the limb FKs'
    rotates; `strength` = autoBend x bendScale. The string centre's constraint has no offset and
    String_DRAW moves it by `draw` x FULL_DRAW from BIND_MID, so the rest of the offset is the control's.
    Tension is read from the solved string, as the rig reads it (`Tension_DOT`)."""
    mid = row["bow_string_mid"]
    offset = tuple(mid[12 + i] - bowdata.BIND_MID[i] for i in range(3))
    draw, rest = bowdata.string_solve(offset)
    auto = bowdata.bend(bowdata.tension(offset))
    residuals = {}
    for name in bowdata.LIMBS:
        turn = _euler(row[name] * bind[name].inverse())
        residuals[name] = tuple(turn[axis] - auto[bowdata.channel(name, "XYZ"[axis])] * strength
                                for axis in range(3))
    fk, spread = bowdata.limb_fk(residuals)
    return {"draw": draw, "string": tuple(rest) + _euler(mid), "top": fk["Top"], "bot": fk["Bot"]}, spread


def _cut(parts):
    for node, attrs in ((parts["string"], _STRING + ("draw",)), (parts["limb_top"], _ROTATE),
                        (parts["limb_bot"], _ROTATE), (parts["arrow"], _ARROW)):
        cmds.cutKey(node, attribute=list(attrs), animation="objects", hierarchy="none", shape=False, clear=True)


def _key(node, attrs, frame, values):
    for attr, value in zip(attrs, values):
        cmds.setKeyframe(node, attribute=attr, time=frame, value=value)


def _euler_filter(nodes):
    curves = []
    for node in nodes:
        for attr in _ROTATE:
            curves += cmds.listConnections(node + "." + attr, source=True, destination=False,
                                           type="animCurve") or []
    if curves:
        cmds.filterCurve(curves, filter="euler")


def _arrow_values(parts, row):
    """Arrow_CTRL's translate and rotate at the current frame: the game's nock in Arrow_AIM's space, its
    axis turned to point from that nock through R (the aim points from the string centre, and the game's
    nock stands off the string centre, so the aim's own direction would miss R once the control moves
    the nock), its roll the game's fletching direction (`arrow_nock` X) about that axis."""
    base = _m(cmds.getAttr(parts["joints"]["bow_base"] + ".worldMatrix[0]"))
    aim = _m(cmds.getAttr(parts["aim"] + ".worldMatrix[0]"))
    to_aim = base * aim.inverse()
    local = row["arrow_nock"] * to_aim
    origin = om.MVector(local[12], local[13], local[14])
    rest = om.MPoint(*bowdata.REST_POINT) * to_aim
    z = (om.MVector(rest.x, rest.y, rest.z) - origin).normal()
    across = om.MVector(local[0], local[1], local[2])
    x = (across - z * (across * z)).normal()
    y = z ^ x
    turned = _m((x.x, x.y, x.z, 0.0, y.x, y.y, y.z, 0.0, z.x, z.y, z.z, 0.0, 0.0, 0.0, 0.0, 1.0))
    return (origin.x, origin.y, origin.z) + _euler(turned)


def measure(parts, frames, offset):
    """How far the rig stands from the game on its worst frame: limbs, string ends and the string
    centre's turn in degrees, the string centre and the arrow's tip in cm."""
    joints = parts["joints"]
    worst = {"limbs": 0.0, "string": 0.0, "string_rot": 0.0, "ends": 0.0, "arrow": 0.0, "roll": 0.0}
    for row in frames:
        cmds.currentTime(row["frame"] + offset, update=True)
        inverse = _m(cmds.getAttr(joints["bow_base"] + ".worldMatrix[0]")).inverse()
        for name in bowdata.LIMBS:
            worst["limbs"] = max(worst["limbs"], _angle(_m(cmds.getAttr(joints[name] + ".matrix")), row[name]))
        for name in bowdata.STRING_ENDS:
            worst["ends"] = max(worst["ends"], _angle(_m(cmds.getAttr(joints[name] + ".matrix")), row[name]))
        mid = _m(cmds.getAttr(joints["bow_string_mid"] + ".worldMatrix[0]")) * inverse
        worst["string"] = max(worst["string"], (_origin(mid) - _origin(row["bow_string_mid"])).length())
        worst["string_rot"] = max(worst["string_rot"], _angle(mid, row["bow_string_mid"]))
        nock = _m(cmds.getAttr(joints["arrow_nock"] + ".worldMatrix[0]")) * inverse
        worst["arrow"] = max(worst["arrow"], (_tip(nock) - _tip(row["arrow_nock"])).length())
        worst["roll"] = max(worst["roll"], _x_angle(nock, row["arrow_nock"]))
    return worst


def apply_clip(weapon, ref, name, clip_fps=None, start=None):
    """The game's bow clip `ref` (an FBX path or a montage reference) onto the rigged bow `weapon`,
    its first frame on `start` (None: where the clip stands). The bow's earlier keys on the solved
    channels are cut first - the import replaces the take. The clip's skeleton is deleted whatever
    happens. Answers {"first", "last", "worst"}."""
    from maya_uebridge import animimport, rigimport   # lazy: rigimport hands its line back to this module
    before = animimport.existing_namespaces()
    try:
        namespace, info, source = rigimport.import_source(ref, name, clip_fps=clip_fps, set_timeline=False)
        if source is None or info.get("start") is None:
            raise RuntimeError("{0} brought no keyed skeleton".format(name))
        frames = game_frames(source, info["start"], info["end"])
    finally:
        for left in sorted(animimport.existing_namespaces() - before):
            if cmds.namespace(exists=":" + left):
                cmds.namespace(removeNamespace=":" + left, deleteNamespaceContent=True)
    offset = 0 if start is None else int(round(start)) - frames[0]["frame"]
    parts = bowrig.parts(weapon)
    solved, spread = [], 0.0
    for row in frames:      # everything that can fail comes before the bow's old keys go
        frame = row["frame"] + offset
        strength = (cmds.getAttr(weapon + ".autoBend", time=frame)
                    * cmds.getAttr(weapon + ".bendScale", time=frame))
        values, row_spread = solve_frame(row, parts["bind"], strength)
        spread = max(spread, row_spread)
        solved.append((frame, values))
    now = cmds.currentTime(query=True)
    cmds.refresh(suspend=True)
    try:
        bowrig.separate_string(weapon)
        _cut(parts)
        for frame, values in solved:
            _key(parts["string"], ("draw",), frame, (values["draw"],))
            _key(parts["string"], _STRING, frame, values["string"])
            _key(parts["limb_top"], _ROTATE, frame, values["top"])
            _key(parts["limb_bot"], _ROTATE, frame, values["bot"])
        _euler_filter([parts["string"], parts["limb_top"], parts["limb_bot"]])
        # the arrow after the string: Arrow_AIM hangs on String_CTRL and must stand where it will play
        for row in frames:
            cmds.currentTime(row["frame"] + offset, update=True)
            _key(parts["arrow"], _ARROW, row["frame"] + offset, _arrow_values(parts, row))
        _euler_filter([parts["arrow"]])
        worst = measure(parts, frames, offset)
        worst["spread"] = spread
    finally:
        cmds.currentTime(now, update=True)
        cmds.refresh(suspend=False)
    return {"first": float(frames[0]["frame"] + offset), "last": float(frames[-1]["frame"] + offset),
            "worst": worst}


# ---------------------------------------------------------------- after a landing

def _first(error):
    text = str(error)
    return text.splitlines()[0] if text else type(error).__name__


def _short(node):
    return node.split("|")[-1] if node else ""


def pair_record(pair):
    """The bow's record for the bridge's export funnel: a sequence, or the bow's montage in its one slot."""
    from maya_uebridge import records   # lazy: keeps the import graph flat
    package = "{0}/{1}".format(bowdata.PAIR_FOLDER, pair)
    if pair.startswith(bowdata.MONTAGE_PAIR_PREFIX):
        return records.with_slot(records.AnimRecord(pair, package, "", 0, 0.0, 30.0, kind=records.MONTAGE),
                                 bowdata.PAIR_SLOT)
    return records.AnimRecord(pair, package, "", 0, 0.0, 30.0)


def _held_bow(root, side):
    from maya_scenesetup import equip
    weapon, _where = equip.occupant(root, side)
    if weapon and cmds.attributeQuery(bowrig.HAND_ATTR, node=weapon, exists=True):
        return weapon
    return None


def find_bow(root):
    """(weapon, refusal) for the character `root`, adding nothing: the rigged bow in its left hand; a
    bow in the right hand -> the refusal; neither -> (None, "")."""
    weapon = _held_bow(root, "L")
    if weapon:
        return weapon, ""
    if _held_bow(root, "R"):
        return None, bowdata.RIGHT_HAND
    return None, ""


def add_bow(root):
    """(weapon, added, refusal): Sparrow Bow added to `root`'s left hand as Add Weapon puts it (after the
    bake, so the link takes weapon_l's fresh track). What the hand held goes, and the note names it."""
    from maya_scenesetup import catalog, connections, equip
    held, _where = equip.occupant(root, "L")
    replaced = connections.weapon_label(held) if held else ""
    added = equip.to_hand(root, "L", catalog.by_key(bowdata.CATALOG_KEY))
    weapon = _held_bow(root, "L")
    if not weapon:
        return None, "", "Sparrow Bow could not be added - " + added
    return weapon, added + (" - replaced " + replaced if replaced else ""), ""


def _editor_fetch(record):
    from maya_uebridge import window   # lazy: the bridge's one export funnel and the editor it talks to
    return window._export_from_editor(record)


UNREACHABLE_SECONDS = 60.0
_unreachable = {"until": 0.0, "said": ""}


def forget_unreachable():
    _unreachable.update(until=0.0, said="")


def _no_editor(error):
    """True when NO editor answered (uelink's two messages for it), not when one answered with an error."""
    from maya_uebridge import uelink
    return str(error) in (uelink.NO_EDITOR_MESSAGE, uelink.NO_ENGINE_MESSAGE)


def _fetched(record, fetch, clock):
    """`fetch(record)`, except that for UNREACHABLE_SECONDS after an unanswered discovery (which waits
    15 s in uelink) the same refusal is handed back at once."""
    if clock() < _unreachable["until"]:
        raise RuntimeError(_unreachable["said"])
    try:
        return fetch(record)
    except Exception as error:      # noqa: BLE001
        if _no_editor(error):
            _unreachable.update(until=clock() + UNREACHABLE_SECONDS, said=_first(error))
        raise


def after_landing(name, root, start, asks=None):
    """The bow's half after character clip `name` landed on `root` from frame `start`: "" when the
    clip has no bow pair, else the status fragment. Find the bow, fetch the pair, and only then add a
    bow if the hand had none - a failed fetch changes nothing in the scene."""
    pair = bowdata.import_pair(name)
    if not pair:
        return ""
    asks = asks or {}
    weapon, refusal = asks.get("find_bow", find_bow)(root)
    if refusal:
        return "bow: " + refusal
    try:
        ref, fps = _fetched(pair_record(pair), asks.get("fetch", _editor_fetch), asks.get("clock", time.time))
    except Exception as error:      # noqa: BLE001 - uelink.UeBridgeError and its family
        return "bow: {0} did not come from Unreal - {1}".format(pair, _first(error))
    parts = []
    if not weapon:
        weapon, added, refusal = asks.get("add_bow", add_bow)(root)
        if refusal:
            return "bow: " + refusal
        parts.append(added)
    try:
        result = asks.get("apply", apply_clip)(weapon, ref, pair, clip_fps=fps, start=start)
    except Exception as error:      # noqa: BLE001
        parts.append("bow: failed - " + _first(error))
        return "  |  ".join(parts)
    parts.append(bowdata.import_line(pair, _short(weapon), result["first"], result["last"], result["worst"]))
    parts.append(bowdata.timing_note(name))
    return "  |  ".join(part for part in parts if part)


def with_bow(line, name, root, start, asks=None):
    """`line` with the bow's fragment after it - `line` itself for a clip with no bow pair. A failure in
    the bow's half is said and never undoes the character's import. One undo chunk takes the bow back."""
    if not bowdata.import_pair(name):
        return line
    cmds.undoInfo(openChunk=True, chunkName="UE bow clip")
    try:
        try:
            fragment = after_landing(name, root, start, asks)
        except Exception as error:      # noqa: BLE001
            fragment = "bow: failed - " + _first(error)
    finally:
        cmds.undoInfo(closeChunk=True)
    return "  |  ".join(part for part in (line, fragment) if part)
