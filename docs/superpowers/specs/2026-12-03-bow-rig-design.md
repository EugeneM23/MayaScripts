# The bow: a rigged left-hand weapon with a paired export

The animator, 2026-12-03, after the game's bow and arrow were pulled into their Maya: «сделай удобные
контроллеры для управления луком и стрелой. Так же нужна какая-то система констрейнов (которую можно
включать отключать). Которая автоматически будет изгибать древко лука в зависимости от натяжки тетивы.
После нужно будет встроить лук к нам в пайплайн, как оружие для левой руки». Brainstormed one question
at a time; the answers are quoted where they decided something.

## How the bow works in the game (Atone, read 2026-12-03)

- **The bow is its own actor**, `BP_Bow` (`AAtoneHandheldBow`). In hand it hangs on the character's
  `weapon_l_socket` (bone `weapon_l`, offset (7.688, 0.566, -1.700) cm, rotation roll -175.545 /
  pitch 13.072 / yaw 87.839 deg, read off `SKM_Manny_Simple_3p` and `SK_Mannequin_proto`); the
  bow's skeletal mesh sits on the actor root with no offset of its own.
- **It has its own skeleton**, `SK_SparrowBow`, 13 bones: `bow_base` (root), per limb
  `bow_shaft_{top,bott}_01..03`, `bow_string_{top,bott}`, `rvn_bow_feathers_{top,bott}`, and
  `bow_string_mid` with its child `arrow_nock`. Mesh `SKM_SparrowBow`, 7948 vertices.
- **Its own clips** `AS_BowRig_*` (folder `/Game/Prototype/Weapons/Bow/Animation/Bow/`) play
  paired with the character's `AM_Bow_*` montages: a notify on each character montage starts the
  matching `AM_BowRig_*` on the bow at the same rate and position. Names pair
  `AS_Bow_<Action>` <-> `AS_BowRig_<Action>` (Draw, Shot, QuickShot, QuickShotHold, Equip,
  UnEquip, Melee; Ready and FullDraw are loops without montages).
- **The nocked arrow is not an actor**: a static mesh component (`SM_SparrowArrow`, 85 cm, origin at
  the tail centre, +Z tail to tip) on `arrow_nock`. Its axis must pass through the arrow rest point
  **R = (2.1345, 0.0172, 4.3811) cm in `bow_base` space** (UE axes) in every pose. The fired arrow
  is a separate projectile actor; neither matters to this rig.
- **The limbs bend in the game clips**, bone by bone about the bone's own X. Measured on
  `AS_BowRig_Draw` (UE, string centre's distance back from rest -> top limb 01/02/03):
  14 cm -> -1.3/-1.8/-2.3 deg, 30 cm -> -5.1/-6.0/-6.2, 51 cm -> -10.1/-11.6/-11.4,
  59 cm (full draw) -> -11.9/-13.7/-13.4. The bottom limb mirrors it. The string's end bones turn
  toward the string centre.

## Decisions

1. **The bow's own animation goes to the game** («Мы должны экспортить анимации лука в игру да»):
   the controls drive the real `SK_SparrowBow` joints, and the export carries baked joint
   rotations only. No constraint, curve or attribute of the rig reaches Unreal.
2. **The hand knows nothing about the string** («рука ничего не знает о тетиве ... руку я сам буду
   анимировать»). No space switch, no IK follow between the right hand and the string.
3. **String: a Draw slider plus a free control** (option C, with the hand taken out). `Draw` 0..1
   carries the string back along the game's draw path; `String_CTRL` offsets it on top.
4. **Auto-bend is a Maya-only convenience** («Автоматический изгиб только в мае на риге мне просто
   для удобства анимирования нужно»), calibrated on the game's `AS_BowRig_Draw` so new clips bend
   the way the existing ones do (option A of two; the physical constant-string-length solve was
   not taken).
5. **The arrow lives on the string only** («A, только на тетиве»): no hand or world space.
6. **The bow pairs with the character clip on export** («A, в паре»).
7. **The repository is public**, and the Paragon bow ships in it like Manny and the Orc: the
   animator decided on 2026-09-28 that the repository goes public whole, Epic's content included.
8. **Either hand** (the same day, after the left-hand version shipped: «а чего лук нельзя взять в
   правую руку? Исправь это»): the hand the animator picks. The game's hand gets the game's socket;
   the other gets its world mirror through the rig's two weapon bones, the arrow on the other side
   of the riser.

## Part 1 - the rig (`SkeldarAnim/maya_scenesetup/bowrig.py`)

Built by code on top of the imported `SKM_SparrowBow` (joints and skin untouched); `remove()` takes
every node it made away and leaves the plain skinned bow.

| Control | Does |
|---|---|
| `Bow_CTRL` on `bow_base` | places the bow; carries every switch below |
| `Draw` (0..1, on `Bow_CTRL`) | moves the string centre from rest to the game's full draw along the game's path |
| `String_CTRL` | free offset of the string centre on top of `Draw` |
| `LimbTop_FK`, `LimbBot_FK` | a turn of each limb added on top of the auto-bend, spread over its three bones |
| `Arrow_CTRL` | roll and a small offset of the arrow on the string (drives `arrow_nock`) |

**Switches** on `Bow_CTRL`, each 0..1, keyable:

- `autoBend` - limb bend from tension. Tension = distance of the string centre from its rest
  position. A piecewise-linear curve per bone (measured, below) gives the bend; `bendScale`
  multiplies it; at 0 the limbs are straight but for the FK controls.
- `stringAim` - the string's end bones aim at the string centre.
- `arrowRest` - the arrow's axis passes through R; at 0 the arrow keeps the nock's own turn plus
  `Arrow_CTRL`.

**Calibration** is measured in Maya, not converted by hand: `AS_BowRig_Draw.fbx` (exported from
Unreal) is merged onto the bow in mayapy, and for each of its 76 frames the string centre's offset
from rest and every limb bone's rotation relative to its bind are read in the joints' own Maya axes
(`docs/superpowers/plans/measure_bow_bend.py`, measured 2026-12-03):

- **Tension is the offset projected on the draw direction**, clamped at 0 - not the distance. The
  clip's first frames pinch the string 4 cm sideways with the limbs still straight. Draw direction
  (Maya, `bow_base` space) = the clip's full-draw offset (-3.917, 59.169, 7.621), 59.79 cm.
- Every limb bone bends about its own X (full draw: top -11.93/-13.65/-13.39, bottom
  -11.93/-14.32/-12.36 deg) with up to 0.48 deg about Y/Z; all three components are kept.
- 13 knots reproduce all 76 frames within 0.036 deg. Past full draw the bend holds.
- `Draw` moves the string in a straight line from rest to that full-draw offset.
- R in Maya's `bow_base` space is (2.1345, -0.0172, 4.3811): Unreal's Y flips (the string centre
  stands at -15.34 there and +15.34 here). The game's own `AS_BowRig_FullDraw` passes the arrow
  1.06 cm from R; the rig's `arrowRest` passes it through exactly.

## Part 2 - the pipeline

**Catalog.** `Weapon` gains a `kind` field, default `"mesh"`. A row `Sparrow_Bow` ("Sparrow Bow",
bone `weapon_l`, scale 1.0, kind `"rigged"`). Assets `SkeldarAnim/assets/Sparrow_Bow.fbx` and
`Sparrow_Arrow.fbx`, built by `docs/superpowers/plans/make_bow_asset.py` from
`sources/weapons/bow/` (the Unreal exports and `export_bow_from_unreal.py`).

**Add Weapon** for a rigged row imports the FBX whole (joints kept), builds the rig, puts the arrow
on `arrow_nock` and stands the bow where the game's `weapon_l_socket` puts it relative to
`weapon_l`. From there the existing machinery holds it: `Bow_CTRL`'s hierarchy is the weapon that
drives `weapon_l` (`bonedrive.link`), and the left hand holds it through Connections. Remove Weapon
removes the bow with its rig.

**Paired export** (`SkeldarAnim/maya_uebridge/bowpair.py`). After a character clip named
`AS_Bow_<Action>` has gone to Unreal through the bridge's live roads (Export to uasset, the
moveset's slot export - both `export_hierarchy` then `reimport_script`), if the scene holds a rigged
bow: the bow's joints are copied onto a temporary plain skeleton at world level (its root as the
import stood it, so no hand or group rides into the file - trap 182), baked over the same range,
exported in Unreal's layout and reimported as `AS_BowRig_<Action>` in
`/Game/Prototype/Weapons/Bow/Animation/Bow/` on `SK_SparrowBow`; a new import script creates it
when it does not exist yet (the bridge only had a reimport). A clip without the `AS_Bow_` prefix
exports as before, and the status line says why the bow did not go. The status line reports both.

**The bow never becomes the character's export target.** Its root joint carries a marker, and the
bridge's root search (selection, connected character, the only skeleton) skips marked roots, so
selecting `Bow_CTRL` and exporting still exports the character.

**Either hand.** A rigged row goes to the picked hand with a zero grip; the game's socket lives
inside the rig, mirrored for the right hand (`bowrig.hold_in`, decision 8).

## Verification

- Unit tests (fake `cmds`): the catalog row and `kind`, the bend table's interpolation, the pair
  name rule.
- `verify_bow_rig.py` (mayapy): the game's `AS_BowRig_Draw` imported on a plain bow; the rig's
  string set to each frame's string position; every limb bone within 0.5 deg of the game's on all
  74 frames; switches at 0 give straight limbs / free string ends / a free arrow; at full draw the
  arrow passes within 0.5 cm of R; `remove()` leaves no node of ours.
- `verify_bow_weapon.py` (mayapy): Add Weapon on a rig puts the bow on `weapon_l` where the game's
  socket does; Remove Weapon cleans up; the paired export writes an FBX of the 13 bow joints with
  keys over the clip's range.
- A test reimport into a scratch Unreal folder, never over the real `AS_BowRig_*`, confirms the
  exported FBX imports on `SK_SparrowBow`.
- The live look in the animator's Maya is theirs.
