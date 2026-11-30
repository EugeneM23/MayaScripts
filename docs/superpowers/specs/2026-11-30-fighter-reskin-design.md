# The Fighter's new skin (SK_Brute_proto11)

The animator, with `Downloads/SK_Brute_proto11.FBX` (byte-identical to its `(1)` copy): «Это новый
скин для файтера необходимо заменить тот который у нас сейчас в плагине». Asked one thing - the
weapon bones - and answered **keep the sockets in the fists**.

## Measured first (mayapy, both FBXs imported side by side)

- **The skeleton is the Fighter's**: the same 80 joints, the same parents. Every body bone where
  `SK_Fighter_proto6` has it to **0.065 cm** (the whole left arm from `upperarm_l` down, the same
  shift; everything else exact) and turned 0.0008 deg at most.
- **The mesh is new**: 17388 vertices / 34476 faces (was 15526 / 45470), skinned to 67 of the 80
  joints (up to 8 a vertex), two slots on Unreal's default `WorldGridMaterial`, no textures. The
  skin at its bind to 1.2e-4. **The jaw now carries weight** (it carried none), and it stands
  **4.2 deg** off ours: Unreal's ref pose has it at rotate -31.07 about its Z where ours has
  jointOrient -26.87.
- **The weapon bones moved**: `weapon_r` / `weapon_l` stand at his hips on the midline
  (x ±3, y 91.5), 57 cm from the hands - an export artifact (two hands' worth of a held pose left
  in the bind). They carry no weight. Kept as ours, in the fists in UE's convention (asked).
- `ik_hand_gun` / `ik_hand_l` are turned differently (unweighted; the rig's own rule places them
  from the hand) - kept as ours, as the sockets are. `helm` is the same in world.

## The build

The rig is not rebuilt: AdvancedSkeleton stands on bones that did not move. Only the mesh changes.

1. `sources/fighter/SK_Brute_proto11.FBX` - the animator's file, copied in.
2. `make_fighter_reskin.py <scene .mb>` (mayapy, one process a scene; no argument: both) puts the
   new mesh in place of `Fighter_Body` in `sources/fighter/Fighter_Source.mb` and
   `Fighter_RigBuilt.mb`:
   - the FBX imported into a namespace, its weighted bones checked against ours (places to 0.1 cm);
   - **the jaw turned onto the FBX's** (it rides the head with no control; an exported clip writes
     its local rotation, so a bind 4.2 deg off Unreal's would turn the game mesh's jaw in every clip);
   - a copy of the FBX's mesh at its bind, `Fighter_Body`, skinned to our game joints with the FBX's
     weights vertex for vertex, its two slots on two materials of ours (`Fighter_Mat0`,
     `Fighter_Mat1`), the old mesh's parent and locks;
   - the old mesh, its skin and its materials out, the FBX's namespace out, one bind pose over every
     joint (traps 79 / 91);
   - refuses unless every vertex stands on the FBX's to 1e-3 cm, the normals agree, the skin is at
     its bind.
3. `make_fighter_assets.py sources/fighter/Fighter_RigBuilt.mb` - unchanged road:
   `assets/Fighter_Rig.ma`, `Fighter_Skeleton.ma`.
4. The portrait (`make_character_portraits.py`, `PORTRAITS_ONLY=Fighter`, a disposable GUI Maya),
   `character_skeletons.json` re-run.

## Proof

`verify_fighter.py <a UE clip> sources/fighter/SK_Brute_proto11.FBX`: the old gates with the new
skin (gate 4: every vertex on the FBX's, every weighted bone to 0.1 cm, the jaw's turn on the FBX's,
the weapon sockets ours by choice), and a new gate 13: under the clip retargeted through the button,
every vertex where the FBX's own skin puts it with its joints on our rig's bones.

Not built: the FBX's materials as textures (it carries none - Add paints a palette colour, as
before); its weapon sockets and ik helper turns (kept ours).
