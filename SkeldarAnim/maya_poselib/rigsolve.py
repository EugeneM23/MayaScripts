"""Bone targets -> AdvancedSkeleton control values (the Pose Library, 2026-10-02).

The animator: «если анимация относится к ригу то мы должны сохранять анимацию не контроллов а
костей». A card holds the game skeleton's bones; `posemath.targets` says where every game bone of
the TARGET rig should stand; this module finds the control values that put them there - the
spec's "Onto a rig", `maya_scenesetup.fkik`'s analytic switch generalised from one arm to the
whole rig. Nothing is constrained, nothing baked, `reset_build_pose` is never called;
`FKNeck_M.bias`, the neck's twist share and every `FKIK*.FKIKBlend` are read, never written, and
`Main` is written only for an animation's travel (`Solver(main=True)`, below).

**A `Solver` holds the structure, a `_Job` one frame** (2026-10-03, the animation cards): the
game bones, the bases, the member filter, the limbs and the held bones are read once per target
(`Solver`), and each frame of an animation's walk is one `Solver.solve(wanted, seed)` - its
eulers taken nearest the PREVIOUS frame's values (`seed`), so the keyed curves never flip (trap
108). A pose is the one-frame case: `solve(rig, wanted, members)` is `Solver(rig, members)
.solve(wanted)`, exactly what it was. An animation carrying its travel asks for `main`: a frame
whose `wanted` holds the game root turns and moves `Main` onto `O^-1 . wanted[root]` first (`O =
rigid(G_root) . rigid(Main)^-1`, the game root in Main, sampled each frame - the rig's
`root <- Main` constraint), and RootX_M and every chain solve against it; a Main that cannot be
written is left where it stands and named (`MAIN_KEPT`). Measured (task 5's scratch probe, mayapy
standalone): Manny_Rig and Creep_Rig posed and their whole targets moved 120 cm and turned 40
deg - the game root on its target to 0.000000 deg / cm, every member to 0.0006 deg; a seed 360
away on a wrist answered 360 away, the same rotation.

## What the rig is (measured 2026-10-02, mayapy standalone, Manny_Rig / Creep_Rig / Orc_D_Rig)

- Every game bone follows an AdvancedSkeleton DEFORMATION joint (D, the target of its orient
  constraint: `pelvis <- Root_M`, `upperarm_l <- Shoulder_L` ...) with a constant offset
  `O_g = rigid(G) . rigid(D)^-1` (orient + point + scale on Manny; orientation only on the Creep
  and the Orc D, the pelvis position too). D follows the drive chain S - the FKX and IKX joints
  blended by `FKIK<Limb>_<side>.FKIKBlend` - standing in one frame with it at build pose
  (<= 1e-5 deg) EXCEPT on the four UNROLLED limb bones a side: Shoulder, Elbow, Hip, Knee, whose
  constraint offsetX the twist network drives (trap 126) - the deformation joint never rolls,
  the roll lives in the twist joints. Those four are given in DRIVE form (`drive_matrices`,
  `drive_of`: the turn of `G . D^-1 . S`, the bone with the roll put back, at the game bone's
  own place) - a card saved from a rig stores them so, a target read by `scene.skeleton`
  stands in them, and `wanted` holds them so (a skeleton's bone, carrying its own roll, plays
  its drive). The drive's PLACE is the bone's, not the chain's: Manny_Rig's game calf stands
  0.064 cm off `Knee_L` (point-constrained with an offset), at build pose and posed.
- The neck lands its BONES. `NeckPart1_M` turns with a share of the head's twist (measured:
  `FKHead_M` rx 30 -> `NeckPart1_M` 15.0000, `FKXNeckPart1_M` 0.0000, `Neck_M` 0.0000, Manny_Rig
  and Creep_Rig, `twistAmountDivideNeckPart1_M.input2` 0.5), but the neck's controls hold any
  turn of their bones, so its targets are the bones themselves - in drive form a skeleton's
  card put Manny_Rig's neck_02 12.7 deg off its pose (task 6b's verify). `SHARE_FROM` names the
  share: NeckPart1's control is solved numerically on `NeckPart1_M` with the head re-solved
  inside every probe.
- An FK control's FKX joint is a DAG DESCENDANT of the control (`FKShoulder_L > ... >
  FKXShoulder_L`, through `CustomOrientReverse*`), so `L = rigid(FKX) . rigid(C)^-1` is constant
  and the control's world for its joint to stand on `S*` is `L^-1 . S*` - **except the neck**:
  `FKXNeck_M` hangs under `FKOffsetNeck_M` and is a `blendMatrix` (`NeckInbetweenBM_M`) between a
  fixed base and `InbetweenTargetNeck_M`, which rides `FKNeck_M`, its rotate weight
  `remapValue(FKNeck_M.bias)`: measured +20 deg on any axis of `FKNeck_M` turns `FKXNeck_M` by
  exactly 10.0000 at bias 0 and 20.0000 at bias 10, while `FKOffsetNeckPart1_M` (driven by
  `NeckPart1InbetweenDM_M`) takes the full 20 so the head chain keeps the whole turn; rotating
  `FKNeckPart1_M` moves `FKXNeck_M` by 0.000000. So `FKNeck_M` is solved NUMERICALLY (`_numeric`:
  Newton on the world rotation of `Neck_M`, which stands with `FKXNeck_M`, the Jacobian by
  finite differences, a few rounds) and everything below it against its parent read
  afterwards. Any control whose FKX joint is not below it takes the same road (`_analytic`),
  and so does any whose deformation joint takes a share of another's twist (`SHARE_FROM`).
- A control's parent space is not a constant piece of anything the solve knows: the finger
  metacarpals hang under `FKParentConstraintToWrist_*` (orient + point constrained to the
  DEFORMATION wrist - the IK wrist in IK), the hips under `FKParentConstraintToRoot_M`,
  `FKSpine5_M` under `...ToSpine4_M`, the head under `FKGlobalHead_M` (its `Global` blend), the
  phalanges under the curl's SDK groups, `FKOffset*` point-constrained to `FKPS2*`. So the solve
  goes **level by level down the GAME skeleton** (its depth, `level_order`; the DAG's depth would
  put a metacarpal - under FKSystem - before the wrist it follows) and reads each control's
  parent world NOW, after the levels above were set (`setAttr`, temporarily). No control carries
  a rotateAxis or a pivot (all three rigs, every control), so a control's world rotation is its
  rotate channels times its parent's; `joint_channels` would take a rotateAxis anyway.
- In mayapy (`evaluationManager -mode off`, DG) a `getAttr` after a `setAttr` is FRESH: the FKX
  joint and the game hand read after a control's `setAttr` equal what `dgdirty -allPlugs` gives.
  **A GUI Maya runs the parallel EM, and there it is NOT always fresh** (measured 2026-10-03 in a
  disposable GUI Maya, docs/superpowers/plans/verify_poselib_gui.py `fresh` and `stale`): every
  FK control set level by level and its FKX joint, deformation joint and game bone read after
  each set read exactly as in DG (63 levels, 189 channels, keyed or not), and a whole solve gave
  DG's values on an UNKEYED rig (Manny_Rig, and the Creep's IK legs and numeric toes: 242 values,
  0 apart) - but on a KEYED rig `FKHead_M.parentMatrix[0]`, read after the neck's numeric probes
  set `FKNeckPart1_M`, came back stale (0.62 in a matrix element): the head was solved against
  an old parent and the pose landed 8 to 24 deg off at the head, every trial (4 of 4 in the
  verify, 16 of 16 in a longer probe), where DG landed it to 0.0002 deg. So `FRESH_MODE` is
  "off" - the solve reads under DG, `_fresh()` the one switch point, switching only when the
  scene is not already there and putting the manager back in a `finally`. Its price, measured
  in the same run: the switch 0.04 s and the first evaluation after it 0.07-0.09 s against
  0.03 s; and the switch FLUSHES Cached Playback (61 cached frames of three rigs -> 2 at a
  switch, -> 0 across a whole solve, the background fill idle until the next evaluation, which
  refilled them in 0.3-0.4 s). `None` (the manager left be) is the measured-wrong choice.
- `setAttr` on a keyed channel holds until the next time change, and downstream reads see it -
  so the temporary writes work on a keyed rig, and every one is put back (`_Session`).
- `AlignIKToWrist_*` / `AlignIKToAnkle_*` are DAG children of `FKXWrist_*` / `FKXAnkle_*` and
  stand where `IKArm_*` / `IKLeg_*` do at build pose (0.000001 cm): `K = rigid(AlignIKTo) .
  rigid(FKX)^-1` is the IK end in the drive chain's end, constant. The IK ankle rides `IKLeg`
  rigidly (its offset constant under any IKLeg move), the FKX and IKX joints stand in one
  frame at rest (0.0000 deg, every limb joint, all three rigs). `RootX_M` stands 117.9 deg off
  `Root_M` at rest, its relation to the pelvis constant.
- `IKXToes_*` is NOT rigid with `IKToes_*`: an SC handle under `IKToes` (`IKToesHandle_*`,
  effector at `IKXToesEnd_*`) aims it, and the relation `IKToes . IKXToes^-1` read off the rig
  (176.67 deg, 174.90 on the Orc D) put a 3-axis toe turn 9.88 deg off on the Creep (9.91 Orc D)
  - while the whole turn IS within reach. So the relation is a first guess, finished by the
  numeric solve (`_toes`).
- The pole: `fkik.pole_point` turns the pole's side, read off the IK chain, with the elbow's
  frame; an FK elbow rolled about its bone turns that side out of the bend plane and the IK
  elbow landed 0.059 cm off on Manny. `pole_point` here keeps a bent chain's pole in its own
  plane (0.0002 cm).
- The pole's `followArm` defaults to 0 and `followLeg` to 10; `stretchy`, `antiPop`, `lock` to
  0. The pole's rotation is locked; the IK ends' and RootX_M's are free.
- Shipped blends: Manny all FK; the Creep's and the Orc D's legs IK (10), arms FK.

## The solve

1. sample the rig once, as it stands (no time change - see the tweaks below): every G, D, FKX, IKX,
   control, the constant pieces `O_g`, `L`, `K`, the toes' relation, `RootX . G_pelvis^-1`, the
   pole's side of the CURRENT IK chain (`fkik.pole_side`), the blends;
2. the drive chain's target `S*[b] = O_g^-1 . wanted[g]` for every base `wanted` holds (for a
   bone in its own form - every one but the four unrolled - the deformation joint's target);
3. **Main** onto the game root's target, only for an animation's travel (`Solver(main=True)`
   and the root in `wanted`) - first of all, the whole rig hangs below it; then **RootX_M**
   from the pelvis (translate + rotate) when the pelvis is a member - every chain hangs below
   it; then, the spine SHOWN in IK and a bone the spline carries posed, the **IK spine**
   fitted onto the pose (`_ik_spine`, Connections' `fkikspine.fit_pose`: the IK root and
   IKXSpine1..4 on their targets) - Spine5 and all above it hang below the deformation Spine4;
4. level by level down the game skeleton: each member's FK control onto `L^-1 . S*` against its
   parent read now (rotate channels; a member whose place is the pose's too - `placed`, a
   twin's card - is then MOVED until its game bone stands on its target's place, `_place`) -
   and each HELD bone's
   (`held_bones`): a bone no member of the pose that a member's solve would move off its rigid
   follow, the neck's in-between (a card with one neck - Mixamo's, the UE4 Mannequin's - posing
   neck_01 put neck_02 28.9 deg off it, task 7's verify); **at a limb's END level** (the
   hand, the foot) the limb's IK half, before anything below it reads the deformation wrist:
   - the IK end (translate + rotate) for any member of the limb's chain: with the WHOLE chain a
     member, onto `AlignIKTo` as the FKX chain just solved now stands - the rig's own lengths,
     so the IK shows exactly what the FK does (a target's place is only a model of them:
     Manny_Rig's point-constrained calf wanders 0.06 cm from pose to pose, and an IK foot put on
     the model stood that far off its FK foot); with part of it, onto `K . S*[end]`, so a hand
     pose onto an IK arm whose FK half stands elsewhere keeps the arm where it is shown - and a
     limb shown HALF WAY between FK and IK has each half take the pose relative to itself
     (`half_blended`, `target_fk`, `ik_chain`: a member's relation to its parent on that half's
     own parent, the other bones where that half holds them), so the arm stays where it is
     shown (the final review: at a blend of 0.5 the IK wrist was put on the blended one and the
     forearm moved 5.1 cm);
   - the leg's `roll` / `rock` at their defaults with it (the end is computed for them);
   - `IKToes` onto the ball's `S*` (rotate only: the relation, then `_numeric`);
   - the pole on the plane of the limb's chain (`pole_point`, the side sampled before; the FKX
     chain as it stands when the whole chain is a member, else `S*`), and the `swivel` at its
     default, only when the limb's UPPER or MIDDLE bone is a member: a hand alone moves neither
     the elbow nor the plane, and keying the pole or zeroing an animated swivel there would move
     the elbow;
   - a limb whose `antiPop`, pole `follow*` or `lock` is off its default (`fkik.off_default`)
     keeps its IK half unposed, named - `stretchy` no longer (2026-10-20): the end goes where the
     FK chain puts it, within its reach;
5. measure every member against its target (`worst`: directions for the four unrolled limb
   bones - an IK elbow is a hinge and AdvancedSkeleton moves their roll into the twist joints -
   full rotations for the rest, the pelvis's position and the `placed` members') and, off by
   more than 0.01 deg / 0.01 cm, solve again from the new state, at most `PASSES` times; what is
   still off is named;
6. read every value written (`values`, the FINAL channel values), put every temporary write back
   in reverse order, autoKey as it was.

**All of it is ONE closed undo chunk** (`UNDO_CHUNK`, `_one_undo_step`, outermost: around the
evaluation switch, the tweaks put back, the autoKey toggles, every temporary `setAttr` and every
restore),
so a Ctrl+Z after a solve is one step that changes nothing and the next undoes what the animator
did before it - inside Apply's own chunk it nests and goes with Apply. Measured without it
(mayapy, Manny_Rig, autoKey on, a solve of `lowerarm_l` outside any chunk, its target the
unkeyed `FKElbow_L.rotateX` at 30 with the rig at 0): the scene came back exact, then the first
Ctrl+Z turned the animator's autoKey OFF and the second set `FKElbow_L.rotateX` to 30 - the
solve's temporary value, lasting on a static channel - while the marker the animator changed
just before the solve stayed changed (trap 186: a round trip leaves its steps on the queue).
With the chunk, on that scene, on a keyed rig solved whole under the parallel EM, nested in an
outer chunk and on a solve that raises half way: one Ctrl+Z leaves every control channel, its
keys, autoKey, the evaluation mode and the time as found, redo too, and the second takes the
marker back.

The spine in IK (`FKIKSpine_M` not 0) takes the pose on BOTH halves (2026-10-20, «позы не
совпадают» - Hold_Combo's spine showed IK, its FK took the pose, the spine 14-32 deg off and all
above it 6 cm): the spline's joints follow its curve and their twist is the ends' and the middle
control's, so an FK spine twisted vertebra by vertebra lands at the root and the top and only
near in the middle - measured on the animator's take 3.5, 7, 17.4 deg at spine_01..03, the same
with the turns weighted ten times - and that is said (`SPINE_SPLINE`); a spine whose IK channels
cannot be written keeps the old rule, named. A limb in IK whose
FK forearm / calf is twisted about its own bone loses that twist (an IK elbow is a hinge) - the
angle is measured after the IK is set and said, as the Connections FK / IK switch does.

**The animator's tweaks survive a solve** (the final review, 2026-10-03): an unkeyed value on a
keyed channel (set with autoKey off) holds until the next time change, and re-evaluating the scene
throws it away - on every character and prop, not only the target. The first build began each
solve with a same-frame `currentTime` (a "settle") and lost them all, so a hand card reverted a
body posed by hand and Esc after a blend put back the curves' values. The solve changes no time
any more (under DG a read after a write is fresh), and the evaluation switch `_fresh` makes in a
GUI Maya, which re-evaluates too (measured), is wrapped: every time-fed channel is read first
(`keys.Tweaks`) and set back after each switch.

Proof: docs/superpowers/plans/verify_poselib_solve.py, mayapy standalone, 109/109 (cards made
by `capture.build_pose`, targets by `scene.skeleton` + `posemath.targets`, keys by
`keys.write`, the bones measured against the card): every rig's full card back onto itself
standing elsewhere 0.00014 deg / 0.00007 cm, its FK controls on the values that made the pose
to 0.00008 deg; IK legs and arms on the pose 0.0025 deg / 0.0019 cm and the FK half showing the
same 0.00004 deg; a skeleton's neck card at bias 0 and 10, the share at 0.5, 0.00003 deg; a hand
card moving only the hand's controls, on its forearm's drive 0.000000 deg.

Spec: docs/superpowers/specs/2026-10-02-pose-library-design.md ("Onto a rig").
"""

import contextlib
import math
from collections import OrderedDict, namedtuple

import maya.api.OpenMaya as om
import maya.cmds as cmds

import maya_asretarget as asr
import maya_rigs
from maya_scenesetup import fkik, fkikspine

from maya_poselib import keys
from maya_poselib import posemath as pm
from maya_poselib.skelsolve import Solution, joint_channels

_MEMO = keys.memo      # bound here: a test faking `keys` keeps the press's memo

__all__ = ["Solution", "Base", "Solver", "bases", "drive_matrices", "solve", "controls_for",
           "measure", "MAIN_KEPT"]

# leaf  -- the game bone ("hand_l"); base / side -- AdvancedSkeleton's ("Wrist", "_L");
# fk    -- the control (RootX_M for the pelvis); fkx / ikx / deform -- the joints; long paths or
#          None; limb -- "arm" / "leg" / None
Base = namedtuple("Base", "leaf base side fk fkx ikx deform limb")

UNROLLED = ("Shoulder", "Elbow", "Hip", "Knee")
DIRECTION_BASES = ("Shoulder", "Elbow", "Hip", "Knee")
# a deformation joint that takes a share of another joint's twist: NeckPart1_M turns with half
# the head's (measured: FKHead_M rx 30 -> NeckPart1_M 15.0000, FKXNeckPart1_M 0.0000, Neck_M
# 0.0000, on Manny_Rig and Creep_Rig); its control is solved with that joint's re-solved inside
SHARE_FROM = {"NeckPart1": "Head"}
LIMB_OF = {"Shoulder": "arm", "Elbow": "arm", "Wrist": "arm",
           "Hip": "leg", "Knee": "leg", "Ankle": "leg", "Toes": "leg"}
# the next joint down a limb: the child an unrolled bone points at
CHILD = {"Shoulder": "Elbow", "Elbow": "Wrist", "Hip": "Knee", "Knee": "Ankle"}

# kind -> (AS name, game bones - the three of the IK chain, the leg's ball after them -, the
#          upper/middle ones, IK end, pole, align, toes control, the end's attributes held at
#          default, the pole's)
Limb = namedtuple("Limb", "name game upper ik pole align toes end_attrs pole_attrs")
LIMBS = OrderedDict([
    ("arm", Limb("Arm", ("upperarm", "lowerarm", "hand"), ("upperarm", "lowerarm"),
                 "IKArm", "PoleArm", "AlignIKToWrist", None, (), ("swivel",))),
    ("leg", Limb("Leg", ("thigh", "calf", "foot", "ball"), ("thigh", "calf"),
                 "IKLeg", "PoleLeg", "AlignIKToAnkle", "IKToes", ("roll", "rock"), ("swivel",))),
])
GAME_SIDES = {"_l": "L", "_r": "R"}
# attributes that must sit at their defaults for the IK half to be posed. Not `stretchy`
# (2026-10-20): the IK end goes where the FK chain the pose turned puts it, within the
# chain's reach, and a stretchy chain stretches only past it - Hold_Combo's legs carried
# stretchy 10 and the shown IK leg was left unposed, its ball 177 deg off the card
IK_GUARD = ("antiPop",)
POLE_GUARD_PREFIX = ("follow", "lock")

PELVIS = "pelvis"
ROOT_CONTROL = "RootX_M"
ROOT_DEFORM = "Root_M"
SPINE_SWITCH = "FKIKSpine_M"
BLEND = "FKIKBlend"
ROTATE = ("rotateX", "rotateY", "rotateZ")
TRANSLATE = ("translateX", "translateY", "translateZ")

FRESH_MODE = "off"         # the solve reads under DG: the parallel EM read stale (docstring)
UNDO_CHUNK = "skeldarPoseSolve"   # the one undo step a solve's round trip makes
PASSES = 3                 # solve, measure, solve again - at most
TOL_DEG = 0.01
TOL_CM = 0.01
PLACE_TOL = 0.005          # cm: a placed bone this close to its place is not moved (no key)
PLACE_ROUNDS = 4           # moves a placed bone may take (the neck's in-between follows a share)
PLACE_RESPONSE = 0.05      # a bone following less of its control's move than this is not placed
HINGE_DEG = fkik.TOLERANCE_DEG
STRAIGHT = 1e-4            # of the limb: an elbow nearer its line than this has no plane
NUMERIC_ROUNDS = 6
NUMERIC_EPS = 1e-4         # rad: the finite difference of the numeric solve
NUMERIC_TOL = 1e-7         # rad: converged
HALF_EDGE = 1e-6           # of the FK/IK blend: within this of 0 or 1 a limb shows one half
DAMPING = 1e-9             # of J'J's mean diagonal: Newton at full rank, the least step below it
NAMED = 4

# the words of the note on members the rig's own network drives - `apply.shown_notes` matches on
# them to keep that note off the status line, so they live here once
DRIVEN_PHRASE = "member(s) are driven on a rig (twist and helper bones)"
DRIVEN = "%d " + DRIVEN_PHRASE + ": %s"
NO_CONTROL = "%d member(s) have no control on %s: %s"
SPINE_IK = "the spine shows IK - its FK took the pose (%s)"
SPINE_SPLINE = ("the IK spine is a spline and cannot hold the pose's twist: %g deg at %s "
                "(shown in FK it lands)")
# the spine bones the IK spline holds (Spine1..4 are blended, Spine5 follows the FK chain)
SPINE_FIT = ("spine_01", "spine_02", "spine_03", "spine_04")
IK_KEPT = "%s: the IK half is not posed - %s off the default"
NO_SIDE = "%s: the IK pole stands on the limb's line - no bend plane to read, the pole kept"
HINGE = "the FK %s twist is lost on %s (an IK %s is a hinge): %g deg"
TOES = "the IK toes do not reach the ball's turn on %s: %g deg"
OFF = "the pose lands within %.3f deg / %.3f cm (worst: %s)"
MAIN_KEPT = "Main kept where it stands (%s) - the travel is not carried"
NO_MAIN = "no Main found"


# ------------------------------------------------------------------- pure

def depth_of(path):
    """How deep a node stands in the DAG: the count of its path's `|`. Pure."""
    return (path or "").count("|")


def level_order(depths):
    """[[names at the shallowest depth], ...]: `depths` {name: depth} grouped by depth, each
    group sorted by name, shallowest first. Pure."""
    levels = {}
    for name, depth in depths.items():
        levels.setdefault(depth, []).append(name)
    return [sorted(levels[d]) for d in sorted(levels)]


def _game_parts(leaf):
    """("hand", "L") for "hand_l"; (leaf, None) for a centre bone. Pure."""
    for suffix, side in GAME_SIDES.items():
        if leaf.endswith(suffix):
            return leaf[:-len(suffix)], side
    return leaf, None


def limb_members(members):
    """{(kind, side): {"end": bool, "pole": bool}} for the limbs a set of game members touches.

    Any bone of a limb's chain (the arm's upperarm, lowerarm, hand; the leg's thigh, calf,
    foot, ball) poses its IK END; its UPPER or MIDDLE bone also its POLE (and its swivel) - a
    hand or a foot alone keeps the plane. The clavicle is no part of the IK arm. Pure."""
    out = {}
    for leaf in members or ():
        base, side = _game_parts(leaf)
        if side is None:
            continue
        for kind, limb in LIMBS.items():
            if base in limb.game:
                entry = out.setdefault((kind, side), {"end": False, "pole": False})
                entry["end"] = True
                entry["pole"] = entry["pole"] or base in limb.upper
    return out


def held_bones(members, children, numeric, controlled):
    """The game bones a solve must HOLD on their targets though no member of the pose: a child
    (`children`: {leaf: [child leaves]} of the game skeleton) of a member - or of a bone held so
    - whose control is solved `numeric`ally because its FKX joint is not below it. On the shipped
    rigs that is the neck's in-between: solving `FKNeck_M` turns `FKOffsetNeckPart1_M` by the
    control's WHOLE turn while neck_01 takes half (bias 0), so neck_02 left alone does not follow
    neck_01 rigidly as the transfer has it (`posemath.targets`: every bone that is no member
    follows its parent). Measured (task 7, a Mixamo card - one neck - onto Manny_Rig): neck_02
    28.9 deg off that rigid follow, neck_01 pointing 14.3 deg off its source's neck. Only bones
    with a control (`controlled`), never a twist or a helper bone. In the order found. Pure."""
    member_set = set(members or ())
    out = []
    queue = [leaf for leaf in members or () if leaf in numeric]
    while queue:
        parent = queue.pop(0)
        for child in children.get(parent, ()):
            if child in member_set or child in out or child not in controlled:
                continue
            if pm.is_twist(child) or pm.is_helper(child):
                continue
            out.append(child)
            if child in numeric:
                queue.append(child)
    return out


def pole_point(s, e, w, elbow_rotation, side_local, nudge=fkik.NUDGE):
    """Where a limb's pole goes for a drive chain shoulder `s`, elbow `e`, wrist `w` (MVectors):
    on the shoulder-wrist line at the elbow's share, nudged `nudge` of the limb away from the
    pole's side, aimed at the elbow, a limb out - `fkik.pole_point`'s geometry, with one change.

    A BENT chain takes its side from its own bend (the elbow off the line, toward it), so the
    pole lies in the chain's plane and an IK elbow lands where the FK one stands. fkik turns the
    side it read off the IK chain with the elbow's frame (`side_local . elbow_rotation`), and an
    FK elbow ROLLED about its bone - the forearm twist a pose carries, which the hinge cannot -
    turns that side out of the plane: measured 0.059 cm off on Manny's IK arm. Only a straight
    chain (the elbow within `STRAIGHT` of the limb from the line), which has no plane of its
    own, takes fkik's side and so keeps the roll. Pure."""
    upper, lower = (s - e).length(), (e - w).length()
    length = upper + lower
    base = (s * lower + w * upper) / length
    line = (w - s).normal()
    bend = (e - base) - line * ((e - base) * line)
    if bend.length() <= STRAIGHT * length:
        return fkik.pole_point(s, e, w, elbow_rotation, side_local, nudge)
    nudged = base - bend.normal() * (nudge * length)
    aim = (e - nudged).normal()
    return nudged + aim * length


def rotation_vector(m):
    """The rotation of a matrix as a rotation vector (axis x angle, radians), the short way.
    Pure."""
    q = om.MTransformationMatrix(pm.matrix(m)).rotation(asQuaternion=True)
    if q.w < 0:
        q = om.MQuaternion(-q.x, -q.y, -q.z, -q.w)
    size = math.sqrt(q.x * q.x + q.y * q.y + q.z * q.z)
    if size < 1e-15:
        return (0.0, 0.0, 0.0)
    angle = 2.0 * math.atan2(size, q.w)
    return (q.x / size * angle, q.y / size * angle, q.z / size * angle)


def turn(vector):
    """The rotation matrix of a rotation vector (radians). Pure."""
    angle = math.sqrt(sum(v * v for v in vector))
    if angle < 1e-15:
        return om.MMatrix()
    axis = om.MVector(*[v / angle for v in vector])
    return om.MQuaternion(angle, axis).asMatrix()


def _det(m):
    return (m[0][0] * (m[1][1] * m[2][2] - m[1][2] * m[2][1])
            - m[0][1] * (m[1][0] * m[2][2] - m[1][2] * m[2][0])
            + m[0][2] * (m[1][0] * m[2][1] - m[1][1] * m[2][0]))


def solve_step(columns, error, damping=DAMPING):
    """The step `d` minimising `|error + J . d|^2 + lambda |d|^2` - damped least squares,
    `d = -(J'J + lambda I)^-1 J' error` - `J`'s columns being the error's response to a unit
    step of each parameter, `lambda` = `damping` x the mean of J'J's diagonal.

    With `J` of full rank this is Newton's step to within `damping` (the neck's in-between and
    the IK toes: three channels, three degrees of freedom); should a rig hold a joint with less
    freedom than its control, a parameter the error does not answer to takes no step and two
    answering along one axis share it, so the solve lands as near as the rig allows instead of
    flying off. None when no parameter answers at all. Pure (3 x 3, Cramer's rule)."""
    j = [[columns[c][r] for c in range(3)] for r in range(3)]          # rows of J
    jtj = [[sum(j[k][a] * j[k][b] for k in range(3)) for b in range(3)] for a in range(3)]
    trace = jtj[0][0] + jtj[1][1] + jtj[2][2]
    if trace < 1e-24:
        return None
    lam = damping * trace / 3.0
    for a in range(3):
        jtj[a][a] += lam
    rhs = [-sum(j[k][a] * error[k] for k in range(3)) for a in range(3)]
    whole = _det(jtj)
    if abs(whole) < 1e-300:
        return None
    out = []
    for c in range(3):
        m = [row[:] for row in jtj]
        for r in range(3):
            m[r][c] = rhs[r]
        out.append(_det(m) / whole)
    return tuple(out)


def worst(rows):
    """(worst degrees, worst cm, the worst row's leaf) over `rows` (leaf, actual, wanted,
    direction[, placed]): a row with a `direction` (the bone's child offset in its own frame) is
    judged by where that offset points under the two rotations, the others by their whole
    rotation; a row `placed` (the default) by its position too. The worst row is the one
    furthest past the tolerances (`TOL_DEG`, `TOL_CM`). Nothing measured: (0, 0, None). Pure."""
    deg_worst = cm_worst = 0.0
    leaf_worst, score_worst = None, -1.0
    for row in rows:
        leaf, actual, wanted, direction = row[:4]
        placed = row[4] if len(row) > 4 else True
        actual, wanted = pm.matrix(actual), pm.matrix(wanted)
        if direction is not None:
            v = om.MVector(*direction)
            deg = pm.direction_angle(v * pm.rotation(actual), v * pm.rotation(wanted))
        else:
            deg = pm.angle(actual, wanted)
        cm = (pm.position(actual) - pm.position(wanted)).length() if placed else 0.0
        deg_worst, cm_worst = max(deg_worst, deg), max(cm_worst, cm)
        score = max(deg / TOL_DEG, cm / TOL_CM)
        if score > score_worst:
            score_worst, leaf_worst = score, leaf
    return deg_worst, cm_worst, leaf_worst


def drive_of(game, deform, chain):
    """The drive of a game bone: `rigid(G) . rigid(D)^-1 . S` - the bone turned as the rig's
    drive chain `S` holds it, its roll put back - standing at the game bone's own place. The
    turn is the drive's whole point; the chain stands on the deformation joint, and a game bone
    point-constrained with an offset stands apart from that (measured: Manny_Rig's game calf
    0.064 cm off `Knee_L`, at build pose and posed; the Creep's and the Orc D's on theirs to
    0.00006 cm), so a drive read whole put the bone's place on the joint - the place every card,
    every target and the pelvis's measure read off the BONES. Pure."""
    turn = pm.rigid(game) * pm.rigid(deform).inverse() * pm.rigid(chain)
    values = pm.flat(pm.rotation(turn))
    values[12:15] = pm.flat(game)[12:15]
    return om.MMatrix(values)


def _named(items):
    items = list(items)
    shown = ", ".join(items[:NAMED])
    if len(items) > NAMED:
        shown += " and %d more" % (len(items) - NAMED)
    return shown


# ------------------------------------------------------------------ scene reads

def _one(rig, leaf):
    """The long path of one of the rig's nodes, or None when it is missing or ambiguous."""
    found = cmds.ls(maya_rigs.node(rig, leaf), long=True) or []
    return found[0] if len(found) == 1 else None


_DAG = []       # {node: MDagPath} while a `_fresh` block reads under DG, innermost last


def _dag_path(node):
    """The node's MDagPath while the solve reads under DG, else None: the matrices are read off
    the path, 0.011 ms against getAttr's 0.032 a read and equal in DG after a setAttr (measured
    2026-10-27; under the parallel manager a scripted set can read stale either way, trap 207,
    which is why the solve reads under DG at all)."""
    if not _DAG or _DAG[-1] is None:
        return None
    paths = _DAG[-1]
    if node not in paths:
        try:
            selection = om.MSelectionList()
            selection.add(node)
            paths[node] = selection.getDagPath(0)
        except (RuntimeError, ValueError, TypeError, AttributeError):
            paths[node] = None
    return paths[node]


def _live():
    """Is `cmds` Maya's own, in a running Maya? A test's fake never has a DAG path read: an
    OpenMaya selection asked outside a running Maya crashes the interpreter."""
    import sys
    real = sys.modules.get("maya.cmds")
    return cmds is real and hasattr(real, "ls")


def _world(node):
    path = _dag_path(node)
    if path is not None:
        try:
            return path.inclusiveMatrix()
        except RuntimeError:
            pass
    return om.MMatrix(cmds.getAttr(node + ".worldMatrix[0]"))


def _parent_world(node):
    path = _dag_path(node)
    if path is not None:
        try:
            return path.exclusiveMatrix()
        except RuntimeError:
            pass
    return om.MMatrix(cmds.getAttr(node + ".parentMatrix[0]"))


def _name(path):
    names = _MEMO("names")
    if names is not None and path in names:
        return names[path]
    found = cmds.ls(path) or []
    name = found[0] if len(found) == 1 else path
    if names is not None:
        names[path] = name
    return name


class _Game(dict):
    """`game_bones`' answer: {leaf: path}, carrying the `aliases` it was spoken in."""
    alias = {}


def _raw_game(rig):
    """{leaf: long path} of the rig's game skeleton, its own leaves (the namespace stripped)."""
    root = rig.skeleton_root
    if not root or not cmds.objExists(root):
        return {}
    paths = [root] + (cmds.listRelatives(root, allDescendents=True, type="joint",
                                         fullPath=True) or [])
    out = {}
    for path in paths:
        out.setdefault(maya_rigs.leaf(path), path)
    return out


def aliases(rig, raw=None):
    """{native leaf: UE leaf} for a rig whose game skeleton is NOT UE-named (PlayerMale,
    2026-12-09: Unity's `Root > Hip > Spine1 > ... Right_Arm`), read off the AdvancedSkeleton
    joint each bone follows (`Shoulder_R` -> `upperarm_r` by `maya_asretarget.ROWS`, `Root_M` ->
    the pelvis, the top joint -> `root`). Empty for a UE skeleton: the solver works in UE leaves,
    so this is the one place another convention is spoken."""
    raw = _raw_game(rig) if raw is None else raw
    if not raw or PELVIS in raw:
        return {}
    rows, sides = dict(asr.ROWS), dict(asr.SIDES)
    top = maya_rigs.leaf(rig.skeleton_root)
    out = {top: "root"}
    for name, path in raw.items():
        driver = _driver(path) if name != top else None
        if not driver:
            continue
        joint = maya_rigs.leaf(driver)
        if joint == ROOT_DEFORM:
            out[name] = PELVIS
            continue
        base, _sep, side = joint.rpartition("_")
        ue = rows.get(base)
        if ue and ("_" + side) in sides:
            out[name] = ue + sides["_" + side]
    return out


def game_bones(rig):
    """{leaf: long path} of the rig's game skeleton (the namespace stripped from the leaf) -
    UE leaves for a native skeleton (`aliases`, kept on the answer's `alias`)."""
    raw = _raw_game(rig)
    alias = aliases(rig, raw)
    out = _Game()
    out.alias = alias
    for name, path in raw.items():
        out.setdefault(alias.get(name, name), path)
    return out


def _to_ue(alias, leaves):
    return [alias.get(x.split(":")[-1], x.split(":")[-1]) for x in leaves]


def _keys_to_ue(alias, mapping):
    return dict((alias.get(k.split(":")[-1], k.split(":")[-1]), v) for k, v in (mapping or {}).items())


def _driver(game_path):
    """The node a game bone's orientation follows: the one target of its orient (or parent)
    constraint, long path; None when there is none or several."""
    for kind in ("orientConstraint", "parentConstraint"):
        for constraint in cmds.listRelatives(game_path, children=True, type=kind,
                                             fullPath=True) or []:
            query = getattr(cmds, kind)
            targets = query(constraint, query=True, targetList=True) or []
            if len(targets) == 1:
                found = cmds.ls(targets[0], long=True) or []
                if len(found) == 1:
                    return found[0]
    return None


def bases(rig):
    """{game leaf: Base} for the game bones the rig drives through a joint base of
    `maya_asretarget.ROWS` (and the pelvis, whose control is `RootX_M`): node fields are long
    paths of the nodes that exist, None for the ones that do not; `deform` is the target of
    the game bone's orient constraint (measured, never assumed), its spelling by name the
    fallback."""
    game = game_bones(rig)
    out = {}
    for base, ue in asr.ROWS:
        for side, ue_side in asr.SIDES:
            leaf = ue + ue_side
            if leaf not in game:
                continue
            fk = _one(rig, "FK" + base + side)
            fkx = _one(rig, "FKX" + base + side)
            ikx = _one(rig, "IKX" + base + side)
            deform = _driver(game[leaf]) or _one(rig, base + side)
            if not (fk or fkx or deform):
                continue
            out[leaf] = Base(leaf, base, side, fk, fkx, ikx, deform, LIMB_OF.get(base))
    leaf = root_leaf(rig, game)
    if leaf:
        deform = _driver(game[leaf]) or _one(rig, ROOT_DEFORM)
        out[leaf] = Base(leaf, "Root", "_M", _one(rig, ROOT_CONTROL), None, None, deform, None)
    return out


PART_ANCHOR_ATTR = "skeldarPartAnchor"


def root_leaf(rig, game):
    """The game bone RootX_M stands for: the pelvis, or on a part rig (Creep 2 Arm R / Head,
    2026-10-27: the whole skeleton, only the part driven) its anchor bone (`spine_05`, the
    group's `skeldarPartAnchor`) when the pelvis follows nothing."""
    if PELVIS in game and _driver(game[PELVIS]):
        return PELVIS
    group = getattr(rig, "group", None)
    try:
        anchor = cmds.getAttr(group + "." + PART_ANCHOR_ATTR) if group and cmds.attributeQuery(
            PART_ANCHOR_ATTR, node=group, exists=True) else None
    except Exception:                                        # noqa: BLE001
        anchor = None
    if anchor and anchor in game and _driver(game[anchor]):
        return anchor
    return PELVIS if PELVIS in game else None


def _root_of(all_bases):
    """The leaf whose base is RootX_M's (`root_leaf`), else PELVIS."""
    for leaf, base in all_bases.items():
        if base.base == "Root":
            return leaf
    return PELVIS


def _blend(rig, kind, side):
    """The limb's FK/IK blend as a weight (0 FK, 1 IK); 0 for a rig without the switch."""
    node = _one(rig, fkik.FKIK_NODE.format(LIMBS[kind].name, side.strip("_")))
    if not node:
        return 0.0
    return float(cmds.getAttr(node + "." + BLEND)) / fkik.BLEND[fkik.IK]


def _shown(rig, base):
    """The drive chain S of a base as the rig shows it: the FKX and IKX joints blended for a
    limb joint (`fkik.blended`), the FKX joint otherwise; rigid."""
    fkx = pm.rigid(_world(base.fkx))
    if base.limb and base.ikx:
        weight = _blend(rig, base.limb, base.side)
        return fkik.blended(fkx, pm.rigid(_world(base.ikx)), weight)
    return fkx


def _drive(rig, base, game_path):
    """`drive_of(G, D, S)`: the game bone as the drive chain holds it, at its own place."""
    return drive_of(_world(game_path), _world(base.deform), _shown(rig, base))


def drive_matrices(rig):
    """{game leaf: 16 floats} for the four unrolled limb bones a side the rig drives (upperarm,
    lowerarm, thigh, calf): `drive_of(G, D, S)` - `S` the FKX and IKX joints blended as the rig
    blends them. The other bones are absent: their `world` is their drive. The neck is no
    longer here (2026-10-02, task 6b): its controls hold any turn of its bones, so it lands the
    BONES, and a neck in drive form put a skeleton's card 12.7 deg off Manny_Rig's neck_02."""
    game = game_bones(rig)
    out = {}
    for leaf, base in bases(rig).items():
        if base.base in UNROLLED and base.deform and base.fkx and leaf in game:
            out[leaf] = pm.flat(_drive(rig, base, game[leaf]))
    back = dict((ue, native) for native, ue in getattr(game, "alias", {}).items())
    return dict((back.get(k, k), v) for k, v in out.items())


# ------------------------------------------------------------------ scene state

@contextlib.contextmanager
def _one_undo_step():
    """The block as ONE closed undo chunk (`UNDO_CHUNK`), closed whatever happens: a solve's
    writes and their restores net to nothing, so undoing the chunk is a step that changes
    nothing - left loose, each write, each restore and each autoKey toggle is a step of its own
    and the animator's next Ctrl+Z presses replay them onto the rig (trap 186). Not
    `stateWithoutFlush`: switching the queue off inside Apply's chunk breaks that chunk (trap
    145); a chunk nests in it."""
    cmds.undoInfo(openChunk=True, chunkName=UNDO_CHUNK)
    try:
        yield
    finally:
        cmds.undoInfo(closeChunk=True)


def switches():
    """Will `_fresh` switch the evaluation manager (the scene is not under `FRESH_MODE` now)?"""
    mode = (cmds.evaluationManager(query=True, mode=True) or [None])[0]
    return bool(FRESH_MODE) and mode != FRESH_MODE


@contextlib.contextmanager
def _fresh(tweaks=None, skip=()):
    """The evaluation the solve reads under (`FRESH_MODE`): switched only when the scene is not
    already there, put back whatever happens. A switch re-evaluates every time curve in the
    scene and so throws away the animator's unkeyed tweaks on keyed channels (the final review,
    measured both ways): they are read first (`keys.Tweaks`, or `tweaks` given) and set back
    after each switch - but `skip`, the plugs a press has just keyed."""
    mode = (cmds.evaluationManager(query=True, mode=True) or [None])[0]
    switch = bool(FRESH_MODE) and mode != FRESH_MODE
    if switch:
        if tweaks is None:
            tweaks = keys.Tweaks()
        cmds.evaluationManager(mode=FRESH_MODE)
        tweaks.restore(skip)
    _DAG.append({} if (FRESH_MODE if switch else mode) == "off" and _live() else None)
    try:
        yield
    finally:
        _DAG.pop()
        if switch:
            cmds.evaluationManager(mode=mode)
            tweaks.restore(skip)


class _Session(object):
    """The solve's temporary writes: autoKey off, the original of every plug recorded on its
    first write, `values()` the last value written to each, `restore()` every original back in
    reverse order and autoKey as it was. A plug `keys.writable` refuses is not written: it lands
    in `skipped`, once."""

    def __init__(self):
        self.original = OrderedDict()
        self.last = OrderedDict()
        self.skipped = {}
        self._writable = {}
        self._auto = None

    def __enter__(self):
        self._auto = cmds.autoKeyframe(query=True, state=True)
        cmds.autoKeyframe(state=False)
        return self

    def __exit__(self, *exc):
        self.restore()
        cmds.autoKeyframe(state=self._auto)
        return False

    def allowed(self, plugs):
        """True when every plug can be written; the first refusal is remembered by plug."""
        for plug in plugs:
            if plug not in self._writable:
                self._writable[plug] = keys.writable(plug)
            ok, why = self._writable[plug]
            if not ok:
                self.skipped.setdefault(plug, why)
                return False
        return True

    def writable(self, plugs):
        """True when every plug can be written - asked as `allowed` asks, but a refusal is NOT
        recorded: a place the pose would like but the control cannot take is no skipped plug
        (its turn is keyed; the measure says where the bone landed)."""
        for plug in plugs:
            if plug not in self._writable:
                self._writable[plug] = keys.writable(plug)
            if not self._writable[plug][0]:
                return False
        return True

    def set(self, plug, value):
        if plug not in self.original:
            self.original[plug] = float(cmds.getAttr(plug))
        cmds.setAttr(plug, value)
        self.last[plug] = float(value)

    def keep(self, plug):
        """The plug's value recorded as written, without writing it: what an animation's walk
        keys for a channel the solve left as it stands. Setting a channel to its own value
        dirtied the rig for nothing (2026-10-27)."""
        if plug not in self.last:
            value = float(cmds.getAttr(plug))
            self.original.setdefault(plug, value)
            self.last[plug] = value

    def get(self, plug):
        return self.last[plug] if plug in self.last else float(cmds.getAttr(plug))

    def values(self):
        return OrderedDict((self._spelled(plug), value) for plug, value in self.last.items())

    @staticmethod
    def _spelled(plug):
        node, attr = plug.rsplit(".", 1)
        return _name(node) + "." + attr

    def restore(self):
        """Every original back, newest first - but a plug whose last write WAS its original:
        it holds that value already."""
        for plug in reversed(list(self.original)):
            if self.last.get(plug) == self.original[plug]:
                continue
            try:
                cmds.setAttr(plug, self.original[plug])
            except RuntimeError:
                pass


# ------------------------------------------------------------------ the solve

def _plain(members):
    """The members as plain game leaves (a path and a namespace dropped), each once, in order."""
    out = []
    for leaf in members or ():
        leaf = leaf.split("|")[-1].split(":")[-1]
        if leaf not in out:
            out.append(leaf)
    return out


def _analytic(base):
    """Is the control's FKX joint below it (its world a constant piece of the control's)?"""
    return bool(base.fk and base.fkx) and base.fkx.startswith(base.fk + "|")


def _children(game):
    """{leaf: [child leaves]} of the game skeleton (`game_bones`: {leaf: long path})."""
    leaf_of = dict((path, leaf) for leaf, path in game.items())
    out = {}
    for leaf, path in sorted(game.items(), key=lambda item: item[1]):
        parent = leaf_of.get(path.rsplit("|", 1)[0])
        if parent is not None:
            out.setdefault(parent, []).append(leaf)
    return out


#  a Tools knot (2026-10-21): 1P Setup's chest is a plain knot (`Chest_1P_ctrl`) driving FKSpine3_M
#  through our parentConstraint and Maya's pairBlend; the control's own channels are not
#  writable, the knot's are (`maya_tools.knotplan`'s markers, spelled here: rigsolve imports no
#  Tools module)
KNOT_KIND = "skeldarKnot"
KNOT_OF = "skeldarKnotOf"
KNOT_ATTACH = "attach"
KNOT_FULL = 0.999          # attach at least this: the control follows the knot alone


def knot_driver(control):
    """The plain knot (kind "knot") that drives `control` through our one parentConstraint - its
    long path - else None (no knot, another kind, several)."""
    try:
        if not control or not cmds.objExists(control):
            return None
        return _knot_driver(control)
    except (AttributeError, RuntimeError, ValueError):     # nothing to ask: no knot
        return None


def _knot_driver(control):
    cons = [c for c in cmds.listRelatives(control, children=True, type="parentConstraint",
                                          fullPath=True) or []
            if cmds.attributeQuery(KNOT_OF, node=c, exists=True)]
    if len(cons) != 1:
        return None
    tops = cmds.ls(cmds.getAttr(cons[0] + "." + KNOT_OF) or "", long=True) or []
    if len(tops) != 1 or not cmds.attributeQuery(KNOT_KIND, node=tops[0], exists=True) or \
            cmds.getAttr(tops[0] + "." + KNOT_KIND) != "knot":
        return None
    targets = cmds.parentConstraint(cons[0], query=True, targetList=True) or []
    if [cmds.ls(t, long=True)[0] for t in targets if cmds.ls(t, long=True)] != tops:
        return None
    return tops[0]


def _main_path(rig):
    """The long path of the rig's `Main` (`rig.main`, else its namespace's `Main`), or None when
    it is missing or ambiguous."""
    name = getattr(rig, "main", None) or maya_rigs.node(rig, maya_rigs.MAIN)
    found = cmds.ls(name, long=True) or []
    return found[0] if len(found) == 1 else None


class Solver(object):
    """The rig's structure for one set of members, read ONCE: the game bones, the bases, the
    member filter and its notes, the limbs the members touch, the held bones (`held_bones`) and -
    when asked (`main`) - Main's path. A pose solves one frame on it (`solve(rig, wanted,
    members)` is `Solver(rig, members).solve(wanted)`); an animation (2026-10-03) solves every
    frame of its walk on one Solver, each frame's eulers seeded with the previous frame's values.

    The ROOT is never a member - the character stays where it stands. An animation carrying its
    travel asks for `main`: then a frame whose `wanted` holds the game root turns and moves Main
    onto it FIRST (`_Job._main`), and everything below solves against the moved Main."""

    alias, back = {}, {}           # a native skeleton's leaves <-> UE ones (`aliases`)

    def __init__(self, rig, members, main=False, placed=(), steady=False):
        self.rig = rig
        # an animation's walk (2026-10-21): every frame writes the translate of a placed member
        # already on its place too (`_Job._place`), so the frame takes a key - a pose keys none
        self.steady = bool(steady)
        self.game = game_bones(rig)
        # a native skeleton's leaves are spoken as UE ones inside (`aliases`, PlayerMale)
        self.alias = getattr(self.game, "alias", {})
        self.back = dict((ue, native) for native, ue in self.alias.items())
        if self.alias:
            members = _to_ue(self.alias, members)
            placed = _to_ue(self.alias, placed)
        self.bases = bases(rig)
        self.pelvis = _root_of(self.bases)       # RootX_M's bone: a part rig's anchor, else the pelvis
        self.root = maya_rigs.leaf(rig.skeleton_root) if rig.skeleton_root else None
        self.root = self.alias.get(self.root, self.root)
        # the members as `measure` reads them: plain leaves, the root out
        self.leaves = [leaf for leaf in _plain(members) if leaf != self.root]
        self.members = []
        self.notes = OrderedDict()
        driven, missing = [], []
        for leaf in self.leaves:
            if leaf in self.bases and self.bases[leaf].fk:       # the pelvis's is RootX_M
                self.members.append(leaf)
            elif pm.is_helper(leaf) or pm.is_twist(leaf):
                driven.append(leaf)
            else:
                missing.append(leaf)
        if driven:
            self.notes["driven"] = DRIVEN % (len(driven), _named(driven))
        if missing:
            self.notes["missing"] = NO_CONTROL % (len(missing), maya_rigs.label(rig),
                                                  _named(missing))
        # the limbs the POSE touches (a held bone never poses a limb's IK half) ...
        self.limbs = limb_members(self.members)
        # ... and the bones a member's solve would move off their rigid follow (`held_bones`),
        # solved onto their targets with the members - structurally for `controls`, those with
        # a target for a frame's solve
        numeric = set(leaf for leaf, b in self.bases.items()
                      if b.fk and b.fkx and not _analytic(b))
        controlled = set(leaf for leaf, b in self.bases.items() if b.fk)
        self.held_all = held_bones(self.members, _children(self.game), numeric, controlled)
        # the IK spine's nodes (2026-10-20), read once when the pose holds a bone the spline
        # carries; a frame whose spine SHOWS IK fits them (`_Job._ik_spine`)
        self.spine_posed = any(leaf in self.members for leaf in SPINE_FIT)
        self.spine_nodes, self.spine_missing = fkikspine.spine(rig) if self.spine_posed \
            else (None, "")
        self.main_asked = bool(main)
        self.main = _main_path(rig) if main else None
        self.spelled = {}          # {control path: its short name}, the seed's spelling
        # the members whose PLACE is the pose's too (`posemath.Transfer.placed`: a twin's
        # card, 2026-10-20): their FK controls are moved as well as turned (`_Job._place`)
        self.placed = set(_plain(placed)) & set(self.members)
        # FK controls a Tools knot drives (1P Setup's chest, 2026-10-21): the knot is written in
        # their place (`_Job._turn` / `_move`) - else the chest was «not posed» and the 1P body
        # kept its take's torso under every card
        self.knots = {}
        for leaf, base in self.bases.items():
            knot = knot_driver(base.fk) if base.fk else None
            if not knot:
                continue
            self.knots[base.fk] = knot
            # a knot drives its control in world: it does NOT follow a posed ancestor (the
            # pelvis), so it is held on its target like a bone that would not follow rigidly
            # (Pose with the pelvis and no chest: the chest stood 92 deg off where the
            # pelvis put it, and the arms with it)
            path = self.game.get(leaf)
            if leaf not in self.members and leaf not in self.held_all and path and any(
                    path.startswith(self.game[m] + "|") for m in self.members
                    if m in self.game):
                self.held_all.append(leaf)

    def solve(self, wanted, seed=None):
        """Solution for one frame - exactly `solve(rig, wanted, members)`'s, the structure
        reused. `seed` ({spelled plug: value}, a previous frame's `Solution.values`) is the
        nearest-euler reference of every control it names all three rotate channels of, else
        the control's current rotate. With `main` and the game root in `wanted`, Main is turned
        and moved first onto `O^-1 . wanted[root]` (`O = rigid(G_root) . rigid(Main)^-1`, sampled
        each frame) and its values land in `values`; a Main that cannot be written is left and
        named (`MAIN_KEPT`)."""
        return _Job(self, _keys_to_ue(self.alias, wanted) if self.alias else wanted, seed).run()

    def measure(self, wanted):
        """`measure(rig, wanted, members)`, the structure reused."""
        wanted = dict((self.alias.get(leaf.split(":")[-1], leaf.split(":")[-1]), pm.rigid(m))
                      for leaf, m in (wanted or {}).items())
        deg, cm, at = worst(_rows(self.rig, self.bases, self.game, wanted, self.leaves, self.placed))
        return deg, cm, self.back.get(at, at)

    def controls(self):
        """`controls_for(rig, members)`: the controls a press would key, in solve order - Main
        first when asked (`main`)."""
        out = [self.main] if self.main else []
        member_set = set(self.members)
        for leaf in self.members + [h for h in self.held_all if h not in member_set]:
            control = self.bases[leaf].fk
            control = self.knots.get(control, control)
            if control and control not in out:
                out.append(control)
        for (kind, side), how in self.limbs.items():
            limb, suffix = LIMBS[kind], "_" + side
            ik, pole = _one(self.rig, limb.ik + suffix), _one(self.rig, limb.pole + suffix)
            if not ik or _Job._guard(ik, pole):
                continue
            nodes = [ik]
            if limb.toes:
                nodes.append(_one(self.rig, limb.toes + suffix))
            if how["pole"]:
                nodes.append(pole)
            out.extend(n for n in nodes if n and n not in out)
        if self.spine_nodes is not None and _spine_weight(self.rig) > HALF_EDGE:
            out.extend(n for n in fkikspine._ik_controls(self.spine_nodes) if n not in out)
        return out


def _spine_weight(rig):
    """The spine's FK/IK blend as a weight (0 FK, 1 IK); 0 for a rig without the switch."""
    node = _one(rig, SPINE_SWITCH)
    if not node:
        return 0.0
    return float(cmds.getAttr(node + "." + BLEND)) / fkik.BLEND[fkik.IK]


class _Job(object):
    """One frame's solve on a `Solver`'s structure: the samples, the targets and the writes."""

    # what `__init__` / `sample` set, as defaults for a job built without them
    spine = None
    spine_posed = False
    spine_seeded = False
    placed = frozenset()
    steady = False

    def __init__(self, solver, wanted, seed=None):
        self.rig, self.game, self.bases, self.root = solver.rig, solver.game, solver.bases, \
            solver.root
        self.pelvis = getattr(solver, "pelvis", PELVIS)
        self.wanted = dict((leaf.split(":")[-1], pm.rigid(m)) for leaf, m in (wanted or {}).items())
        self.seed = dict(seed or {})
        self.spelled = solver.spelled
        self.notes = OrderedDict(solver.notes)
        self.limbs = solver.limbs
        self.held_all = solver.held_all
        # the held bones with a target this frame solve with the members
        self.held = [leaf for leaf in self.held_all if leaf in self.wanted]
        self.placed = solver.placed
        self.steady = getattr(solver, "steady", False)
        self.members = solver.members + self.held
        self.member_set = set(self.members)
        # Main carries the travel when asked and this frame says where the game root goes
        self.main = solver.main
        self.main_wanted = solver.main_asked and self.root in self.game and \
            self.root in self.wanted
        self.spine_nodes, self.spine_missing = solver.spine_nodes, solver.spine_missing
        self.spine_posed = solver.spine_posed
        self.spine = None          # the spine's nodes when this frame fits its IK half
        self.spine_seeded = False  # the seed's IK spine values taken once, by the first pass
        self.knots = getattr(solver, "knots", {}) or {}
        self.knot_offset = {}      # {control: its rigid world in its knot's}, sampled
        self.session = _Session()

    # ---- sampling

    def sample(self):
        """Everything the solve holds constant, read once before anything moves."""
        self.offset, self.in_control, self.order, self.axis, self.rest_rotate = {}, {}, {}, {}, {}
        self.shown = {}
        if self.main_wanted and self.main:
            # O: the game root in Main - Main stands where `O^-1 . G_root` puts it
            self.main_offset = pm.rigid(_world(self.game[self.root])) * \
                pm.rigid(_world(self.main)).inverse()
            self._remember(self.main)
        for leaf, base in self.bases.items():
            if leaf not in self.game or not base.deform:
                continue
            g, d = pm.rigid(_world(self.game[leaf])), pm.rigid(_world(base.deform))
            self.offset[leaf] = g * d.inverse()
            if base.fkx:
                self.shown[leaf] = _shown(self.rig, base)
        for leaf in self.members:
            base = self.bases[leaf]
            control = base.fk
            if not control:
                continue
            if _analytic(base):
                self.in_control[leaf] = pm.rigid(_world(base.fkx)) * \
                    pm.rigid(_world(control)).inverse()
            self._remember(control)
            knot = self.knots.get(control)
            if knot and float(cmds.getAttr(knot + "." + KNOT_ATTACH)
                              if cmds.attributeQuery(KNOT_ATTACH, node=knot, exists=True)
                              else 1.0) >= KNOT_FULL:
                # the control stands at `offset . W_knot` (our parentConstraint, the offset kept)
                self.knot_offset[control] = pm.rigid(_world(control)) * \
                    pm.rigid(_world(knot)).inverse()
                self._remember(knot)
        if self.pelvis in self.members:
            self.root_offset = pm.rigid(_world(self.bases[self.pelvis].fk)) * \
                pm.rigid(_world(self.game[self.pelvis])).inverse()
        self.blends = dict((key, _blend(self.rig, key[0], "_" + key[1])) for key in self.limbs)
        self.ik = {}
        for key in self.limbs:
            self.ik[key] = self._sample_limb(*key)
        # the spine SHOWN in IK (any of it) with a bone the spline carries posed: its IK half
        # takes the pose too (`_ik_spine`) - the first build posed the FK half only and the
        # spine showed the take, 14-32 deg off, everything above it 6 cm (2026-10-20)
        self.notes.pop("spine", None)
        if self.spine_posed and _spine_weight(self.rig) > HALF_EDGE:
            if self.spine_nodes is None:
                self.notes["spine"] = SPINE_IK % self.spine_missing
            else:
                self.spine = self.spine_nodes

    def _remember(self, control):
        """The control's rotate order, rotateAxis and the rotate values its eulers are taken
        nearest to: the seed's (`_seeded`), else what it shows before anything moved."""
        if control in self.order:
            return
        self.order[control] = int(cmds.getAttr(control + ".rotateOrder"))
        self.axis[control] = tuple(cmds.getAttr(control + ".rotateAxis")[0])
        seeded = self._seeded(control)
        if seeded is None:
            seeded = tuple(float(v) for v in cmds.getAttr(control + ".rotate")[0])
        self.rest_rotate[control] = seeded

    def _seeded(self, control):
        """The control's rotate values in the seed ({spelled plug: value}: a previous frame's
        `Solution.values`), or None when it does not name all three - an animation's frame is
        solved nearest the frame before, so its curves never flip (trap 108), where the take
        the walk has not keyed yet would hand it any old euler."""
        if not self.seed:
            return None
        if control not in self.spelled:
            self.spelled[control] = _name(control)
        found = [self.seed.get(self.spelled[control] + "." + ch) for ch in ROTATE]
        if any(value is None for value in found):
            return None
        return tuple(float(value) for value in found)

    def _sample_limb(self, kind, side):
        """The limb's IK nodes and constants, or None when the rig has no IK for it."""
        limb = LIMBS[kind]
        suffix = "_" + side
        ik, pole = _one(self.rig, limb.ik + suffix), _one(self.rig, limb.pole + suffix)
        align = _one(self.rig, limb.align + suffix)
        game = [name + suffix.lower() for name in limb.game]
        chain = [self.bases.get(name) for name in game[:3]]
        if not (ik and align) or not all(b and b.fkx for b in chain):
            return None
        out = {"ik": ik, "pole": pole, "game": game, "chain": chain, "align": align,
               "k": pm.rigid(_world(align)) * pm.rigid(_world(chain[2].fkx)).inverse(),
               # the IK half as it stands before anything moves (`ik_chain`)
               "ikx": [pm.rigid(_world(b.ikx)) if b.ikx else None for b in chain]}
        self._remember(ik)
        out["guard"] = self._guard(ik, pole)
        if pole:
            ikx = [b.ikx for b in chain]
            side_local = None
            for joints in (ikx, [b.fkx for b in chain]):
                if all(joints):
                    s, e, w = (pm.position(_world(j)) for j in joints)
                    side_local = fkik.pole_side(pm.position(_world(pole)), s, e, w,
                                                pm.rotation(_world(joints[1])))
                    if side_local is not None:
                        break
            out["side"] = side_local
        toes = _one(self.rig, limb.toes + suffix) if limb.toes else None
        ball = self.bases.get(game[3]) if len(game) > 3 else None
        if toes and ball and ball.ikx:
            out["toes"] = toes
            out["toes_joint"] = ball.ikx
            out["toes_rel"] = pm.rigid(_world(toes)) * pm.rigid(_world(ball.ikx)).inverse()
            self._remember(toes)
        return out

    @staticmethod
    def _guard(ik, pole):
        """The IK half's solve attributes off their defaults (sorted plug leaves)."""
        attrs = {}
        for node, names in ((ik, IK_GUARD), (pole, None)):
            if not node:
                continue
            names = names or [a for a in (cmds.listAttr(node, userDefined=True) or [])
                              if a.startswith(POLE_GUARD_PREFIX)]
            for name in names:
                if not cmds.attributeQuery(name, node=node, exists=True):
                    continue
                default = (cmds.attributeQuery(name, node=node, listDefault=True) or [0.0])[0]
                attrs[maya_rigs.leaf(node) + "." + name] = (
                    float(cmds.getAttr(node + "." + name)), [], float(default))
        return fkik.off_default(attrs)

    # ---- targets

    def target(self, leaf):
        """S*[leaf]: where the drive chain of a base should stand - `O_g^-1 . wanted`; the chain
        as it is shown when `wanted` does not hold the bone."""
        if leaf in self.wanted and leaf in self.offset:
            return self.offset[leaf].inverse() * self.wanted[leaf]
        return self.shown.get(leaf)

    def half_blended(self, key):
        """Is the limb `key` shown half way between FK and IK (0 < FKIKBlend < 10) with only PART
        of its chain a member of the pose (a hand card)? Then each half takes the pose relative
        to ITSELF (`target_fk`, `ik_chain`). At 0 or 10 one half IS what shows, and the other
        takes the shown result, as the retarget does - so a switch shows the same limb."""
        if key not in self.limbs:
            return False
        weight = self.blends.get(key, 0.0)
        if not HALF_EDGE < weight < 1.0 - HALF_EDGE:
            return False
        limb = LIMBS[key[0]]
        chain = [name + "_" + key[1].lower() for name in limb.game[:3]]
        return not all(n in self.member_set for n in chain)

    def target_fk(self, leaf):
        """Where the member's FK half should stand: `target(leaf)`, but on a limb half blended
        with only part of its chain posed (`half_blended`) the pose's relation to the parent bone
        (`S*[x] . S*[parent]^-1`) on the FKX parent as it now stands. The transfer's `S*` comes
        relative to the limb as it is SHOWN - the FKX and IKX chains blended - and on a FK half
        that is not what shows it put the hand off its own forearm. So each half takes the pose
        relative to itself (`ik_chain` the IK half): the shown limb, FK and IK slerped, is the
        pose on the shown parent exactly, and the bones the pose does not hold stay where they
        stood (the final review: at a blend of 0.5 a hand card pulled the IK wrist onto the
        blended one, and the forearm moved 5.1 cm, the upper arm 10.6 deg)."""
        aim = self.target(leaf)
        base, side = _game_parts(leaf)
        if aim is None or side is None:
            return aim
        for kind, limb in LIMBS.items():
            if base not in limb.game[1:] or not self.half_blended((kind, side)):
                continue
            parent = limb.game[limb.game.index(base) - 1] + "_" + side.lower()
            above, joint = self.target(parent), self.bases.get(parent)
            if above is None or joint is None or not joint.fkx:
                return aim
            return aim * above.inverse() * pm.rigid(_world(joint.fkx))
        return aim

    def ik_chain(self, info, chain):
        """The IK half's chain targets on a limb half blended with only part of its chain posed
        (`half_blended`): each member bone TURNED by the pose's relation to its parent (`S*[x] .
        S*[parent]^-1`) on the IK half's parent, every other bone by the IK half's own relation
        to its parent as it stood before the solve (the first one by the IK half's relation to
        the shown limb, kept on its target - it follows the clavicle), and every bone PLACED by
        the IK half's own lengths, the first at the IKX joint's place now. So a hand card turns
        the IK hand at the IKX wrist and moves nothing above it (`target_fk`'s other half). The
        shown chain's places would not do: the rig LERPS the two halves' places, so a wrist off
        the blended forearm's frame is where neither half's wrist is (2 cm at a blend of 0.5,
        the halves 40 cm apart)."""
        out = []
        sampled = info["ikx"]
        for index, (name, base) in enumerate(zip(info["game"][:3], info["chain"])):
            was = sampled[index] or chain[index]
            if index == 0:
                if name in self.member_set:
                    turn = chain[0]
                else:
                    shown = self.shown.get(name, chain[0])
                    turn = was * shown.inverse() * chain[0]
                place = pm.position(pm.rigid(_world(base.ikx))) if base.ikx else \
                    pm.position(chain[0])
                out.append(pm._placed(pm.rotation(turn), place))
                continue
            local = was * (sampled[index - 1] or chain[index - 1]).inverse()   # its own bone
            if name in self.member_set:
                turn = pm.rotation(chain[index] * chain[index - 1].inverse()) * \
                    pm.rotation(out[index - 1])
            else:
                turn = pm.rotation(local) * pm.rotation(out[index - 1])
            t = pm.position(local)
            out.append(pm._placed(turn, om.MPoint(t.x, t.y, t.z) * out[index - 1]))
        return out

    # ---- writes

    def _turn(self, node, world_turn):
        """The node's rotate channels for its world rotation to be `world_turn`, its parent read
        now; nearest the values it had before the solve."""
        if node in self.knot_offset:
            # a knot drives it: the knot turned so the control stands at `world_turn` - about
            # the control's own place (the knot keeps its position: `_move` moves it)
            here = pm._placed(pm.rotation(world_turn), pm.position(_world(node)))
            return self._turn(self.knots[node], self.knot_offset[node].inverse() * here)
        plugs = [node + "." + ch for ch in ROTATE]
        if not self.session.allowed(plugs):
            return False
        local = pm.rotation(world_turn) * pm.rotation(_parent_world(node)).inverse()
        channels = joint_channels(local, (0.0, 0.0, 0.0), self.axis[node], self.order[node],
                                  self.rest_rotate[node])
        for plug, value in zip(plugs, channels):
            self.session.set(plug, value)
        return True

    def _move(self, node, point):
        """The node's translate channels for its world position to be `point`: the world
        difference brought into the parent's frame - exact whatever the pivots and the parent's
        scale, a translate moves its node linearly."""
        if node in self.knot_offset:
            # a knot carries it rigidly: the knot moved by the same world step
            knot = self.knots[node]
            delta = om.MVector(point) - pm.position(_world(node))
            return self._move(knot, pm.position(_world(knot)) + delta)
        plugs = [node + "." + ch for ch in TRANSLATE]
        if not self.session.allowed(plugs):
            return False
        delta = om.MVector(point) - pm.position(_world(node))
        step = delta * _parent_world(node).inverse()
        for plug, d in zip(plugs, (step.x, step.y, step.z)):
            self.session.set(plug, self.session.get(plug) + d)
        return True

    def _hold_default(self, node, names):
        for name in names:
            if not node or not cmds.attributeQuery(name, node=node, exists=True):
                continue
            plug = node + "." + name
            if not self.session.allowed([plug]):
                continue
            default = (cmds.attributeQuery(name, node=node, listDefault=True) or [0.0])[0]
            self.session.set(plug, float(default))

    # ---- the pieces

    def _main(self):
        """Main onto the game root's target - the travel of an animation (`Solver(main=True)`):
        turned and moved onto `O^-1 . wanted[root]` before anything else moves, so RootX_M and
        every chain below solve against it. A Main any of whose six channels cannot be written
        (locked, driven by somebody's constraint) is left where it stands, every channel, and
        named (`MAIN_KEPT`) - a Main turned but not moved would carry half the travel."""
        if not self.main:
            self.notes["main"] = MAIN_KEPT % NO_MAIN
            return
        plugs = [self.main + "." + ch for ch in ROTATE + TRANSLATE]
        if not self.session.allowed(plugs):
            plug = next(p for p in plugs if p in self.session.skipped)
            self.notes["main"] = MAIN_KEPT % ("%s %s" % (plug.rsplit(".", 1)[-1],
                                                         self.session.skipped[plug]))
            return
        aim = self.main_offset.inverse() * self.wanted[self.root]
        if self._turn(self.main, aim):
            self._move(self.main, pm.position(aim))

    def _root(self):
        base = self.bases[self.pelvis]
        pelvis = self.wanted.get(self.pelvis)
        if pelvis is None:
            pelvis = pm.rigid(_world(self.game[self.pelvis]))
        aim = self.root_offset * pelvis
        if self._turn(base.fk, aim):
            self._move(base.fk, pm.position(aim))

    def _spine_twist(self):
        """(worst degrees, its leaf) of the spine members the spline carries against their
        targets as the rig now stands - the turn a spline cannot take (its joints follow the
        curve, their twist is the ends' and the middle control's)."""
        out = (0.0, None)
        for leaf in SPINE_FIT:
            if leaf not in self.member_set or leaf not in self.wanted or leaf not in self.game:
                continue
            deg = pm.angle(pm.rigid(_world(self.game[leaf])), self.wanted[leaf])
            if deg > out[0]:
                out = (deg, leaf)
        return out

    def _ik_spine(self):
        """The IK spine onto the pose (the spine shown in IK): the spline's controls fitted as
        Connections' FK -> IK switch fits a frame (`fkikspine.fit_pose`) - the IK root on the
        deformation root's target, IKXSpine1..4 on the deformation joints' (a bone the pose
        does not hold where it shows now). Every channel the fit moves is recorded in the
        session first, so it is put back and its last value keyed; a channel that cannot be
        written leaves the IK half as it is, named. After `_root` (the IK root rides RootX_M)
        and before the levels (Spine5, the neck, the clavicles hang below the deformation
        Spine4)."""
        sp = self.spine
        names = [node + "." + ch for node, ch in fkikspine._cv_plugs(sp)]
        if not self.session.allowed(names):
            plug = next(p for p in names if p in self.session.skipped)
            self.notes["spine"] = SPINE_IK % ("%s %s" % (
                plug.split("|")[-1], self.session.skipped[plug]))
            self.spine = None
            return
        for name in names:
            self.session.set(name, self.session.get(name))   # its original, before the fit
        root_base = self.bases.get(self.pelvis)
        root = self.target(self.pelvis)
        if root is None and root_base is not None and root_base.deform:
            root = pm.rigid(_world(root_base.deform))
        joints = []
        for leaf in SPINE_FIT:
            base = self.bases.get(leaf)
            aim = self.target(leaf) if leaf in self.wanted else None
            if aim is None and base is not None and base.deform:
                aim = pm.rigid(_world(base.deform))
            joints.append(aim)
        if root is None or any(aim is None for aim in joints):
            return
        start = None
        if not self.spine_seeded and self.seed:
            # an animation's frame: the IK spine from the frame before, as the FK controls are
            start = dict((name, self.seed.get(_name(name.rsplit(".", 1)[0]) + "." +
                                              name.rsplit(".", 1)[1])) for name in names)
            if any(value is None for value in start.values()):
                start = None
        self.spine_seeded = True
        values, _worst, _root_worst = fkikspine.fit_pose(sp, root, joints, start)
        for name, value in values.items():
            self.session.set(name, value)

    def _fk(self, leaf):
        """The member's FK control onto its target. Its FKX joint below it and its deformation
        joint standing with that joint: analytic (`L^-1 . S*`). Otherwise numeric, on the
        DEFORMATION joint - so the bone lands: the neck's FKX joint is no child of its control
        (the in-between), and NeckPart1_M takes a share of the head's twist (`SHARE_FROM`), the
        head re-solved inside every probe when it is a member."""
        base = self.bases[leaf]
        aim = self.target_fk(leaf)
        if aim is None or not base.fk:
            return
        if leaf in self.in_control and base.base not in SHARE_FROM:
            self._turn(base.fk, self.in_control[leaf].inverse() * aim)
            self._place(leaf)
            self._knot_place(leaf)
            return
        joint = base.deform or base.fkx
        if not joint:
            return
        after = [other for other, b in self.bases.items()
                 if b.base == SHARE_FROM.get(base.base) and b.side == base.side
                 and other in self.member_set and other in self.in_control]
        self._numeric(base.fk, joint, pm.rotation(aim), after)
        self._place(leaf, after)

    def _knot_place(self, leaf):
        """A member a Tools knot drives (1P Setup's chest): its knot moved so the bone stands at
        its target's place too - the knot carries it in WORLD, so a posed pelvis swings no chest
        along (59.6 cm off with the turn alone, 2026-10-21). A `placed` member was moved already."""
        control = self.bases[leaf].fk
        if control not in self.knot_offset or leaf in self.placed or leaf not in self.wanted \
                or leaf not in self.game:
            return
        error = pm.position(self.wanted[leaf]) - pm.position(_world(self.game[leaf]))
        if error.length() > PLACE_TOL:
            self._move(control, pm.position(_world(control)) + error)
        elif self.steady:
            self._hold_translate(self.knots[control])

    def _hold_translate(self, node):
        """The node's translate written as it stands - an animation's walk (`steady`) keys every
        planned plug on every frame, and a frame whose bone already stood on its place had taken
        no translate key: the curve carried the keys either side across it (Combo_3.anim's
        clavicle 3 cm off between the keys at 8 and 17, 2026-10-21)."""
        plugs = [node + "." + ch for ch in TRANSLATE]
        if self.session.allowed(plugs):
            for plug in plugs:
                self.session.keep(plug)

    def _shows_fk(self, leaf):
        """Does the member's game bone follow its FK half - its limb, or the spine for
        Spine1..4, shown in FK? A half shown in IK is placed by the IK (the end on the FK chain,
        the spline's fit), never by its FK control's move."""
        base = self.bases[leaf]
        if base.limb:
            return _blend(self.rig, base.limb, base.side) <= HALF_EDGE
        if leaf in SPINE_FIT:
            return _spine_weight(self.rig) <= HALF_EDGE
        return True

    def _place(self, leaf, after=()):
        """A member whose place is the pose's (`placed`: a twin's card) - its FK control MOVED
        until its GAME bone stands on its target's place, measured on the bone itself after the
        turn: the bone a target's model would put there wanders (Manny_Rig's game calf, point-
        constrained to AdvancedSkeleton's knee with an offset, 0.06 cm from pose to pose), and a
        move aimed at a model put a twin's calf that far off and keyed a translate for it. A
        control rigid over its bone moves it one to one and lands in one step; the neck's in-
        between follows by the bias's share, so a move is scaled by the response the step
        before measured (`PLACE_ROUNDS` at most); the members `after` (the head under the neck)
        re-solved after every move. Within `PLACE_TOL` nothing moves - no translate key for a
        bone the turns already put there; an animation's walk (`steady`) writes the translate as
        it stands instead, so the frame keys it (`_hold_translate`). A control whose translate
        cannot be written, or a bone its move does not reach, keeps its place quietly: its turn
        is keyed, the measure says where the bone stands."""
        if leaf not in self.placed or leaf not in self.wanted or leaf not in self.game or \
                not self._shows_fk(leaf):
            return
        control, bone = self.bases[leaf].fk, self.game[leaf]
        point = pm.position(self.wanted[leaf])
        mover = self.knots[control] if control in self.knot_offset else control
        plugs = [mover + "." + ch for ch in TRANSLATE]
        if not self.session.writable(plugs):
            return
        gain = 1.0
        for first in [True] + [False] * (PLACE_ROUNDS - 1):
            here = pm.position(_world(bone))
            error = om.MVector(point) - here
            if error.length() <= PLACE_TOL:
                if first and self.steady:
                    self._hold_translate(mover)
                return
            step = error / gain
            self._move(control, pm.position(_world(control)) + step)
            for other in after:
                self._fk(other)
            moved = pm.position(_world(bone)) - here
            response = (moved * error.normal()) / step.length()
            if response < PLACE_RESPONSE:
                # the bone does not follow its control's move: the move taken back
                self._move(control, pm.position(_world(control)) - step)
                for other in after:
                    self._fk(other)
                return
            gain = min(response, 1.0)

    def _numeric(self, control, joint, aim, after=()):
        """The control turned until `joint` stands on `aim` - damped least squares
        (`solve_step`) on the joint's world rotation, its Jacobian by finite differences of the
        control's world rotation, a few rounds; the members `after` (analytic ones: the head
        under the neck) re-solved after every write, a probe's included, when the joint answers
        to them. Its users: the neck's in-between (its joint is not below its control), NeckPart1
        (the head's twist share) and the IK toes (their SC handle aims the toes joint, which does
        not compose rigidly with the control). The last write is always a solution, never a
        probe."""

        def error():
            for leaf in after:
                self._fk(leaf)
            return rotation_vector(pm.rotation(_world(joint)).inverse() * aim)

        now = pm.rotation(_world(control))
        e0 = error()
        if math.sqrt(sum(v * v for v in e0)) < NUMERIC_TOL:
            # already on its target: still WRITTEN, so it is keyed - «always a key on the current
            # frame»; a neck standing on the card's (the same card applied again later to hold a
            # pose) went unkeyed, and a later neck key elsewhere changed this frame (the final
            # review)
            self._turn(control, now)
            return
        for _ in range(NUMERIC_ROUNDS):
            if math.sqrt(sum(v * v for v in e0)) < NUMERIC_TOL:
                return
            columns = []
            for axis in range(3):
                probe = [0.0, 0.0, 0.0]
                probe[axis] = NUMERIC_EPS
                if not self._turn(control, now * turn(probe)):
                    return
                e = error()
                columns.append(tuple((e[k] - e0[k]) / NUMERIC_EPS for k in range(3)))
            step = solve_step(columns, e0)
            if step is None:
                self._turn(control, now)
                error()
                return
            now = now * turn(step)
            self._turn(control, now)
            e0 = error()

    def _toes(self, key, info, foot=None):
        """The IK toes onto the ball's target. `IKXToes` is aimed by an SC handle that hangs
        under `IKToes` (`IKToesHandle_*`, its effector at `IKXToesEnd_*`), and the aim does not
        compose rigidly with the control: the relation `IKToes . IKXToes^-1` read off the rig
        put a 3-axis toe turn 9.88 deg off (Creep, 9.91 Orc D) while the turn is within reach.
        So the relation is the first guess and `_numeric` finishes it; a turn still out of
        reach, the leg shown in IK, is said. `foot`, the IK half's own foot target (a leg only
        part of which is a member, `ik_chain`): the ball's relation to the foot is put on it."""
        self.notes.pop("toes %s %s" % key, None)
        ball = self.target(info["game"][3])
        shown_foot = self.target(info["game"][2])
        if ball is not None and foot is not None and shown_foot is not None:
            ball = ball * shown_foot.inverse() * foot
        if ball is None or not self._turn(info["toes"], info["toes_rel"] * ball):
            return
        joint = info["toes_joint"]
        self._numeric(info["toes"], joint, pm.rotation(ball))
        lost = pm.angle(pm.rigid(_world(joint)), ball)
        if self.blends.get(key, 0.0) > 0.0 and lost > HINGE_DEG:
            self.notes["toes %s %s" % key] = TOES % ("%s_%s" % (key[0], key[1].lower()),
                                                     round(lost, 1))

    def _ik_limb(self, key):
        """The limb's IK half (step 4 of the module's solve), at its end's level."""
        limb, info = LIMBS[key[0]], self.ik.get(key)
        if not info:
            return
        label = "%s_%s" % (key[0], key[1].lower())
        if info["guard"]:
            self.notes["guard " + label] = IK_KEPT % (label, ", ".join(info["guard"]))
            return
        pose_pole = self.limbs[key]["pole"] and info.get("pole")
        self._hold_default(info["ik"], limb.end_attrs)
        if pose_pole:
            self._hold_default(info["ik"], limb.pole_attrs)
        chain = [self.target(name) for name in info["game"][:3]]
        if any(m is None for m in chain):
            return
        # the whole chain a member: its FK half was just solved onto it, so the IK end and the
        # pole read the FKX chain as it now STANDS - the rig's own lengths, where a target's
        # place is a model of them (Manny_Rig's point-constrained calf wanders 0.06 cm from pose
        # to pose, and an IK foot put on the model stood that far off its FK foot). Part of it:
        # the targets, so a hand pose onto an IK arm whose FK half stands elsewhere keeps the arm
        # where it is shown - and, shown half way between FK and IK, the pose on the IK half as IT
        # stands (`ik_chain`), the FK half's likewise (`target_fk`)
        solved = all(name in self.member_set for name in info["game"][:3])
        half = self.half_blended(key)
        if half:
            chain = self.ik_chain(info, chain)
        fkx = [pm.rigid(_world(b.fkx)) for b in info["chain"]] if solved else chain
        aim = pm.rigid(_world(info["align"])) if solved else info["k"] * chain[2]
        if self._turn(info["ik"], aim):
            self._move(info["ik"], pm.position(aim))
        if "toes" in info:
            self._toes(key, info, chain[2] if half else None)
        if pose_pole:
            if info["side"] is None:
                self.notes["side " + label] = NO_SIDE % label
            else:
                s, e, w = (pm.position(m) for m in fkx)
                point = pole_point(s, e, w, pm.rotation(fkx[1]), info["side"])
                self._move(info["pole"], point)
        self._hinge(key, info, chain)

    def _hinge(self, key, info, chain):
        """A limb SHOWN in IK whose upper or middle bone is posed: the FK twist about the bone
        that the IK hinge cannot hold, measured on the IKX joints just solved."""
        self.notes.pop("hinge %s %s" % key, None)
        if self.blends.get(key, 0.0) <= 0.0 or not self.limbs[key]["pole"]:
            return
        turns = []
        for base, aim in zip(info["chain"][:2], chain[:2]):
            if base.ikx:
                turns.append(pm.angle(pm.rigid(_world(base.ikx)), aim))
        if turns and max(turns) > HINGE_DEG:
            bone, joint = ("forearm", "elbow") if key[0] == "arm" else ("calf", "knee")
            self.notes["hinge %s %s" % key] = HINGE % (bone, "%s_%s" % (key[0], key[1].lower()),
                                                       joint, round(max(turns), 1))

    # ---- passes

    def plan_levels(self):
        """The game skeleton's levels the passes walk: every member but the pelvis, and the END
        of every limb a member touches - a thigh alone poses its leg's IK at the foot's depth,
        before anything below the foot (the toes) reads the deformation ankle."""
        self.ends = {}
        for key, info in self.ik.items():
            if info:
                self.ends.setdefault(info["game"][2], []).append(key)
        depths = dict((leaf, depth_of(self.game[leaf])) for leaf in self.members
                      if leaf != self.pelvis and leaf in self.game)
        for leaf in self.ends:
            if leaf in self.game:
                depths.setdefault(leaf, depth_of(self.game[leaf]))
        self.levels = level_order(depths)

    def run_pass(self):
        if self.main_wanted:
            self._main()                          # first: everything hangs below Main
        if self.pelvis in self.members:
            self._root()
        if self.spine is not None:
            self._ik_spine()                      # before Spine5 and all above read Spine4
        members = set(self.members)
        for level in self.levels:
            for leaf in level:
                if leaf in members:
                    self._fk(leaf)
            for leaf in level:
                for key in self.ends.get(leaf, ()):
                    self._ik_limb(key)

    def rows(self):
        return _rows(self.rig, self.bases, self.game, self.wanted, self.members, self.placed)

    def run(self):
        #  no time change to "settle" the rig first: under DG a read after a write is fresh, and
        #  a same-frame currentTime threw away every unkeyed tweak on a keyed channel in the
        #  whole scene (the final review) - `_fresh` puts back what its own switch throws away
        with _one_undo_step(), _fresh(), self.session:
            self.sample()
            self.plan_levels()
            measured = (0.0, 0.0, None)
            for _ in range(PASSES):
                self.run_pass()
                measured = worst(self.rows())
                if measured[0] <= TOL_DEG and measured[1] <= TOL_CM:
                    break
            twist = self._spine_twist() if self.spine is not None else (0.0, None)
            values = self.session.values()
        if measured[0] > TOL_DEG or measured[1] > TOL_CM:
            self.notes["off"] = OFF % measured
        if twist[0] > HINGE_DEG and "spine" not in self.notes:
            self.notes["spine"] = SPINE_SPLINE % (round(twist[0], 1), twist[1])
        skipped = OrderedDict((_Session._spelled(plug), why)
                              for plug, why in self.session.skipped.items())
        return Solution(values, list(self.notes.values()), skipped)


def _rows(rig, all_bases, game, wanted, members, placed=()):
    """`worst`'s rows for the members as the rig stands now: the four unrolled limb bones by
    their drive (`_drive`) and by where they point, every other member by its game bone's whole
    turn; the pelvis by its place too - the one bone a solve places (RootX_M). Every other bone
    stands where the rig's own lengths put it, which a target's place only models (Manny_Rig's
    point-constrained calf wanders 0.06 cm from pose to pose): measured, that read as a miss on
    every pose and re-solved for nothing."""
    by_joint = dict(((b.base, b.side), b) for b in all_bases.values())

    def shown(base):
        if base.base in UNROLLED and base.deform and base.fkx:
            return _drive(rig, base, game[base.leaf])
        return pm.rigid(_world(game[base.leaf]))

    rows = []
    for leaf in members:
        if leaf not in wanted or leaf not in game or leaf not in all_bases:
            continue
        base = all_bases[leaf]
        actual = shown(base)
        direction = None
        child = by_joint.get((CHILD.get(base.base), base.side))
        if base.base in DIRECTION_BASES and child is not None and child.leaf in game:
            offset = (pm.position(shown(child)) - pm.position(actual)) * \
                pm.rotation(actual).inverse()
            direction = (offset.x, offset.y, offset.z)
        rows.append((leaf, actual, pm.matrix(wanted[leaf]), direction,
                     base.base == "Root" or leaf in placed))
    return rows


def solve(rig, wanted, members, placed=()):
    """Solution: the FINAL channel values of the rig's controls that put the `members` (game
    leaves) on `wanted` ({game leaf: matrix} for every target bone - `posemath.targets`, the six
    unrolled bones in drive form). The scene is left exactly as found - the animator's unkeyed
    tweaks on keyed channels anywhere in it included: every temporary `setAttr` is put back,
    autoKey as it was, the evaluation manager as it was - and the round trip is ONE undo step
    (`UNDO_CHUNK`) that changes nothing when undone, nested in a caller's own chunk when there
    is one. `skipped` names the plugs that could not be written (`keys.writable`), `notes` what
    the line should say. One frame on a `Solver` - an animation keeps the Solver for its walk."""
    return Solver(rig, members, placed=placed).solve(wanted)


def controls_for(rig, members, main=False):
    """The controls Apply would key for `members` (long paths, in solve order): each member's FK
    control (`RootX_M` for the pelvis) and each held bone's (`held_bones`: the neck's
    in-between), and for every limb a member touches its IK end (the
    leg's toes too) and - when its upper or middle bone is a member - its pole; a limb whose IK
    solve attributes are off their defaults keeps its IK half and gives none. `main` (an
    animation carrying its travel): Main first."""
    return Solver(rig, members, main).controls()


def measure(rig, wanted, members, placed=()):
    """(worst degrees, worst cm, worst leaf) of the members against `wanted` as the rig stands
    now (after the keys): the four unrolled limb bones by where they point (read in drive
    form), the rest by their whole rotation, the pelvis's position (`_rows`)."""
    return Solver(rig, members, placed=placed).measure(wanted)
