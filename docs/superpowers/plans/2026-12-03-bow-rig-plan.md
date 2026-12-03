# Rigged Left-Hand Bow Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** The game's Sparrow bow as a catalog weapon held by `weapon_l`, with controls, switchable
auto-bend / string-aim / arrow-rest constraints, and its own clip exported beside every `AS_Bow_*`.

**Architecture:** Pure numbers and maths in `maya_scenesetup/bowdata.py` (measured from the game,
unit-tested without Maya); the node network in `maya_scenesetup/bowrig.py`, built under the
weapon node `attach.import_weapon` returns; the paired export in `maya_uebridge/bowpair.py`,
called by both live export roads after the character clip lands. Spec:
`docs/superpowers/specs/2026-12-03-bow-rig-design.md`.

**Tech Stack:** Maya 2027 `maya.cmds` / `maya.api.OpenMaya`, mayapy standalone, `unittest`, the
Unreal editor's Python through `uelink.run_script`.

## Global Constraints

- Plugin code under `SkeldarAnim/`; one-off scripts under `docs/superpowers/plans/`; sources under
  `sources/weapons/bow/`. Nothing else at the root.
- Tests: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest discover -s tests -t . -v`
  from the worktree root, all green. No system Python.
- Verify scripts insert THIS worktree's `SkeldarAnim` (computed from `__file__`), print
  `PASS/FAIL nn text`, end with "N of M gates failed" and `os._exit(1 if failed else 0)`.
- Animated nodes: none. Every rig node lives in the weapon's namespace; Remove leaves no node.
- Maya axes (bow_base space): rest string centre (0, 15.3447, 0); full-draw offset
  (-3.917, 59.169, 7.621); R = (2.1345, -0.0172, 4.3811).
- Game socket `weapon_l_socket` on `weapon_l`, Unreal axes: location (7.68814, 0.565543, -1.69955),
  quaternion xyzw (0.718161, 0.685432, 0.108715, -0.051077). Maya/FBX = Unreal mirrored in Y:
  location (x, -y, z), quaternion (-x, y, -z, w).
- The skinned mesh keeps its bind world matrix (inheritsTransform off, its import plugs unlocked at
  both levels first - traps 51, 298), or the hand's motion deforms it twice.
- Commit messages `feat(bow): ...`, bodies plain, ending with the Co-Authored-By line.

---

### Task 1: The measured numbers (`bowdata.py`)

**Files:**
- Create: `SkeldarAnim/maya_scenesetup/bowdata.py`
- Test: `tests/test_bowdata.py`

**Interfaces:**
- Produces: `JOINTS` (13 names), `LIMBS` (6), `BIND_MID`, `FULL_DRAW`, `DRAW_UNIT`, `FULL_TENSION`,
  `KNOTS` (list of `(tension_cm, [18 floats])`, channel order `LIMBS x XYZ`), `REST_POINT`,
  `SOCKET_TRANSLATE`, `SOCKET_QUATERNION` (Maya axes), `tension(offset) -> float`,
  `bend(tension) -> list[18]`, `channel(limb, axis) -> int`, `PAIR_FOLDER`, `PAIR_SKELETON`,
  `pair_name(clip) -> str or ""`.

- [ ] Step 1: tests - `tension((0,0,0)) == 0`; a sideways pinch `(-4, -3.47, -0.2)` gives 0;
  `tension(FULL_DRAW) == FULL_TENSION` within 1e-6; `bend(0)` all zero; `bend(FULL_TENSION)` equals
  the last knot; `bend(2 * FULL_TENSION)` equals the last knot (holds); `bend` at a knot's tension
  equals that knot; midway between two knots is their mean; `pair_name("AS_Bow_Draw") ==
  "AS_BowRig_Draw"`, `pair_name("AS_Bow_Draw_1P") == ""` (1P clips have no bow pair),
  `pair_name("AS_Bow_Ready_Overlay") == "AS_BowRig_Ready"`, `pair_name("AS_Sword_Idle") == ""`, `pair_name("AS_BowRig_Draw") == ""`; the module imports
  without Maya.
- [ ] Step 2: run - FAIL (no module).
- [ ] Step 3: implement; `KNOTS` copied from `docs/superpowers/plans/measure_bow_bend.json`
  (`table.knots`), with the script named in the comment.
- [ ] Step 4: run - PASS. Step 5: commit.

### Task 2: The catalog row

**Files:** Modify `SkeldarAnim/maya_scenesetup/catalog.py`, `tests/test_scenesetup_catalog.py`.

**Interfaces:** `Weapon(... texture, kind="mesh")`; row
`Weapon("Sparrow_Bow", "Sparrow Bow", asset_path("Sparrow_Bow.fbx"), "weapon_l", 1.0, (-90.0, 0.0, 0.0), "", "rigged")`
- frame (-90,0,0) cancels `SOCKET_TURN`, so zero grip stands the node exactly on the bone and the
game socket lives inside the rig; `is_rigged(entry) -> bool`; `fixed_side(entry) -> "L"/"R"/None`
(a rigged row's own hand); `ARROW_ASSET = asset_path("Sparrow_Arrow.fbx")`.

- [ ] Tests first: the label list gains "Sparrow Bow"; the frame rule names the bow as the second
  exception; `kind` is "mesh" for every other row; `fixed_side` is "L" for the bow, None otherwise.
- [ ] Implement, run, commit.

### Task 3: Assets and icon

**Files:** Create `docs/superpowers/plans/make_bow_asset.py`; outputs
`SkeldarAnim/assets/Sparrow_Bow.fbx`, `Sparrow_Arrow.fbx`; modify
`docs/superpowers/plans/make_weapon_icons.py` (a rigged row is projected along its own thickness
axis: the bow lies long axis Z, thickness X, so its triangles are turned onto the icon's axes) and
regenerate `assets/weapon_icons/Sparrow_Bow.png` + `weapon_icons.json` only for the new key.

- [ ] `make_bow_asset.py` copies the two source FBXs byte for byte (the rig is built at Add, so no
  rebuild), then imports each in mayapy and asserts: 13 joints named as `bowdata.JOINTS`, one skinned
  mesh, one arrow mesh 85 cm along its +Z.
- [ ] Icon: render, look at it, commit with `tests/test_invlook.py` green.

### Task 4: The rig (`bowrig.py`) and its proof

**Files:** Create `SkeldarAnim/maya_scenesetup/bowrig.py`,
`docs/superpowers/plans/verify_bow_rig.py`.

**Interfaces:**
- `build(weapon, bow_root, arrow, namespace) -> dict` - `weapon` is the node the pipeline treats as
  the weapon (becomes `Bow_CTRL`: curve shape added, switch attributes added); `bow_root` the FBX
  root transform (`bow_base` and the skinned mesh under it); `arrow` the arrow mesh transform.
  Builds, all inside `namespace`:
  - `Socket_GRP` under `weapon`, local = the game socket (`bowdata.SOCKET_*`), locked;
    `bow_root` under it at identity; the skinned mesh unlocked (both levels), inheritsTransform 0,
    its world = its bind world (geomMatrix), relocked.
  - Attributes on `weapon`: `draw` (0..1), `autoBend` (0..1, default 1), `bendScale` (0..3,
    default 1), `stringAim` (0..1, default 1), `arrowRest` (0..1, default 1).
  - `String_DRAW` (translate = draw x FULL_DRAW, from bind) > `String_CTRL` at the string centre's
    bind frame; `bow_string_mid` parent-constrained to `String_CTRL`.
  - Tension: (`bow_string_mid.translate` - `BIND_MID`) . `DRAW_UNIT`, clamped >= 0 (plusMinusAverage,
    vectorProduct dot, clamp).
  - Per limb bone: three `remapValue` (input tension 0..FULL_TENSION, ramp = knots normalised by the
    channel's extreme, output 0..extreme; a channel that never moves is a constant 0) ->
    x (autoBend x bendScale) -> + FK/3 -> `composeMatrix` -> `multMatrix` with the bone's bind local
    rotation -> `decomposeMatrix.outputRotate` -> bone `.rotate`.
  - `LimbTop_FK`, `LimbBot_FK` at `bow_shaft_top_01` / `_bott_01`, oriented as those bones; their
    rotate / 3 adds to each of their limb's three bones.
  - `bow_string_top` / `_bott`: aimConstraint at `bow_string_mid` (aim = the bind direction in the
    bone's space, up X, world up = the parent's X), rest = bind, weight = `stringAim`.
  - Arrow: `Arrow_SPACE` under `String_CTRL` at `arrow_nock`'s bind frame > `Arrow_CTRL`;
    `Arrow_AIM` (aim +Z at `Rest_LOC` placed at R under `Socket_GRP`, up X from `Arrow_CTRL`);
    `arrow_nock` orient-constrained to `Arrow_AIM` (w = arrowRest) and `Arrow_CTRL`
    (w = 1 - arrowRest), point-constrained to `Arrow_CTRL`. The arrow mesh parent-constrained to
    `arrow_nock`.
  - `bow_base` gets `mayaRiggedWeapon` (bool) - the bridge's root search skips it.
  - Returns the controls' long names.
- `remove(namespace)` - `namespace -removeNamespace -deleteNamespaceContent` (for the detach path).

**verify_bow_rig.py gates** (mayapy, fresh scene, bow + arrow imported into a namespace, a plain
transform as the weapon):
1. build returns every control; 2. draw 0: every limb bone at its bind rotation (0.001 deg);
3. for each of the game's 76 `AS_BowRig_Draw` frames (merged onto a second, plain copy of the bow
by `FBXImport` exmerge), `String_CTRL` placed at that frame's string centre -> every limb bone's
rotation within 0.5 deg of the game's; 4. draw 1 -> string centre at BIND_MID + FULL_DRAW (0.01 cm);
5. autoBend 0 -> limbs at bind; 6. FK -5 on `LimbTop_FK` with autoBend 0 -> each top bone -1.667
about X; 7. stringAim 1 at draw 1 -> `bow_string_top` within 1.5 deg of the game's full-draw turn;
stringAim 0 -> bind; 8. arrowRest 1 -> arrow axis through R (0.05 cm) at draw 0, 0.5, 1;
9. moving the weapon 50 cm + 30 deg: a skin vertex near the top tip stays fixed to `bow_string_top`
(skin follows once, not twice: 0.01 cm); 10. the arrow mesh sits on `arrow_nock` (0.001);
11. `remove` leaves no node in the namespace and no namespace.

### Task 5: Into the pipeline

**Files:** Modify `SkeldarAnim/maya_scenesetup/attach.py` (`import_weapon` rigged branch;
`detach` removes a rigged weapon's namespace after the delete), `equip.py` (`to_hand` takes
`catalog.fixed_side(entry)` over the passed side), `window.py` (`add_weapon` likewise),
`grips.py` (`for_hand`: a rigged row gets its stored grip or ZERO, never a mirror),
`SkeldarAnim/maya_uebridge/animimport.py` + `SkeldarAnim/active.py` (roots carrying
`mayaRiggedWeapon` skipped); tests beside the existing ones; create
`docs/superpowers/plans/verify_bow_weapon.py`.

- Rigged import: a fresh namespace (`Sparrow_Bow`, then `Sparrow_Bow1`...), the FBX imported into
  it whole, the arrow FBX likewise, a weapon transform `<ns>:Bow_CTRL` created in the namespace and
  homed in the space, `bowrig.build`, then the normal marker / source / seat / paint / frame steps.
  The namespace name is stored on the weapon (`mayaWeaponNamespace`).
- **verify_bow_weapon.py gates** (mayapy, the plugin's Manny rig): Add with "R" picked lands on
  `weapon_l`; `Bow_CTRL` world == `weapon_l` world (zero grip); the bow root world == socket x
  `weapon_l` world (0.01 cm / 0.01 deg); `weapon_l` is constrained to `Bow_CTRL`; moving `Bow_CTRL`
  moves `weapon_l`; `animexport.resolve_root()` with `Bow_CTRL` selected answers the character, not
  the bow; Remove: no `Sparrow_Bow*` namespace, node count back to before (0 extra), `weapon_l`
  unconstrained.

### Task 6: The paired export (`bowpair.py`)

**Files:** Create `SkeldarAnim/maya_uebridge/bowpair.py`, `tests/test_uebridge_bowpair.py`;
modify `uescripts.py` (`import_new_script(out, package, fbx, skeleton)` - the reimport head with the
skeleton loaded from `skeleton` when the package does not exist), `uassetexport.py` and
`maya_moveset/export.py` (one call after a successful character reimport).

**Interfaces:**
- `find_bow() -> (weapon, bow_base) or None` - the scene's rigged weapon (marker + namespace).
- `export_bow(fbx, start, end) -> info` - a temporary plain 13-joint skeleton at world level
  (root as Unreal's own clip import stands it, measured in the verify), each joint's t/r/s
  connected from the live bone, `export_hierarchy(fbx, root=temp, start, end, UNREAL_LAYOUT)`,
  temp deleted in `finally`.
- `after_character(clip, start, end, content_dir, project, temp_folder, run_script) -> str` -
  the status fragment: "" when there is no rigged bow; "bow not paired: <why>" for a clip
  `pair_name` refuses; otherwise exports and reimports (or imports new) `AS_BowRig_<Action>` and
  answers "bow: AS_BowRig_<Action> reimported (N frames)" / "... created".
- Tests: name rule, the "" / refusal / success fragments with fakes for export and run_script,
  the package path `/Game/Prototype/Weapons/Bow/Animation/Bow/AS_BowRig_Draw`.
- Live gate: export a pair FBX in mayapy from a built rig at draw 0 -> 1 over 10 frames, then in
  the editor import it NEW into `/Game/Developers/SkeldarBowCheck/` on `SK_SparrowBow` via
  `import_new_script`, read frame 9's `bow_string_mid` local translation = Unreal's full draw
  (-3.917, -74.514, 7.621) within 0.05 cm and `bow_base` = identity; delete the scratch folder.

### Task 7: Finish

- [ ] Full unit suite green. CLAUDE.md: a short section "The rigged bow (2026-12-03)" and any new
  trap. `sources/README.md` rows for `sources/weapons/bow/`.
- [ ] Rebase on `origin/main`, rerun touched tests, push `HEAD:main` (a release).
- [ ] Install into the animator's Maya over port 7002 and build the bow there for their live look.
