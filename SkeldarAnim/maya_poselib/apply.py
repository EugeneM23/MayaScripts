"""The Pose Library's Apply (2026-10-02): a card onto the selection, onto a character it was dropped
on, onto a new character on the floor; Blend, Mirror, Select objects.

The animator: «Выделив наши объекты мы можем применить на них карточку ... мне не обязательно
выделять именно сохраненные элементы достаточно выделить любую часть скелета или рига нажать apply
... перетягивать наши карточки на персонажа драгом мышки ... Поза должна накладываться на текущий
активный анимационный слой. Если мы перетягиваем карточку в пустую сцену ... загрузит исходный риг
или скелет и выставит позу».

## A press (`apply`, `apply_onto`, `drop_floor`)

1. **who**: every character the selection touches (`scene.characters`: any part of it); nothing
   selected -> the only character in the scene, else a refusal naming them (`choose_targets`); a
   selection of nothing that is a character is refused rather than redirected - the animator
   pointed at something;
2. **which layer** (`keys.active_layer`): a locked layer, or an additive layer accumulating
   rotation as quaternions (`keys.quaternion_note` - a character pose always turns bones), is
   refused HERE, before anything is read or written;
3. **the plan** per target (`_plan`, the road `verify_poselib_solve.py` proved on every shipped
   character): `bones = scene.skeleton(ref)` (a rig's unrolled limb bones in their drive),
   `source = data["bones"]` and its members (both reflected by `posemath.mirror` when mirrored),
   `pairs`, `scale_between`, `targets(use_drive = the target is a rig)`, the target members =
   the target leaves paired with a source member; then `rigsolve.solve` / `skelsolve.solve` - the
   FINAL channel values, the scene left as found. A source member nothing pairs with is named
   («no hand_l on Creep_Rig»); twist bones are not (the target's own twist bones ride its limb);
4. **the keys** (`keys.write`) on the current frame, the layer and `value=` final, `alpha` < 1
   mixing the current values and the pose's first (`mix`) - the status line counts the nodes
   that TOOK a key (`Written.plugs`), a plug the layer refused or a driven one named instead;
5. **measured** - `rigsolve.measure` on a rig, every member joint's world against its target on a
   skeleton - the worst in the status line (`summary`).

**No time changes, and the animator's tweaks survive** (the final review, 2026-10-03): an unkeyed
value on a keyed channel - set with autoKey off - holds until the next time change, and the first
build re-evaluated the frame twice per press (`currentTime(t)` in the solve and after the keys),
so a hand card reverted a body posed by hand, another character and a prop with it, and a Blend
cancelled with Esc put back the curves' values. Neither press nor solve changes time now; the
evaluation switch the solve makes in a GUI Maya re-evaluates too, so every time-fed channel is
read first and set back after it (`keys.Tweaks`, `rigsolve._fresh`) - all but what the press
keyed. A Blend ended after the time MOVED re-evaluates its own channels on purpose (`_settle`)
and sets the rest back the same way.

Steps 3-5 are ONE undo chunk (`UNDO_CHUNK`, `_press`), autoKey off inside it and put back:
`rigsolve.solve`'s own chunk nests in it, so one Ctrl+Z takes the whole press back - the keys,
the solve's net-nothing round trip, the autoKey toggles - and the next Ctrl+Z what the animator
did before. Measured (`verify_poselib_apply.py` `undo`): every channel of the rig back exactly,
keyed and static ones alike (an undone `setKeyframe` on a static channel puts its value back).

**Main and a skeleton's root are never written** - the character stays where it stands and faces
(the animator's answer); the pelvis comes relative to the root. A skeleton with no root of its own
(`posemath.has_root`: Mixamo's Hips, its top joint AND its pelvis) stands on its GROUND frame: its
top joint is written as the pelvis it is, and keeps the floor place and heading it had.

## Onto the floor (`drop_floor`)

The card's catalog row (`character.key`) is added at the point (`add_character(entry, at=)`, the
new rig or root found by a diff - `rigimport.fresh_rig`, `character.new_root`), the animator's
selection put back (Add selects the rig's Main), and the pose applied onto it as its own press.
`file -import` flushes Maya's undo queue (trap 115), so only the pose is undoable: one Ctrl+Z
takes the pose keys and leaves the character. A card with no row of ours (a native skeleton, the
Auto card's own) is REBUILT, bones only, from its rests (`rebuild_joints`, `formats.build`, in the
namespace `pose_<name>`) - with one hidden cube skinned to it at that rest (`REST_PROXY`): a
skeleton with no skin at all rests as it stands (`scene.rests`), so without it
the next card applied onto the posed rebuild, or a pose saved from it, would take the first pose
for the bind. Its root is moved to stand ON the point, whatever the card's rest (`floor_move`),
and it becomes a character like every other - one outliner group and layer (`chargroup.make`)
and Delete's record, labelled «<card name> [own skeleton]» as a native import is
(`nativeimport.keep`'s calls). The rebuild is unrecorded too, as an Add is.

## Blend (`Blend`, and `apply(alpha=)`)

`mix` blends per channel: translations and scalars lerped, each node's rotate triple slerped as a
quaternion the short way and written as the euler NEAREST the current one (no flip on the next
key, trap 108). A slider or a middle-drag previews live (`keys.preview`, a plain `setAttr` that
holds until the next time change) and keys on release; Esc puts every value back.

A session is NOT one long undo chunk: the solve at `start` and every preview run with undo
recording OFF (`_unrecorded`: `undoInfo -stateWithoutFlush false`, outside any chunk - trap 145
breaks a chunk it is toggled inside), autoKey off around each write; `cancel` puts every value
back the same way - so a cancel leaves NO undo step at all (a chunk held open from start to
cancel would leave a step that changes nothing, and would fold whatever else the animator did
during the drag into it). `finish` puts the values back unrecorded first, then keys the mix in
one `UNDO_CHUNK` - so its Ctrl+Z finds every static channel at its value from before the session,
not at the preview's. A session ended after the TIME moved (a `finish` then keys nothing) sets
back only the free channels; the keyed and layered ones are evaluated on the frame now shown,
their feeding nodes dirtied first (`_settle`) - their start values belong to the old frame, and a
static channel in a layer is not time-dependent. `plan_for` solves unrecorded too.

## Objects (`apply_objects`)

Studio Library's attribute pose, and the SELECTION decides (`pair_objects`): with objects
selected the pose goes onto them only - a stored object's own path first, then each by name
with the namespace ignored (the next stored object of that name not taken yet: two referenced
copies of one prop each take their own), the ones left taking the stored objects left by order
when they are as many - and nothing unselected is touched, the card's originals included; with
nothing selected, onto the stored objects found in the scene (the exact path, else the one
transform carrying the leaf). A part of a CHARACTER is no object (`_not_characters`: a rig's
Main, a control, a joint, a weapon in a hand): left out and named beside objects, refused alone -
the first build keyed a just-added rig's Main by selection order (the final review).

## Select objects (`select_objects`)

What a press would key: on a rig `rigsolve.controls_for` the target members, on a skeleton the
member joints, an objects pose its objects. The character is the selection's, else the only one,
else the one in the card's own namespace.

Proof: docs/superpowers/plans/verify_poselib_apply.py, mayapy standalone, 60/60 (2026-10-03),
the bones measured against the card after a real time change: a full card onto a second
Manny_Rig standing at (300, 0, -120) turned 70 deg, Main unmoved, every member on the card
relative to the root 0.0007 deg; a mirrored right arm onto the left 0.0002 deg on each parent;
a blend at 0.5 halfway to 0.000000 deg on all 69 controls (`set` 0.013 s for 242 channels);
the hand card onto the Manny skeleton and onto Creep_Rig moving the hand's channels only; a
Mixamo card onto Manny_Rig pointing 0.0074 deg; keys only on the selected additive / override
layer, every base curve key for key, the pose on the card 0.0001 deg, a locked layer refused
with nothing changed; one Ctrl+Z after a press putting all 1408 channels and every curve back
exactly; a Creep_Rig card dropped on an empty floor standing its Main on the point (0.000000
cm) and its bones on the pose (0.00006 deg), the selection kept, one Ctrl+Z taking the pose
keys only; a Mixamo card whose rest root stands at (40, -25) rebuilt with its root ON the drop
point (0.000000 cm - the first build stood it 47.17 cm away, at rest + point), in one group and
layer, recorded, and Delete taking its 224 nodes and nothing else; a quaternion-accumulation
layer refused with nothing changed; `plan_for` leaving no undo step; a Blend ended after the
time moved leaving the 146 free channels at their start values and the 96 keyed ones on their
curves at the new frame (0); objects by order onto the selection with the card's originals in
the scene, by name then order, the originals by path with nothing selected. Each family fails
on the code it guards against (no chunk, plain keys under a layer, a session held in one chunk,
eulers lerped, the neck not held - task 7's mutation runs; the apply of before task 7m failing
7 of the 60, no quaternion refusal, no group - task 7m's).

Spec: docs/superpowers/specs/2026-10-02-pose-library-design.md ("Apply - where, and how", "Keys
- the active layer", "Blend", "The window").
"""

import contextlib
import math
import traceback
from collections import OrderedDict, namedtuple

import maya.api.OpenMaya as om
import maya.cmds as cmds

import maya_rigs
from maya_poselib import helpers
from maya_poselib import keys
from maya_poselib import lower
from maya_poselib import objects as objs
from maya_poselib import weapons as weapon_cards
from maya_poselib import posemath as pm
from maya_poselib import rigsolve
from maya_poselib import scene
from maya_poselib.scene import heal_markers as _heal_markers
from maya_poselib import skelsolve
from maya_poselib import upper

_PRESSING = keys.pressing      # bound here: a test faking `keys` keeps the press's memo

__all__ = ["Plan", "Result", "plan_for", "apply", "apply_onto", "drop_floor", "apply_objects",
           "select_objects", "mix", "Blend", "summary"]

# ref: the CharacterRef (None for an objects pose); values: {plug: FINAL value}; current: {plug:
# what it shows now}; notes: [str]; skipped: {leaf or plug: why} (the solver's)
Plan = namedtuple("Plan", "ref values current notes skipped")
# one target's line of the status (`summary`)
Result = namedtuple("Result", "name target count noun layer frame worst notes alpha mirror")
# what the measure after the keys needs: the targets, the target members, the target's bones;
# `label` names an objects pose's target (a character's comes from its ref)
Extra = namedtuple("Extra", "wanted members bones label placed camera", defaults=((), None))

UNDO_CHUNK = "skeldarPoseApply"
NATIVE_PREFIX = "pose_"             # the namespace a native card's skeleton is rebuilt in
REST_PROXY = "restBind"             # the hidden cube skinned to it, so its rest stays its bind
REST_MARK = "skeldarPoseRest"       # ... marked so
ROTATE = ("rotateX", "rotateY", "rotateZ")
ORDERS = ("xyz", "yzx", "zxy", "xzy", "yxz", "zyx")
NAMED = 4
SHOW_CM = 0.0005                    # a worst place smaller than this is not said
SHOW_DEG = 0.0005                   # ... nor a worst angle smaller than this
DEG_PLACES = 4                      # the decimals of the worst angle («worst 0.0007 deg»)

NO_CARD = "no pose card"
NO_BONES = "the card holds no bones"
NO_OBJECTS = "the card holds no objects"
NO_CHARACTER = "no character in the scene to apply a pose to"
NOT_A_CHARACTER = "the selection holds no character - select any part of one"
MANY = "%d characters in the scene (%s) - select any part of the one you mean"
NOT_FOUND = "no character at %s"
OBJECTS_MISSING = "none of the pose's %d object%s is in the scene - select the ones to put it on"
SELECTION_UNMATCHED = ("the selection matches none of the pose's %d object%s - select them "
                       "(by name), or as many objects as it holds (%d)")
NOT_MATCHED = "%d selected matched nothing of the pose: %s"
CHARACTER_PART = "%s is part of %s"
CHARACTER_PARTS = "%d selected are parts of %s"
LEFT_OUT = " - left out"
ONTO_OBJECTS = " - an objects pose goes onto objects: select them, or nothing for its own"
OBJECTS_ONTO = "an objects pose goes onto objects - select them and Apply"
NO_SOURCE = "the card names no character of ours and holds no bones - nothing to add"
NOT_ADDED = "%s was not added: %s"
ADDED = "a new %s %s at floor (%d, %d)"
REBUILT = "%s rebuilt (bones only) at floor (%d, %d)"
UNPAIRED = "no %s on %s"
NOT_POSED = "%d not posed (%s): %s"
BY_ORDER = "matched by selection order"
NO_BLEND = "no blend to finish"
BLEND_ZERO = "Blend at 0 % - nothing keyed"
TIME_MOVED = "the time changed during the blend - every value put back, nothing keyed"
NOTHING = "nothing to key: %s"
#  Selected only (2026-10-15, the animator: «опция применить наложение только на выделенные
#  объекты ... найти информацию только о том что имеет отношение к нашему текущему выделению»)
NONE_SELECTED = "Selected only: the card poses none of the selected %s"
SOME_SELECTED = "Selected only: %d of %d %s keyed"
SELECTED = "Selected %d %s on %s"
OBJECTS_UNFOUND = "not in the scene: %s"
OBJECTS_ALONE = "no character selected - only the objects posed"
OBJECTS_UNMIRRORED = "objects not mirrored"

# the rig's twist (and helper) bones are DRIVEN by its own network from the limbs the pose turns
# (rigsolve.DRIVEN): saying so on every full pose onto a rig is no news to the animator
_QUIET = rigsolve.DRIVEN_PHRASE


# ------------------------------------------------------------------ pure

def _clamp(alpha):
    return max(0.0, min(1.0, float(alpha)))


def _euler(values, order):
    return om.MEulerRotation(*([math.radians(v) for v in values] + [int(order)]))


def mix(current, final, alpha, rotations):
    """{plug: value} between `current` (alpha 0) and `final` (alpha 1), for every plug of `final`,
    in its order.

    Translations and scalars are lerped. Each node of `rotations` ({node: (plugX, plugY, plugZ,
    rotate order 0..5)}) whose three plugs `final` holds is slerped as a quaternion the short way
    and written as the euler in its rotate order NEAREST its current one (`closestSolution`: a
    wound 730 stays wound). Alpha is clamped to 0..1, and the two ends are the values exactly. A
    plug `current` lacks starts at its final value. Pure (OpenMaya)."""
    alpha = _clamp(alpha)
    current = current or {}
    if alpha >= 1.0:
        return OrderedDict((plug, final[plug]) for plug in final)
    start = OrderedDict((plug, current.get(plug, final[plug])) for plug in final)
    if alpha <= 0.0:
        return start
    out = OrderedDict()
    turned = {}
    for node, spec in (rotations or {}).items():
        plugs, order = spec[:3], spec[3]
        if not all(p in final for p in plugs):
            continue
        q0 = _euler([start[p] for p in plugs], order).asQuaternion()
        q1 = _euler([final[p] for p in plugs], order).asQuaternion()
        if q0.x * q1.x + q0.y * q1.y + q0.z * q1.z + q0.w * q1.w < 0.0:
            q1 = om.MQuaternion(-q1.x, -q1.y, -q1.z, -q1.w)
        euler = om.MQuaternion.slerp(q0, q1, alpha).asEulerRotation().reorder(int(order))
        euler = euler.closestSolution(_euler([start[p] for p in plugs], order))
        for plug, value in zip(plugs, (euler.x, euler.y, euler.z)):
            turned[plug] = math.degrees(value)
    for plug in final:
        if plug in turned:
            out[plug] = turned[plug]
        else:
            out[plug] = start[plug] + (final[plug] - start[plug]) * alpha
    return out


def _num(value, places=3):
    """A number as the status line prints it: at most `places` decimals, no trailing zeros,
    never «-0»."""
    text = ("%.*f" % (places, float(value))).rstrip("0").rstrip(".")
    return "0" if text in ("", "-0") else text


def _counted(count, noun):
    """«23 controls», «1 control» (`noun` in the plural)."""
    if count == 1 and noun.endswith("s"):
        noun = noun[:-1]
    return "%d %s" % (count, noun)


def _named(items):
    items = list(items)
    shown = ", ".join(items[:NAMED])
    if len(items) > NAMED:
        shown += " and %d more" % (len(items) - NAMED)
    return shown


def _line(result):
    head = result.name or "Pose"
    if result.mirror:
        head += " mirrored"
    if result.alpha is not None and result.alpha < 1.0:
        head += " at %s %%" % _num(result.alpha * 100.0, 1)
    text = "%s onto %s: " % (head, result.target)
    if result.count:
        text += "%s keyed" % _counted(result.count, result.noun)
        if result.layer:
            text += " on " + result.layer
        text += " at frame " + _num(result.frame)
        if result.worst is not None:
            deg, cm = result.worst[0], result.worst[1]
            worst = []
            if deg >= SHOW_DEG:
                worst.append("%s deg" % _num(deg, DEG_PLACES))
            if cm >= SHOW_CM:
                worst.append("%s cm" % _num(cm))
            if worst:
                text += " - worst " + " / ".join(worst)
    else:
        text += "nothing keyed"
    for note in result.notes or ():
        text += " | " + note
    return text


def summary(results):
    """The status line of a press: one line per target (`Result`), joined with « | ».

    «Fist onto Manny_Rig1: 23 controls keyed on AnimLayer1 at frame 12 - worst 0.003 deg | the FK
    forearm twist is lost on arm_r (31 deg)» - the layer only when the scene has layers, the worst
    angle (4 decimals) and place only when each is worth a word (`SHOW_DEG`, `SHOW_CM`),
    «mirrored» / «at 50 %» when so. `count` is the nodes that took a key. Pure."""
    return " | ".join(_line(result) for result in results)


def shown_notes(notes):
    """The notes worth the status line: all but the rig saying its twist and helper bones are
    driven - they ride the limbs the pose turns, by the rig's own network. Pure."""
    return [note for note in notes or () if _QUIET not in note]


def target_label(ref):
    """How the status line names a character: a rig by its namespace (`Manny_Rig1`), a skeleton
    as the save panel does («Manny UE5 [skeleton] (root)»). Pure."""
    if ref.kind == "rig" and ref.namespace:
        return ref.namespace
    return scene.describe([ref], [])


def choose_targets(refs, selected, every, prefer=None):
    """(the characters a press acts on, refusal). `refs` are the selection's characters,
    `selected` whether anything at all is selected, `every` every character in the scene.

    The selection's characters when it names any; a selection of nothing that is a character is
    refused («select any part of one»), never redirected; nothing selected -> the only character,
    else the one whose namespace is `prefer` (Select objects: the card's own) when exactly one is,
    else a refusal naming them all. Pure."""
    if refs:
        return list(refs), ""
    if selected:
        return [], NOT_A_CHARACTER
    every = list(every or ())
    if len(every) == 1:
        return every, ""
    if not every:
        return [], NO_CHARACTER
    if prefer:
        preferred = [ref for ref in every if ref.namespace == prefer]
        if len(preferred) == 1:
            return preferred, ""
    return [], MANY % (len(every), ", ".join(target_label(ref) for ref in every))


def target_members(bones, pairs, members):
    """The target leaves (in the target skeleton's order) whose partner is a source member."""
    wanted = set(members or ())
    return [leaf for leaf in bones if pairs.get(leaf) in wanted]


def with_kept(members_t, kept, bones):
    """`members_t` (target leaves) with the `kept` ones (`lower.target_keep`) the solver writes
    too, in the target skeleton's order. Pure."""
    extra = set(kept or ()) - set(members_t)
    if not extra:
        return list(members_t)
    wanted = set(members_t) | extra
    return [leaf for leaf in bones if leaf in wanted]


def unpaired(members, pairs, source=None):
    """The source members no target bone plays, in their order - twist bones aside (the target's
    own twist bones ride its limb, a twist the target lacks is nothing lost) and, given the
    `source` bones, every bone with no name of its own: its canonical name, else - on a UE-named
    card - its leaf. Mixamo's finger end joints and HeadTop_End carry none, nothing can pair
    them, and «no LeftHandIndex4 ... and 7 more» said nothing on every Mixamo card. Pure."""
    taken = set(pairs.values())
    ue = source is not None and pm.ue_named(source)

    def named(m):
        if source is None:
            return True
        return bool((source.get(m) or {}).get("canonical") or ue)
    return [m for m in members or () if m not in taken and not pm.is_twist(m) and named(m)]


def unpaired_note(names, label):
    """«no hand_l on Creep_Rig», or "" when nothing is missing. Pure."""
    return UNPAIRED % (_named(names), label) if names else ""


def pair_objects(objects, selected, found):
    """([(stored record, scene path)], how) for an objects pose - the SELECTION decides:

    - something selected: the pose goes onto the selection ONLY, nothing unselected is touched.
      A selected path that IS a stored object's path takes that object; each other selected
      path whose leaf, namespace dropped, is a stored object's name takes the next stored
      object of that name not taken yet, in the stored order - so two referenced copies of a
      prop (`|propA:ctrl`, `|propB:ctrl`, one leaf) each take their own values, selected
      together or alone - and, when every one of that name is taken, the first of them (two
      selected copies of one object both take it); the selected paths left over then take the
      stored objects left over BY ORDER, when they are as many. `how` is "name", "order" or
      "name+order"; the pairs come by-name first, in the stored order (then the selection's),
      then by order;
    - nothing selected: the stored objects found in the scene (`found`: {index: path or None},
      `_find_object`'s exact path, else the one transform carrying the leaf), `how` "stored";
    - else ([], ""). Pure."""
    selected = list(selected or ())
    if selected:
        taken, used = OrderedDict(), set()          # selected path -> stored index
        for path in selected:
            for i, record in enumerate(objects):
                if i not in used and record.get("path") == path:
                    taken[path] = i
                    used.add(i)
                    break
        for path in selected:
            if path in taken:
                continue
            same = [i for i, record in enumerate(objects)
                    if record.get("name") == scene.leaf(path)]
            if not same:
                continue
            free = [i for i in same if i not in used]
            taken[path] = free[0] if free else same[0]
            used.add(taken[path])
        order = dict((path, n) for n, path in enumerate(selected))
        by_name = [(objects[i], path) for path, i in
                   sorted(taken.items(), key=lambda item: (item[1], order[item[0]]))]
        left_paths = [path for path in selected if path not in taken]
        left_objects = [record for i, record in enumerate(objects) if i not in used]
        by_order = []
        if left_paths and len(left_paths) == len(left_objects):
            by_order = list(zip(left_objects, left_paths))
        how = "+".join(word for word, part in (("name", by_name), ("order", by_order)) if part)
        return by_name + by_order, how
    stored = [(record, found[i]) for i, record in enumerate(objects) if (found or {}).get(i)]
    if stored:
        return stored, "stored"
    return [], ""


def _depth(bones, leaf):
    depth, node, seen = 0, bones[leaf].get("parent"), set()
    while node in bones and node not in seen:
        seen.add(node)
        depth += 1
        node = bones[node].get("parent")
    return depth


def rebuild_joints(bones):
    """`formats.build`'s joints for a card's skeleton at its REST, parents first: each `name`
    (made legal for Maya, `formats.legal`), `parent` (an index), `t` / `q` its rest local
    translation and rotation (`rest . rest[parent]^-1`, rigid; the rotation becomes the
    jointOrient, so rotate reads 0 at rest) and `order` its rotate order's name."""
    from maya_uebridge import formats
    order = sorted(bones, key=lambda leaf: (_depth(bones, leaf), leaf))
    index, out = {}, []
    for leaf in order:
        bone = bones[leaf]
        parent = bone.get("parent")
        rest = pm.rigid(bone["rest"])
        if parent in bones:
            local = rest * pm.rigid(bones[parent]["rest"]).inverse()
            parent_index = index[parent]
        else:
            local, parent_index = rest, None
        t = pm.position(local)
        q = om.MTransformationMatrix(local).rotation(asQuaternion=True)
        out.append({"name": formats.legal(leaf), "parent": parent_index, "t": (t.x, t.y, t.z),
                    "q": (q.x, q.y, q.z, q.w),
                    "order": ORDERS[int(bone.get("rotateOrder") or 0) % 6]})
        index[leaf] = len(out) - 1
    return out


def _skipped_note(skipped):
    """One note per reason for the solver's skipped bones or plugs."""
    by_reason = OrderedDict()
    for name, why in (skipped or {}).items():
        by_reason.setdefault(why, []).append(name.split("|")[-1])
    return [NOT_POSED % (len(names), why, _named(names)) for why, names in by_reason.items()]


# ------------------------------------------------------------------ scene state

@contextlib.contextmanager
def _press():
    """The block as ONE undo chunk (`UNDO_CHUNK`), autoKey off inside it and put back - closed
    whatever happens. A solve's own chunk nests in it, so one Ctrl+Z is the whole press."""
    cmds.undoInfo(openChunk=True, chunkName=UNDO_CHUNK)
    auto = cmds.autoKeyframe(query=True, state=True)
    try:
        cmds.autoKeyframe(state=False)
        with _PRESSING():
            yield
    finally:
        cmds.autoKeyframe(state=auto)
        cmds.undoInfo(closeChunk=True)


@contextlib.contextmanager
def _unrecorded():
    """Undo recording off for the block, without the flush `undoInfo(state=False)` does, and back
    as it was after (`maya_scenesetup.character._unrecorded`'s rule). Only ever outside a chunk:
    toggled inside one it breaks that chunk (trap 145)."""
    was = bool(cmds.undoInfo(query=True, state=True))
    if was:
        cmds.undoInfo(stateWithoutFlush=False)
    try:
        yield
    finally:
        if was:
            cmds.undoInfo(stateWithoutFlush=True)


@contextlib.contextmanager
def _auto_off():
    """autoKey off for the block (a scripted `setAttr` KEYS under autoKey) and back."""
    auto = cmds.autoKeyframe(query=True, state=True)
    cmds.autoKeyframe(state=False)
    try:
        yield
    finally:
        cmds.autoKeyframe(state=auto)


def _refresh():
    try:
        cmds.refresh(currentView=True)
    except RuntimeError:
        pass


def _frame():
    return float(cmds.currentTime(query=True))


def rotations_of(values):
    """{node: (plugX, plugY, plugZ, rotate order)} for every node whose three rotate plugs
    `values` holds, spelled as `values` spells them - `mix`'s `rotations`."""
    attrs = OrderedDict()
    for plug in values:
        node, attr = plug.rsplit(".", 1)
        if attr in ROTATE:
            attrs.setdefault(node, set()).add(attr)
    out = {}
    for node, found in attrs.items():
        if len(found) != 3:
            continue
        try:
            order = int(cmds.getAttr(node + ".rotateOrder"))
        except (RuntimeError, ValueError):
            continue
        out[node] = tuple(node + "." + attr for attr in ROTATE) + (order,)
    return out


def _has_rotate(values):
    return any(plug.rsplit(".", 1)[-1] in ROTATE for plug in values)


def _selected(selection):
    """The selected DAG transforms, long paths, each once (Maya's selection when None)."""
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    out = []
    for item in selection:
        path = scene.dag_object(item)
        if path is not None and path not in out:
            out.append(path)
    return out


def _targets(selection, prefer=None):
    """(the characters a press acts on, refusal) - `choose_targets` on the scene."""
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    refs, _body, _loose = scene.split(selection)
    every = [] if (refs or selection) else scene.all_characters()
    return choose_targets(refs, bool(selection), every, prefer)


def _body_refs(selection):
    """The characters whose BODY the selection touches (`scene.split`)."""
    return scene.split(selection)[0]


def _loose(selection):
    """The selected OBJECTS (`scene.split`: no part of a character's body), long paths."""
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    return [path for path, _owner in scene.split(selection)[2]]


# ------------------------------------------------------------------ Selected only

def node_of(plug):
    """The node a plug names (`node.attr`)."""
    return plug.rsplit(".", 1)[0]


def keep_selected(values, nodes, long_of):
    """`values` ({plug: value}) with only the plugs whose node - as `long_of(node)` resolves it
    to a long path - is one of `nodes` (long paths), in order. Pure: `long_of` is the seam."""
    resolved = {}
    out = OrderedDict()
    for plug, value in values.items():
        node = node_of(plug)
        if node not in resolved:
            resolved[node] = long_of(node)
        if resolved[node] in nodes:
            out[plug] = value
    return out


def _only(nodes):
    """The `only=` keyword for Selected only's `nodes`, nothing when it is off."""
    return {"only": nodes} if nodes is not None else {}


def _long_node(node):
    found = cmds.ls(node, long=True) or []
    return found[0] if found else node


def selected_nodes(selection=None):
    """The long paths of the DAG transforms the selection names (a shape's transform, a
    component's object) - what Selected only keys - with, for a control a Tools knot drives, the
    knot (the solve writes it in the control's place: 1P Setup's Chest_1P_ctrl for FKSpine3_M,
    which selected kept none of the chest's plugs - 2026-10-21) and, for a selected knot, the
    object it stands for (`scene.stand_ins`)."""
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    paths = []
    for item in selection:
        path = scene.dag_object(item)
        if path is not None and path not in paths:
            paths.append(path)
    out = set(paths)
    for path, stood in scene.stand_ins(paths).items():
        out.add(stood or path)
    for path in list(out):
        knot = rigsolve.knot_driver(path)
        if knot:
            out.add(knot)
    return frozenset(out)


def only_selected(values, only, noun):
    """(values kept, note or "") for Selected only: `values` cut to the plugs of the nodes in
    `only` (`keep_selected`); the note says how many nodes stayed of the ones the card would have
    keyed, or that none did. `only` None keeps everything."""
    if only is None:
        return values, ""
    kept = keep_selected(values, only, _long_node)
    every = set(node_of(plug) for plug in values)
    left = set(node_of(plug) for plug in kept)
    if not kept:
        return kept, NONE_SELECTED % noun
    if len(left) < len(every):
        return kept, SOME_SELECTED % (len(left), len(every), noun)
    return kept, ""


# ------------------------------------------------------------------ the plan

def _places(ref):
    """Does a twin's card bring its bone PLACES onto `ref` (`posemath.Transfer`'s `places`)?
    A skeleton, and a rig whose game bones follow its joints' places - not the Creep's or the
    Orc D's, which take orientation only (`maya_asretarget.rotation_mode`)."""
    if ref is None or ref.kind != "rig" or ref.rig is None:
        return True
    import maya_asretarget
    return not maya_asretarget.rotation_mode(ref.rig)


def _plan(data, ref, mirror=False, only=None):
    """(Plan, Extra) for one target - the module's step 3. Writes nothing. `only` (long paths,
    or None): Selected only - the solve is the whole card's, so each selected control takes the
    value it has in the full pose; then only the selected nodes' plugs are kept (and nothing is
    measured when that cut any: the members are then only part keyed)."""
    notes = []
    bones, _convention = scene.skeleton(ref, notes)
    source = data.get("bones") or {}
    members = list(data.get("members") or ())
    # where the camera rides is read off the card's own members, gap and all (`upper.anchors_for`)
    anchors = upper.anchors_for(source, members)
    if mirror:
        source, members = pm.mirror(source, members)
    # the camera and the weapon bones the card's parts bring (2026-10-20, `helpers`) - never the
    # camera on a lower-body cut, whose upper body and camera are kept stable (`lower`)
    members = helpers.members_with(members, source, lower=bool(data.get("lower_1p")))
    # then a gap in the card's spine posed from the card (`posemath.torso_gaps`, 2026-10-21) -
    # after the camera: a card saved without the camera and with a gap is no whole body to bring
    # the camera along
    members = pm.with_torso(source, members)
    pairs = pm.pairs(source, bones)
    scale = pm.scale_between(source, bones, pairs)
    # a lower-body card keeps the TARGET's chest stable (2026-10-22, `lower`): its turn against
    # the root as it stands, its place on the end of the new spine - a member the solver writes
    kept = lower.target_keep(data.get("keep"), pairs, bones)
    # onto the same body (a twin) the card's bone PLACES come too - a slid spine, a shrugged
    # clavicle - so a pose made on one Manny lands on another as it was (2026-10-20); a rig
    # whose game bones take orientation only (the Creep, the Orc D) cannot show them, and a
    # mirrored card's places are not mirrored (`posemath.mirror` reflects turns, the pelvis)
    # the camera rides the chest whenever the card's chest stands on the target's spine (an upper
    # body card, 2026-10-21 - `upper.anchors_for`, derived from the members, not stored)
    transfer = pm.Transfer(source, bones, pairs, members, use_drive=(ref.kind == "rig"),
                           scale=scale, places=_places(ref) and not mirror,
                           anchors=upper.target_anchors(anchors, pairs), kept=kept)
    wanted = transfer.frame()
    # the body solvers never see our helper bones: a `helpers.Writer` keys them, or what drives
    # them (a weapon in the hand, the Camera Setup camera)
    members_t, helper_t = helpers.split(target_members(bones, pairs, members))
    members_t = with_kept(members_t, kept, bones)
    placed = sorted(p for p in transfer.placed if not helpers.is_helper(p))
    missing = unpaired_note(unpaired(members, pairs, source), target_label(ref))
    if missing:
        notes.append(missing)
    if ref.kind == "rig":
        solution = rigsolve.solve(ref.rig, wanted, members_t, placed=placed)
    else:
        solution = skelsolve.solve(ref, bones, wanted, members_t, placed=placed)
    writer = helpers.Writer(ref, bones, helper_t)
    solution = helpers.merged(solution, writer.solve(wanted))
    values = OrderedDict(solution.values)
    full = len(values)
    values, note = only_selected(values, only, _noun(ref))
    if note:
        notes.insert(0, note)
    if len(values) < full:
        members_t = []                      # partly keyed members: nothing to measure
    plan = Plan(ref, values, keys.current(values), notes + list(solution.notes),
                dict(solution.skipped))
    camera = writer.camera_to_set_up()
    if camera and not any(plug.startswith(camera + ".") for plug in values):
        camera = None                       # Selected only left it out
    return plan, Extra(wanted, members_t, bones, None, placed if len(values) == full else (),
                       camera)


def plan_for(data, ref, mirror=False):
    """The Plan of `data` onto the character `ref` (`scene.CharacterRef`): every channel value
    the press would key, what those channels show now, the notes, what the solver skipped. The
    scene is left exactly as found and the undo queue too: the solve runs UNRECORDED (a rig's
    solve is otherwise one net-nothing step of its own - an empty Ctrl+Z for the animator), the
    rule `Blend.start` follows. So, as a Blend's, never call it inside an open chunk (trap 145)."""
    with _unrecorded():
        return _plan(data, ref, mirror)[0]


def _measure(plan, extra):
    """(worst deg, worst cm, its leaf) of the target's members as the scene now stands, or None:
    on a rig `rigsolve.measure` (the unrolled limb bones by where they point, the pelvis's place),
    on a skeleton every member joint's world against its target (the root and the skipped
    aside)."""
    ref = plan.ref
    if ref is None or extra is None or not extra.members:
        return None
    if ref.kind == "rig":
        return rigsolve.measure(ref.rig, extra.wanted, extra.members, extra.placed)
    root = skelsolve.root_leaf(ref, extra.bones) if pm.has_root(extra.bones) else None
    worst = (0.0, 0.0, None)
    for leaf in extra.members:
        if leaf == root or leaf in plan.skipped or leaf not in extra.wanted:
            continue
        path = extra.bones.get(leaf, {}).get("path")
        if not path or not cmds.objExists(path):
            continue
        now = om.MMatrix(cmds.getAttr(path + ".worldMatrix[0]"))
        want = pm.matrix(extra.wanted[leaf])
        deg = pm.angle(now, want)
        cm = (pm.position(now) - pm.position(want)).length()
        worst = (max(worst[0], deg), max(worst[1], cm),
                 leaf if deg >= worst[0] else worst[2])
    return worst


def _switches():
    """Will the measure's evaluation switch the evaluation manager (`rigsolve.switches`: a GUI
    Maya under the parallel EM)? Then the scene's tweaks are read before the keys. A seam."""
    return rigsolve.switches()


def _evaluated(tweaks, skip):
    """The evaluation the measure reads under (`rigsolve._fresh`: DG, the scene's tweaks set
    back after each switch, the keyed plugs `skip` aside). A seam."""
    return rigsolve._fresh(tweaks, skip)


def _noun(ref):
    if ref is None:
        return "objects"
    return "controls" if ref.kind == "rig" else "joints"


def _key_entries(entries, name, frame, layer, alpha=1.0, mirror=False):
    """[Result] after keying every entry's values (mixed at `alpha`) on `frame` / `layer`, and
    measuring them (alpha 1 only: a blend lands where it was asked, between). Runs inside the
    caller's `_press`.

    No time change: a same-frame `currentTime` here threw away every unkeyed tweak on a keyed
    channel in the whole scene - another character's, a prop's, the target's own channels the
    pose leaves alone (the final review). The keyed plugs' feeding nodes are dirtied instead,
    so each shows its new key (a tweaked one went on showing the tweak); the measure reads
    under the solve's evaluation (`rigsolve._fresh`), whose switch in a GUI Maya re-evaluates
    the scene - so the scene's tweaks are read before the keys (`keys.Tweaks`) and set back
    after it, all but the plugs just keyed."""
    tweaks = keys.Tweaks() if _switches() else None
    keyed, keyed_plugs = [], []
    for plan, extra in entries:
        values = plan.values if alpha >= 1.0 else \
            mix(plan.current, plan.values, alpha, rotations_of(plan.values))
        written = keys.write(values, frame, layer) if values else keys.Written(0, [], [])
        count, notes = written
        keyed.append((plan, extra, written.plugs, count, notes))
        keyed_plugs.extend(written.plugs)
    # a keyed channel the animator had tweaked goes on showing the TWEAK after its new key - no
    # time change re-reads it (measured: a locator's 40 stood over its key of 7). Its feeding
    # node dirtied - the curve, or the layer's blend node (the plug itself did not do for a
    # layered one) - the next read pulls the key; nothing else in the scene is re-evaluated
    feeds = []
    for plug in keyed_plugs:
        kind, node = keys.feed_of(plug)
        if kind in ("curve", "layer") and node not in feeds:
            feeds.append(node)
    if feeds:
        cmds.dgdirty(feeds)
    measured = {}
    with _evaluated(tweaks, keyed_plugs):
        for index, (plan, extra, _plugs, count, _notes) in enumerate(keyed):
            if count and alpha >= 1.0:
                measured[index] = _measure(plan, extra)
    # a muted (or weight 0) layer took the keys and shows none of them: said once (the worst
    # then measures what shows, not the keys)
    hidden = keys.layer_note(layer) if any(count for _p, _e, _k, count, _n in keyed) else ""
    results = []
    for index, (plan, extra, plugs, count, notes) in enumerate(keyed):
        worst = measured.get(index)
        # the nodes that TOOK a key: a plug the layer refused, a locked or driven one, is named
        # in the notes and not counted
        nodes = len(set(_owner(plug.rsplit(".", 1)[0]) if plan.ref is None
                        else plug.rsplit(".", 1)[0] for plug in plugs))
        label = target_label(plan.ref) if plan.ref is not None else extra.label
        lines = shown_notes(list(plan.notes) + _skipped_note(plan.skipped) + notes)
        if hidden and index == 0:
            lines.insert(0, hidden)
        results.append(Result(name, label, nodes, _noun(plan.ref),
                              layer.name if layer is not None else None, frame,
                              worst[:2] if worst else None, lines, alpha, mirror))
    # a card that brought the camera onto a character with no Camera Setup sets one up
    # (2026-10-20: «если у нас в каких-то ригах нету камеры то ее нужно добавить»), after the
    # measure - its bake must not move what was measured
    for index, (_plan_, extra, _plugs, count, _notes) in enumerate(keyed):
        if count and extra is not None and getattr(extra, "camera", None):
            line = helpers.set_up_camera(extra.camera)
            if line:
                results[index].notes.append(line)
    return results


def _with_objects(entries, data, loose, refs, only, mirror):
    """`entries` with the card's objects' entry after them (`card_objects`); the notes of objects
    neither selected nor found go on the first entry."""
    more = {"mirror": mirror} if weapon_cards.card_weapons(data) else {}   # a weapon swaps hands
    entry, notes = card_objects(data, loose, refs, only is not None, **more)
    out = list(entries)
    if entry is not None:
        if mirror:
            entry[0].notes.insert(0, OBJECTS_UNMIRRORED)
        out.append(entry)
    if notes and out:
        out[0][0].notes.extend(notes)
    return out


def _apply_refs(data, refs, mirror=False, alpha=1.0, only=None, loose=()):
    """The press onto `refs` - the module's steps 2-5 - and the card's objects (`card_objects`:
    the selected `loose` objects paired, the rest found). `only`: Selected only (`_plan`); a
    selection naming nothing the card keys is refused before the press."""
    layer, refusal = keys.active_layer()
    if refusal:
        return False, refusal
    note = keys.quaternion_note(layer)
    if note:
        return False, note                  # a character pose always turns its bones
    frame = _frame()
    if only is not None:
        with _unrecorded():
            entries = _with_objects([_plan(data, ref, mirror, **_only(only)) for ref in refs],
                                    data, loose, refs, only, mirror)
        if not any(plan.values for plan, _extra in entries):
            return False, _nothing(entries)
        with _press():
            results = _key_entries(entries, data.get("name"), frame, layer, alpha, mirror)
        return any(r.count for r in results), summary(results)
    with _press():
        entries = _with_objects([_plan(data, ref, mirror) for ref in refs], data, loose, refs,
                                None, mirror)
        results = _key_entries(entries, data.get("name"), frame, layer, alpha, mirror)
    return any(r.count for r in results), summary(results)


def _objects_alone(data, loose, alpha=1.0):
    """A character card onto the selected OBJECTS alone (no character selected): its objects
    paired with them as an objects card's are, the character untouched, said."""
    layer, refusal = keys.active_layer()
    if refusal:
        return False, refusal
    entry, notes = card_objects(data, loose, [], True)
    if entry is None:
        stored = (data or {}).get("objects") or []
        return False, SELECTION_UNMATCHED % (len(stored), "" if len(stored) == 1 else "s",
                                             len(stored))
    note = keys.quaternion_note(layer)
    if note and _has_rotate(entry[0].values):
        return False, note
    entry[0].notes.insert(0, OBJECTS_ALONE)
    with _press():
        results = _key_entries([entry], data.get("name"), _frame(), layer, alpha)
    return any(r.count for r in results), summary(results)


def _nothing(entries):
    """NOTHING with the entries' notes - why no channel is left to key."""
    notes = [n for plan, _e in entries for n in shown_notes(plan.notes)]
    return NOTHING % ("; ".join(notes) or "no channel the pose can turn")


def _card_refusal(data):
    if not data:
        return NO_CARD
    if not data.get("bones"):
        return NO_BONES
    return ""


# ------------------------------------------------------------------ the presses

def apply(data, selection=None, mirror=False, alpha=1.0, only=False):
    """(ok, text): the card `data` (a pose dict) onto every character the selection touches -
    `selection` a list of nodes, Maya's when None - keyed on the active layer at the current
    frame, mirrored when asked, `alpha` < 1 blending from the current values; `only` (Selected
    only): just the selected controls / joints keyed, each at its value in the whole pose. An
    objects pose goes to `apply_objects` (it keys the selected objects anyway). One undo chunk."""
    _heal_markers()
    if data and data.get("kind") == "objects":
        return apply_objects(data, selection, alpha)
    refusal = _card_refusal(data)
    if refusal:
        return False, refusal
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    loose = _loose(selection) if data.get("objects") else []   # reads, writes nothing
    if loose and not _body_refs(selection):
        return _objects_alone(data, loose, alpha)
    refs, refusal = _targets(selection)
    if refusal:
        return False, refusal
    added = [] if only else weapon_cards.ensure(data, refs, mirror)   # before the press: an import
    return with_notes(added, _apply_refs(
        data, refs, mirror, alpha,
        **dict(_only(selected_nodes(selection) if only else None), loose=loose)))


def apply_onto(data, root, mirror=False):
    """(ok, text): the card onto the character whose game skeleton's root (or any node of it)
    is `root` - a card dropped on a character in a viewport. One undo chunk."""
    if data and data.get("kind") == "objects":
        return False, OBJECTS_ONTO
    refusal = _card_refusal(data)
    if refusal:
        return False, refusal
    _heal_markers()
    ref = scene.character_of(root) if root else None
    if ref is None:
        return False, NOT_FOUND % (root or "nothing")
    added = weapon_cards.ensure(data, [ref], mirror)
    return with_notes(added, _apply_refs(data, [ref], mirror))


def with_notes(notes, result):
    """(ok, text) of a press with the weapons' notes (`weapons.ensure`: added, replaced, refused)
    before its line - an add is done even when the press then keys nothing."""
    ok, text = result
    notes = [n for n in notes or () if n]
    if not notes:
        return ok, text
    return ok, " | ".join(notes + ([text] if text else []))


def _reselect(selection):
    """The animator's selection back, unrecorded (Add left the new rig's Main selected)."""
    with _unrecorded():
        kept = []
        for item in selection or ():
            try:
                if cmds.objExists(item):
                    kept.append(item)
            except RuntimeError:
                continue
        if kept:
            cmds.select(kept, replace=True, noExpand=True)
        else:
            cmds.select(clear=True)


def _add(entry, point):
    """(the new character's root, the line) after Add Character of `entry` at `point`."""
    from maya_overrig import builder
    from maya_scenesetup import catalog, character
    from maya_uebridge import rigimport
    x, z = floor_xz(point)
    if catalog.is_rig(entry):
        before = maya_rigs.rigs()
        text = character.add_character(entry, at=point)
        rig = rigimport.fresh_rig(before, maya_rigs.rigs())
        if rig is None or not rig.skeleton_root:
            return None, NOT_ADDED % (entry.label, text)
        return rig.skeleton_root, ADDED % (entry.label, rig.namespace, x, z)
    before = builder.character_roots()
    text = character.add_character(entry, at=point)
    root = character.new_root(before, builder.character_roots())
    if root is None:
        return None, NOT_ADDED % (entry.label, text)
    return root, ADDED % (entry.label, scene.leaf(root), x, z)


def floor_xz(point):
    """(x, z) of a floor point as the lines print it: ROUNDED, as the ghost's caption rounds
    them (`look.drop_caption`) - "%d" of the floats truncated, and the live run read «floor (0,
    141)» on the ghost and «at floor (0, 140)» after the drop (2026-10-03). Pure."""
    return int(round(float(point[0]))), int(round(float(point[2])))


def floor_move(at, point):
    """The world move (dx, 0, dz) that stands a root now at `at` (x, y, z) on the floor `point`:
    its first position IS the point, whatever the card's rest put it at; the height is the
    card's. Pure."""
    x, _y, z = float(point[0]), 0.0, float(point[2])
    return (x - float(at[0]), 0.0, z - float(at[2]))


def _long(uuid):
    found = cmds.ls(uuid, long=True) if uuid else []
    return found[0] if found else None


def _scene_uuids():
    """Every node's UUID - `ls(uuid=True)` with no objects answers NAMES (trap 8)."""
    return set(cmds.ls(cmds.ls() or [], uuid=True) or [])


def _rebuild(data, point):
    """(root, line): the card's skeleton rebuilt at its rest, bones only, in `pose_<name>`, with
    a hidden cube skinned to it at that rest (`REST_PROXY` - its bind is its rest from then on),
    its root moved so it stands ON the floor point (`floor_move`), then made a character like
    every other: one outliner group and display layer over the root and the cube
    (`chargroup.make`, named for the namespace: `pose_Sweep_Character`) and Delete's record of
    every node the rebuild made (`deletion.record_import`), labelled as a native import is, for
    the card («Sweep [own skeleton]», `nativeimport.LABEL`). Unrecorded, as an Add is."""
    from maya_scenesetup import character, chargroup, deletion
    from maya_uebridge import formats, nativeimport
    joints = rebuild_joints(data["bones"])
    namespace = character.free_namespace(
        NATIVE_PREFIX + formats.legal(data.get("name") or "Pose").replace(":", "_"),
        character.existing_namespaces())
    x, z = floor_xz(point)
    notes = []
    with _unrecorded():
        before = _scene_uuids()
        formats.build(namespace, joints, [None] * len(joints), [], set_timeline=False)
        paths = dict((scene.leaf(p), p) for p in
                     cmds.ls(namespace + ":*", type="joint", long=True) or [])
        built = [paths[j["name"]] for j in joints if j["name"] in paths]
        if not built:
            return None, NOT_ADDED % (data.get("name") or "the pose's skeleton", "no joint built")
        root_uuid = cmds.ls(built[0], uuid=True)[0]
        proxy = cmds.polyCube(name=":" + namespace + ":" + REST_PROXY, constructionHistory=False)[0]
        proxy_uuid = cmds.ls(proxy, uuid=True)[0]
        cmds.skinCluster(built + [proxy], toSelectedBones=True, name=":" + namespace + ":restSkin")
        cmds.addAttr(proxy, longName=REST_MARK, attributeType="bool", defaultValue=True)
        cmds.setAttr(proxy + ".visibility", False)
        root = _long(root_uuid)
        dx, dy, dz = floor_move(cmds.xform(root, query=True, worldSpace=True, translation=True),
                                point)
        cmds.move(dx, dy, dz, root, relative=True, worldSpace=True)
        made = [uuid for uuid in _scene_uuids() if uuid not in before]
        # named for the card («SweepOff [own skeleton]»): the namespace names the group, and the
        # status line already shows it beside the label («... (pose_SweepOff)»)
        label = nativeimport.LABEL.format(data.get("name") or namespace)
        try:
            chargroup.make(namespace, label, _long(root_uuid),
                           [_long(root_uuid), _long(proxy_uuid)])
        except Exception as exc:                             # noqa: BLE001
            traceback.print_exc()
            notes.append(character.group_failed_note(exc))
        try:
            deletion.record_import(_long(root_uuid), made, label)
        except Exception as exc:                             # noqa: BLE001
            print("Pose Library: no record for Delete (%s)" % exc)
        from maya_scenetabs import scope
        try:                      # a tab's, while tabs are on (2026-10-15); a failed move stays put
            namespace = scope.relative(scope.home_namespace(namespace, cmds), cmds)
        except Exception:                                    # noqa: BLE001
            traceback.print_exc()
        root = _long(root_uuid)
    return root, " - ".join([REBUILT % (namespace, x, z)] + notes)


def drop_floor(data, point, mirror=False, onto=None):
    """(ok, text): the card's source character added at the floor `point` (x, y, z) and the pose
    applied onto it. Its catalog row (`character.key`) through Add Character, else - a native
    skeleton - rebuilt bones only from the card; a card with neither is refused. The animator's
    selection is put back; the pose is its own undo step (the import flushed the queue).

    `onto(root)`, when given, is the press made onto the character just added in place of
    `apply_onto(data, root, mirror)` - an animation card's (`animapply.drop_floor`: the same road
    to a new character, then the clip pasted onto it, its travel starting from the point)."""
    if data and data.get("kind") == "objects":
        return False, OBJECTS_ONTO
    if not data:
        return False, NO_CARD
    from maya_scenesetup import catalog
    key = (data.get("character") or {}).get("key")
    entry = catalog.character_by_key(key) if key else None
    if entry is None and not data.get("bones"):
        return False, NO_SOURCE
    if not data.get("bones"):
        return False, NO_BONES
    layer, refusal = keys.active_layer()          # refused before anything is added
    if refusal or keys.quaternion_note(layer):
        return False, refusal or keys.quaternion_note(layer)
    selection = cmds.ls(selection=True, long=True) or []
    root, line = _add(entry, point) if entry is not None else _rebuild(data, point)
    if root is None:
        return False, line
    _reselect(selection)
    ok, text = onto(root) if onto is not None else apply_onto(data, root, mirror)
    return ok, line + " | " + text


# ------------------------------------------------------------------ objects

def _find_object(record):
    """A stored object in the scene: its path, else the one transform carrying its leaf name in
    any namespace; None when there is none or several."""
    path = record.get("path")
    if path:
        found = cmds.ls(path, long=True) or []
        if len(found) == 1:
            return found[0]
    name = record.get("name")
    if not name:
        return None
    found = cmds.ls(name, recursive=True, long=True, type="transform") or []
    return found[0] if len(found) == 1 else None


def _not_characters(paths):
    """(the paths that are no part of a character's BODY, the note naming the ones that are, or
    ""). An objects pose is for anything that is not a character's body (`scene.split`): a
    rig's Main, a control, a joint, a weapon in a hand are left out of it - selected beside a
    prop, or alone (the final review: a one-object card applied right after Add Character, which
    selects the new rig's Main, keyed Main's translate, rotate and scale by selection order). A
    camera or a knot standing in a character's group is an object - the Camera Setup camera is
    not (2026-10-20: the card's `camera_root` keys it, `helpers`)."""
    if not paths:
        return [], ""
    loose, parts = [], OrderedDict()
    for path, ref in scene.resolve(paths):
        if ref is None or not scene.is_body(path, ref):
            loose.append(path)
        else:
            parts.setdefault(target_label(ref), []).append(scene.leaf(path))
    if not parts:
        return loose, ""
    names = [name for found in parts.values() for name in found]
    whose = ", ".join(parts)
    if len(names) == 1:
        return loose, CHARACTER_PART % (names[0], whose)
    return loose, CHARACTER_PARTS % (len(names), whose)


def _values_entry(matched, label_nodes=None):
    """(Plan, Extra, notes) keying `matched` [(record, scene path)]: each record's channels on
    its object (`objects.plugs_of`: the transform's and its shape's), the missing named."""
    values, missing = OrderedDict(), []
    for record, path in matched:
        plugs, lost = objs.plugs_of(record, path, cmds)
        for plug, value in plugs.items():
            values[plug] = float(value)
        missing.extend(lost)
    notes = []
    if missing:
        notes.append(NOT_POSED % (len(missing), "no such attribute", _named(missing)))
    nodes = len(set(path for _record, path in matched))
    label = _counted(nodes, "objects")
    return Plan(None, values, keys.current(values), notes, {}), Extra(None, None, None, label)


def card_objects(data, loose, refs, only=False, mirror=False):
    """(entry or None, notes) for a CHARACTER card's objects onto the targets `refs`: the
    selected objects `loose` paired first (`pair_objects`), the card's objects left over found
    (`objects.found_for`: a character's own one in each target, any other by its exact path;
    none with Selected only); what neither answers is said, never searched for by name. The
    card's WEAPONS' controls (`weapons.matched`, 2026-12-08) join them - not with Selected only."""
    stored = (data or {}).get("objects") or []
    weapon_pairs, weapon_notes = [], []
    if not only and weapon_cards.card_weapons(data):
        weapon_pairs, weapon_notes = weapon_cards.matched(data, refs, mirror)
    if not stored and not weapon_pairs:
        return None, weapon_notes
    matched, how, notes = [], "", []
    if stored:
        found = objs.found_for(stored, refs, only)
        free = set(_not_characters([p for hits in found.values() for p in hits])[0])
        found = dict((i, [p for p in hits if p in free]) for i, hits in found.items())
        matched, how, unfound = objs.pair_card(stored, list(loose or ()), found, pair_objects)
        if unfound and not only:        # Selected only, or the objects alone: the selection's
            notes.append(OBJECTS_UNFOUND % _named(objs.names(unfound)))
    matched = list(matched) + list(weapon_pairs)
    notes.extend(weapon_notes)
    if not matched:
        return None, notes
    plan, extra = _values_entry(matched)
    if "order" in how:
        plan.notes.insert(0, BY_ORDER)
    plan.notes.extend(notes)
    return (plan, extra), []


def _objects_entry(data, selection):
    """((Plan, Extra), refusal) for an objects pose against the selection (`pair_objects`) - the
    selection's character parts left out and named (`_not_characters`), the stored objects found
    by leaf likewise never a character's."""
    objects = (data or {}).get("objects") or []
    if not objects:
        return None, NO_OBJECTS
    plural = "" if len(objects) == 1 else "s"
    picked = _selected(selection)
    selected, parts = _not_characters(picked)
    if picked and not selected:
        return None, parts + ONTO_OBJECTS
    found = {}
    if not selected:
        paths = dict((i, _find_object(record)) for i, record in enumerate(objects))
        free = set(_not_characters([p for p in paths.values() if p])[0])
        found = dict((i, path if path in free else None) for i, path in paths.items())
    matched, how = pair_objects(objects, selected, found)
    if not matched:
        if selected:
            return None, SELECTION_UNMATCHED % (len(objects), plural, len(objects))
        return None, OBJECTS_MISSING % (len(objects), plural)
    plan, extra = _values_entry(matched)
    notes = ([parts + LEFT_OUT] if parts else []) + ([BY_ORDER] if "order" in how else [])
    taken = set(path for _record, path in matched)
    idle = [path for path in selected if path not in taken]
    if idle:
        notes.append(NOT_MATCHED % (len(idle), _named(scene.leaf(p) for p in idle)))
    plan.notes[:0] = notes
    return (plan, extra), ""


def apply_objects(data, selection=None, alpha=1.0):
    """(ok, text): an objects pose's stored attribute values onto the objects `pair_objects`
    finds, keyed on the active layer at the current frame (blended from the current values at
    `alpha` < 1). One undo chunk."""
    layer, refusal = keys.active_layer()
    if refusal:
        return False, refusal
    entry, refusal = _objects_entry(data, selection)
    if refusal:
        return False, refusal
    note = keys.quaternion_note(layer)
    if note and _has_rotate(entry[0].values):
        return False, note
    frame = _frame()
    with _press():
        results = _key_entries([entry], data.get("name"), frame, layer, alpha)
    return any(r.count for r in results), summary(results)


# ------------------------------------------------------------------ select objects

def _owner(node):
    """An object's transform for a count - a camera's shape counts as its camera."""
    try:
        return _transform_of(node)
    except Exception:                                    # noqa: BLE001 - a count never raises
        return node


def _transform_of(node):
    """A shape's transform (a camera's focal length is keyed on its shape), else the node."""
    if cmds.objectType(node, isAType="shape"):
        parent = cmds.listRelatives(node, parent=True, fullPath=True) or []
        return parent[0] if parent else node
    return node


def select_objects(data, selection=None):
    """(ok, text): what a press would key, selected - on a rig its controls
    (`rigsolve.controls_for`), on a skeleton the member joints, for an objects pose its objects.
    The character is the selection's, else the only one, else the card's own namespace's."""
    if not data:
        return False, NO_CARD
    if data.get("kind") == "objects":
        entry, refusal = _objects_entry(data, selection)
        if refusal:
            return False, refusal
        nodes = []
        for plug in entry[0].values:
            node = _transform_of(plug.rsplit(".", 1)[0])
            if node not in nodes:
                nodes.append(node)
        if not nodes:
            return False, "nothing of the pose on %s" % entry[1].label
        cmds.select(nodes, replace=True)
        return True, SELECTED % (len(nodes), "objects" if len(nodes) != 1 else "object",
                                 entry[1].label)
    refusal = _card_refusal(data)
    if refusal:
        return False, refusal
    prefer = (data.get("character") or {}).get("namespace") or None
    refs, refusal = _targets(selection, prefer)
    if refusal:
        return False, refusal
    nodes, labels = [], []
    for ref in refs:
        bones, _convention = scene.skeleton(ref)
        pairs = pm.pairs(data["bones"], bones)
        members_t = target_members(bones, pairs, pm.with_torso(data["bones"],
                                                               list(data.get("members") or ())))
        members_t = with_kept(members_t, lower.target_keep(data.get("keep"), pairs, bones),
                              bones)
        if ref.kind == "rig":
            found = rigsolve.controls_for(ref.rig, members_t)
        else:
            root = skelsolve.root_leaf(ref, bones) if pm.has_root(bones) else None
            found = [bones[leaf]["path"] for leaf in members_t if leaf != root]
        nodes.extend(n for n in found if n not in nodes)
        labels.append(target_label(ref))
    entry, _notes = card_objects(data, _loose(selection) if data.get("objects") else [], refs)
    if entry is not None:
        for plug in entry[0].values:
            node = _transform_of(plug.rsplit(".", 1)[0])
            if node not in nodes:
                nodes.append(node)
    if not nodes:
        return False, "nothing of the pose on %s" % ", ".join(labels)
    cmds.select(nodes, replace=True)
    noun = "controls" if all(r.kind == "rig" for r in refs) else \
        "joints" if all(r.kind != "rig" for r in refs) else "nodes"
    return True, SELECTED % (len(nodes), noun if len(nodes) != 1 else noun[:-1],
                             ", ".join(labels))


# ------------------------------------------------------------------ Blend

class Blend(object):
    """A live blend session (the window's slider, a middle-drag across a card): `start` plans
    every target once, `set(alpha)` previews, `finish` keys the last alpha in one undo chunk,
    `cancel` puts every value back. Nothing of a session but `finish` is recorded on the undo
    queue (the module docstring), and nothing stays open between two calls."""

    def __init__(self):
        self._clear()

    def _clear(self):
        self.entries = []
        self.data = None
        self.mirror = False
        self.alpha = 0.0
        self.frame = None
        self.layer = None
        self.rotations = {}

    def active(self):
        """Is a session running?"""
        return bool(self.entries)

    def start(self, data, mirror=False, selection=None, only=False):
        """"" when a session started, else the refusal (nothing changed). A session already
        running is cancelled first. `only`: Selected only, as `apply`'s."""
        _heal_markers()
        if self.active():
            self.cancel()
        if not data:
            return NO_CARD
        layer, refusal = keys.active_layer()
        if refusal:
            return refusal
        objects = data.get("kind") == "objects"
        if objects:
            with _unrecorded():
                entry, refusal = _objects_entry(data, selection)
            if refusal:
                return refusal
            if keys.quaternion_note(layer) and _has_rotate(entry[0].values):
                return keys.quaternion_note(layer)
            entries = [entry]
        else:
            refusal = _card_refusal(data) or keys.quaternion_note(layer)
            if refusal:
                return refusal
            if selection is None:
                selection = cmds.ls(selection=True, long=True) or []
            loose = _loose(selection) if data.get("objects") else []
            if loose and not _body_refs(selection):
                with _unrecorded():
                    entry, _notes = card_objects(data, loose, [], True)
                if entry is None:
                    return NOTHING % "the selection matches none of the card's objects"
                entries = [entry]
            else:
                refs, refusal = _targets(selection)
                if refusal:
                    return refusal
                nodes = selected_nodes(selection) if only else None
                with _unrecorded():
                    entries = _with_objects(
                        [_plan(data, ref, mirror, **_only(nodes)) for ref in refs],
                        data, loose, refs, nodes, mirror)
        if not any(plan.values for plan, _extra in entries):
            notes = [n for plan, _e in entries for n in shown_notes(plan.notes)]
            return NOTHING % ("; ".join(notes) or "no channel the pose can turn")
        values = OrderedDict()
        for plan, _extra in entries:
            values.update(plan.values)
        self.entries = entries
        self.data, self.mirror, self.layer = data, bool(mirror) and not objects, layer
        self.alpha = 0.0
        self.frame = _frame()
        self.rotations = rotations_of(values)
        return ""

    def _show(self, alpha):
        with _unrecorded(), _auto_off():
            for plan, _extra in self.entries:
                if alpha is None:
                    keys.preview(plan.current)
                else:
                    keys.preview(mix(plan.current, plan.values, alpha, self.rotations))
        _refresh()

    def set(self, alpha):
        """Preview the mix at `alpha` (0..1, clamped) - live `setAttr`, unrecorded."""
        if not self.active():
            return
        self.alpha = _clamp(alpha)
        self._show(self.alpha)

    def finish(self):
        """Key the last alpha (one `UNDO_CHUNK`) and end the session; the status line. At 0 %,
        or with the time moved since `start`, every value is put back and nothing keyed."""
        if not self.active():
            return NO_BLEND
        if self.alpha <= 0.0:
            self.cancel()
            return BLEND_ZERO
        if abs(_frame() - self.frame) > 1e-9:
            self.cancel()
            return TIME_MOVED
        self._show(None)             # the values from before the session, so a Ctrl+Z finds them
        entries, data, alpha, mirror, layer = (self.entries, self.data, self.alpha, self.mirror,
                                               self.layer)
        self._clear()
        with _press():
            results = _key_entries(entries, data.get("name"), _frame(), layer, alpha, mirror)
        return summary(results)

    def _settle(self, now):
        """Every value back after the time MOVED since `start`: the free channels (no input)
        set back to their start values - they hold whatever a preview set - and every keyed or
        layered one evaluated at `now` once, with the node feeding it DIRTIED first
        (`keys.feed_of`, then `dgdirty`, then `currentTime(now, update=True)`) - its start value
        was the OLD frame's, and setting it would leave that stale value holding. The dirty is
        not optional: a same-time `currentTime` re-evaluates a time curve, but a static channel
        in a layer (an `animBlendNode` over no curve: Create Layer From Selected puts every
        static channel of a control there) is not time-dependent and kept the preview's value
        through every later time change - measured in DG evaluation, and in parallel for a
        rotate, a nested and an override layer; dirtied, every case reads its own value (fix
        round 1's probe). Unrecorded, autoKey off. The scene's OTHER tweaks on keyed channels -
        made at the frame now shown - are read before that `currentTime` and set back after it
        (`keys.Tweaks`; the session's own plugs aside)."""
        with _unrecorded(), _auto_off():
            free, fed, mine = OrderedDict(), [], []
            for plan, _extra in self.entries:
                for plug, value in plan.current.items():
                    mine.append(plug)
                    kind, node = keys.feed_of(plug)
                    if kind == "free":
                        free[plug] = value
                    elif kind in ("curve", "layer") and node not in fed:
                        fed.append(node)
            tweaks = keys.Tweaks()
            keys.preview(free)
            if fed:
                cmds.dgdirty(fed)
            cmds.currentTime(now, update=True)
            tweaks.restore(mine)
        _refresh()

    def cancel(self):
        """Every value back as it was at `start` (after a time change: the free channels so,
        the keyed and layered ones on the frame now shown - `_settle`); the session ends.
        Unrecorded."""
        if self.active():
            now = _frame()
            if abs(now - self.frame) > 1e-9:
                self._settle(now)
            else:
                self._show(None)
        self._clear()
