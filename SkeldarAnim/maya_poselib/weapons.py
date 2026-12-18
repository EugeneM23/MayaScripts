"""The Pose Library's WEAPONS (2026-12-08): a character card that carries the weapons its character holds
in the hands - which weapon, which hand, and the weapon's own controls' pose or animation (the bow's
Draw, String_CTRL, Arrow_CTRL, its limbs) - and, on load, the weapon added to the target when it lacks
it (or replaces another in that hand), its controls keyed with the body.

The animator: «галочку в настройках сохранения которая позволит сохранить анимацию или позу вместе с
оружием в руках ... если оружия нету в сцене но оно есть в карточке то тогда пускай наш плагин загрузит
и оружие». Asked: another weapon in that hand is REPLACED by the card's.

**A card's entry**: `{"key": catalog key, "label", "hand": "R" / "L", "controls": [objects record]}` -
the records are `objects`' (their leaf name without the namespace; values for a pose, curves for an
animation), so the weapon's controls travel the road the card's objects already do
(`apply.card_objects`, `animapply._card_matched`: the same chunk, layer, paste mode, Original curves).
The marked node's own place (`PLACE_ATTRS`) is left out: the bones carry where the weapon stands in the
hand (`helpers.Writer` keys the weapon that drives `weapon_r` / `weapon_l`).

**On load** `ensure` runs BEFORE the press - adding a weapon imports a file, which flushes Maya's undo
queue (trap 115), so it cannot sit inside the press's chunk - and `matched` pairs each card control with
the scene weapon's control of the same leaf name.

Spec: docs/superpowers/specs/2026-12-08-pose-library-weapons-design.md
"""

from collections import OrderedDict

import maya.cmds as cmds

from maya_poselib import objects as objs
from maya_poselib import scene

# the marked node's channels that ARE its place in the hand: the bones carry them
PLACE_ATTRS = frozenset(("translateX", "translateY", "translateZ", "rotateX", "rotateY", "rotateZ",
                         "scaleX", "scaleY", "scaleZ", "visibility"))
HANDS = ("R", "L")
HAND_WORD = {"R": "right hand", "L": "left hand"}

ADDED = "%s into %s's %s"
REPLACED = "%s replaced %s in %s's %s"
NOT_ADDED = "%s not added to %s's %s: %s"
NO_CONTROL = "%s has no control %s"
NO_WEAPON = "%s's %s holds no %s - its controls not keyed"
SAVED = "+ %s"
NONE_HELD = "no weapon in the hands"


# ------------------------------------------------------------------ pure

def hand_for(hand, mirror=False):
    """The hand a card weapon goes to: its own, the other one when mirrored. Pure."""
    hand = (hand or "R").upper()
    if not mirror:
        return hand
    return "L" if hand == "R" else "R"


def without_place(record):
    """`record` with the marked node's place in the hand (`PLACE_ATTRS`) taken out of its
    transform's channels. Pure."""
    attrs = dict((k, v) for k, v in (record.get("attrs") or {}).items() if k not in PLACE_ATTRS)
    return dict(record, attrs=attrs)


def _string_records(records):
    """Route legacy bow pose values and animation curves to String_CTRL without editing the card."""
    moved, out = {}, []
    for record in records:
        if record.get("name") == "Bow_CTRL":
            attrs = dict(record.get("attrs") or {})
            for name in ("draw", "stringAim"):
                if name in attrs:
                    moved[name] = attrs.pop(name)
            if not attrs and not record.get("shape"):
                continue
            record = dict(record, attrs=attrs)
        out.append(record)
    if moved:
        for i, record in enumerate(out):
            if record.get("name") == "String_CTRL":
                moved.update(record.get("attrs") or {})
                out[i] = dict(record, attrs=moved)
                break
        else:
            out.append({"name": "String_CTRL", "attrs": moved})
    return out


def pair_controls(records, controls):
    """([(record, scene path)], [missing names]) - each card control record paired with the scene
    weapon's control of the same leaf name (`controls` {leaf without namespace: path}). Pure."""
    matched, missing = [], []
    for record in records or ():
        name = record.get("name") or ""
        path = controls.get(name)
        if path:
            matched.append((record, path))
        else:
            missing.append(name)
    return matched, missing


def card_weapons(data):
    """The card's weapons, each a dict with a key; [] for a card without. Pure."""
    return [w for w in (data or {}).get("weapons") or () if isinstance(w, dict) and w.get("key")]


def saved_line(weapons):
    """«+ Sparrow Bow (left hand)» for a Save's line, NONE_HELD for none. Pure."""
    if not weapons:
        return NONE_HELD
    return SAVED % ", ".join("%s (%s)" % (w.get("label") or w.get("key"),
                                          HAND_WORD.get(w.get("hand"), w.get("hand")))
                             for w in weapons)


# ------------------------------------------------------------------ the scene

def _equip():
    from maya_scenesetup import equip
    return equip


def _key(weapon):
    try:
        return _equip()._key(weapon)
    except Exception:                                        # noqa: BLE001
        return ""


def _label(weapon, key=""):
    from maya_scenesetup import catalog
    entry = catalog.by_key(key) if key else None
    if entry:
        return entry.label
    return scene.leaf(weapon or "") or key


def held(ref):
    """[(hand, weapon path, key)] the character `ref` holds IN A HAND - a weapon of a catalog row,
    marked by the plugin; one on the floor or out in the world is left out."""
    from maya_scenesetup import catalog
    out = []
    root = getattr(ref, "root", None)
    if not root:
        return out
    equip = _equip()
    for hand in HANDS:
        try:
            weapon, where = equip.occupant(root, hand)
        except Exception:                                    # noqa: BLE001
            continue
        if not weapon or where != "hand":
            continue
        key = _key(weapon)
        if key and catalog.by_key(key):
            out.append((hand, cmds.ls(weapon, long=True)[0], key))
    return out


def control_nodes(weapon):
    """[long path] of a weapon's controls: the marked node, then every transform below it that
    carries a NURBS curve, in hierarchy order."""
    weapon = (cmds.ls(weapon, long=True) or [weapon])[0]
    out = [weapon]
    below = cmds.listRelatives(weapon, allDescendents=True, type="transform", fullPath=True) or []
    for path in sorted(below, key=lambda p: (p.count("|"), p)):
        if cmds.listRelatives(path, shapes=True, type="nurbsCurve", fullPath=True):
            out.append(path)
    return out


def controls_by_name(weapon):
    """{leaf without namespace: long path} of a weapon's controls (`control_nodes`) - the first of
    a name kept."""
    out = OrderedDict()
    for path in control_nodes(weapon):
        out.setdefault(scene.leaf(path), path)
    return out


def capture(ref, read):
    """The card's `weapons` of the character `ref`: per weapon held in a hand (`held`) its key,
    label, hand and its controls read by `read(nodes) -> [objects record]` (a pose's values, an
    animation's curves), the marked node's place left out (`without_place`)."""
    out = []
    for hand, weapon, key in held(ref):
        nodes = control_nodes(weapon)
        records = list(read(nodes) or [])
        if records:
            records[0] = without_place(records[0])
        records = [r for r in records if r.get("attrs") or r.get("shape")]   # a sword has none
        out.append({"key": key, "label": _label(weapon, key), "hand": hand,
                    "controls": records})
    return out


def capture_pose(ref):
    """`capture` with each control's values now (`objects.pose_record`)."""
    return capture(ref, lambda nodes: [objs.pose_record(n, False, cmds) for n in nodes])


def _who(ref, root):
    """A target as a line names it: its rig's namespace, else its label, else its root's leaf."""
    return getattr(ref, "namespace", None) or getattr(ref, "label", None) or scene.leaf(root)


def _held_key(root, hand):
    """(weapon path or None, key) in `hand` of `root`."""
    try:
        weapon, where = _equip().occupant(root, hand)
    except Exception:                                        # noqa: BLE001
        return None, ""
    if not weapon or where != "hand":
        return None, ""
    return cmds.ls(weapon, long=True)[0], _key(weapon)


def ensure(data, refs, mirror=False):
    """[notes]: every card weapon (`card_weapons`) in its hand (the other one when mirrored) of each
    target - a target already holding a weapon of that key there keeps it; an empty hand gets the
    card's weapon, another weapon there is replaced (`equip.to_hand`, Inventory's road). OUTSIDE the
    press: an add imports a file, which flushes the undo queue. A refusal is named."""
    from maya_scenesetup import catalog
    notes = []
    wanted = card_weapons(data)
    if not wanted:
        return notes
    for ref in refs or ():
        root = getattr(ref, "root", None)
        if not root:
            continue
        name = _who(ref, root)
        for weapon in wanted:
            hand = hand_for(weapon.get("hand"), mirror)
            _path, key = _held_key(root, hand)
            if key == weapon["key"]:
                if key == "Sparrow_Bow" and scene.leaf(_path) == "Bow_CTRL" and cmds.objExists(_path + ".draw"):
                    from maya_scenesetup import bowrig
                    bowrig.separate_string(_path)
                continue
            entry = catalog.by_key(weapon["key"])
            label = weapon.get("label") or weapon["key"]
            if entry is None:
                notes.append(NOT_ADDED % (label, name, HAND_WORD[hand], "no such catalog row"))
                continue
            before = _label(_path, key) if _path else ""
            try:
                text = _equip().to_hand(root, hand, entry)
            except Exception as error:                       # noqa: BLE001
                text = str(error).strip().splitlines()[-1] if str(error).strip() else repr(error)
            _path2, key2 = _held_key(root, hand)
            if key2 != weapon["key"]:
                notes.append(NOT_ADDED % (label, name, HAND_WORD[hand], text))
            elif before:
                notes.append(REPLACED % (label, before, name, HAND_WORD[hand]))
            else:
                notes.append(ADDED % (label, name, HAND_WORD[hand]))
    return notes


def matched(data, refs, mirror=False):
    """([(card control record, scene control path)], notes) - every card weapon's controls on the
    weapon of that key each target holds in that hand (the other one when mirrored), by leaf name
    (`pair_controls`); a target holding no such weapon, or a control the weapon lacks, named."""
    pairs, notes = [], []
    wanted = card_weapons(data)
    for ref in refs or ():
        root = getattr(ref, "root", None)
        if not root:
            continue
        name = _who(ref, root)
        for weapon in wanted:
            records = weapon.get("controls") or []
            if not records:
                continue
            hand = hand_for(weapon.get("hand"), mirror)
            path, key = _held_key(root, hand)
            label = weapon.get("label") or weapon["key"]
            if not path or key != weapon["key"]:
                notes.append(NO_WEAPON % (name, HAND_WORD[hand], label))
                continue
            controls = controls_by_name(path)
            if key == "Sparrow_Bow" and "String_CTRL" in controls and "Bow_CTRL" in controls and cmds.objExists(
                    controls["String_CTRL"] + ".draw"):
                records = _string_records(records)
            found, missing = pair_controls(records, controls)
            pairs.extend(found)
            if missing:
                notes.append(NO_CONTROL % (label, ", ".join(missing)))
    return pairs, notes            # mirrored: the objects' «not mirrored» says it
