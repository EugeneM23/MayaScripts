# The bow's game clip onto the rigged bow, in pair with the character's import

The animator, 2026-12-03, the day the rigged bow landed (`2026-12-03-bow-rig-design.md`): «Мне нужно что бы
работал экспорт анимации и лука и персонажа из игры на наш лук и риг». The character half already works -
the bridge's Import puts a game clip on our rig (`rigimport`: import, retarget, bake, source deleted) and
`weapon_l` carries the bow's place in the hand. The bow's own clip (`AS_BowRig_*`: string, limbs, arrow)
never reaches the rig: only the reverse road exists (`bowpair`, Maya -> Unreal). This spec is the
forward road. Brainstormed one question at a time; the answers are quoted where they decided something.

## Decisions

1. **The game's bow clip becomes keys on the bow's CONTROLS** («В контроллеры»), not on its joints: per
   frame the controls are solved so the joints stand as the game's do, and the clip stays editable with
   the same controls; the paired export sends it back unchanged in kind.
2. **No bow in the scene: the import adds it** («Добавить лук сам»): Sparrow Bow goes into the left hand
   of the character that took the clip, as Add Weapon puts it there, and the pair lands on it.
3. **A first-person clip brings the bow's clip too** («Да, и для 1P»): the game plays one `AS_BowRig_*`
   under both views. The export is unchanged - a `_1P` clip still never sends the bow
   (`bowdata.pair_refusal`), so a 1P scene never overwrites the shared bow clip.
4. **In pair, as the export is** (the bow-rig spec's decision 6): no button of its own. Every road that
   lands a character clip - the Import button in every mode, a drop on a rig, several at once, the Auto
   card - brings the bow's clip after it.

## Which bow clip

| Character record | Bow record |
|---|---|
| `AS_Bow_<Action>`, `AS_Bow_<Action>_1P`, `AS_Bow_<Action>_Overlay` | sequence `AS_BowRig_<Action>` |
| montage `AM_Bow_<Action>` (any slot: `UpperBody`, `1P`) | montage `AM_BowRig_<Action>`, its `DefaultSlot` |

Both live in `bowdata.PAIR_FOLDER` (`/Game/Prototype/Weapons/Bow/Animation/Bow/`). The bow's clip is
always fetched from the connected Unreal editor, whatever the character clip's source (Unreal, Unity,
a folder): the game is the only place it lives. Anything else (`AS_Sword_*`, `AM_X`) has no pair and the
import is exactly as before, with no line about a bow.

**Timing.** The bow's clip starts on the character clip's first frame - sequence with sequence, montage
with montage, as the game starts the bow's montage beside the character's (the bow-rig spec, "How the bow
works in the game"). One known difference: the character's `AM_Bow_Melee` cuts `AS_Bow_Melee` from 0.16 s
while `AS_BowRig_Melee` is its own 25 frames from 0, so the SEQUENCE pair of Melee is 4.8 frames off the
game. The status line says so for that clip; the montage `AM_Bow_Melee` is exact.

## Which bow

The bow is found in the hand of the character that took the clip (`equip.occupant(root, "L")`), never by a
scene-wide search: several characters may each hold a bow.

- **Left hand holds a rigged bow**: it takes the clip.
- **Left hand holds nothing or another weapon, and no rigged bow is in the right hand**: Sparrow Bow is
  added to the left hand through `equip.to_hand` (Add Weapon's own path, which replaces what the hand
  held and says so). It is added AFTER the character's bake, so the link takes `weapon_l`'s fresh track
  onto `Bow_CTRL` as for any weapon.
- **A rigged bow in the RIGHT hand**: the game's bow clips are authored for the left hand (the arrow rests
  on the left side of the riser), so nothing is applied and the status line says why.

`bow_base` is never keyed: the bow's place is the hand's (`weapon_l` -> `Socket_GRP`), as in the game,
where the bow mesh sits on the actor root.

## The solve: one game frame -> the controls

The bow's clip is imported as its own skeleton into a temporary namespace (`rigimport.import_source`, so a
montage composes as the character's does), read frame by frame in `bow_base` space (Maya axes, as
`measure_bow_bend.py` reads it), and the temporary skeleton is deleted. The switches stay as the rig
builds them - `autoBend` 1, `bendScale` 1, `stringAim` 1, `arrowRest` 1 - and are not keyed.

- **String.** `offset` = `bow_string_mid`'s translate - `bowdata.BIND_MID`. `draw` =
  clamp(offset . `DRAW_UNIT` / `FULL_TENSION`, 0, 1). `String_CTRL.translate` = offset -
  draw x `FULL_DRAW` (what the slider leaves: the sideways pinch, a pull past full draw);
  `String_CTRL.rotate` = `bow_string_mid`'s rotate (its joint orient is zero - `bowrig` refuses a bow
  with one). The constraint has no offset, so the string centre matches the game's exactly.
- **Limbs.** For each limb bone, `turn` = the euler (xyz) of its game local rotation x the inverse of its
  bind rotation - the quantity the rig composes (`<bone>_REL`). The auto-bend gives `bowdata.bend(tension)`
  with tension from the solved string, so the bone's residual = turn - auto. One FK control spreads its
  turn over three bones (a third each), so `Limb{Top,Bot}_FK.rotate` = the mean residual of the limb's
  three bones x 3. On `AS_BowRig_Draw` the residuals are within 0.036 deg (the calibration), so FK stays
  near zero; a clip whose bones bend unevenly leaves the spread from the mean, and that is reported.
- **String ends** follow the aim (`stringAim` 1); they have no control. Their difference from the game is
  reported, not controlled: up to 19.6 deg on `AS_BowRig_Draw`, 9.9 on `AS_BowRig_Ready`.
- **Arrow.** `arrowRest` stays 1. `Arrow_CTRL` takes the game's `arrow_nock` position in `Arrow_AIM` space
  and a full rotation: Z from that nock through R, X the game's fletching direction projected about that
  axis. The game's own nock leaves the string centre at the start of `AS_BowRig_Draw` (up to about 5 cm,
  where the string is pinched aside), so a translate alone would carry the axis off R. Chosen by the
  animator on 2026-12-03 (quote: «Как в игре»). The game's own clips miss R by up to about 1 cm
  (`AS_BowRig_FullDraw` 1.06 cm), so the tip stays that far from the game's, and that is reported. Moving
  the string afterwards re-aims `Arrow_AIM` through R, and the keyed `Arrow_CTRL` rides on it, so the
  arrow can leave R a little.
- **Keys**: every frame of the bow's clip, on `draw`, `String_CTRL` (translate, rotate), `LimbTop_FK`,
  `LimbBot_FK` (rotate) and `Arrow_CTRL` (translate, rotate); rotations euler-filtered. The bow's earlier
  keys on these channels are cut first - the import replaces the take, as the character's does.
- **Measured, not assumed**: after keying, every bow joint is read back against the game's on every frame.

## Status line

The character's line as today, then one fragment:

`bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within 0.03 deg, string 0.00 cm, string ends 1.40
deg, arrow tip 1.20 cm off the game`

A bow the import had to add leads the fragment with equip's own line, `Sparrow Bow into <character>'s left hand`
(`equip.into_message`), or `Sparrow Bow could not be added - <why>`. When the left hand held another weapon, which
adding the bow takes off, the note names it: `Sparrow Bow into <character>'s left hand - replaced <its label>`. The
bow is added only after the pair has come from Unreal, so a failed fetch adds and replaces nothing. Fragments are
joined with `  |  `.

When nothing came, the reason: `bow: <pair> did not come from Unreal - <the editor's first line>` (a clip the game
does not have and a dead connection give this same line; with no editor answering, the first such line is
repeated at once for the next 60 seconds instead of waiting again), `bow: Sparrow Bow is in the right hand - the game's bow
clips are for the left`, `bow: failed - <first line>` (a crash in the bow's half). A clip whose bow pair starts early
adds `bow: AS_Bow_Melee's bow clip starts 4.8 frames early - import AM_Bow_Melee for the game's timing`. A failure of
the bow's half never undoes the character's import.

## Where it lives

- `SkeldarAnim/maya_scenesetup/bowdata.py`: `import_pair(record name)` -> the bow record's name or ""
  (a montage record's slot suffix, `AM_Bow_Draw_1P`, is the montage `AM_Bow_Draw` read in slot `1P` -
  `records.montage_slot` - and pairs with `AM_BowRig_Draw`); the pure solve pieces (draw and the string's remainder from an offset, the limb residual's
  mean) - no Maya, unit-tested.
- `SkeldarAnim/maya_uebridge/bowimport.py` (new): `with_bow(line, name, root, start)` wraps the bow's half in
  one undo chunk ("UE bow clip", closed in a `finally`, so one Ctrl+Z takes the whole bow clip back) and calls
  `after_landing(name, root, start)`, which goes in this order and changes nothing in the scene until the fetch
  has succeeded: (1) `find_bow` - the rigged bow in the left hand, or the right-hand refusal, adding nothing;
  (2) fetch the pair - the default fetch is the window's `_export_from_editor` funnel, imported lazily, so a
  montage pair composes like any montage; (3) only then `add_bow` when the hand held no bow; (4) `apply_clip` in
  its own try, so a failure there keeps the added note and ends the fragment with `bow: failed - <why>`.
  `apply_clip` imports the pair as a temporary skeleton, solves every frame BEFORE it cuts the bow's old keys
  (a failing solve leaves them as they were), keys with the viewport refresh suspended, measures, and removes
  every namespace the import created, also when the import itself raised.
- An editor that does not answer is remembered for 60 seconds (`UNREACHABLE_SECONDS`): `uelink` waits 15 s per
  discovery, so the next bow clips in that window (the bow's fetch runs for file and Unity character clips
  too, and once per clip of a batch) are answered at once with the same line. Only uelink's "no editor" and
  "no engine" messages are remembered; an asset or script error never is.
- The landing pieces call `with_bow` after a character clip has landed: `rigimport.retarget_imported`
  (the Import button's rig modes, `lineimport`, `autoimport.onto_new_rig`), `skeletonimport.onto_existing`
  and `skeletonimport.onto_skeleton`. Each takes `bow=True`; the character swap and the body-part attach
  (`maya_scenesetup.swap`) pass `bow=False` - they carry the old character's take onto another body and
  must not add, fetch and solve a bow that the swap then deletes.

## Not in this

- The game's `HideBowArrow` curve (the arrow hidden while in flight, through equip and the bash) does not
  become the arrow's visibility in Maya. A separate step if wanted.
- No pair for a bow held in the right hand (above), no pair from a folder or Unity source's own files.

## Verification

- Unit tests (fake `cmds`): `import_pair` for every row of the table above and for clips with no pair; the
  string solve (an offset along the draw, sideways, past full draw, behind rest); the limb mean.
- `docs/superpowers/plans/verify_bow_import.py` (mayapy, the Manny rig): the game's `AS_BowRig_Draw`,
  `AS_BowRig_FullDraw` and `AS_BowRig_Ready` from `sources/weapons/bow/` solved onto a rigged bow in the
  left hand - every limb bone within 0.5 deg of the game's on every frame, the string centre within 0.1 cm,
  the arrow's axis through R; no bow in the hand -> one added, the clip on it; a bow in the right hand ->
  nothing keyed, the reason given; a clip with no pair -> the scene's bow untouched; then the round trip:
  `bowpair.export_bow` of the solved bow against the source FBX, joint by joint.
- In the Atone editor, read only: the pair fetched live through the bridge for `AS_Bow_Draw` and for the
  montage `AM_Bow_Draw`, imported in mayapy and solved.
- The live look in the animator's Maya is theirs.
