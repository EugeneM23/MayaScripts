# PlayerMale: the Lugal hero on his own skeleton, in our pipeline and back to Unity

2026-12-09. The animator: «C:\!!!Work\Lugal\work\Assets\Game\3d\Characters\Male Character\PlayerMale_v6.fbx -
нужно интегрировать персонажа в наш пайплайн». Asked, answered:

- **His native skeleton**, and the exported file must work in the Unity game as v6 does AND every system of the
  plugin must work on him («Нам нужен родной скелет. Все старые системы должны работать после выгрузки»;
  «Unity + наш плагин»).
- **Body + HEAD1 by default, everything else clothing** (Inventory > Armor rows, one per slot).
- **Weapon bones as on the UE5 skeleton** («Нужно добавить weapon bone как в ue5 скелете»).

## Measured (`PlayerMale_v6.fbx`, read in mayapy, nothing written)

- **57 joints**: `Root > Hip > Spine1..4 > Neck > Head`, `Jaw`, `Left_/Right_Eye`, clavicles `*_Shoulder`,
  `*_Arm` / `*_ForeArm` / `*_Hand`, five fingers of three joints each and no metacarpals (`*_Finger1..3` is the
  index), `*_Thigh` / `*_Knee` / `*_Ankle` / `*_Toes`. Side as a PREFIX, bones down local X (left side −X), no
  twist joints. The same skeleton the 2026-09-05 AS rig was built on (`as_playermale_rig_procedure.py`).
- **17.5 units tall** in a cm scene. Unity imports it with `globalScale: 10`, `useFileScale: 1`, as a
  **Humanoid** whose avatar maps 55 bones BY NAME (`PlayerMale_v6.fbx.meta`: `Hip`→Hips, `Spine1`→Spine,
  `Spine3`→Chest, `Left_Shoulder`→LeftShoulder, ...; `Spine2`, `Spine4` and `Root` unmapped).
- **70 skinned meshes**, all on that one skeleton:
  - `Body` (3918 v, 55 influences);
  - `HEAD1..3` (head, eyes, two eyelash meshes each);
  - `HAIR1..4` (hair, beard, moustache; HAIR2 adds a headband);
  - `CLOTH1..4` (top, bottom/skirt, gloves, shoulder spikes, helmet, boots/sandals, tails, belt, bag, ...);
  - `DETALES` (pants ×3, turban, helmet, two scarves, headband, crown);
  - `Jubka_dla_pereodevanija` (a loose skirt).

  CLOTH3, CLOTH4 and DETALES are hidden in the file; every HEAD and HAIR set is shown at once, overlapping.
- **Textures** are not in the FBX; they live beside it in the Unity project (`All_Textures/` - Body, Head*_Hair*_Cloth*,
  Detales_textures, Textures_cloth_varvar, ...). Only `Body`'s material names a file, and that path is a photo.

## The rule: his skeleton is the game skeleton, the plugin learns it

Not a UE skeleton at his proportions (the Swordman / Fighter road): the game reads his avatar by bone name, and a
skeleton that is not his would need a bake back at every export. His 57 joints stay exactly as they are - names,
parents, joint orients - and everything else adapts.

### 1. In Maya he stands in centimetres

The assets are built ×10 (175 cm), so every tool that thinks in centimetres (the ragdoll, Walk Builder, Center of
Mass, floor drops, the Auto card's lengths) reads a human. The skin is scaled with its skeleton
(`BPM' = BPM · S⁻¹`), so no vertex moves relative to its bones. The Unity export divides by 10 again (§5).

### 2. Weapon bones as on UE5

`weapon_r` a child of `Right_Hand`, `weapon_l` of `Left_Hand`, unweighted, built the way the plugin's standard
reads a socket (2026-09-30, "One weapon socket for every rig"):

- **Place**: the fist's grip point - the middle of the line from `Right_Pinky1` to `Right_Finger1`, moved toward the
  palm by the measured gap between the knuckle line and the palm's centre as on Manny (`hand_r` → `weapon_r` against
  `pinky_01_r` / `index_01_r` in `manny_skeleton_template.json`, re-expressed in his hand's size).
- **Frame**: UE's - the grip line (pinky → index knuckles) along +Z, the palm normal along −Y, X = Y × Z; so a
  catalog weapon at zero grip stands in his fist as it does in Manny's.
- `weapon_l` is the behaviour mirror of `weapon_r` (`S · M · S`), as on Manny.

They ride into the Unity file: a Humanoid avatar ignores transforms it does not map, and the weapon's motion is what
the game needs from them. (If the game must not see them, the export can drop them - one flag, said on the line.)

No camera bones, no ik helpers, no twist joints: none is in his game skeleton, and Camera Setup refuses him by name
as it refuses the UE4 Mannequin.

### 3. The rig

AdvancedSkeleton by the 2026-09-05 procedure (`as_playermale_rig_procedure.py`), rebuilt on the ×10 skeleton in a
disposable GUI Maya: the hold of the eight colliding names, the fit ends from the geometry, IK ends on AS's frames,
the hand frame from `HAND_FRAME_IN_BONE`, finger SDK axes calibrated. Then the house rules every shipped rig has:

- the game skeleton driven by point + orient + scale `-mo` (his game bones follow FK translations, Manny's way);
- `Root ← Main` (root motion), a `Root_ctrl` under Main (Add Character makes it);
- Main's ring at Manny's size, `Group.skeldarRetarget` NOT set (twin-style drive: the bones are his own, nothing
  to keep rigid);
- `Group|Geometry` holding Body + HEAD1, the weapon bones following their hands.

`make_playermale_assets.py` (mayapy, a step a process): `PlayerMale_Rig.ma` and `PlayerMale_Skeleton.ma` (the rig
taken off, the bones re-seated), textured from the Unity textures copied into `assets/PlayerMale/` as 2048 JPG,
images named relatively (trap 119/284), the clothing rows' pieces as `assets/Armor/PlayerMale_<piece>.ma`.

Catalog: rows «PlayerMale [rig]» / «PlayerMale [skeleton]», model `PlayerMale`, textured, a portrait, a fire
palette, `character_skeletons.json` re-run.

### 4. Clothing

Everything but Body and HEAD1 becomes `catalog.SKINNED` armor rows (the Playerchar road: rewired onto the wearer's
joints by leaf name, fit refused on another body). Slots: `head` (HEAD2, HEAD3), `hair` (HAIR1..4), `top`
(CLOTH*_verh + its gloves, spikes), `bottom` (skirts, pants, Jubka), `feet` (boots / sandals), `helmet`
(helmets, turban, crown, headbands), `neck` (scarves, necklace), `extra` (tails, belt, bag, bracelet). The exact
grouping per CLOTH set is decided when the pieces are cut, one row per set and slot, and listed in the spec's
addendum. Since `bone` must be one of his joints, a row names his (`Head`, `Spine3`, `Hip`, `Left_Ankle`).

### 5. Back to Unity

A Unity export (`animexport`, a third layout `"unity"`, and Export FBX... picking it when the target skeleton is a
Unity one - `Root` with `Hip` under it):

- the skeleton's top scaled 0.1 for the length of the export (keys on `Root`/`Hip` translate scaled with it, by
  a curve routed through a multiplier, never edited - `fbxlayout`'s pattern), the scene put back exactly;
- plain names, no namespace (as every export);
- bones only, as every animation export.

Proof: the exported FBX read back against `PlayerMale_v6.fbx` joint for joint - names, parents, rest local
translation and joint orient to 1e-4 - plus `weapon_r` / `weapon_l`, and a clip's frames equal to the scene's / 10.
The character file itself (mesh + skeleton) is exported the same way by `export_playermale_fbx.py`.

### 6. The plugin's systems on him

Each measured on the built assets, then fixed where it fails:

| system | road | expected |
|---|---|---|
| Retarget button / bridge import | `maya_rig_retarget` dispatcher → `maya_pmretarget` (PlayerMale names) | works, needs the ×10 rig and travel scale |
| Pose Library | posemath pairs by canonical name (`maya_skeletonmap` recognises `Left_Arm` / `_Shoulder` / `Finger1`) | works; check the map |
| Walk Builder | `target.Retarget` via posemath | works as Mixamo targets did; `weapon_r` for Aim target |
| Weapons / Inventory | `catalog.side_bone` → `weapon_r` / `weapon_l`, hands by the bone's parent | works once the bones exist |
| Connections FK/IK | the AS rig's FKIK nodes | works |
| Auto card / skeleton import | `skeletonmatch` templates, `skeletonimport.transfer` | the template from his asset |
| Delete, Swap, Colour, groups | structure-based | works |

What fails is fixed in the module that owns it, by the convention (names through `maya_skeletonmap`), never by a
PlayerMale branch.

## Proof

`verify_playermale.py <a UE clip>` (mayapy standalone): both rows added, at their bind, 57 + 2 joints, his rest
locals ×10; every vertex where the FBX's skin puts it (×10); weapon bones' frames; the Retarget button (orientations
and limb directions against the clip, lengths his); a sword at zero grip in the fist; a Pose Library card onto him and
off him; Walk Builder onto the skeleton; the Unity export against v6 (§5); Delete. Then each system's own verify
where one exists.

## Not built

The clothing's own textures beyond what `All_Textures` holds; a road back from Unity (his Unity clips into Maya come
through the bridge's Unity source as before); camera bones.
