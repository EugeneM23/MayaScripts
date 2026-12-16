"""Connections -- who drives whom: the two hands and the weapon.

The animator's ask (2026-09-18): «вкладка connections, в которой мы сможем
привязывать и отвязывать руки к оружию … при помощи OverRig, будем
перепекать анимацию (важно, чтобы мы не ломали иерархию нашего рига)»,
then the same day: «нужна какая-то гибкая система переключений: обе руки к
мечу, руки по отдельности, меч к левой или правой руке, меч к правой а
левую руку к мечу».

## The model: three nodes, two links

Left hand -- weapon -- right hand. Each link has three states:

- ``holds``   the weapon hangs in this hand (Weapons > Add puts it there);
              at most ONE hand holds;
- ``follows`` the hand's IK control rides the weapon;
- ``None``    no link.

A *scheme* is ``{"L": state, "R": state}``. Every combination the animator
named is one: both hands follow a weapon standing in world; one hand
follows; the weapon in a hand with the other hand free or following.

## The panel: three rows, a parent for each, Apply per row and Apply all

    Hand_R   [ Free | Weapon         ]  [Apply]
    Hand_L   [ Free | Weapon         ]  [Apply]
    Weapon   [ World | Hand_R | Hand_L ] [Apply]
                                        [ Apply all ]

(the animator's shape, the same day: «заголовок Hand_R, Hand_L, Weapon,
напротив каждого выпадающий список с родителем, напротив каждого кнопка
apply, внизу общая Apply all» - the arrow row that came before it read
unclear). A hand's parent is Free or Weapon (it follows); the weapon's is
World or the hand it hangs in. A choice that would make a cycle - the
weapon in Hand_R while Hand_R follows the weapon - fixes the other menu
and says so (`resolve_menus`, pure). A row's Apply changes that link only
(`wanted_for_row`, pure); Apply all brings the scene to all three menus
(`scheme_from_menus`, pure). The menus are re-read from the scene after
every Apply, so they always show what IS.

## How a transition is done, and why in two different ways

The rig is the AdvancedSkeleton one, and its IK hand controls `IKArm_R` /
`IKArm_L` may NOT leave their place in the DAG - the solver, the follow
switches and the FK/IK align read it. So:

- **The WEAPON is re-baked by OverRig.** Leaving a hand: `apply_Parent_out`
  to world, its track baked onto its own channels (drift 0.000000).
  Entering a hand: `apply_Parent_in` under that hand's WEAPON SPACE
  (`weaponspace`, since 2026-09-24: a transform outside the skeleton that
  follows the hand with no offset - the skeleton holds bones only),
  whatever the animator did with it in world re-baked into the hand's
  space. A space left empty by the move is pruned. The weapon is geometry,
  not rig, so re-parenting it breaks nothing.
- **The HANDS are constrained to a PROXY, never re-parented.** A
  following hand gets a locator `handProxy_<side>` INSIDE the weapon's
  geometry; the hand's own world track is baked onto that proxy over the
  range (so, in the weapon's space, the hand keeps exactly the motion it
  had - nothing is flattened to one frame's grip), channels that came out
  constant are un-keyed (the vendor's `delete -staticChannels` idea), and
  the IK control is parent-constrained to the proxy with no offset (keys
  cut first - trap 37; the current values written back after the cut -
  trap 58). **The proxy is what the animator animates from then on**: a
  key on it moves the hand against the weapon, while the weapon still
  carries the hand (the animator, 2026-09-18: «сейчас мы теряем
  возможность анимировать объект, который был приконстрейнен … через
  прокси-локатор внутри родителя, перепечь на него анимацию и уже потом
  констрейнить»). Releasing bakes the control (`cmds.bakeResults`; on
  animation layers what it shows keyed onto the active layer, 2026-10-21),
  deletes only OUR constraint (its `skeldarHandLink` attribute) and the
  proxy (its `skeldarHandProxy` attribute).
- **The drive bone follows the holding hand** (the animator's ruling): in
  the right hand the weapon drives `weapon_r`, in the left `weapon_l`, and
  in world it keeps driving the bone it drove last. A bone change unlinks
  the old bone (`bonedrive.unlink`, baked back) and constrains the new one
  onto the weapon with no offset, so the export socket sits ON the weapon.

A following arm is brought to IK over the whole take first, by the FK/IK
switch (`fkik`, 2026-09-30): the IK is keyed to what the arm SHOWS, so an FK
arm edited after the retarget no longer jumps when its hand goes onto the
weapon, and a keyed blend is no longer a refusal. The retarget refuses a rig
with following hands (`maya_rig_retarget.hands_connected`).

## FK / IK (2026-09-30)

Two rows at the top, `Arm_R [FK | IK]`, `Arm_L [FK | IK]`: a press switches
that arm at once, over the highlighted range on the time slider or else the
whole take, keeping what the arm shows (`fkik`); the lit segment is the mode
read from the rig, none when the blend is mixed. FK on a hand that rides the
weapon releases it first (baked where its proxy carried it).

The legs (`Leg_R`, `Leg_L`) have a row of their own under the arms, and the spine
one row under the legs (2026-10-10, `fkikspine`). The same press keeps what the
limb shows; the spine's fit and the legs' toes and pole are in
docs/superpowers/specs/2026-10-10-legs-spine-fkik-design.md, with the limits it
measured (the knee's roll is not held).

Spec: docs/superpowers/specs/2026-09-18-connections-design.md (addendum)
"""

import math
import traceback

import maya.cmds as cmds
import maya_timewarp

import maya_hubcopy as hubcopy
import maya_hubstyle as hubstyle
import maya_rigs
from maya_overrig import overrig
from maya_scenesetup import aimcore
from maya_scenesetup import attach
from maya_scenesetup import bonedrive
from maya_scenesetup import camera
from maya_scenesetup import cameraaim
from maya_scenesetup import catalog
from maya_scenesetup import fkik
from maya_scenesetup import fkikspine
from maya_scenesetup import ikworld
from maya_scenesetup import pending
from maya_scenesetup import skeleton
from maya_scenesetup import weaponaim
from maya_scenesetup import weaponoverride
from maya_scenesetup import weaponspace
from maya_tools import knotplan
from maya_tools import layered

HUB_SECTION = "connections"
STATUS = "skeldarConnectionsStatus"
HEADER = "skeldarConnectionsHeader"
MENU = {"R": "skeldarConnectionsParentR", "L": "skeldarConnectionsParentL",
        "W": "skeldarConnectionsParentW"}
ROW_LABEL = {"R": "Hand_R", "L": "Hand_L", "W": "Weapon"}
# The card's sections (2026-10-16, the card rules): a caption over each.
CAPTION = {"limbs": "skeldarConnectionsCapLimbs",
           "override": "skeldarConnectionsCapOverride",
           "weapon": "skeldarConnectionsCapWeapon",
           "aim": "skeldarConnectionsCapAim",
           "any": "skeldarConnectionsCapAny",
           "camparent": "skeldarConnectionsCapCamParent",
           "camaim": "skeldarConnectionsCapCamAim"}
# [Body | Weapon | Camera] (2026-10-28, «Во вкладке конекшен нужно добавить раздел для камер»):
# one column a tab, one managed at a time, the pick remembered
#  a fourth tab since 2026-10-29: BakeAcross and Release act on any selected
#  objects, not on the body, so they have a place of their own
TABS = (("body", "Body"), ("weapon", "Weapon"), ("camera", "Camera"),
        ("object", "Object"))
TAB_COLLECTION = "skeldarConnectionsTabs"
TAB_COLUMN = {"body": "skeldarConnectionsBodyTab", "weapon": "skeldarConnectionsWeaponTab",
              "camera": "skeldarConnectionsCameraTab",
              "object": "skeldarConnectionsObjectTab"}
TAB_TIPS = {"body": "FK / IK of the arms, legs and spine",
            "weapon": "The weapon's parent and its Aim Mode",
            "camera": "The camera's parent and its Aim Mode",
            "object": "Any selected objects across a parent - BakeAcross, Release"}
CAMERA_MENU = "skeldarConnectionsCameraParent"
CAMERA_POSITION = "skeldarConnectionsCameraPosition"
#  the camera's parent and its aim are picks too (2026-10-29): its Apply is the
#  row's check, its aim a row like the weapon's
CAMERA_APPLY = "skeldarConnectionsCameraApply"
CAMERA_AIM_MENU = "skeldarConnectionsCameraAim"
CAMERA_AIM_SEGMENT = "skeldarConnectionsCameraAim_{0}"
CAMERA_AIM_APPLY = "skeldarConnectionsCameraAimApply"
NO_CAMERA_TEXT = "no camera - Characters > Camera Setup first"
TAB_OPTIONVAR = "skeldarConnectionsTab"
#  The weapon's aim is a row like every other since 2026-10-29 - [Default |
#  Aim Mode] picked, the row's check baking it - in place of the two buttons
#  (`AIM_BUTTON` / `DEFAULT_BUTTON`, gone); the hotkey rows still act at once.
DEFAULT_AIM, AIM_ON = "Default", "Aim_Mode"
AIM_MENU = "skeldarConnectionsAim"
AIM_SEGMENT = "skeldarConnectionsAim_{0}"
AIM_APPLY = "skeldarConnectionsAimApply"
AIM_LABEL = {AIM_ON: "Aim Mode", DEFAULT_AIM: "Default"}
#  the two annotations the Aim Mode / Default buttons carried, word for word
AIM_TIPS = {
    AIM_ON: "The weapon's rotation aims at two world controllers (a target past "
            "the tip, an up beside it), keyed on the weapon's own keys - it stands "
            "where it stood on every key. Animate the controllers.",
    DEFAULT_AIM: "The aim baked back onto the weapon's rotation on the controllers' "
                 "keys, the controllers removed",
}


#  Override mode (2026-11-02, the animator: «оружие привязывается к груди … сила
#  наследования вращения, сила наследования смещения по позиции и отставание в
#  миллисекундах - так получается захлёст оружия»; asked how the result is written:
#  «Ключи, настройки помним»). A pick like every other, the section's check bakes it.
OVERRIDE_CHIP = "skeldarConnectionsOverride"
OVERRIDE_NAMES = "skeldarConnectionsOverrideNames"
OVERRIDE_FIELDS = "skeldarConnectionsOverrideFields"
OVERRIDE_FIELD = {"rotation": "skeldarConnectionsOverrideRot",
                  "position": "skeldarConnectionsOverridePos",
                  "lag": "skeldarConnectionsOverrideLag"}
OVERRIDE_VAR = {"rotation": "skeldarOverrideRotation",
                "position": "skeldarOverridePosition",
                "lag": "skeldarOverrideLag"}
OVERRIDE_APPLY = "skeldarConnectionsOverrideApply"
OVERRIDE_KEYS = ("rotation", "position", "lag")
OVERRIDE_LABEL = {"rotation": "Rotation", "position": "Position", "lag": "Lag, ms"}
OVERRIDE_TIPS = {
    "chip": "The chest carries the weapon: its own pose relative to the chest kept, "
            "the chest's own motion put back scaled and late. Picked, not baked - "
            "press this section's check, or Apply all.",
    "rotation": "How much of the chest's TURN the weapon inherits: 1 as a parent "
                "would, 0 not at all.",
    "position": "How much of the chest's TRAVEL the weapon inherits.",
    "lag": "How late the weapon takes the chest's pose, in milliseconds - the "
           "overlap. 1 / 1 / 0 changes nothing.",
}
OVERRIDE_AIMED = ("%s is in Override mode - it writes the rotation too: Override off "
                  "first")


def _caption(key, text):
    """A section's caption in the card (the skin upper-cases it)."""
    return hubstyle.mark(cmds.text(CAPTION[key], label=text, align="left",
                                   font="boldLabelFont"), "heading")


def _row_label(text):
    """A row's label, muted in the skin."""
    return hubstyle.mark(cmds.text(label=text, font="boldLabelFont"), "label")
# Which of two weapons the rows act on (2026-09-29): a segment row above them,
# its pick kept by UUID (a rename or a re-parent keeps it).
CHOOSER = "skeldarConnectionsWeapon"
# the row holding the chooser: shown only while two weapons stand (2026-10-08,
# the compact hub - with one weapon the chooser had nothing to choose)
CHOOSER_ROW = "skeldarConnectionsChooserRow"
_PICKED = {"uuid": None, "selection": None}
#  The jobs of each card standing (2026-10-13, `start`): '' the hub's, a popup
#  copy's tag its own (the 2026-10-09 rule: closing a popup kills only its own).
JOB = {}
NO_SLOT = "-"
FREE, WORLD, WEAPON = "Free", "World", "Weapon"
HAND_CHOICES = (FREE, WEAPON)
WEAPON_CHOICES = (WORLD, "Hand_R", "Hand_L")
HAND_OF = {"Hand_R": "R", "Hand_L": "L"}
_ROWS = (("R", HAND_CHOICES), ("L", HAND_CHOICES), ("W", WEAPON_CHOICES))
#  what a segment reads (2026-09-28); the values stay the choices above
SEGMENT_LABEL = {"Hand_R": "Hand R", "Hand_L": "Hand L"}

MARKER = "skeldarHandLink"          # on our hand constraints: the proxy's UUID
PROXY_MARKER = "skeldarHandProxy"   # on the proxy locator: the side it carries
PROXY_NAME = "handProxy_{0}"
PROXY_SCALE = 8.4                    # the locator's local scale, cm (+40 %)
HIDDEN_VIS = "skeldarHiddenVis"      # on our constraint: the object's visibility before
STATIC_TOLERANCE = 1e-6
SIDES = ("L", "R")
SIDE_LABEL = {"R": "right hand", "L": "left hand"}
WEAPON_BONE = {"R": "weapon_r", "L": "weapon_l"}
IK_CONTROL = "IKArm_{0}"
# the FK / IK rows (2026-09-30): two check boxes a row, either press switches
FKIK_BOX = "skeldarConnectionsFKIK_{0}_{1}"
FKIK_BOX_LEG = "skeldarConnectionsFKIKLeg_{0}_{1}"
FKIK_BOX_SPINE = "skeldarConnectionsFKIKSpine_{0}"
#  W (2026-10-28): lit while the limb's IK control rides a world control
#  (`ikworld`), a press toggles it. A third box among the modes until
#  2026-10-29, a chip of its own since (`W_BOX`): a space is not a mode, and
#  three segments in a shared row were ~28 px wide.
W_MODE = "W"
#  Pick, then press (2026-10-29, the animator: «нужно сделать консистентно что
#  бы перепекание происходило по нажатию кнопки а не по разному в каждом
#  разделе»): one limb a row, its W a chip, a check a row, one Apply all a tab.
#  Nothing bakes on a pick - `pending` holds it until a button is pressed.
W_BOX = "skeldarConnectionsWorld_{0}_{1}"
#  2H (2026-11-02, the animator: «"намертво" привяжет обе руки к оружию, то есть
#  двуручный хват»; asked, «намертво» means the hand FOLLOWS the weapon and the proxy
#  road stays - «Прокси, одной кнопкой»). One chip for the two hand rows' picks: no new
#  state, no new bake path. A hand that HOLDS the weapon is left holding - it travels
#  with it already - so the chip never moves the weapon.
TWO_HANDS_CHIP = "skeldarConnectionsTwoHands"
TWO_HANDS_TIP = ("Both hands bound to the weapon. A hand that holds it travels with it "
                 "already, so the other goes onto it (its own track kept on a proxy "
                 "inside the weapon). The weapon stays where it stands. Picked, not "
                 "baked - press a row's check, or Apply all.")
LIMB_APPLY = "skeldarConnectionsLimbApply_{0}_{1}"
SPINE_APPLY = "skeldarConnectionsSpineApply"
ROW_APPLY = "skeldarConnectionsRowApply_{0}"
APPLY_ALL = {"body": "skeldarConnectionsApplyBody",
             "weapon": "skeldarConnectionsApplyWeapon",
             "camera": "skeldarConnectionsApplyCamera"}
APPLY_LABEL = "Apply all"
#  The skin's Arm L column, logical px (2026-10-08): about half the row at the
#  animator's 360 px dock. Maya's rowLayout has ONE adjustable column, so Arm
#  R's [FK | IK] took the row and Arm L's stood at its texts' width (live:
#  299 px against 49); the mockup shows two equal halves.
ARM_L_WIDTH = 128
CHANNELS =("translateX", "translateY", "translateZ",
            "rotateX", "rotateY", "rotateZ")

HOLDS = "holds"
FOLLOWS = "follows"

NO_WEAPON = "no weapon in the scene - Weapons > Add first"
NOTHING_TO_DO = "nothing to change"
NOTHING_PICKED = "nothing picked - press a segment first"
RETARGETING = ("a retarget is standing on this rig (MoCapConstraints) - "
               "finish it first")


# ------------------------------------------------------------------- pure

def master(scheme):
    """The side holding the weapon, or None (the weapon stands in world)."""
    for side in SIDES:
        if scheme.get(side) == HOLDS:
            return side
    return None


def followers(scheme):
    return [side for side in SIDES if scheme.get(side) == FOLLOWS]


def other(side):
    return "R" if side == "L" else "L"


def menus_from_scheme(scheme):
    """What the three dropdowns show for `scheme`. Pure."""
    held = master(scheme)
    return {"R": WEAPON if scheme.get("R") == FOLLOWS else FREE,
            "L": WEAPON if scheme.get("L") == FOLLOWS else FREE,
            "W": ROW_LABEL[held] if held else WORLD}


def scheme_from_menus(menus):
    """The scheme the three dropdowns describe. The weapon's parent wins a
    conflict: a hand the weapon hangs in holds it whatever its own menu
    says. Pure."""
    held = HAND_OF.get(menus.get("W"))
    scheme = {}
    for side in SIDES:
        if side == held:
            scheme[side] = HOLDS
        else:
            scheme[side] = FOLLOWS if menus.get(side) == WEAPON else None
    return scheme


def resolve_menus(menus, changed):
    """The menus after `changed` was picked, with the cycle fixed: the
    weapon put into a hand frees that hand; a hand set to follow the weapon
    it hangs in puts the weapon into the world. Returns (menus, note). Pure."""
    out = dict(menus)
    note = ""
    if changed == "W":
        held = HAND_OF.get(out["W"])
        if held and out.get(held) == WEAPON:
            out[held] = FREE
            note = "%s set to Free - it holds the weapon" % ROW_LABEL[held]
    elif out.get(changed) == WEAPON and HAND_OF.get(out.get("W")) == changed:
        out["W"] = WORLD
        note = "Weapon set to World - %s follows it" % ROW_LABEL[changed]
    return out, note


def wanted_for_row(current, row, choice):
    """The scheme after ONE row's Apply: that link changed, the rest as it
    stands, a cycle resolved the same way the menus resolve it. Pure."""
    wanted = dict(current)
    if row == "W":
        held = HAND_OF.get(choice)
        for side in SIDES:
            if wanted.get(side) == HOLDS:
                wanted[side] = None
        if held:
            wanted[held] = HOLDS
    else:
        if choice == WEAPON:
            wanted[row] = FOLLOWS
        elif wanted.get(row) in (FOLLOWS, HOLDS):
            wanted[row] = None
    return wanted


def menus_after(shown, chosen):
    """The three rows as the card SHOWS them: the scene's menus `shown` with the picks
    laid on top. Pure."""
    out = dict(shown)
    for row in (row for row, _choices in _ROWS):
        picked = chosen.get(pending.parent_key(row))
        if picked is not None:
            out[row] = picked
    return out


def two_hands_state(scheme):
    """Whether both hands are bound to the weapon - a hand that HOLDS it counts: it
    travels with the weapon by construction. The 2H chip's lit state. Pure."""
    return all(scheme.get(side) in (HOLDS, FOLLOWS) for side in SIDES)


def two_hands_picks(scheme, on):
    """{side: choice} the 2H chip records over `scheme`, the two HAND rows only.

    The chip never moves the weapon (the animator: «оружие остаётся там, где стоит»),
    so a hand that holds it is left holding - it already travels with the weapon - and
    unticked, only the hands that FOLLOW are freed. Pure."""
    out = {}
    for side in SIDES:
        standing = scheme.get(side)
        if on and standing is None:
            out[side] = WEAPON
        elif not on and standing == FOLLOWS:
            out[side] = FREE
    return out


def describe(scheme):
    """One line for the header. Pure."""
    held = master(scheme)
    parts = []
    if held:
        parts.append("weapon in the %s" % SIDE_LABEL[held])
    else:
        parts.append("weapon in world")
    fol = followers(scheme)
    if fol:
        parts.append(", ".join(SIDE_LABEL[s] for s in fol)
                     + (" follows" if len(fol) == 1 else " follow"))
    elif held:
        parts.append("%s free" % SIDE_LABEL[other(held)])
    else:
        parts.append("hands free")
    return "; ".join(parts)


def plan(current, wanted):
    """The steps from `current` to `wanted`, in the order they must run.

    Release the hands that stop following (baked where they were), move
    the weapon (lift to world, then hang in the new hand), then hang the
    hands that start following - a hand cannot follow a weapon that is
    about to move under it with a stale offset. Pure.
    """
    steps = []
    for side in SIDES:
        if current.get(side) == FOLLOWS and wanted.get(side) != FOLLOWS:
            steps.append(("release", side))
    was, will = master(current), master(wanted)
    if was != will:
        if was:
            steps.append(("lift", was))
        if will:
            steps.append(("hang", will))
    for side in SIDES:
        if wanted.get(side) == FOLLOWS and current.get(side) != FOLLOWS:
            steps.append(("follow", side))
    return steps


def choose_weapon(weapons, selection, picked, picked_selection=None):
    """The weapon the section acts on, of the rig's `weapons` (long paths).
    Pure. The one picked in the chooser while the selection is what it was
    at the pick (`picked_selection`) - the pick is the newer word; else the
    selection's (the weapon itself or anything under it, one of its proxies
    too); else the picked one while it is still the rig's; else the first."""
    if picked in weapons and picked_selection is not None \
            and list(selection or []) == list(picked_selection):
        return picked
    for path in selection or []:
        for weapon in weapons:
            if path == weapon or path.startswith(weapon + "|"):
                return weapon
    if picked in weapons:
        return picked
    return weapons[0] if weapons else None


def labels_for(pairs):
    """[(label, side)] -> the chooser's labels, the hand named where two
    weapons share a label. Pure."""
    labels = [label for label, _side in pairs]
    return [("%s (%s)" % (label, side)
             if labels.count(label) > 1 and side else label)
            for label, side in pairs]


def blocked(current, wanted, other, other_label, bone_taken=None):
    """Why `wanted` (this weapon's scheme, from `current`) may not stand
    beside the other weapon's scheme `other`, or "". Pure.

    A hand holds XOR follows, across both weapons (2026-09-29): a holding
    hand rides nothing, so no chain of rides can close into a loop. A hand
    whose bone the other weapon drives from world (`bone_taken`) takes no
    weapon - one bone, one weapon. Only the links that change are checked:
    what already stands is never refused.
    """
    for side in SIDES:
        mine = wanted.get(side)
        if not mine or mine == current.get(side):
            continue
        theirs = (other or {}).get(side)
        if theirs == HOLDS:
            return "%s holds the %s - move it first" % (ROW_LABEL[side],
                                                        other_label)
        if theirs == FOLLOWS:
            return "%s follows the %s - release it first" % (ROW_LABEL[side],
                                                            other_label)
        if mine == HOLDS and side == bone_taken:
            return ("%s is driven by the %s (in world) - remove it or put it "
                    "in a hand first" % (WEAPON_BONE[side], other_label))
    return ""


def is_constant(values, tolerance=STATIC_TOLERANCE):
    """True when a sampled channel never moves: its keys collapse to a plain
    value so the animator's own keys on the proxy start from nothing. Pure."""
    values = list(values)
    return not values or (max(values) - min(values)) <= tolerance


def union_range(playback, keys):
    """(start, end) covering the playback range and the weapon's keys,
    snapped outward to whole frames. Pure."""
    start, end = float(playback[0]), float(playback[1])
    if keys:
        start = min(start, min(keys))
        end = max(end, max(keys))
    return float(math.floor(start)), float(math.ceil(end))


def applied_message(steps, scheme):
    """What Apply did, then what stands. Pure."""
    words = {"release": "%s released (baked)",
             "lift": "weapon out of the %s to world (re-baked)",
             "hang": "weapon into the %s (re-baked)",
             "follow": "%s follows (its track kept on the proxy)"}
    done = [words[step] % SIDE_LABEL[side] for step, side in steps]
    return "Applied: " + "; ".join(done) + " -> " + describe(scheme)


# ------------------------------------------------------------------ scene

def _rig(rig):
    if rig is not None:
        return rig, ""
    return maya_rigs.current_rig()


def _control(rig, side):
    paths = cmds.ls(maya_rigs.node(rig, IK_CONTROL.format(side)), long=True) or []
    return paths[0] if paths else None


def _blend_plug(rig, side):
    paths = cmds.ls(maya_rigs.node(rig, fkik.FKIK_NODE.format(fkik.ARM, side)),
                    long=True) or []
    return (paths[0] + "." + fkik.BLEND_ATTR) if paths else None


def _not_ik(rig, side):
    """The arm, when it is not IK over the whole take (else None)."""
    arm, _refusal = fkik.limb(rig, side)
    if arm and fkik.mode_of(fkik.blend_values(arm)) != fkik.IK:
        return arm
    return None


def _whole(arm):
    return fkik.span_for(None, fkik.whole_take(arm))


def bones_of(rig):
    """{side: (hand bone, drive bone)} for the rig's weapon bones."""
    out = {}
    root = rig.skeleton_root
    for side in SIDES:
        bone = skeleton.resolve_bone(root, WEAPON_BONE[side]) if root else None
        hand = attach.parent_bone(bone) if bone else None
        out[side] = (hand, bone)
    return out


def _same(a, b):
    return bool(a and b) and cmds.ls(a, long=True) == cmds.ls(b, long=True)


def weapons_of(rig, bones=None):
    """Every weapon of the rig, right-hand related first (2026-09-29, up to
    two): what drives a weapon bone, what hangs in a hand's space, what a
    hand's proxy rides - out in world with no bone link left (somebody
    deleted it) it is still whatever this rig's hands ride."""
    bones = bones or bones_of(rig)
    found = []

    def add(node):
        paths = cmds.ls(node, long=True) if node else []
        if paths and paths[0] not in found:
            found.append(paths[0])

    for side in ("R", "L"):
        hand, bone = bones[side]
        if bone:
            add(bonedrive.driving_weapon(bone))
        if hand:
            add(attach.find_attached(hand))
    for side in ("R", "L"):
        add(following(rig, side))
    return found


def chosen_weapon(rig, bones=None, weapons=None):
    """The weapon the section acts on (`choose_weapon` over the scene)."""
    weapons = weapons if weapons is not None else weapons_of(rig, bones)
    picked = cmds.ls(_PICKED["uuid"], long=True) if _PICKED["uuid"] else []
    return choose_weapon(weapons, cmds.ls(selection=True, long=True) or [],
                         picked[0] if picked else None,
                         _PICKED.get("selection"))


def weapon_of(rig, bones=None):
    """The rig's weapon the section acts on, or None (kept for its callers:
    with one weapon, that weapon)."""
    return chosen_weapon(rig, bones)


def driven_side(rig, bones=None, weapon=None):
    """Which weapon bone `weapon` drives now (any weapon, without one), or None."""
    bones = bones or bones_of(rig)
    for side in SIDES:
        bone = bones[side][1]
        driver = bonedrive.driving_weapon(bone) if bone else None
        if driver and (weapon is None or _same(driver, weapon)):
            return side
    return None


def our_constraints(control):
    """The constraints under `control` that we made (by attribute)."""
    out = []
    for node in cmds.listRelatives(control, children=True, type="constraint",
                                   fullPath=True) or []:
        if cmds.attributeQuery(MARKER, node=node, exists=True):
            out.append(node)
    return out


def followers_of(weapon):
    """The sides whose hands ride `weapon`: the proxies inside it, found by
    attribute (a following hand's proxy is a locator in the weapon's
    geometry). What makes a weapon out in world "linked" (2026-09-29): one
    nothing rides is its hand's to replace or take off."""
    out = []
    if not weapon or not cmds.objExists(weapon):
        return out
    for node in cmds.listRelatives(weapon, allDescendents=True,
                                   type="transform", fullPath=True) or []:
        if cmds.attributeQuery(PROXY_MARKER, node=node, exists=True):
            side = (cmds.getAttr(node + "." + PROXY_MARKER) or "").split(":")[-1]
            if side in SIDES and side not in out:
                out.append(side)
    return out


def _marked_above(node):
    """The nearest marked weapon at or above `node`, or None."""
    while node:
        if cmds.attributeQuery(attach.MARKER, node=node, exists=True):
            return cmds.ls(node, long=True)[0]
        node = (cmds.listRelatives(node, parent=True, fullPath=True) or [None])[0]
    return None


def following(rig, side):
    """The weapon `side`'s IK hand rides (through our proxy), or None."""
    control = _control(rig, side)
    for con in our_constraints(control) if control else []:
        proxy = proxy_for(con)
        if proxy:
            found = _marked_above(proxy)
            if found:
                return found
    return None


def weapon_label(weapon):
    """A weapon node's catalog label (its marker key), else its leaf name."""
    if not weapon:
        return ""
    key = ""
    if cmds.objExists(weapon) and cmds.attributeQuery(attach.MARKER, node=weapon, exists=True):
        key = cmds.getAttr(weapon + "." + attach.MARKER) or ""
    entry = catalog.by_key(key) if key else None
    return entry.label if entry else weapon.split("|")[-1]


def connected_sides(rig):
    """The sides whose IK control rides a weapon through our constraint."""
    return [side for side in SIDES
            if _control(rig, side) and our_constraints(_control(rig, side))]


def is_connected(rig):
    return bool(connected_sides(rig))


def read_scheme(rig, bones=None, weapon=None):
    """The scheme `weapon` (the chosen one without it) stands in: which hand
    holds it, which hands ride it. The other weapon's hands are not in it."""
    bones = bones or bones_of(rig)
    weapon = weapon or weapon_of(rig, bones)
    scheme = {"L": None, "R": None}
    if weapon:
        # the hand's SPACE holds the weapon since 2026-09-24 (outside the
        # skeleton); a file from before holds it under the hand bone itself
        holder = weaponspace.holding_hand(weapon)
        for side in SIDES:
            if holder and bones[side][0] and cmds.ls(bones[side][0], long=True) == cmds.ls(holder, long=True):
                scheme[side] = HOLDS
        for side in connected_sides(rig):
            if _same(following(rig, side), weapon):
                scheme[side] = FOLLOWS
    return scheme


def _values_now(control, now):
    """The control's channel values at `now`, read off the CURVES for keyed
    channels (trap 58: the DG may not have evaluated them)."""
    values = {}
    for channel in CHANNELS:
        plug = control + "." + channel
        curves = cmds.listConnections(plug, source=True, destination=False,
                                      type="animCurve") or []
        if curves:
            values[channel] = cmds.keyframe(curves[0], query=True, eval=True,
                                            time=(now, now))[0]
        else:
            values[channel] = cmds.getAttr(plug)
    return values


def proxies():
    """Every proxy locator of ours in the scene, by attribute (a name
    pattern would miss the ones in a namespace - `*.attr` does not cross
    a colon, which is how proxies once survived a bake)."""
    out = []
    for shape in cmds.ls(type="locator", long=True) or []:
        node = (cmds.listRelatives(shape, parent=True, fullPath=True) or [None])[0]
        if node and cmds.attributeQuery(PROXY_MARKER, node=node, exists=True):
            out.append(node)
    return out


def proxy_of(rig, side):
    """The side's proxy locator, or None: the one the hand's own constraint
    rides first, then the one tagged for the side."""
    control = _control(rig, side)
    for con in our_constraints(control) if control else []:
        proxy = proxy_for(con)
        if proxy:
            return proxy
    tag = "%s:%s" % (rig.namespace, side)
    for node in proxies():
        if cmds.getAttr(node + "." + PROXY_MARKER) == tag:
            return node
    return None


def orphan_proxies():
    """Proxies no constraint of ours points at any more - debris a bake
    left behind (the first build lost them behind a namespace colon).
    Pointed at = a target of our constraint (`proxy_for`), never only the
    stored UUID: a scene saved from a tab and opened again gives the proxy
    another UUID, and a proxy read as an orphan then was deleted with the
    hand still riding it - Maya took the constraint along and the hidden
    IK control stayed hidden (2026-10-20)."""
    pointed = set()
    for con in cmds.ls(type="parentConstraint", long=True) or []:
        if cmds.attributeQuery(MARKER, node=con, exists=True):
            proxy = proxy_for(con)
            if proxy:
                pointed.add(proxy)
    return [node for node in proxies() if node not in pointed]


def sweep_orphans():
    """Delete the orphan proxies. Returns how many. Called at the front of
    every Apply and BakeAcross, never from a refresh."""
    orphans = orphan_proxies()
    for node in orphans:
        if cmds.objExists(node):
            cmds.delete(node)
    return len(orphans)


def proxy_for(constraint):
    """The proxy our constraint points at, or None: its target carrying our
    proxy mark (a connection survives a save and a re-import), else the
    node of the UUID the mark stored."""
    try:
        targets = cmds.parentConstraint(constraint, query=True, targetList=True) or []
    except (RuntimeError, ValueError):
        targets = []
    for target in targets:
        found = cmds.ls(target, long=True) or []
        if found and cmds.attributeQuery(PROXY_MARKER, node=found[0], exists=True):
            return found[0]
    uuid = cmds.getAttr(constraint + "." + MARKER)
    found = cmds.ls(uuid, long=True) if uuid else []
    return found[0] if found else None


def _make_proxy(name, parent, tag):
    """A locator INSIDE `parent`, marked with `tag`. The one place this
    module re-parents anything - and it is our own locator."""
    proxy = cmds.spaceLocator(name=name)[0]
    cmds.setAttr(proxy + ".localScale", PROXY_SCALE, PROXY_SCALE, PROXY_SCALE,
                 type="double3")
    proxy = cmds.parent(proxy, parent, relative=True)[0]
    proxy = cmds.ls(proxy, long=True)[0]
    cmds.addAttr(proxy, longName=PROXY_MARKER, dataType="string")
    cmds.setAttr(proxy + "." + PROXY_MARKER, tag, type="string")
    return proxy


def _bake_onto(source, proxy, span):
    """The source's world track onto the proxy's channels (in its parent's
    space), then the still channels un-keyed."""
    temporary = cmds.parentConstraint(source, proxy, maintainOffset=False)[0]
    maya_timewarp.call(cmds.bakeResults, [proxy], attribute=list(CHANNELS),
                     time=(span[0], span[1]), simulation=True, sampleBy=1)
    cmds.delete(temporary)
    for channel in CHANNELS:
        plug = proxy + "." + channel
        values = cmds.keyframe(plug, query=True, valueChange=True) or []
        if values and is_constant(values):
            value = values[0]
            cmds.cutKey(plug, clear=True)
            cmds.setAttr(plug, value)


def _set_visible(node, visible):
    """Best effort: a visibility channel may be locked or driven."""
    try:
        cmds.setAttr(node + ".visibility", bool(visible))
        return True
    except RuntimeError:
        return False


def attach_to_proxy(obj, parent, span, name, tag):
    """`obj` rides a proxy inside `parent`: the proxy created and baked from
    the object's own world track, the object's keys cut and its pose written
    back, the object constrained to the proxy with no offset, hidden (the
    animator's ask - the constrained control only gets in the way of the
    proxy), our mark and its old visibility on the constraint."""
    now = cmds.currentTime(query=True)
    proxy = _make_proxy(name, parent, tag)
    _bake_onto(obj, proxy, span)
    values = _values_now(obj, now)
    cmds.cutKey(obj, attribute=list(CHANNELS), clear=True)
    for channel, value in values.items():
        cmds.setAttr(obj + "." + channel, value)
    con = cmds.parentConstraint(proxy, obj, maintainOffset=False)[0]
    con = cmds.ls(con, long=True)[0]
    cmds.addAttr(con, longName=MARKER, dataType="string")
    cmds.setAttr(con + "." + MARKER, cmds.ls(proxy, uuid=True)[0], type="string")
    cmds.addAttr(con, longName=HIDDEN_VIS, attributeType="short")
    cmds.setAttr(con + "." + HIDDEN_VIS, int(bool(cmds.getAttr(obj + ".visibility"))))
    _set_visible(obj, False)
    return proxy, con


def release_refusal(obj):
    """'' or why `obj` cannot leave its proxy: on animation layers it is keyed
    onto the active layer, which must take exact final values (`layered`)."""
    if not obj or not our_constraints(obj) or not layered.is_layered(obj):
        return ""
    layer, refusal = layered.target()
    return refusal or layered.check_target(layer, knotplan.CHANNELS)


def detach_from_proxy(obj, span):
    """Bake `obj` where its proxy carried it, drop our constraint, delete the
    proxy, show the object again. Returns the number of proxies removed.

    On animation layers (2026-10-21) it is not baked: `bakeResults` lands in the
    layers' blend node, and a hand on an additive layer came off the dagger 33 cm
    away. What it shows is read on every frame and keyed onto the active layer as
    final values, as Tools' re-parent does (`layered`); the other layers kept."""
    cons = our_constraints(obj)
    if not cons:
        return 0
    stacked = layered.is_layered(obj)
    if stacked:
        layer, _refusal = layered.target()
        first, last = int(math.floor(span[0])), int(math.ceil(span[1]))
        shown = layered.read([obj], knotplan.CHANNELS, range(first, last + 1))[obj]
    else:
        maya_timewarp.call(cmds.bakeResults, [obj], attribute=list(CHANNELS),
                           time=(span[0], span[1]), simulation=True, sampleBy=1,
                           preserveOutsideKeys=True)
    removed = 0
    visible = True
    for con in cons:
        proxy = proxy_for(con)
        if cmds.attributeQuery(HIDDEN_VIS, node=con, exists=True):
            visible = bool(cmds.getAttr(con + "." + HIDDEN_VIS))
        if cmds.objExists(con):
            cmds.delete(con)
        if proxy and cmds.objExists(proxy):
            cmds.delete(proxy)
            removed += 1
    if stacked:
        layered.key_shown(obj, knotplan.CHANNELS, first, last, shown, layer)
    _set_visible(obj, visible)
    return removed


def _follow(rig, side, target, span):
    """The hand's IK control onto a proxy inside the weapon. An arm not in
    IK over the whole take is switched first, keeping what it shows (before
    2026-09-30 the blend was only set to 10 over whatever the IK held, and
    an FK arm edited after the retarget jumped). On every frame, not only
    the keys (2026-10-08): the proxy is baked on every frame anyway, and
    between keys an IK hand would take its own path. Returns the switch's
    note, or ''."""
    arm = _not_ik(rig, side)
    note = fkik.switch(arm, fkik.IK, _whole(arm), every_frame=True) if arm else ""
    attach_to_proxy(_control(rig, side), target, span,
                    maya_rigs.node(rig, PROXY_NAME.format(side)),
                    "%s:%s" % (rig.namespace, side))
    return note


def _release(rig, side, span):
    """The hand baked where its proxy carried it, constraint and proxy gone."""
    return detach_from_proxy(_control(rig, side), span)


def _drive_bone(weapon, bone):
    """The drive bone onto the weapon, no offset: the export socket sits ON
    the weapon wherever the animator put it. Keys cut first (trap 37).

    ON the weapon's socket, that is: a model standing in a frame of its own
    (`bonedrive.FRAME_ROTATE`, the Creep Sword's 45) is turned against the
    bone by exactly that frame at zero grip, so the constraint's target
    offset undoes it -- the bone takes the weapon's world as the weapon's
    old bone did. The identity for every other weapon. `bonedrive.drive_socket`
    since 2026-09-29 - the floor drives its bone the same way."""
    return bonedrive.drive_socket(weapon, bone)


def _span(weapon, controls=()):
    """Playback range, the weapon's keys and the controls' keys, whole frames."""
    keys = list(cmds.keyframe(weapon, query=True, timeChange=True) or []) if weapon else []
    for control in controls:
        if control:
            keys.extend(cmds.keyframe(control, query=True, timeChange=True) or [])
    return union_range((cmds.playbackOptions(query=True, min=True),
                        cmds.playbackOptions(query=True, max=True)), keys)


def apply(wanted, rig=None, weapon=None):
    """Bring `weapon` (the chosen one without it) from the scheme it stands
    in to `wanted`.

    Returns the status text; refusals happen before anything moves - the
    other weapon's included (`blocked`).
    """
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    bones = bones_of(rig)
    weapons = weapons_of(rig, bones)
    weapon = weapon or chosen_weapon(rig, bones, weapons)
    if not weapon:
        return NO_WEAPON
    if cmds.objExists(maya_rigs.node(rig, "MoCapConstraints")):
        return RETARGETING
    current = read_scheme(rig, bones, weapon)
    steps = plan(current, wanted)
    if not steps:
        return NOTHING_TO_DO
    for other in [w for w in weapons if not _same(w, weapon)]:
        taken = (None if weaponspace.holding_hand(other)
                 else driven_side(rig, bones, other))
        text = blocked(current, wanted, read_scheme(rig, bones, other),
                       weapon_label(other), taken)
        if text:
            return text
    for step, side in steps:
        if step == "hang" and not (bones[side][0] and bones[side][1]):
            return "%s: no %s bone (or its hand) on this rig" % (
                SIDE_LABEL[side], WEAPON_BONE[side])
        if step == "release":
            text = release_refusal(_control(rig, side))
            if text:
                return "%s: %s" % (SIDE_LABEL[side], text)
        if step == "follow":
            if not _control(rig, side):
                return "%s: %s not found in %s" % (SIDE_LABEL[side],
                                                   IK_CONTROL.format(side),
                                                   maya_rigs.label(rig))
            arm = _not_ik(rig, side)
            text = world_refusal(rig, side) or (
                fkik.refusal(arm, fkik.IK, _whole(arm)) if arm else "")
            if text:
                return text
    if any(step in ("lift", "hang") for step, _ in steps):
        gate = overrig.mel_gate()
        if gate:
            return gate

    uuid = cmds.ls(weapon, uuid=True)[0]
    notes = []
    # a parent change in Aim Mode (2026-10-21, asked: automatically): Default, the steps, Aim
    # Mode again - the weapon's own motion re-baked by the parent change is what the aim takes
    aimed = weaponaim.is_aimed(weapon) and any(step in ("lift", "hang") for step, _ in steps)
    #  and the same for Override (2026-11-02): the mode's base IS the weapon's own
    #  track, which a lift or a hang re-bakes, so Default first and the settings again
    #  after - and the hands that go onto the weapon then take its un-swayed track
    over = (weaponoverride.state(weapon)
            if any(step in ("lift", "hang") for step, _ in steps) else None)
    cmds.undoInfo(openChunk=True, chunkName="Connections: apply")
    try:
        if over is not None:
            weaponoverride.leave(weapon)
            weapon = cmds.ls(uuid, long=True)[0]
        if aimed:
            weaponaim.leave(weapon)
            weapon = cmds.ls(uuid, long=True)[0]
        if not weaponaim.is_aimed(weapon):
            # a rotate an older Default left non-keyable (aimcore.hold_rotate): OverRig's
            # parent_in / _out re-bake keyable channels only, so the hang left the weapon
            # where it was and the line said "applied" (2026-11-24)
            aimcore.release_rotate(weapon)
        sweep_orphans()
        span = _span(weapon, [_control(rig, side) for side in SIDES])
        for step, side in steps:
            weapon = cmds.ls(uuid, long=True)[0]
            if step == "release":
                _release(rig, side, span)
            elif step == "lift":
                was = (cmds.listRelatives(weapon, parent=True, fullPath=True) or [None])[0]
                overrig.parent_out(weapon)
                weaponspace.prune(was)
                # out of the hand, still the character's: into its group (2026-10-02), an
                # identity parent, so the track parent_out baked in world is unchanged
                from maya_scenesetup import chargroup
                chargroup.park(cmds.ls(uuid, long=True)[0], rig)
            elif step == "hang":
                hand, bone = bones[side]
                # into the space that follows the hand -- the skeleton holds
                # bones only; parent_in re-bakes the track into its space,
                # which stands exactly where the hand does
                was = (cmds.listRelatives(weapon, parent=True, fullPath=True) or [None])[0]
                overrig.parent_in(weapon, weaponspace.ensure_space(hand))
                weaponspace.prune(was)
                weapon = cmds.ls(uuid, long=True)[0]
                if driven_side(rig, bones, weapon) != side:
                    was = driven_side(rig, bones, weapon)
                    if was:
                        bonedrive.unlink(bones[was][1])
                    _drive_bone(weapon, bone)
                # In a hand the bone's truth is the weapon's motion: a track
                # a floor drop parked on it no longer belongs to anybody.
                bonedrive.drop_park(weapon)
            elif step == "follow":
                note = _follow(rig, side, attach.model_root(weapon), span)
                if note:
                    notes.append(note)
        weapon = cmds.ls(uuid, long=True)[0]
        if aimed:
            again = weaponaim.enter(weapon)
            notes.append("Aim Mode kept" if " in Aim Mode" in again else again)
        if over is not None:
            again = weaponoverride.enter(weapon, weaponoverride.chest_of(rig), over)
            notes.append("Override kept" if " on " in again else again)
        return applied_message(steps, read_scheme(rig, bones, weapon)) + \
            "".join(" | " + note for note in notes)
    finally:
        cmds.undoInfo(closeChunk=True)


def across_plan(paths):
    """(parent, children) for BakeAcross from the selection in order, or
    (None, refusal). The LAST selected is the parent, everything before it
    rides. Pure."""
    paths = list(paths)
    if len(paths) < 2:
        return None, "select the objects to attach, then the parent LAST (two or more)"
    parent, children = paths[-1], paths[:-1]
    for child in children:
        if child == parent or parent.startswith(child + "|"):
            return None, "%s is above the parent %s - a cycle" % (
                child.split("|")[-1], parent.split("|")[-1])
        if child.startswith(parent + "|"):
            return None, "%s is already inside %s" % (
                child.split("|")[-1], parent.split("|")[-1])
    return parent, children


def across_message(children, parent):
    return "BakeAcross: %d object(s) ride proxies inside %s (hidden; key the proxies)" % (
        len(children), parent.split("|")[-1])


def release_message(count, proxies):
    return "Released %d object(s), %d proxy(ies) removed, objects shown" % (count, proxies)


def _transforms(paths):
    """The selection as transform LONG paths, shapes resolved to their
    transforms, duplicates dropped. Long, or `across_plan`'s cycle check -
    a prefix test on paths - reads a short name as outside everything."""
    out = []
    for path in paths:
        found = cmds.ls(path, long=True) or []
        if not found:
            continue
        path = found[0]
        if cmds.objectType(path, isAType="transform"):
            out.append(path)
        else:
            parent = cmds.listRelatives(path, parent=True, fullPath=True) or []
            if parent and cmds.objectType(parent[0], isAType="transform"):
                out.append(parent[0])
    seen = []
    for path in out:
        if path not in seen:
            seen.append(path)
    return seen


def bake_across(selection=None):
    """The animator's ask: every selected object rides the LAST selected
    one through a proxy locator of its own - its track kept, keyable on
    the proxy - the way a following hand rides the weapon."""
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    parent, children = across_plan(_transforms(selection))
    if parent is None:
        return children
    for child in children:
        if our_constraints(child):
            return "%s already rides a proxy - Release it first" % child.split("|")[-1]
    keys = []
    for node in [parent] + children:
        keys.extend(cmds.keyframe(node, query=True, timeChange=True) or [])
    span = union_range((cmds.playbackOptions(query=True, min=True),
                        cmds.playbackOptions(query=True, max=True)), keys)
    cmds.undoInfo(openChunk=True, chunkName="BakeAcross")
    try:
        sweep_orphans()
        for child in children:
            attach_to_proxy(child, parent, span,
                            child.split("|")[-1].split(":")[-1] + "_proxy",
                            cmds.ls(child, uuid=True)[0])
        cmds.select(parent, replace=True)
        return across_message(children, parent)
    finally:
        cmds.undoInfo(closeChunk=True)


def release_across(selection=None):
    """Every selected object that rides one of our proxies is baked where
    the proxy carried it and freed; a selected PROXY frees its rider."""
    if selection is None:
        selection = cmds.ls(selection=True, long=True) or []
    riders = []
    for node in _transforms(selection):
        if our_constraints(node):
            riders.append(node)
        elif cmds.attributeQuery(PROXY_MARKER, node=node, exists=True):
            uuid = cmds.ls(node, uuid=True)[0]
            for con in cmds.ls(type="parentConstraint", long=True) or []:
                if cmds.attributeQuery(MARKER, node=con, exists=True) \
                        and cmds.getAttr(con + "." + MARKER) == uuid:
                    rider = (cmds.listRelatives(con, parent=True, fullPath=True) or [None])[0]
                    if rider and rider not in riders:
                        riders.append(rider)
    if not riders:
        return "nothing selected rides a proxy of ours"
    for node in riders:
        text = release_refusal(node)
        if text:
            return "%s: %s" % (node.split("|")[-1], text)
    keys = []
    for node in riders:
        keys.extend(cmds.keyframe(node, query=True, timeChange=True) or [])
        for con in our_constraints(node):
            proxy = proxy_for(con)
            if proxy:
                keys.extend(cmds.keyframe(proxy, query=True, timeChange=True) or [])
    span = union_range((cmds.playbackOptions(query=True, min=True),
                        cmds.playbackOptions(query=True, max=True)), keys)
    cmds.undoInfo(openChunk=True, chunkName="Release across")
    try:
        removed = 0
        for node in riders:
            removed += detach_from_proxy(node, span)
        cmds.select(riders, replace=True)
        return release_message(len(riders), removed)
    finally:
        cmds.undoInfo(closeChunk=True)


def connect(rig=None, sides=SIDES):
    """Both (or the given) hands follow the weapon standing in world - the
    hotkey's meaning; the panel goes through `apply`."""
    wanted = {"L": None, "R": None}
    for side in sides:
        wanted[side] = FOLLOWS
    return apply(wanted, rig=rig)


def disconnect(rig=None):
    """No hand follows the chosen weapon; it goes back into the hand whose
    bone it drives."""
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    weapon = weapon_of(rig)
    held = driven_side(rig, None, weapon) or "R"
    wanted = {"L": None, "R": None, held: HOLDS}
    return apply(wanted, rig=rig)


def _highlight():
    """The range highlighted on the time slider, or None (none in batch)."""
    try:
        return overrig.slider_selection()
    except Exception:                                        # noqa: BLE001
        return None


def switch_arm(side, mode, rig=None, highlight=None, world=False):
    """The arm on `side` to FK or IK (see `switch_limb`)."""
    return switch_limb(side, mode, rig=rig, highlight=highlight, kind=fkik.ARM, world=world)


def switch_spine(mode, rig=None, highlight=None):
    """The spine to FK or IK over the highlighted range, else the whole take,
    keeping what it shows (`fkikspine`). One undo chunk; refusals before anything
    moves."""
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    if cmds.objExists(maya_rigs.node(rig, "MoCapConstraints")):
        return RETARGETING
    sp, text = fkikspine.spine(rig)
    if sp is None:
        return text
    span = fkik.span_for(_highlight() if highlight is None else highlight or None,
                         fkikspine.whole_take(sp))
    text = fkikspine.refusal(sp, mode, span)
    if text:
        return text
    cmds.undoInfo(openChunk=True, chunkName="Connections: Spine to %s" % mode)
    try:
        return fkikspine.switch(sp, mode, span)
    finally:
        cmds.undoInfo(closeChunk=True)


def switch_limb(side, mode, rig=None, highlight=None, kind=fkik.ARM, world=False):
    """The arm (or, kind=LEG, the leg) on `side` to FK or IK over the highlighted
    range, else the whole take, keeping what it shows (`fkik.switch`). FK on a
    hand that rides a weapon releases it first (over the whole take - the link is
    the take's; arms only, a weapon is never on a leg). `highlight` overrides the
    slider (a verify has none). One undo chunk; refusals before anything moves.

    World (2026-10-28, `world`, the rows' W through `toggle_world`): IK puts the IK
    control on a world control (Tools' Double knot World) keyed on the switch's keys; FK
    takes the world control off after the switch (`ikworld`)."""
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    if cmds.objExists(maya_rigs.node(rig, "MoCapConstraints")):
        return RETARGETING
    # an arm asks for `limb(rig, side)` as it always has (the kind defaults to it)
    arm, text = fkik.limb(rig, side) if kind == fkik.ARM else fkik.limb(rig, side, kind)
    if arm is None:
        return text
    label = fkik.LABEL[kind].format(side)
    raw = _highlight() if highlight is None else highlight or None
    top = ikworld.limb_knot(arm)
    whole = fkik.whole_take(arm)
    if top:
        #  the world control's keys are the limb's too: the take reaches them
        times = ikworld.key_times(top)
        if times:
            whole = (min(whole[0], min(times)), max(whole[1], max(times)))
    span = fkik.span_for(raw, whole)
    rides = following(rig, side) if kind == fkik.ARM else None
    if rides and mode == fkik.IK:
        if fkik.mode_of(fkik.blend_values(arm)) == fkik.IK:
            return fkik.ALREADY % (label, "IK (it follows %s)" % weapon_label(rides))
        return "%s follows %s - set it Free first" % (ROW_LABEL[side],
                                                      weapon_label(rides))
    shown = fkik.mode_of(fkik.blend_values(arm))
    to_world = mode == fkik.IK and bool(world)
    if top and mode == fkik.IK:
        if shown != fkik.IK:
            return ikworld.LEFT_OVER % (label, arm.ik.split("|")[-1])
        if to_world:
            return ikworld.ALREADY % (label, top.split("|")[-1])
        return ikworld.IN_WORLD_IK % label
    if top and shown == fkik.FK:
        #  FK already: the world control drives an IK nobody sees - it only comes off
        cmds.undoInfo(openChunk=True, chunkName="Connections: %s world control off" % label)
        try:
            return "; ".join((fkik.ALREADY % (label, fkik.FK), ikworld.drop(top)))
        finally:
            cmds.undoInfo(closeChunk=True)
    switching = not (to_world and shown == fkik.IK)
    text = fkik.refusal(arm, mode, span) if switching else ""
    text = text or (release_refusal(_control(rig, side)) if rides else "")
    text = text or (ikworld.refusal(arm) if to_world else "")
    if text:
        return text
    plan = fkik.key_plan(arm, span) if to_world else None
    notes = []
    cmds.undoInfo(openChunk=True, chunkName="Connections: %s to %s%s" % (
        label, mode, " (world)" if to_world else ""))
    try:
        if rides:
            sweep_orphans()
            _release(rig, side, _span(rides, [_control(rig, s) for s in SIDES]))
            notes.append("%s released from %s" % (ROW_LABEL[side], weapon_label(rides)))
        if switching and top:
            notes.append(fkik.switch(arm, mode, span, extra=ikworld.nodes_of(top)))
        elif switching:
            notes.append(fkik.switch(arm, mode, span))
        if to_world:
            _frames, keys, tangents = plan
            frames = keys or [cmds.currentTime(query=True)]
            notes.append(ikworld.enter(arm, frames, tangents, raw))
        if top:
            notes.append(ikworld.drop(top))
        return "; ".join(notes)
    finally:
        cmds.undoInfo(closeChunk=True)


def toggle_world(side, rig=None, highlight=None, kind=fkik.ARM):
    """The rows' W (2026-10-28): a limb in world back into Main's space on its world control's
    keys (`ikworld.leave`); a world control left on an IK nobody sees taken off; else the limb
    to IK on a world control (`switch_limb(..., world=True)`). One undo chunk."""
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    if cmds.objExists(maya_rigs.node(rig, "MoCapConstraints")):
        return RETARGETING
    arm, text = fkik.limb(rig, side) if kind == fkik.ARM else fkik.limb(rig, side, kind)
    if arm is None:
        return text
    top = ikworld.limb_knot(arm)
    if not top:
        return switch_limb(side, fkik.IK, rig=rig, highlight=highlight, kind=kind, world=True)
    label = fkik.LABEL[kind].format(side)
    cmds.undoInfo(openChunk=True, chunkName="Connections: %s out of world" % label)
    try:
        if fkik.mode_of(fkik.blend_values(arm)) != fkik.IK:
            return ikworld.drop(top)
        return ikworld.leave(arm, top)
    finally:
        cmds.undoInfo(closeChunk=True)


def world_refusal(rig, side):
    """Why the hand on `side` cannot follow a weapon for being IK in world, or ''."""
    if ikworld.knot_of(_control(rig, side)):
        return ikworld.IN_WORLD % fkik.LABEL[fkik.ARM].format(side)
    return ""


# ------------------------------------------------------------------ panel

def _status(text):
    """The card's status line - and the hub's message line too (2026-10-08):
    the skin hides the card's own line and shows what `hubstyle.tell` carries;
    the classic hub listens to nothing and keeps the line in the card."""
    if cmds.control(STATUS, exists=True):
        cmds.text(STATUS, edit=True, label=text)
        hubstyle.tell(STATUS, text)
    return text


def _run(action):
    """Failures belong on the status line, not in the Script Editor."""
    try:
        return _status(action())
    except Exception:                                        # noqa: BLE001
        _status(traceback.format_exc().strip().splitlines()[-1])
        raise
    finally:
        _refresh_cards()


#  ------------------------------------------------- pick, then press

def rig_key(rig):
    """Do not inherit pending changes when a new rig reuses a namespace."""
    if rig is None:
        return None
    main = getattr(rig, "main", None)
    if main:
        ids = cmds.ls(main, uuid=True) or []
        if len(ids) == 1:
            return ids[0]
    return getattr(rig, "namespace", "")


def picks(rig=None):
    """What is picked on `rig` and not applied (2026-10-29). Reading drops
    every other rig's picks: a pick belongs to the character it was made on."""
    if rig is None:
        rig, _refusal = maya_rigs.current_rig()
    key = rig_key(rig)
    if key is None:
        return {}
    pending.only(key)
    return pending.for_rig(key)


def remember(rig, chosen):
    """Keep `chosen` as this rig's picks, and paint the card for them."""
    key = rig_key(rig)
    if key is None:
        return {}
    out = pending.set_for(key, chosen)
    _paint_counts(out)
    return out


def _states(rig, keys):
    """What the scene shows for `keys`, by pick key - the one reader a press
    settles against. Only the families the keys belong to are read: a limb's
    press must not read the spine, the weapon or the camera."""
    out = {}
    limbs = {}
    for key in keys:
        if key.startswith(pending.LIMB) or key.startswith(pending.WORLD):
            _prefix, kind, side = key.split(":")
            if kind not in limbs:
                worlds = []
                limbs[kind] = (_limb_modes(rig, kind, worlds), worlds)
            modes, worlds = limbs[kind]
            out[key] = (side in worlds if key.startswith(pending.WORLD)
                        else modes.get(side))
        elif key == pending.SPINE:
            out[key] = _spine_state(rig)[0]
        elif key.startswith(pending.PARENT):
            if "parents" not in limbs:
                limbs["parents"] = menus_from_scheme(read_scheme(rig))
            out[key] = limbs["parents"].get(key.split(":")[1])
        elif key == pending.AIM:
            weapon = weapon_of(rig)
            out[key] = bool(weapon) and weaponaim.is_aimed(weapon)
        elif key == pending.OVERRIDE:
            weapon = weapon_of(rig)
            out[key] = weaponoverride.state_value(
                weaponoverride.state(weapon) if weapon else None, card_settings())
        elif key in (pending.CAMERA, pending.CAMERA_POSITION,
                     pending.CAMERA_AIM):
            if "camera" not in limbs:
                limbs["camera"] = _camera_state()
            choice, position, aimed = limbs["camera"]
            out[key] = {pending.CAMERA: choice,
                        pending.CAMERA_POSITION: position,
                        pending.CAMERA_AIM: aimed}[key]
    return out


def _settled(rig, chosen, *keys):
    """`chosen` after a press: the picks in `keys` (or all of them) re-read
    against the scene - one that came true drops, one a refusal left standing
    stays. Nothing here reads a refusal's text."""
    out = dict(chosen)
    asked = keys or tuple(out)
    states = _states(rig, asked)
    for key in asked:
        if key in out and key in states:
            out = pending.record(out, key, out[key], states[key])
    return out


def _light(name, state):
    """The skin's state of control `name` (maya_hubqt.set_state): a picked
    segment or chip "want", a row's check "wait". Nothing without Maya's UI -
    the one place this module reaches Qt."""
    try:
        import maya_hubqt
        if maya_hubqt.available():
            maya_hubqt.set_state(name, state)
    except Exception:                                        # noqa: BLE001
        pass


def _paint_counts(chosen):
    """Each tab's Apply all reads what it would bake: «Apply all · 2»."""
    for tab, name in APPLY_ALL.items():
        if not cmds.control(name, exists=True):
            continue
        number = pending.count(pending.of_tab(chosen, tab))
        cmds.button(name, edit=True,
                    label=APPLY_LABEL if not number
                    else "%s · %d" % (APPLY_LABEL, number))


def _picked_text(chosen):
    """What the status says while picks stand."""
    if not chosen:
        return ""
    return "Picked: %s. Press the row's check, or Apply all." % pending.text(
        chosen)


def _refresh_cards():
    """Every standing card re-read - the hub's and each popup copy's
    (2026-10-13): a press in one changes what the others show, and a press
    changes no selection, so their selection jobs would not tell them. Only
    the pressed card's own failure is raised."""
    own = hubcopy.current()
    for scope in [None] + hubcopy.instances(HUB_SECTION):
        try:
            with hubcopy.entered(scope):
                refresh()
        except Exception:                                    # noqa: BLE001
            if scope is own:
                raise


def header_text(rig, weapon, scheme, others="", arms=""):
    """The header line; `others` says where the other weapon is, `arms`
    which arm is mixed FK/IK. Pure."""
    if rig is None:
        return "no rig in the scene"
    tail = "; " + arms if arms else ""
    if not weapon:
        return "%s: no weapon - Weapons > Add first%s" % (maya_rigs.label(rig), tail)
    text = "%s: %s - %s" % (maya_rigs.label(rig), weapon.split("|")[-1],
                            describe(scheme))
    return text + ("; also " + others if others else "") + tail


def arms_text(modes, kind=fkik.ARM):
    """«Arm_R mixed FK/IK» for each limb of `kind` whose blend is keyed between
    the two ({side: mode or None}, a limb the rig lacks left out). Pure."""
    mixed = [fkik.LABEL[kind].format(side) for side in ("R", "L")
             if side in modes and modes[side] is None]
    return ", ".join(mixed) + " mixed FK/IK (keyed)" if mixed else ""


def fkik_box(side, mode, kind=fkik.ARM):
    """The check box of `side` in `mode` for the limb `kind`."""
    return (FKIK_BOX_LEG if kind == fkik.LEG else FKIK_BOX).format(side, mode)


def where_text(label, scheme):
    """«Dagger 01 in the left hand» - the other weapon, for the header. Pure."""
    held = master(scheme)
    return "%s in the %s" % (label, SIDE_LABEL[held]) if held else \
        "%s in world" % label


def chooser_segment(index):
    """The chooser's segment `index` (0, 1)."""
    return "{0}_{1}".format(CHOOSER, index)


def _side_of(rig, bones, weapon):
    """The hand `weapon` hangs in, else the side whose bone it drives."""
    holder = weaponspace.holding_hand(weapon)
    for side in SIDES:
        if holder and _same(holder, bones[side][0]):
            return side
    return driven_side(rig, bones, weapon)


def _set_chooser(weapons, chosen, sides=()):
    """The chooser's two segments: the weapons' labels (`sides` names each
    one's hand, for two of one kind), an empty slot "-" and disabled, the
    chosen one selected. Its row is shown only while two weapons stand
    (2026-10-08, the compact hub: one weapon has nothing to choose)."""
    sides = list(sides) + [None] * (len(weapons) - len(sides))
    labels = labels_for([(weapon_label(weapon), side)
                         for weapon, side in zip(weapons[:2], sides)])
    for index in (0, 1):
        name = chooser_segment(index)
        if not cmds.iconTextRadioButton(name, exists=True):
            continue
        present = index < len(labels)
        cmds.iconTextRadioButton(name, edit=True,
                                 label=labels[index] if present else NO_SLOT,
                                 enable=present)
        if present and _same(weapons[index], chosen):
            cmds.iconTextRadioButton(name, edit=True, select=True)
    try:
        cmds.rowLayout(CHOOSER_ROW, edit=True, manage=len(labels) > 1)
    except (RuntimeError, TypeError, ValueError):
        pass


def _chooser_picked(index):
    """A chooser segment's onCommand: that weapon, by UUID, then re-read."""
    def go(*_args):
        rig, _refusal = maya_rigs.current_rig()
        weapons = weapons_of(rig) if rig else []
        if index < len(weapons):
            _PICKED["uuid"] = cmds.ls(weapons[index], uuid=True)[0]
            #  the pick holds while the selection stays as it is now
            _PICKED["selection"] = cmds.ls(selection=True, long=True) or []
        refresh()
    return go


def segment_name(row, choice):
    """The segment button of `choice` in `row`'s collection. Pure."""
    return "{0}_{1}".format(MENU[row], choice)


def menus():
    """What the three rows say now: each row's selected segment, the row's
    first choice when none is (a collection answers nothing before a pick).

    The three parents were dropdowns until 2026-09-28; since the skin they
    are segments (`iconTextRadioCollection` named MENU[row]) - the values
    and every pure function over them unchanged."""
    out = {}
    for row, choices in _ROWS:
        chosen = cmds.iconTextRadioCollection(MENU[row], query=True,
                                              select=True) or ""
        chosen = chosen.split("|")[-1]
        out[row] = next((c for c in choices
                         if _made_leaf(segment_name(row, c)) == chosen),
                        choices[0])
    return out


def _made_leaf(name):
    """The leaf a segment answers to in a collection's query: in a popup copy
    the name it was made as, prefixed (2026-10-13: compared with the plain
    name, every row of a copy read its first choice - a pick snapped back to
    Free / World and Apply asked for nothing)."""
    return hubcopy.resolve(name).split("|")[-1]


_MENU_QUIET = {"on": False}


def _set_menus(values, chosen=None):
    """Select each row's segment - what the SCENE shows - then the pending
    overlay (2026-10-29): `want` on the row's pick, `wait` on its check. Quiet:
    a segment's onCommand must not fire from here (trap 116) - it would record
    a pick of its own and call this again from inside itself."""
    chosen = picks() if chosen is None else chosen
    _MENU_QUIET["on"] = True
    try:
        for row, value in values.items():
            name = segment_name(row, value)
            if cmds.iconTextRadioButton(name, exists=True):
                cmds.iconTextRadioButton(name, edit=True, select=True)
    finally:
        _MENU_QUIET["on"] = False
    for row, choices in _ROWS:
        wanted = chosen.get(pending.parent_key(row))
        for choice in choices:
            name = segment_name(row, choice)
            if cmds.iconTextRadioButton(name, exists=True):
                _light(name, "want" if wanted == choice else "")
        check = ROW_APPLY.format(row)
        if cmds.control(check, exists=True):
            _light(check, "wait" if wanted is not None else "")
    #  the 2H chip (2026-11-02) shows what the card asks for - the scene's menus with
    #  the picks on top - and draws `want` when the picks change it
    if cmds.checkBox(TWO_HANDS_CHIP, exists=True):
        wants = two_hands_state(scheme_from_menus(menus_after(values, chosen)))
        cmds.checkBox(TWO_HANDS_CHIP, edit=True, value=wants)
        _light(TWO_HANDS_CHIP,
               "want" if wants != two_hands_state(scheme_from_menus(values)) else "")


def wanted_menus(rig):
    """The three rows as a press would set them: the scene's, with the picks on
    top (2026-10-29 - the collections keep showing the scene)."""
    out = menus()
    chosen = picks(rig)
    for row, _choices in _ROWS:
        value = chosen.get(pending.parent_key(row))
        if value is not None:
            out[row] = value
    return out


def aim_segment(choice):
    return AIM_SEGMENT.format(choice)


def _set_aim(aimed, chosen=None):
    """Light the aim's state (Aim Mode or Default), then its pick."""
    chosen = picks() if chosen is None else chosen
    wanted = chosen.get(pending.AIM)
    _MENU_QUIET["on"] = True
    try:
        name = aim_segment(AIM_ON if aimed else DEFAULT_AIM)
        if cmds.iconTextRadioButton(name, exists=True):
            cmds.iconTextRadioButton(name, edit=True, select=True)
    finally:
        _MENU_QUIET["on"] = False
    for choice in (DEFAULT_AIM, AIM_ON):
        name = aim_segment(choice)
        if cmds.iconTextRadioButton(name, exists=True):
            _light(name, "want" if wanted is not None
                   and wanted == (choice == AIM_ON) else "")
    if cmds.control(AIM_APPLY, exists=True):
        _light(AIM_APPLY, "wait" if wanted is not None else "")


def _override_number(key, default):
    """A remembered number: the card's field while it stands (and remembered), else the
    optionVar, else `default` - the Tools card's rule, so a hotkey row and a press
    work with the card closed."""
    name, var = OVERRIDE_FIELD[key], OVERRIDE_VAR[key]
    if cmds.floatField(name, exists=True):
        value = float(cmds.floatField(name, query=True, value=True))
        cmds.optionVar(floatValue=(var, value))
        return value
    if cmds.optionVar(exists=var):
        return float(cmds.optionVar(query=var))
    return default


def card_settings():
    """The three numbers the card (or the memory) holds."""
    return weaponoverride.Settings(
        *[_override_number(key, getattr(weaponoverride.DEFAULTS, key))
          for key in OVERRIDE_KEYS])


def _set_override(standing, chosen=None):
    """Light the mode's state - the chip ticked and the fields filled from the settings
    STANDING on the weapon - then its pick. The fields are left alone with the mode off:
    they are the numbers the next press will use, and a refresh must never discard what
    the animator has just typed (the swatch lesson, `maya_scenesetup.window`)."""
    chosen = picks() if chosen is None else chosen
    wanted = chosen.get(pending.OVERRIDE)
    if cmds.checkBox(OVERRIDE_CHIP, exists=True):
        cmds.checkBox(OVERRIDE_CHIP, edit=True,
                      value=bool(wanted[0]) if wanted is not None
                      else standing is not None)
        _light(OVERRIDE_CHIP, "want" if wanted is not None else "")
    if standing is not None:
        for key, value in zip(OVERRIDE_KEYS, standing):
            name = OVERRIDE_FIELD[key]
            if cmds.floatField(name, exists=True):
                cmds.floatField(name, edit=True, value=value)
                cmds.optionVar(floatValue=(OVERRIDE_VAR[key], float(value)))
    if cmds.control(OVERRIDE_APPLY, exists=True):
        _light(OVERRIDE_APPLY, "wait" if wanted is not None else "")


def refresh(*_args):
    """Re-read the scene into the header and the rows: after a press what IS is
    what the segments show - and then the picks that have not been applied are
    laid on top (2026-10-29), read ONCE here and handed to every painter. The
    read also drops another rig's picks, so selecting a second character leaves
    its own picks behind."""
    if not cmds.control(HEADER, exists=True):
        return ""
    rig, _refusal = maya_rigs.current_rig()
    chosen = picks(rig)
    bones = bones_of(rig) if rig else None
    weapons = weapons_of(rig, bones) if rig else []
    weapon = chosen_weapon(rig, bones, weapons) if rig else None
    scheme = read_scheme(rig, bones, weapon) if weapon else {"L": None, "R": None}
    _set_chooser(weapons, weapon, [_side_of(rig, bones, w) for w in weapons])
    _set_menus(menus_from_scheme(scheme), chosen)
    worlds = {fkik.ARM: [], fkik.LEG: []}
    modes = _limb_modes(rig, fkik.ARM, worlds[fkik.ARM])
    _set_fkik(modes, worlds=worlds[fkik.ARM], chosen=chosen)
    leg_modes = _limb_modes(rig, fkik.LEG, worlds[fkik.LEG])
    _set_fkik(leg_modes, fkik.LEG, worlds[fkik.LEG], chosen)
    spine_mode, spine_mixed = _spine_state(rig)
    _set_spine(spine_mode, chosen)
    others = "; ".join(where_text(weapon_label(w), read_scheme(rig, bones, w))
                       for w in weapons if not _same(w, weapon))
    mixed = ", ".join(part for part in (arms_text(modes), arms_text(leg_modes, fkik.LEG),
                                        "Spine mixed FK/IK (keyed)" if spine_mixed else "")
                      if part)
    text = header_text(rig, weapon, scheme, others, mixed)
    aimed = bool(weapon) and weaponaim.is_aimed(weapon)
    _set_aim(aimed, chosen)
    if aimed:
        text += " - Aim Mode"
    standing = weaponoverride.state(weapon) if weapon else None
    _set_override(standing, chosen)
    if standing is not None:
        text += " - Override %g / %g / %g ms" % tuple(standing)
    if current_tab() == "camera":
        choice, position, aimed = _camera_state()
        _set_camera(choice, position, aimed, chosen)
        text = camera_text(choice, position, aimed)
    _paint_counts(chosen)
    cmds.text(HEADER, edit=True, label=text)
    return text


def _arm_modes(rig):
    """{side: FK / IK / None (mixed)} for each arm the rig has."""
    return _limb_modes(rig, fkik.ARM)


def _spine_state(rig):
    """(FK / IK / None, mixed) for the spine: mixed when its blend is keyed
    between the two; (None, False) with no spine."""
    sp = fkikspine.spine(rig)[0] if rig else None
    if sp is None:
        return None, False
    mode = fkik.mode_of(fkik.blend_values(sp))
    return mode, mode is None


def _set_spine(mode, chosen=None):
    """Light the spine's mode, neither when mixed or missing (quiet, as the
    limbs), then its pick (2026-10-29: `want` on the picked box, `wait` on the
    row's check)."""
    chosen = picks() if chosen is None else chosen
    wanted = chosen.get(pending.SPINE)
    _FKIK_QUIET["on"] = True
    try:
        for m in fkik.MODES:
            name = FKIK_BOX_SPINE.format(m)
            if cmds.iconTextCheckBox(name, exists=True):
                cmds.iconTextCheckBox(name, edit=True, value=mode == m)
                _light(name, "want" if wanted == m else "")
    finally:
        _FKIK_QUIET["on"] = False
    if cmds.control(SPINE_APPLY, exists=True):
        _light(SPINE_APPLY, "wait" if wanted is not None else "")


def _limb_modes(rig, kind, worlds=None):
    """{side: FK / IK / None (mixed)} for each limb of `kind` the rig has; the
    sides of those in world appended to `worlds` (2026-10-28)."""
    modes = {}
    for side in SIDES:
        if not rig:
            break
        arm = (fkik.limb(rig, side) if kind == fkik.ARM else fkik.limb(rig, side, kind))[0]
        if arm:
            modes[side] = fkik.mode_of(fkik.blend_values(arm))
            if worlds is not None and ikworld.limb_knot(arm):
                worlds.append(side)
    return modes


_FKIK_QUIET = {"on": False}


def _set_fkik(modes, kind=fkik.ARM, worlds=(), chosen=None):
    """Light each limb's mode, neither when mixed or missing; its W while it is in
    world (`worlds` its sides). Then the pending overlay (2026-10-29): the picked
    box and chip carry the skin's `want`, the row's check "wait". Quiet: a box's
    own command must not fire from here (trap 116 - an edit ran a radio's
    onCommand in one hub build)."""
    chosen = picks() if chosen is None else chosen
    _FKIK_QUIET["on"] = True
    try:
        for side in SIDES:
            wanted_mode = chosen.get(pending.limb_key(kind, side))
            for mode in fkik.MODES:
                name = fkik_box(side, mode, kind)
                if cmds.iconTextCheckBox(name, exists=True):
                    cmds.iconTextCheckBox(name, edit=True,
                                          value=modes.get(side) == mode)
                    _light(name, "want" if wanted_mode == mode else "")
            box = W_BOX.format(kind, side)
            if cmds.checkBox(box, exists=True):
                wanted = chosen.get(pending.world_key(kind, side))
                cmds.checkBox(box, edit=True,
                              value=side in worlds if wanted is None else wanted)
                _light(box, "" if wanted is None else "want")
            check = LIMB_APPLY.format(kind, side)
            if cmds.control(check, exists=True):
                _light(check, "wait" if (
                    pending.limb_key(kind, side) in chosen
                    or pending.world_key(kind, side) in chosen) else "")
    finally:
        _FKIK_QUIET["on"] = False


def is_open():
    return bool(cmds.control(STATUS, exists=True))


#  what a standing card follows (2026-10-13, the animator: «статусы не
#  обновляются при выделении персонажа а только после применения скрипта»)
EVENTS = ("SelectionChanged", "Undo", "Redo")


def _card_key():
    scope = hubcopy.current()
    return "" if scope is None else scope.tag


def _on_scene_event(*_args):
    """A selection change, an undo or a redo: the card re-read. A failure goes
    on the status line, not into the Script Editor on every click."""
    try:
        refresh()
    except Exception:                                        # noqa: BLE001
        _status(traceback.format_exc().strip().splitlines()[-1])


def start():
    """This card's own jobs, parented to its status line (they die with the
    card). Per card: a popup copy's jobs die with the copy and leave the
    hub's (the 2026-10-09 rule)."""
    standing = set(scope.tag for scope in hubcopy.live())
    for key in [k for k in JOB if k and k not in standing]:
        del JOB[key]
    for old in JOB.pop(_card_key(), None) or ():
        try:
            if cmds.scriptJob(exists=old):
                cmds.scriptJob(kill=old, force=True)
        except Exception:                                    # noqa: BLE001
            pass
    import maya_hubqt
    #  a hidden card refreshes when it is next shown (2026-10-17, maya_hubqt.when_seen)
    job = maya_hubqt.seen_only(STATUS, _on_scene_event)
    JOB[_card_key()] = [cmds.scriptJob(event=[event, job], parent=STATUS) for event in EVENTS]


def show_window():
    """Open the SkeldarAnim hub on the Connections section."""
    import maya_hub
    return maya_hub.show(HUB_SECTION)


def _menu_changed(row):
    """A parent picked: a PICK, not a bake (2026-10-29). A cycle - the weapon
    in Hand_R while Hand_R follows it - is still fixed here (`resolve_menus`),
    and the fix is a pick too."""
    def go(*_args):
        if _MENU_QUIET["on"]:
            return None
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        #  the scene's state comes from the SCENE: the collection already holds
        #  the segment just pressed, which is the pick
        shown = menus_from_scheme(read_scheme(rig))
        given = menus()
        fixed, note = resolve_menus(given, row)
        chosen = pending.record(picks(rig), pending.parent_key(row),
                                fixed[row], shown[row])
        #  only the row pressed, and whatever the cycle fix CHANGED beside it:
        #  the other rows' collections are not the animator's answer
        for each in fixed:
            if each != row and fixed[each] != given[each]:
                chosen = pending.record(chosen, pending.parent_key(each),
                                        fixed[each], shown[each])
        chosen = remember(rig, chosen)
        _set_menus(shown, chosen)       # the state back in the collections
        text = _picked_text(chosen) or NOTHING_PICKED
        return _status((note + "; " + text) if note else text)
    return go


def _press_two_hands(value, *_args):
    """The 2H chip: both hands bound to the weapon - the two HAND rows' picks and
    nothing else (2026-11-02). A PICK.

    The picks are computed over what the CARD shows (the SCENE with the picks already
    on top - never the collections, which only mirror the scene once a refresh has
    run): so unticking drops the pick ticking made, rather than asking for a release
    the scene never needed."""
    if _MENU_QUIET["on"]:
        return None
    rig, refusal = maya_rigs.current_rig()
    if rig is None:
        return _status(refusal)
    shown = menus_from_scheme(read_scheme(rig))
    chosen = picks(rig)
    asked = two_hands_picks(scheme_from_menus(menus_after(shown, chosen)), bool(value))
    for side, choice in asked.items():
        chosen = pending.record(chosen, pending.parent_key(side), choice, shown[side])
    chosen = remember(rig, chosen)
    _set_menus(shown, chosen)
    return _status(_picked_text(chosen) or NOTHING_PICKED)


def _press_row(row):
    """A parent row's check: bake that link only, then settle its pick."""
    def go(*_args):
        def act():
            rig, refusal = maya_rigs.current_rig()
            if rig is None:
                return refusal
            chosen = picks(rig)
            wanted = wanted_for_row(read_scheme(rig), row, wanted_menus(rig)[row])
            text = apply(wanted, rig=rig)
            remember(rig, _settled(rig, chosen, pending.parent_key(row)))
            return text
        return _run(act)
    return go


def apply_weapon(rig, chosen):
    """The three parents, then the aim, then the override - the caller's one undo
    chunk. The override LAST: a parent change re-bakes the weapon's own track, which
    is the base the mode then reads (`apply` itself leaves and re-enters a standing
    one for the same reason)."""
    notes = []
    if any(key.startswith(pending.PARENT) for key in chosen):
        notes.append(apply(scheme_from_menus(wanted_menus(rig)), rig=rig))
    if pending.AIM in chosen:
        notes.append(aim_mode(rig=rig, on=chosen[pending.AIM]))
    if pending.OVERRIDE in chosen:
        value = chosen[pending.OVERRIDE]
        notes.append(override_mode(rig=rig, on=value[0],
                                   settings=weaponoverride.Settings(*value[1:4])))
    return "; ".join(n for n in notes if n) or NOTHING_PICKED


def _press_apply_all(*_args):
    """The Weapon tab's Apply all: its picks, one undo chunk."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = pending.of_tab(picks(rig), "weapon")
        if not chosen:
            return NOTHING_PICKED
        cmds.undoInfo(openChunk=True, chunkName="Connections: Apply all")
        try:
            return apply_weapon(rig, chosen)
        finally:
            cmds.undoInfo(closeChunk=True)
            remember(rig, _settled(rig, picks(rig)))
    return _run(act)


def _press_bake_across(*_args):
    return _run(lambda: bake_across())


def _press_release_across(*_args):
    return _run(lambda: release_across())


def _press_limb(side, mode, kind=fkik.ARM):
    """A mode pressed: a PICK, nothing baked (2026-10-29). FK drops a pending W
    - a limb in FK has no world control (`switch_limb` takes it off)."""
    def go(*_args):
        if _FKIK_QUIET["on"]:
            return None
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        worlds = []
        modes = _limb_modes(rig, kind, worlds)
        chosen = pending.record(picks(rig), pending.limb_key(kind, side),
                                mode, modes.get(side))
        if mode == fkik.FK:
            chosen = pending.without(chosen, pending.world_key(kind, side))
        chosen = remember(rig, chosen)
        _set_fkik(modes, kind, worlds, chosen)
        return _status(_picked_text(chosen) or NOTHING_PICKED)
    return go


def _press_world(side, kind=fkik.ARM):
    """The W chip: a pick. W means "the IK on a world control", so it asks for
    IK too where the limb is not IK yet."""
    def go(*_args):
        if _FKIK_QUIET["on"]:
            return None
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        worlds = []
        modes = _limb_modes(rig, kind, worlds)
        wanted = bool(cmds.checkBox(W_BOX.format(kind, side), query=True,
                                    value=True))
        chosen = pending.record(picks(rig), pending.world_key(kind, side),
                                wanted, side in worlds)
        if wanted:
            chosen = pending.record(chosen, pending.limb_key(kind, side),
                                    fkik.IK, modes.get(side))
        chosen = remember(rig, chosen)
        _set_fkik(modes, kind, worlds, chosen)
        return _status(_picked_text(chosen) or NOTHING_PICKED)
    return go


def apply_limb(rig, kind, side, chosen):
    """Bake what is picked on one limb: its mode and its W are one press."""
    mode = chosen.get(pending.limb_key(kind, side))
    world = chosen.get(pending.world_key(kind, side))
    if mode is None and world is None:
        return NOTHING_PICKED
    # Undo or another panel can satisfy part or all of a pick before Apply.
    worlds = []
    shown = _limb_modes(rig, kind, worlds).get(side)
    if mode is None or shown == mode:
        if world is not None and (side in worlds) != world:
            return toggle_world(side, rig=rig, kind=kind)
        if mode != fkik.FK or side not in worlds:
            return NOTHING_PICKED
        # Even when FK already shows, switch_limb removes a leftover IK world control.
    return switch_limb(side, mode, rig=rig, kind=kind, world=bool(world))


def _press_limb_apply(side, kind=fkik.ARM):
    """The row's check: bake that limb's pick, then settle it."""
    def go(*_args):
        def act():
            rig, refusal = maya_rigs.current_rig()
            if rig is None:
                return refusal
            chosen = picks(rig)
            text = apply_limb(rig, kind, side, chosen)
            remember(rig, _settled(rig, chosen,
                                   pending.limb_key(kind, side),
                                   pending.world_key(kind, side)))
            return text
        return _run(act)
    return go


def _press_spine(mode):
    """Either press of the spine's boxes is a PICK (quiet while lighting)."""
    def go(*_args):
        if _FKIK_QUIET["on"]:
            return None
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        shown = _spine_state(rig)[0]
        chosen = remember(rig, pending.record(picks(rig), pending.SPINE,
                                              mode, shown))
        _set_spine(shown, chosen)
        return _status(_picked_text(chosen) or NOTHING_PICKED)
    return go


def _press_spine_apply(*_args):
    """The spine's check: bake its pick, then settle it."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = picks(rig)
        mode = chosen.get(pending.SPINE)
        if mode is None:
            return NOTHING_PICKED
        text = switch_spine(mode, rig=rig)
        remember(rig, _settled(rig, chosen, pending.SPINE))
        return text
    return _run(act)


def apply_body(rig, chosen):
    """Every limb picked, then the spine - the caller's one undo chunk."""
    notes = []
    for kind in (fkik.ARM, fkik.LEG):
        for side in SIDES[::-1]:
            if (pending.limb_key(kind, side) in chosen
                    or pending.world_key(kind, side) in chosen):
                notes.append(apply_limb(rig, kind, side, chosen))
    if pending.SPINE in chosen:
        notes.append(switch_spine(chosen[pending.SPINE], rig=rig))
    return "; ".join(n for n in notes if n) or NOTHING_PICKED


def _press_apply_body(*_args):
    """The Body tab's Apply all: every pick in it, one undo chunk."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = pending.of_tab(picks(rig), "body")
        if not chosen:
            return NOTHING_PICKED
        cmds.undoInfo(openChunk=True, chunkName="Connections: Apply all")
        try:
            return apply_body(rig, chosen)
        finally:
            cmds.undoInfo(closeChunk=True)
            remember(rig, _settled(rig, picks(rig)))
    return _run(act)


def aim_mode(rig=None, weapon=None, on=True):
    """Aim Mode (`on`) or Default on the chosen weapon of the rig (2026-10-21,
    `weaponaim`). The status line."""
    from maya_tools import relink
    relink.heal_quietly()
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    if cmds.objExists(maya_rigs.node(rig, "MoCapConstraints")):
        return RETARGETING
    bones = bones_of(rig)
    weapon = weapon or chosen_weapon(rig, bones)
    if not weapon:
        return NO_WEAPON
    #  both write the weapon's rotation (2026-11-02): each refuses while the other
    #  stands. Default is still allowed - that is how a scene holding both (an older
    #  build, a hand edit) is untangled.
    if on and weaponoverride.is_overridden(weapon):
        return OVERRIDE_AIMED % weapon.split("|")[-1]
    return weaponaim.enter(weapon) if on else weaponaim.leave(weapon)


def camera_segment(choice):
    return "skeldarConnectionsCamera_" + choice


def camera_text(choice, position, aimed):
    """The Camera tab's state line. Pure."""
    if choice is None:
        return NO_CAMERA_TEXT
    return "Camera: %s%s%s" % (choice or "?", " (position)" if position else "",
                               " - Aim Mode" if aimed else "")


def _camera_bone():
    from maya_tools import firstperson
    return firstperson._selected_bone()


def _camera_control():
    """(the active character's camera control, refusal)."""
    bone, refusal = _camera_bone()
    if refusal:
        return None, refusal
    control = camera.control_for(bone)
    return (control, "") if control else (None, camera.NO_CONTROL % camera.leaf(bone))


def camera_parent(choice, position_only=False):
    """The camera's control under `choice` (2026-10-28), position only if asked. The line."""
    bone, refusal = _camera_bone()
    if refusal:
        return refusal
    return camera.set_parent(bone, choice, position_only)


def camera_aim(on=True):
    """Aim Mode (`on`) or Default on the active character's camera. The line."""
    control, refusal = _camera_control()
    if refusal:
        return refusal
    return cameraaim.enter(control) if on else cameraaim.leave(control)


def _camera_state():
    """(choice or None, position only, aimed) of the active character's camera."""
    try:
        control, refusal = _camera_control()
    except Exception:                                        # noqa: BLE001 - no scene to ask
        return None, False, False
    if refusal:
        return None, False, False
    return (camera.parent_choice(control) or "", camera.is_position_only(control),
            cameraaim.is_aimed(control))


def camera_aim_segment(choice):
    return CAMERA_AIM_SEGMENT.format(choice)


def _set_camera(choice, position, aimed=False, chosen=None):
    """The camera rows: the scene's state, then its picks (2026-10-29)."""
    chosen = picks() if chosen is None else chosen
    _MENU_QUIET["on"] = True
    try:
        if choice and cmds.iconTextRadioButton(camera_segment(choice),
                                               exists=True):
            cmds.iconTextRadioButton(camera_segment(choice), edit=True,
                                     select=True)
        name = camera_aim_segment(AIM_ON if aimed else DEFAULT_AIM)
        if cmds.iconTextRadioButton(name, exists=True):
            cmds.iconTextRadioButton(name, edit=True, select=True)
    finally:
        _MENU_QUIET["on"] = False
    wanted = chosen.get(pending.CAMERA)
    for each in camera.PARENTS:
        if cmds.iconTextRadioButton(camera_segment(each), exists=True):
            _light(camera_segment(each), "want" if wanted == each else "")
    if cmds.checkBox(CAMERA_POSITION, exists=True):
        picked = chosen.get(pending.CAMERA_POSITION)
        cmds.checkBox(CAMERA_POSITION, edit=True,
                      value=bool(position) if picked is None else picked)
        _light(CAMERA_POSITION, "" if picked is None else "want")
    if cmds.control(CAMERA_APPLY, exists=True):
        _light(CAMERA_APPLY, "wait" if (
            pending.CAMERA in chosen or pending.CAMERA_POSITION in chosen)
            else "")
    picked_aim = chosen.get(pending.CAMERA_AIM)
    for each in (DEFAULT_AIM, AIM_ON):
        name = camera_aim_segment(each)
        if cmds.iconTextRadioButton(name, exists=True):
            _light(name, "want" if picked_aim is not None
                   and picked_aim == (each == AIM_ON) else "")
    if cmds.control(CAMERA_AIM_APPLY, exists=True):
        _light(CAMERA_AIM_APPLY, "wait" if picked_aim is not None else "")


def wanted_camera(rig):
    """(parent, position only) as a press would set them: the scene's, with the
    picks on top."""
    choice, position, _aimed = _camera_state()
    chosen = picks(rig)
    return (chosen.get(pending.CAMERA, choice),
            bool(chosen.get(pending.CAMERA_POSITION, position)))


def _press_camera_pick(choice):
    """A camera parent picked: a PICK."""
    def go(*_args):
        if _MENU_QUIET["on"]:
            return None
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        shown, position, aimed = _camera_state()
        chosen = remember(rig, pending.record(picks(rig), pending.CAMERA,
                                              choice, shown))
        _set_camera(shown, position, aimed, chosen)
        return _status(_picked_text(chosen) or NOTHING_PICKED)
    return go


def _press_camera_position(*_args):
    """The Position only chip: a pick of the camera's one change."""
    if _MENU_QUIET["on"]:
        return None
    rig, refusal = maya_rigs.current_rig()
    if rig is None:
        return _status(refusal)
    shown, position, aimed = _camera_state()
    wanted = bool(cmds.checkBox(CAMERA_POSITION, query=True, value=True))
    chosen = remember(rig, pending.record(picks(rig), pending.CAMERA_POSITION,
                                          wanted, bool(position)))
    _set_camera(shown, position, aimed, chosen)
    return _status(_picked_text(chosen) or NOTHING_PICKED)


def _press_camera_parent(*_args):
    """The camera row's check: move the control as picked, then settle."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = picks(rig)
        if not (pending.CAMERA in chosen or pending.CAMERA_POSITION in chosen):
            return NOTHING_PICKED
        choice, position = wanted_camera(rig)
        text = camera_parent(choice, position)
        remember(rig, _settled(rig, chosen, pending.CAMERA,
                               pending.CAMERA_POSITION))
        return text
    return _run(act)


def _press_camera_aim_pick(choice):
    """The camera aim row's segment: a pick."""
    def go(*_args):
        if _MENU_QUIET["on"]:
            return None
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        shown, position, aimed = _camera_state()
        chosen = remember(rig, pending.record(picks(rig), pending.CAMERA_AIM,
                                              choice == AIM_ON, aimed))
        _set_camera(shown, position, aimed, chosen)
        return _status(_picked_text(chosen) or NOTHING_PICKED)
    return go


def _press_camera_aim_apply(*_args):
    """The camera aim row's check."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = picks(rig)
        wanted = chosen.get(pending.CAMERA_AIM)
        if wanted is None:
            return NOTHING_PICKED
        text = camera_aim(on=wanted)
        remember(rig, _settled(rig, chosen, pending.CAMERA_AIM))
        return text
    return _run(act)


def apply_camera(rig, chosen):
    """The camera's parent, then its aim - the caller's one undo chunk."""
    notes = []
    if pending.CAMERA in chosen or pending.CAMERA_POSITION in chosen:
        choice, position = wanted_camera(rig)
        notes.append(camera_parent(choice, position))
    if pending.CAMERA_AIM in chosen:
        notes.append(camera_aim(on=chosen[pending.CAMERA_AIM]))
    return "; ".join(n for n in notes if n) or NOTHING_PICKED


def _press_apply_camera(*_args):
    """The Camera tab's Apply all: its picks, one undo chunk."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = pending.of_tab(picks(rig), "camera")
        if not chosen:
            return NOTHING_PICKED
        cmds.undoInfo(openChunk=True, chunkName="Connections: Apply all")
        try:
            return apply_camera(rig, chosen)
        finally:
            cmds.undoInfo(closeChunk=True)
            remember(rig, _settled(rig, picks(rig)))
    return _run(act)


#  the hotkey rows (`connections.camera_aim` / `.camera_default`): at once
def _press_camera_aim_mode(*_args):
    return _run(lambda: camera_aim(True))


def _press_camera_default(*_args):
    return _run(lambda: camera_aim(False))


def current_tab():
    value = cmds.optionVar(query=TAB_OPTIONVAR) if cmds.optionVar(exists=TAB_OPTIONVAR) else ""
    return value if value in TAB_COLUMN else "body"


def tab_segment(tab):
    return "skeldarConnectionsTab_" + tab


_TAB_BUSY = [False]


def show_tab(tab):
    """Show the card's tab `tab` and hide the other (its column managed, its segment lit,
    remembered). Safe before the card is built - it only remembers."""
    if tab not in TAB_COLUMN or _TAB_BUSY[0]:
        return
    _TAB_BUSY[0] = True
    try:
        cmds.optionVar(stringValue=(TAB_OPTIONVAR, tab))
        for each, column in TAB_COLUMN.items():
            if cmds.columnLayout(column, exists=True):
                cmds.columnLayout(column, edit=True, manage=each == tab)
        segment = tab_segment(tab)
        if cmds.iconTextRadioButton(segment, exists=True):
            cmds.iconTextRadioButton(segment, edit=True, select=True)
        try:
            refresh()
        except Exception:                                    # noqa: BLE001 - the subtitle only
            pass
    finally:
        _TAB_BUSY[0] = False


def _tab_changed(tab):
    def go(*_args):
        show_tab(tab)
    return go


def _press_aim_pick(choice):
    """The aim row's segment: a PICK (2026-10-29)."""
    def go(*_args):
        if _MENU_QUIET["on"]:
            return None
        from maya_tools import relink
        relink.heal_quietly()
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return _status(refusal)
        weapon = weapon_of(rig)
        aimed = bool(weapon) and weaponaim.is_aimed(weapon)
        chosen = remember(rig, pending.record(picks(rig), pending.AIM,
                                              choice == AIM_ON, aimed))
        _set_aim(aimed, chosen)
        return _status(_picked_text(chosen) or NOTHING_PICKED)
    return go


def override_wanted_on(standing, chosen):
    """Whether the mode is wanted on, for a press that changes only a NUMBER: the
    pick's own answer while one stands, else the scene's. Pure - a field must never
    read the chip, whose painted value depends on a refresh having run."""
    wanted = chosen.get(pending.OVERRIDE)
    return bool(wanted[0]) if wanted is not None else standing is not None


def _record_override(on):
    """The Override pick for `on` with the card's numbers (2026-11-02). The numbers are
    part of it, so a knob turned while the mode stands is a change to apply and one
    turned while it is off is not (`weaponoverride.state_value`)."""
    rig, refusal = maya_rigs.current_rig()
    if rig is None:
        return _status(refusal)
    weapon = weapon_of(rig)
    standing = weaponoverride.state(weapon) if weapon else None
    card = card_settings()
    wanted = on(standing, picks(rig)) if callable(on) else bool(on)
    chosen = remember(rig, pending.record(
        picks(rig), pending.OVERRIDE, weaponoverride.pick_value(wanted, card),
        weaponoverride.state_value(standing, card)))
    _set_override(standing, chosen)
    return _status(_picked_text(chosen) or NOTHING_PICKED)


def _press_override_pick(value=True, *_args):
    """The Override chip: a PICK. Its new value IS the answer."""
    if _MENU_QUIET["on"]:
        return None
    return _record_override(bool(value))


def _press_override_number(*_args):
    """One of the three numbers typed: a PICK that leaves the mode's own on / off
    alone (`override_wanted_on`)."""
    if _MENU_QUIET["on"]:
        return None
    return _record_override(override_wanted_on)


def override_mode(rig=None, weapon=None, settings=None, on=True):
    """Override mode on the rig's weapon, or Default - the section's check and the
    hotkey rows' one road. Its own undo chunk; every refusal before anything changes."""
    rig, refusal = _rig(rig)
    if rig is None:
        return refusal
    weapon = weapon or weapon_of(rig)
    if not weapon:
        return NO_WEAPON
    if cmds.objExists(maya_rigs.node(rig, "MoCapConstraints")):
        return RETARGETING
    chest = weaponoverride.chest_of(rig)
    if on:
        text = weaponoverride.refusal(weapon, chest)
        if text:
            return text
    auto = cmds.autoKeyframe(query=True, state=True)
    cmds.undoInfo(openChunk=True, chunkName="Connections: Override")
    try:
        cmds.autoKeyframe(state=False)
        if not on:
            return weaponoverride.leave(weapon)
        return weaponoverride.enter(weapon, chest, settings or card_settings())
    finally:
        cmds.autoKeyframe(state=auto)
        cmds.undoInfo(closeChunk=True)


def _press_override_apply(*_args):
    """The Override section's check: enter, re-write or leave as picked."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = picks(rig)
        wanted = chosen.get(pending.OVERRIDE)
        if wanted is None:
            return NOTHING_PICKED
        text = override_mode(rig=rig, on=wanted[0],
                             settings=weaponoverride.Settings(*wanted[1:4]))
        remember(rig, _settled(rig, chosen, pending.OVERRIDE))
        return text
    return _run(act)


#  the hotkey rows (`connections.override` / `.override_off`): a hotkey IS the button,
#  so these act at once, as the aim's do
def _press_override_on(*_args):
    return _run(lambda: override_mode(on=True))


def _press_override_off(*_args):
    return _run(lambda: override_mode(on=False))


def _press_aim_apply(*_args):
    """The aim row's check: enter or leave Aim Mode as picked."""
    def act():
        rig, refusal = maya_rigs.current_rig()
        if rig is None:
            return refusal
        chosen = picks(rig)
        wanted = chosen.get(pending.AIM)
        if wanted is None:
            return NOTHING_PICKED
        text = aim_mode(rig=rig, on=wanted)
        remember(rig, _settled(rig, chosen, pending.AIM))
        return text
    return _run(act)


#  the hotkey rows (`connections.aim` / `.default`): a hotkey IS the button,
#  so these act at once, as they always have
def _press_aim_mode(*_args):
    return _run(lambda: aim_mode(on=True))


def _press_aim_default(*_args):
    return _run(lambda: aim_mode(on=False))


def _press_connect(*_args):
    return _run(lambda: connect())


def _press_disconnect(*_args):
    return _run(lambda: disconnect())


def _fkik_row(kind):
    """One row a limb (2026-10-29, the animator: «более удобного
    разсположения»): `Arm R [FK | IK] (W) check`. Two limbs shared a row until
    then and Maya's one adjustable column gave their tracks 86 and 128 px, so
    with W among the segments each was ~28 px wide; one row a limb gives the
    segments the width of the card. The check bakes what the row picked."""
    for side in SIDES[::-1]:
        label = fkik.LABEL[kind].format(side)
        noun = "leg" if kind == fkik.LEG else "arm"
        end = "foot" if kind == fkik.LEG else "hand"
        cmds.rowLayout(numberOfColumns=4, adjustableColumn=2,
                       columnWidth4=(hubstyle.pick(48, 64), 110,
                                     hubstyle.pick(28, 34),
                                     hubstyle.tool_width(66)),
                       columnAttach=[(1, "left", 0), (2, "both", 3),
                                     (3, "both", 2), (4, "right", 0)])
        _row_label(label.replace("_", " "))
        segments = cmds.rowLayout(numberOfColumns=len(fkik.MODES),
                                  columnAttach=[(i + 1, "both", 1)
                                                for i in range(len(fkik.MODES))])
        hubstyle.mark(segments, "segments", layout=True)
        for mode in fkik.MODES:
            hubstyle.mark(cmds.iconTextCheckBox(
                fkik_box(side, mode, kind), style="textOnly", label=mode,
                height=hubstyle.height("segment", 22), value=False,
                annotation="{0} to {1} - picked, not baked: press the row's "
                           "check, or Apply all. Over the highlighted range, "
                           "else the whole take; the {2} keeps what it "
                           "shows".format(label, mode, noun),
                onCommand=_press_limb(side, mode, kind),
                offCommand=_press_limb(side, mode, kind)), "segment")
        cmds.setParent("..")
        hubstyle.mark(cmds.checkBox(
            W_BOX.format(kind, side), label=W_MODE, value=False,
            annotation="{0} in world: the IK {1} on a world control (Tools > "
                       "World x2: a Move box, Rotate rings), keyed on its IK "
                       "keys - it stays in the scene while Main moves. Picked, "
                       "not baked: press the row's check.".format(label, end),
            changeCommand=_press_world(side, kind)), "chip")
        hubstyle.mark(cmds.button(
            LIMB_APPLY.format(kind, side),
            label=hubstyle.tool_label("Apply"),
            width=hubstyle.tool_width(66),
            height=hubstyle.height("small", 24),
            annotation="bake what is picked on %s" % label.replace("_", " "),
            command=_press_limb_apply(side, kind)), "tool", "check")
        cmds.setParent("..")


def _spine_row():
    """The spine's FK | IK under the legs (2026-10-10): Spine [FK|IK], and its
    own check since 2026-10-29 - the limb rows' four columns with nothing where
    their W chip stands (the spine has none)."""
    cmds.rowLayout(numberOfColumns=4, adjustableColumn=2,
                   columnWidth4=(hubstyle.pick(48, 64), 110,
                                 hubstyle.pick(28, 34),
                                 hubstyle.tool_width(66)),
                   columnAttach=[(1, "left", 0), (2, "both", 3),
                                 (3, "both", 2), (4, "right", 0)])
    _row_label("Spine")
    segments = cmds.rowLayout(numberOfColumns=2,
                              columnAttach=[(1, "both", 1), (2, "both", 1)])
    hubstyle.mark(segments, "segments", layout=True)
    for mode in fkik.MODES:
        hubstyle.mark(cmds.iconTextCheckBox(
            FKIK_BOX_SPINE.format(mode), style="textOnly", label=mode,
            height=hubstyle.height("segment", 22),
            value=False,
            annotation="Spine to {0} - picked, not baked: press the row's "
                       "check, or Apply all. Over the highlighted range, else "
                       "the whole take; the spine keeps what it shows".format(
                           mode),
            onCommand=_press_spine(mode), offCommand=_press_spine(mode)),
            "segment")
    cmds.setParent("..")
    #  nothing where the limbs' W chip stands, so the checks line up
    cmds.separator(style="none", height=1)
    hubstyle.mark(cmds.button(
        SPINE_APPLY, label=hubstyle.tool_label("Apply"),
        width=hubstyle.tool_width(66),
        height=hubstyle.height("small", 24),
        annotation="bake what is picked on the spine",
        command=_press_spine_apply), "tool", "check")
    cmds.setParent("..")



def _any_object_rows():
    """BakeAcross and Release - any object, not the weapon - under their caption."""
    _caption("any", "Any object")
    cmds.rowLayout(numberOfColumns=2, adjustableColumn=1,
                   columnAttach=[(1, "both", 0), (2, "both", 3)])
    hubstyle.mark(cmds.button(
        label="BakeAcross", height=hubstyle.height("button", 28),
        annotation="Select the objects, then the parent LAST: each object "
                   "rides a proxy locator inside the parent with its own "
                   "track baked onto it, and is hidden. Key the proxies.",
        command=_press_bake_across), "secondary", "link")
    hubstyle.mark(cmds.button(
        label="Release", height=hubstyle.height("button", 28),
        width=hubstyle.pick(78, 90),
        annotation="Selected objects (or their proxies) baked where the "
                   "proxies carried them, proxies removed, objects shown "
                   "again",
        command=_press_release_across), "secondary", "unlink")
    cmds.setParent("..")


def build_panel():
    """The scene's state line (the card's subtitle in the skin), Arm R / Arm L
    FK|IK on one row, the "Acts on" chooser (a row shown only while two
    weapons stand), three parent rows - label, segments, Apply - then Apply
    all with BakeAcross and Release on one row, the status. 2026-09-28 (the
    skin): segments in place of the dropdowns, Apply all the section's one
    primary action. 2026-10-08 (the compact hub): the arrangement above, the
    heights and gaps from `hubstyle`, the status told to the hub's one
    message line."""
    column = cmds.columnLayout(adjustableColumn=True,
                               rowSpacing=hubstyle.row_spacing(6),
                               columnOffset=("both", hubstyle.pick(0, 8)))
    #  the scene's state line is the card's subtitle in the skin (one line,
    #  elided); the classic hub keeps its two wrapped lines in the body
    hubstyle.mark(cmds.text(HEADER, label="", align="left",
                            wordWrap=hubstyle.pick(False, True),
                            height=hubstyle.pick(18, 36)), "subtitle")
    #  FK / IK per arm (2026-09-30): check boxes, not radios - a radio does
    #  not fire on the lit segment (a range inside a take of that mode), and
    #  a mixed take lights neither. A press switches at once. Both arms on
    #  one row, Arm R [FK|IK]  Arm L [FK|IK] (2026-10-08).
    #  the skin's segments leave their tracks for a row of ours, so Arm L's
    #  track is as wide as its column is given: about half (ARM_L_WIDTH);
    #  the classic hub's track holds its buttons and sizes itself
    #  [Body | Weapon] (2026-10-21): one column a tab, one managed at a time
    tab = current_tab()
    segments = cmds.rowLayout(numberOfColumns=len(TABS),
                              columnAttach=[(i + 1, "both", 1) for i in range(len(TABS))])
    hubstyle.mark(segments, "segments", layout=True)
    cmds.iconTextRadioCollection(TAB_COLLECTION)
    for each, label in TABS:
        hubstyle.mark(cmds.iconTextRadioButton(
            tab_segment(each), style="textOnly", label=label,
            height=hubstyle.height("segment", 24), select=each == tab,
            annotation=TAB_TIPS[each],
            onCommand=_tab_changed(each)), "segment")
    cmds.setParent("..")
    cmds.columnLayout(TAB_COLUMN["body"], adjustableColumn=True,
                      rowSpacing=hubstyle.row_spacing(6), manage=tab == "body")
    _caption("limbs", "FK / IK")
    _fkik_row(fkik.ARM)
    #  the legs (2026-10-10): the same row under the arms, one per leg
    _fkik_row(fkik.LEG)
    _spine_row()
    #  the tab's one orange, counting what it would bake (2026-10-29)
    hubstyle.mark(cmds.button(
        APPLY_ALL["body"], label=APPLY_LABEL,
        height=hubstyle.height("button", 32),
        annotation="bake every pick in this tab - one undo",
        command=_press_apply_body), "primary", "check")
    cmds.setParent("..")
    cmds.columnLayout(TAB_COLUMN["weapon"], adjustableColumn=True,
                      rowSpacing=hubstyle.row_spacing(6), manage=tab == "weapon")
    _caption("weapon", "Weapon in hands")
    #  Which of two weapons the rows act on (2026-09-29): the selection names
    #  one too. Two fixed segments - labels written by refresh, an empty slot
    #  disabled - rather than rows that come and go, which the skin's
    #  segment tracks would not follow. 2026-10-08: the whole row is managed
    #  off until two weapons stand (`_set_chooser`).
    cmds.rowLayout(CHOOSER_ROW, numberOfColumns=2, adjustableColumn=2,
                   columnWidth2=(hubstyle.pick(48, 64), 110),
                   columnAttach=[(1, "left", 0), (2, "both", 3)],
                   manage=False)
    _row_label("Acts on")
    chooser = cmds.rowLayout(numberOfColumns=2,
                             columnAttach=[(1, "both", 1), (2, "both", 1)])
    hubstyle.mark(chooser, "segments", layout=True)
    cmds.iconTextRadioCollection(CHOOSER)
    for index in (0, 1):
        hubstyle.mark(cmds.iconTextRadioButton(
            chooser_segment(index), style="textOnly", label=NO_SLOT,
            height=hubstyle.height("segment", 22),
            select=index == 0, enable=index == 0,
            annotation="the weapon the rows below act on - or select it",
            onCommand=_chooser_picked(index)), "segment")
    cmds.setParent("..")
    cmds.setParent("..")
    for row, choices in _ROWS:
        cmds.rowLayout(numberOfColumns=3, adjustableColumn=2,
                       columnWidth3=(hubstyle.pick(48, 64), 110,
                                     hubstyle.tool_width(66)),
                       columnAlign3=("left", "left", "center"),
                       columnAttach=[(1, "left", 0), (2, "both", 4),
                                     (3, "right", 0)])
        _row_label(ROW_LABEL[row].replace("_", " "))
        segments = cmds.rowLayout(numberOfColumns=len(choices),
                                  columnAttach=[(i + 1, "both", 1)
                                                for i in range(len(choices))])
        hubstyle.mark(segments, "segments", layout=True)
        cmds.iconTextRadioCollection(MENU[row])
        for index, choice in enumerate(choices):
            hubstyle.mark(cmds.iconTextRadioButton(
                segment_name(row, choice), style="textOnly",
                label=SEGMENT_LABEL.get(choice, choice),
                height=hubstyle.height("segment", 22),
                select=index == 0,
                annotation="the parent of {0}: {1}".format(ROW_LABEL[row],
                                                           choice),
                onCommand=_menu_changed(row)), "segment")
        cmds.setParent("..")
        hubstyle.mark(cmds.button(
            ROW_APPLY.format(row),
            label=hubstyle.tool_label("Apply"),
            width=hubstyle.tool_width(66),
            height=hubstyle.height("small", 24),
            annotation="apply this row's parent only",
            command=_press_row(row)), "tool", "check")
        cmds.setParent("..")
    #  2H (2026-11-02): one chip for a two-handed grip, under the three rows it picks
    hubstyle.mark(cmds.checkBox(
        TWO_HANDS_CHIP, label="2H", value=False, annotation=TWO_HANDS_TIP,
        changeCommand=_press_two_hands), "chip")
    #  Apply all the weapon section's one orange, alone on its row; BakeAcross
    #  and Release - any object, not the weapon - under a caption of their
    #  own (2026-10-16, the card rules; on one row since 2026-10-08)
    hubstyle.mark(cmds.button(
        APPLY_ALL["weapon"], label=APPLY_LABEL,
        height=hubstyle.height("button", 32),
        backgroundColor=(0.45, 0.70, 0.50),
        annotation="bring the scene to all three parents",
        command=_press_apply_all), "primary", "check")
    _caption("aim", "Aim")
    cmds.rowLayout(numberOfColumns=3, adjustableColumn=2,
                   columnWidth3=(hubstyle.pick(48, 64), 110,
                                 hubstyle.tool_width(66)),
                   columnAlign3=("left", "left", "center"),
                   columnAttach=[(1, "left", 0), (2, "both", 4),
                                 (3, "right", 0)])
    _row_label("Aim")
    segments = cmds.rowLayout(numberOfColumns=2,
                              columnAttach=[(1, "both", 1), (2, "both", 1)])
    hubstyle.mark(segments, "segments", layout=True)
    cmds.iconTextRadioCollection(AIM_MENU)
    for choice in (DEFAULT_AIM, AIM_ON):
        hubstyle.mark(cmds.iconTextRadioButton(
            aim_segment(choice), style="textOnly", label=AIM_LABEL[choice],
            height=hubstyle.height("segment", 22),
            select=choice == DEFAULT_AIM, annotation=AIM_TIPS[choice],
            onCommand=_press_aim_pick(choice)), "segment")
    cmds.setParent("..")
    hubstyle.mark(cmds.button(
        AIM_APPLY, label=hubstyle.tool_label("Apply"),
        width=hubstyle.tool_width(66),
        height=hubstyle.height("small", 24),
        annotation="enter or leave Aim Mode as picked",
        command=_press_aim_apply), "tool", "check")
    cmds.setParent("..")
    #  Override (2026-11-02): the chest carries the weapon, with a strength per half
    #  and a lag in ms. The chip and its check on one row, the three numbers under
    #  them - a row of names over a row of fields, the Tools card's `columns` shape
    _caption("override", "Override")
    cmds.rowLayout(numberOfColumns=2, adjustableColumn=1,
                   columnAttach=[(1, "both", 0), (2, "right", 0)])
    hubstyle.mark(cmds.checkBox(
        OVERRIDE_CHIP, label="Override", value=False,
        annotation=OVERRIDE_TIPS["chip"],
        changeCommand=_press_override_pick), "chip")
    hubstyle.mark(cmds.button(
        OVERRIDE_APPLY, label=hubstyle.tool_label("Apply"),
        width=hubstyle.tool_width(66), height=hubstyle.height("small", 24),
        annotation="enter, re-write or leave Override mode as picked",
        command=_press_override_apply), "tool", "check")
    cmds.setParent("..")
    names = cmds.rowLayout(OVERRIDE_NAMES, numberOfColumns=3,
                           columnAttach=[(1, "both", 0)]
                           + [(i, "both", 4) for i in (2, 3)])
    hubstyle.mark(names, "columns", layout=True)
    for key in OVERRIDE_KEYS:
        hubstyle.mark(cmds.text(label=OVERRIDE_LABEL[key], align="left",
                                annotation=OVERRIDE_TIPS[key]), "caption")
    cmds.setParent("..")
    fields = cmds.rowLayout(OVERRIDE_FIELDS, numberOfColumns=3,
                            columnAttach=[(1, "both", 0)]
                            + [(i, "both", 4) for i in (2, 3)])
    hubstyle.mark(fields, "columns", layout=True)
    for key in OVERRIDE_KEYS:
        cmds.floatField(OVERRIDE_FIELD[key],
                        value=_override_number(
                            key, getattr(weaponoverride.DEFAULTS, key)),
                        precision=2, minValue=0.0,
                        height=hubstyle.height("field", 20),
                        annotation=OVERRIDE_TIPS[key],
                        changeCommand=_press_override_number)
    cmds.setParent("..")
    cmds.setParent("..")
    cmds.columnLayout(TAB_COLUMN["camera"], adjustableColumn=True,
                      rowSpacing=hubstyle.row_spacing(6), manage=tab == "camera")
    _caption("camparent", "Camera parent")
    segments = cmds.rowLayout(numberOfColumns=len(camera.PARENTS),
                              columnAttach=[(i + 1, "both", 1) for i in range(len(camera.PARENTS))])
    hubstyle.mark(segments, "segments", layout=True)
    cmds.iconTextRadioCollection(CAMERA_MENU)
    for index, choice in enumerate(camera.PARENTS):
        hubstyle.mark(cmds.iconTextRadioButton(
            camera_segment(choice), style="textOnly", label=choice,
            height=hubstyle.height("segment", 22), select=index == 0,
            annotation="the camera control's parent: %s - picked, not baked: "
                       "press this section's check, or Apply all" % choice,
            onCommand=_press_camera_pick(choice)), "segment")
    cmds.setParent("..")
    cmds.rowLayout(numberOfColumns=2, adjustableColumn=1,
                   columnAttach=[(1, "both", 0), (2, "right", 0)])
    hubstyle.mark(cmds.checkBox(
        CAMERA_POSITION, label="Position only", value=False,
        annotation="Follow the parent's position only (a point constraint); the camera turns "
                   "with Main. Picked, not baked.",
        changeCommand=_press_camera_position), "chip")
    hubstyle.mark(cmds.button(
        CAMERA_APPLY,
        label=hubstyle.tool_label("Apply"), width=hubstyle.tool_width(66),
        height=hubstyle.height("small", 24),
        annotation="the camera under the picked parent, its motion kept",
        command=_press_camera_parent), "tool", "check")
    cmds.setParent("..")
    _caption("camaim", "Camera aim")
    cmds.rowLayout(numberOfColumns=3, adjustableColumn=2,
                   columnWidth3=(hubstyle.pick(48, 64), 110,
                                 hubstyle.tool_width(66)),
                   columnAlign3=("left", "left", "center"),
                   columnAttach=[(1, "left", 0), (2, "both", 4),
                                 (3, "right", 0)])
    _row_label("Aim")
    segments = cmds.rowLayout(numberOfColumns=2,
                              columnAttach=[(1, "both", 1), (2, "both", 1)])
    hubstyle.mark(segments, "segments", layout=True)
    cmds.iconTextRadioCollection(CAMERA_AIM_MENU)
    for choice in (DEFAULT_AIM, AIM_ON):
        tip = ("The camera's turn aims at two controllers (a target ahead, an "
               "up above), keyed on the camera's own keys - it looks where it "
               "looked on every key" if choice == AIM_ON else
               "The aim baked back onto the camera's rotation, the "
               "controllers removed")
        hubstyle.mark(cmds.iconTextRadioButton(
            camera_aim_segment(choice), style="textOnly",
            label=AIM_LABEL[choice], height=hubstyle.height("segment", 22),
            select=choice == DEFAULT_AIM, annotation=tip,
            onCommand=_press_camera_aim_pick(choice)), "segment")
    cmds.setParent("..")
    hubstyle.mark(cmds.button(
        CAMERA_AIM_APPLY, label=hubstyle.tool_label("Apply"),
        width=hubstyle.tool_width(66),
        height=hubstyle.height("small", 24),
        annotation="enter or leave the camera's Aim Mode as picked",
        command=_press_camera_aim_apply), "tool", "check")
    cmds.setParent("..")
    hubstyle.mark(cmds.button(
        APPLY_ALL["camera"], label=APPLY_LABEL,
        height=hubstyle.height("button", 32),
        annotation="bake every pick in this tab - one undo",
        command=_press_apply_camera), "primary", "check")
    cmds.setParent("..")
    #  the Object tab (2026-10-29): BakeAcross and Release take no pick, so it
    #  has no Apply all - the two buttons ARE its presses
    cmds.columnLayout(TAB_COLUMN["object"], adjustableColumn=True,
                      rowSpacing=hubstyle.row_spacing(6), manage=tab == "object")
    _any_object_rows()
    cmds.setParent("..")
    #  three lines (2026-09-30): an Apply plus the FK/IK switch it made first
    #  is longer than two - a wordWrap text keeps the height it is given
    #  (trap 67)
    hubstyle.mark(cmds.text(STATUS, label="", align="left", wordWrap=True,
                            height=54), "status")
    cmds.setParent("..")
    start()
    try:
        refresh()
    except Exception:                                        # noqa: BLE001
        _status(traceback.format_exc().strip().splitlines()[-1])
    return column
