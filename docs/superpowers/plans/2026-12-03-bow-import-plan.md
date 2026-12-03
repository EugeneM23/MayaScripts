# The Bow's Game Clip onto the Rigged Bow - Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Every road that lands a game `AS_Bow_*` / `AM_Bow_*` clip on our rig or skeleton also brings the game's
`AS_BowRig_*` / `AM_BowRig_*` onto the character's rigged bow, as keys on the bow's controls.

**Architecture:** Pure numbers and names in `maya_scenesetup/bowdata.py`; one new Maya module
`maya_uebridge/bowimport.py` that finds or adds the bow, fetches the pair through the window's export funnel,
imports it as a temporary skeleton, solves every frame onto the controls, measures the result against the game
and deletes the temporary skeleton. The three landing pieces (`rigimport.retarget_imported`,
`skeletonimport.onto_existing`, `skeletonimport.onto_skeleton`) hand their status line to `bowimport.with_bow`.

**Tech Stack:** Maya 2027 Python (`maya.cmds`, `maya.api.OpenMaya`), `unittest` under `mayapy`, mayapy standalone
verify scripts with PASS/FAIL gates, the bridge's Unreal remote execution (`uelink`).

Spec: `docs/superpowers/specs/2026-12-03-bow-import-design.md`.

## Global Constraints

- Work in `C:\!!!Work\MayaScripts-bowimport`, branch `feature/bow-import`. Never touch local `main` or another worktree.
  Push only with `git rebase origin/main` then `git push origin HEAD:main` (every push to `main` touching
  `SkeldarAnim/` is a release colleagues install).
- No system Python: run everything with `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe'`. Unit tests:
  `mayapy -m unittest discover -s tests -t . -v` from the worktree root (or a single module:
  `mayapy -m unittest tests.test_bowdata -v`). In PowerShell, no `2>&1` on mayapy.
- Never drive the animator's Maya (ports 7001 / 7002, the two running `maya.exe`). Live GUI checks are theirs.
- The Atone editor is only READ (exports to the bridge's temp folder). Never save an asset there.
- The switches `autoBend`, `bendScale`, `stringAim`, `arrowRest` are never keyed or changed by the import.
- `bow_base` is never keyed. A failure of the bow's half never undoes the character's import.
- Commit messages: `feat(bow): ...` / `test(bow): ...` / `docs(bow): ...`, written with `git commit -F <file>`,
  ending with `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

---

### Task 1: The pure pieces in `bowdata`

**Files:**
- Modify: `SkeldarAnim/maya_scenesetup/bowdata.py` (append after `pair_package`)
- Test: `tests/test_bowdata.py` (append classes)

**Interfaces:**
- Produces (all pure, stdlib only):
  - `CATALOG_KEY = "Sparrow_Bow"`, `PAIR_SLOT = "DefaultSlot"`, `MONTAGE_PAIR_PREFIX = "AM_BowRig_"`
  - `RIGHT_HAND` (str), `ARROW_LENGTH = 85.0`
  - `import_pair(name) -> str` - the bow record's name, "" for no pair
  - `timing_note(name) -> str` - "" or the Melee sequence note
  - `string_solve(offset) -> (draw, remainder)` - `offset` a 3-tuple, cm, `bow_base` space
  - `limb_fk(residuals) -> ({"Top": (x, y, z), "Bot": (x, y, z)}, spread)` - `residuals` {limb bone: (x, y, z) deg}
  - `fletch_roll(x_axis) -> float` - degrees about Z of an X axis given in the aimed arrow's space
  - `import_line(pair, weapon, first, last, worst) -> str` - `worst` {"limbs", "string", "ends", "arrow"}

- [ ] **Step 1: Write the failing tests** - append to `tests/test_bowdata.py`:

```python
class ImportPair(unittest.TestCase):

    def test_a_third_person_clip(self):
        self.assertEqual(bowdata.import_pair("AS_Bow_Draw"), "AS_BowRig_Draw")

    def test_a_first_person_clip_brings_the_bow_too(self):
        self.assertEqual(bowdata.import_pair("AS_Bow_QuickShotHold_1P"), "AS_BowRig_QuickShotHold")

    def test_an_overlay_brings_its_action(self):
        self.assertEqual(bowdata.import_pair("AS_Bow_FullDraw_Overlay"), "AS_BowRig_FullDraw")

    def test_a_montage_in_any_slot_pairs_with_the_bow_montage(self):
        for name in ("AM_Bow_Draw", "AM_Bow_Draw_UpperBody", "AM_Bow_Draw_1P", "AM_Bow_Melee_FullBody",
                     "AM_Bow_Melee_DefaultSlot"):
            want = "AM_BowRig_Melee" if "Melee" in name else "AM_BowRig_Draw"
            self.assertEqual(bowdata.import_pair(name), want, name)

    def test_no_pair(self):
        for name in ("AS_Sword_Idle", "AS_BowRig_Draw", "AM_BowRig_Draw", "AS_Bow_", "AM_Bow_", "walk", ""):
            self.assertEqual(bowdata.import_pair(name), "", name)


class TimingNote(unittest.TestCase):

    def test_the_melee_sequence_is_off_the_game(self):
        self.assertIn("4.8 frames", bowdata.timing_note("AS_Bow_Melee"))
        self.assertIn("AM_Bow_Melee", bowdata.timing_note("AS_Bow_Melee_1P"))

    def test_everything_else_says_nothing(self):
        for name in ("AM_Bow_Melee_UpperBody", "AS_Bow_Draw", "walk"):
            self.assertEqual(bowdata.timing_note(name), "", name)


class StringSolve(unittest.TestCase):

    def test_rest(self):
        draw, rest = bowdata.string_solve((0.0, 0.0, 0.0))
        self.assertEqual(draw, 0.0)
        self.assertEqual(rest, (0.0, 0.0, 0.0))

    def test_the_full_draw_is_draw_one_and_nothing_left(self):
        draw, rest = bowdata.string_solve(bowdata.FULL_DRAW)
        self.assertAlmostEqual(draw, 1.0, places=9)
        for v in rest:
            self.assertAlmostEqual(v, 0.0, places=9)

    def test_half_way_plus_a_sideways_pinch(self):
        side = (1.0, 0.0, 0.0)          # not along the draw: part of it stays on the control
        offset = tuple(0.5 * f + s for f, s in zip(bowdata.FULL_DRAW, side))
        draw, rest = bowdata.string_solve(offset)
        along = sum(s * u for s, u in zip(side, bowdata.DRAW_UNIT)) / bowdata.FULL_TENSION
        self.assertAlmostEqual(draw, 0.5 + along, places=9)
        for got, o, f in zip(rest, offset, bowdata.FULL_DRAW):
            self.assertAlmostEqual(got, o - draw * f, places=9)

    def test_behind_rest_is_draw_zero_and_all_on_the_control(self):
        offset = tuple(-0.1 * f for f in bowdata.FULL_DRAW)
        draw, rest = bowdata.string_solve(offset)
        self.assertEqual(draw, 0.0)
        self.assertEqual(rest, offset)

    def test_past_full_draw_is_draw_one_and_the_rest_on_the_control(self):
        offset = tuple(1.2 * f for f in bowdata.FULL_DRAW)
        draw, rest = bowdata.string_solve(offset)
        self.assertEqual(draw, 1.0)
        for got, f in zip(rest, bowdata.FULL_DRAW):
            self.assertAlmostEqual(got, 0.2 * f, places=9)


class LimbFk(unittest.TestCase):

    def test_an_even_residual_is_three_times_one_bone(self):
        residuals = dict((name, (-1.0, 0.5, 0.0)) for name in bowdata.LIMBS)
        fk, spread = bowdata.limb_fk(residuals)
        self.assertEqual(fk["Top"], (-3.0, 1.5, 0.0))
        self.assertEqual(fk["Bot"], (-3.0, 1.5, 0.0))
        self.assertEqual(spread, 0.0)

    def test_an_uneven_limb_takes_the_mean_and_reports_the_spread(self):
        residuals = dict((name, (0.0, 0.0, 0.0)) for name in bowdata.LIMBS)
        residuals["bow_shaft_top_01"] = (3.0, 0.0, 0.0)
        fk, spread = bowdata.limb_fk(residuals)
        self.assertAlmostEqual(fk["Top"][0], 3.0, places=9)
        self.assertEqual(fk["Bot"], (0.0, 0.0, 0.0))
        self.assertAlmostEqual(spread, 2.0, places=9)


class FletchRoll(unittest.TestCase):

    def test_on_x_is_no_roll(self):
        self.assertAlmostEqual(bowdata.fletch_roll((1.0, 0.0, 0.0)), 0.0, places=9)

    def test_a_quarter_turn(self):
        self.assertAlmostEqual(bowdata.fletch_roll((0.0, 1.0, 0.0)), 90.0, places=9)
        self.assertAlmostEqual(bowdata.fletch_roll((0.0, -2.0, 0.3)), -90.0, places=9)


class ImportLine(unittest.TestCase):

    def test_the_line(self):
        worst = {"limbs": 0.031, "string": 0.0004, "ends": 1.4, "arrow": 1.2}
        self.assertEqual(
            bowdata.import_line("AS_BowRig_Draw", "Sparrow_Bow:Bow_CTRL", 0.0, 75.0, worst),
            "bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within 0.03 deg, "
            "string 0.00 cm, string ends 1.40 deg, arrow tip 1.20 cm off the game")
```

- [ ] **Step 2: Run them to see them fail**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest tests.test_bowdata -v`
Expected: the new tests ERROR with `AttributeError: module 'maya_scenesetup.bowdata' has no attribute 'import_pair'`
(and the like); the old ones pass.

- [ ] **Step 3: Implement** - append to `SkeldarAnim/maya_scenesetup/bowdata.py`:

```python
# ---- the forward road: the game's bow clip onto the rig (spec 2026-12-03-bow-import-design.md)

CATALOG_KEY = "Sparrow_Bow"
PAIR_SLOT = "DefaultSlot"              # the bow's montages carry one slot track
MONTAGE_PAIR_PREFIX = "AM_BowRig_"
_MONTAGE_PREFIX = "AM_Bow_"
_MONTAGE_SLOTS = ("DefaultSlot", "FullBody", "UpperBody", "1P")
ARROW_LENGTH = 85.0                    # SM_SparrowArrow, tail to tip
RIGHT_HAND = "Sparrow Bow is in the right hand - the game's bow clips are for the left"


def import_pair(name):
    """The game's bow record that plays beside character record `name`, "" when none does.

    `AS_Bow_<Action>`, its `_1P` and its `_Overlay` -> `AS_BowRig_<Action>` (the game plays one bow
    clip under both views); a montage record, slotted or not (`AM_Bow_Draw_UpperBody`,
    `records.with_slot`) -> the bow's montage `AM_BowRig_<Action>`."""
    if name.startswith(_MONTAGE_PREFIX):
        action = name[len(_MONTAGE_PREFIX):]
        for slot in _MONTAGE_SLOTS:
            if action.endswith("_" + slot):
                action = action[:-(len(slot) + 1)]
                break
        return MONTAGE_PAIR_PREFIX + action if action else ""
    if name.startswith(_CHARACTER_PREFIX):
        action = name[len(_CHARACTER_PREFIX):]
        for suffix in ("_1P", "_Overlay"):
            if action.endswith(suffix):
                action = action[:-len(suffix)]
                break
        return _BOW_PREFIX + action if action else ""
    return ""


def timing_note(name):
    """The one sequence pair the game does not start together: its AM_Bow_Melee cuts AS_Bow_Melee
    from 0.16 s while AS_BowRig_Melee starts at 0."""
    if import_pair(name) == _BOW_PREFIX + "Melee":
        return ("bow: AS_Bow_Melee's bow clip starts 4.8 frames early - import AM_Bow_Melee for the "
                "game's timing")
    return ""


def string_solve(offset):
    """(draw, remainder) for a string centre `offset` cm from rest: the slider takes the pull along
    the game's draw path, clamped 0..1, and String_CTRL the rest (a sideways pinch, a pull past full
    draw, a push behind rest)."""
    along = sum(o * u for o, u in zip(offset, DRAW_UNIT))
    draw = min(1.0, max(0.0, along / FULL_TENSION))
    return draw, tuple(o - draw * f for o, f in zip(offset, FULL_DRAW))


def limb_fk(residuals):
    """({"Top": xyz, "Bot": xyz}, spread): each limb FK control's rotate for the turns its three bones
    need on top of the auto-bend (`residuals`, degrees). The control spreads a third of its turn on
    each bone, so it carries three times their mean; `spread` is the largest bone's distance from it."""
    fk, spread = {}, 0.0
    for side, bones in (("Top", TOP), ("Bot", BOTTOM)):
        mean = [sum(residuals[bone][axis] for bone in bones) / 3.0 for axis in range(3)]
        fk[side] = tuple(3.0 * value for value in mean)
        for bone in bones:
            spread = max([spread] + [abs(residuals[bone][axis] - mean[axis]) for axis in range(3)])
    return fk, spread


def fletch_roll(x_axis):
    """Degrees about the arrow's own Z that turn its X onto `x_axis` (given in the aimed arrow's space)."""
    import math
    return math.degrees(math.atan2(x_axis[1], x_axis[0]))


def import_line(pair, weapon, first, last, worst):
    """The status line's piece for a bow clip that landed, with how far the rig stands from the game."""
    return ("bow: {0} on {1}, frames {2:g}-{3:g} - limbs within {4:.2f} deg, string {5:.2f} cm, "
            "string ends {6:.2f} deg, arrow tip {7:.2f} cm off the game").format(
        pair, weapon, first, last, worst["limbs"], worst["string"], worst["ends"], worst["arrow"])
```

(`_CHARACTER_PREFIX` and `_BOW_PREFIX` already exist above `pair_name`; the module stays stdlib-only - the
`import math` is inside the function only because `bowdata` has no imports today; moving it to the top is fine.)

- [ ] **Step 4: Run the tests**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest tests.test_bowdata -v`
Expected: all PASS.

- [ ] **Step 5: Commit**

```
git add SkeldarAnim/maya_scenesetup/bowdata.py tests/test_bowdata.py
git commit -F <message file>   # feat(bow): the bow's pair and solve numbers for the import from the game
```

---

### Task 2: The solve - a game bow clip onto a rigged bow's controls

**Files:**
- Modify: `SkeldarAnim/maya_scenesetup/bowrig.py` (add `parts` after `build`)
- Create: `SkeldarAnim/maya_uebridge/bowimport.py`
- Create: `docs/superpowers/plans/verify_bow_import.py` (mayapy standalone, gates 1-12)

**Interfaces:**
- Consumes: Task 1's `bowdata.string_solve`, `limb_fk`, `fletch_roll`, `ARROW_LENGTH`; `bowrig.joint(namespace, name)`;
  `rigimport.import_source(ref, name, clip_fps, set_timeline) -> (namespace, info, source)`.
- Produces:
  - `bowrig.parts(weapon) -> dict` with keys `weapon, namespace, string, limb_top, limb_bot, arrow, aim, joints
    ({name: long path}), bind ({limb: om.MMatrix})`
  - `bowimport.game_frames(source, start, end) -> list of dict` (`"frame"` int, `"bow_string_mid"` / `"arrow_nock"`
    om.MMatrix in bow_base space, each limb and string end its local om.MMatrix)
  - `bowimport.apply_clip(weapon, ref, name, clip_fps=None, start=None) -> {"first": float, "last": float,
    "worst": {"limbs", "string", "ends", "arrow", "spread"}}`

- [ ] **Step 1: Write the verify script first** - `docs/superpowers/plans/verify_bow_import.py`:

```python
"""Prove the game's bow clips solve onto the rigged bow's controls (mayapy standalone).

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/verify_bow_import.py <out folder>

2026-12-03, spec `2026-12-03-bow-import-design.md`. A bow is rigged where a hand would hold it, and
`bowimport.apply_clip` puts the game's AS_BowRig_Draw, _FullDraw and _Ready (sources/weapons/bow/) on it.
Every frame: the limb bones within 0.5 deg of the game's, the string centre within 0.1 cm, the arrow's
axis through R; the switches untouched; the clip's skeleton gone. Then the round trip: the solved bow
exported by `bowpair.export_bow` and read back beside the game's file, joint by joint.
"""
import math
import os
import sys

import maya.standalone

maya.standalone.initialize(name="python")
import maya.api.OpenMaya as om  # noqa: E402
import maya.cmds as cmds  # noqa: E402
import maya.mel as mel  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))      # docs/superpowers/plans -> the repo
PLUGIN = os.path.join(REPO, "SkeldarAnim")
SRC = os.path.join(REPO, "sources", "weapons", "bow").replace("\\", "/")
sys.path.insert(0, PLUGIN)
for plugin in ("fbxmaya", "matrixNodes", "quatNodes"):
    cmds.loadPlugin(plugin, quiet=True)

from maya_scenesetup import bowdata, bowrig  # noqa: E402
from maya_uebridge import bowimport, bowpair  # noqa: E402

OUT = sys.argv[1] if len(sys.argv) > 1 else HERE
FAILED = []
COUNT = [0]


def gate(ok, text, detail=""):
    COUNT[0] += 1
    print("{0} {1:02d} {2}{3}".format("PASS" if ok else "FAIL", COUNT[0], text,
                                      " - " + detail if detail else ""))
    if not ok:
        FAILED.append(COUNT[0])


def rigged_bow():
    cmds.file(new=True, force=True)
    cmds.currentUnit(time="ntsc")
    ns = bowrig.free_namespace()
    bow_root, arrow = bowrig.import_bow(os.path.join(PLUGIN, "assets", "Sparrow_Bow.fbx").replace("\\", "/"),
                                        os.path.join(PLUGIN, "assets", "Sparrow_Arrow.fbx").replace("\\", "/"),
                                        ns)
    weapon = cmds.ls(cmds.createNode("transform", name=ns + ":Bow_CTRL"), long=True)[0]
    cmds.setAttr(weapon + ".translate", 30.0, 100.0, -20.0)     # a held bow is never at the origin
    cmds.setAttr(weapon + ".rotate", 10.0, 70.0, -5.0)
    rig = bowrig.build(weapon, bow_root, arrow, ns)
    return weapon, rig


def arrow_miss(rig):
    """The arrow's axis from R, cm, at the current frame."""
    base = om.MMatrix(cmds.getAttr(rig["joints"]["bow_base"] + ".worldMatrix[0]"))
    nock = om.MMatrix(cmds.getAttr(rig["joints"]["arrow_nock"] + ".worldMatrix[0]")) * base.inverse()
    origin = om.MVector(nock[12], nock[13], nock[14])
    axis = om.MVector(nock[8], nock[9], nock[10]).normal()
    offset = om.MVector(*bowdata.REST_POINT) - origin
    return (offset - axis * (offset * axis)).length()


def solve_one(clip, start=None):
    weapon, rig = rigged_bow()
    switches = [cmds.getAttr(weapon + "." + s[0]) for s in bowrig.SWITCHES]
    result = bowimport.apply_clip(weapon, "{0}/{1}.fbx".format(SRC, clip), clip, clip_fps=30.0, start=start)
    worst = result["worst"]
    gate(worst["limbs"] < 0.5, clip + ": every limb bone within 0.5 deg of the game's, every frame",
         "{0:.4f} deg (spread {1:.4f})".format(worst["limbs"], worst["spread"]))
    gate(worst["string"] < 0.1, clip + ": the string centre within 0.1 cm of the game's, every frame",
         "{0:.5f} cm".format(worst["string"]))
    misses = []
    for f in range(int(result["first"]), int(result["last"]) + 1):
        cmds.currentTime(f, update=True)
        misses.append(arrow_miss(rig))
    gate(max(misses) < 0.05, clip + ": the arrow's axis through R on every frame", "{0:.5f} cm".format(max(misses)))
    gate([cmds.getAttr(weapon + "." + s[0]) for s in bowrig.SWITCHES] == switches
         and not cmds.keyframe(weapon, attribute=[s[0] for s in bowrig.SWITCHES if s[0] != "draw"],
                               query=True, keyframeCount=True),
         clip + ": the switches untouched and unkeyed")
    gate(not cmds.ls(clip + "*:*", type="joint"), clip + ": the game clip's skeleton is gone")
    print("     ", clip, "string ends", round(worst["ends"], 3), "deg, arrow tip", round(worst["arrow"], 3), "cm")
    return weapon, rig, result


def main():
    weapon, rig, result = solve_one("AS_BowRig_Draw")
    keys = cmds.keyframe(weapon, attribute="draw", query=True, timeChange=True) or []
    gate(len(keys) == result["last"] - result["first"] + 1 and abs(cmds.getAttr(weapon + ".draw", time=result["last"]) - 1.0) < 0.01,
         "Draw: draw keyed on every frame and 1 at its last", "{0} keys".format(len(keys)))

    # round trip: the solved bow back out, beside the game's own file
    fbx = os.path.join(OUT, "AS_BowRig_Draw.roundtrip.fbx").replace("\\", "/")
    if os.path.exists(fbx):
        os.remove(fbx)
    bowpair.export_bow(fbx, result["first"], result["last"], rig["joints"]["bow_base"])
    cmds.file(new=True, force=True)
    for ns, path in (("game", SRC + "/AS_BowRig_Draw.fbx"), ("ours", fbx)):
        cmds.namespace(add=ns)
        cmds.namespace(set=":" + ns)
        mel.eval("FBXResetImport")
        mel.eval("FBXImportMode -v add")
        mel.eval('FBXImport -f "{0}";'.format(path))
        cmds.namespace(set=":")
    worst_limb, worst_mid = 0.0, 0.0
    for f in range(int(result["first"]), int(result["last"]) + 1):
        for name in bowdata.LIMBS:
            a = om.MTransformationMatrix(om.MMatrix(cmds.getAttr("game:" + name + ".matrix", time=f))).rotation(asQuaternion=True)
            b = om.MTransformationMatrix(om.MMatrix(cmds.getAttr("ours:" + name + ".matrix", time=f))).rotation(asQuaternion=True)
            dot = abs(a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w)
            worst_limb = max(worst_limb, math.degrees(2.0 * math.acos(min(1.0, dot))))
        ga = om.MMatrix(cmds.getAttr("game:bow_string_mid.worldMatrix[0]", time=f)) * om.MMatrix(cmds.getAttr("game:bow_base.worldMatrix[0]", time=f)).inverse()
        gb = om.MMatrix(cmds.getAttr("ours:bow_string_mid.worldMatrix[0]", time=f)) * om.MMatrix(cmds.getAttr("ours:bow_base.worldMatrix[0]", time=f)).inverse()
        worst_mid = max(worst_mid, (om.MVector(ga[12], ga[13], ga[14]) - om.MVector(gb[12], gb[13], gb[14])).length())
    gate(worst_limb < 0.5 and worst_mid < 0.1, "round trip: the exported bow clip matches the game's file",
         "limbs {0:.4f} deg, string {1:.5f} cm".format(worst_limb, worst_mid))

    solve_one("AS_BowRig_FullDraw")
    weapon, rig, result = solve_one("AS_BowRig_Ready", start=10)
    gate(result["first"] == 10.0 and min(cmds.keyframe(weapon, attribute="draw", query=True, timeChange=True)) == 10.0,
         "Ready at start 10: its first frame lands on frame 10", str(result["first"]))


try:
    main()
finally:
    print("{0} of {1} gates passed".format(COUNT[0] - len(FAILED), COUNT[0]))
    maya.standalone.uninitialize()
    sys.stdout.flush()
    os._exit(1 if FAILED else 0)
```

- [ ] **Step 2: Run it to see it fail**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' docs/superpowers/plans/verify_bow_import.py $env:TEMP`
Expected: `ImportError: cannot import name 'bowimport'`.

- [ ] **Step 3: Add `bowrig.parts`** - after `build` in `SkeldarAnim/maya_scenesetup/bowrig.py`:

```python
def parts(weapon):
    """The built rig's nodes by role, found again from its weapon (`Bow_CTRL`) by the bow's namespace,
    and each limb bone's bind rotation as the rig composes it (`<bone>_LOCAL.matrixIn[1]`)."""
    namespace = weapon.split("|")[-1].rsplit(":", 1)[0]

    def one(name):
        found = cmds.ls("{0}:{1}".format(namespace, name), long=True)
        if not found:
            raise RuntimeError("{0} has no {1} - not a rigged bow".format(weapon, name))
        return found[0]

    return {"weapon": weapon, "namespace": namespace, "string": one("String_CTRL"),
            "limb_top": one("LimbTop_FK"), "limb_bot": one("LimbBot_FK"), "arrow": one("Arrow_CTRL"),
            "aim": one("Arrow_AIM"), "joints": {name: joint(namespace, name) for name in bowdata.JOINTS},
            "bind": {name: om.MMatrix(cmds.getAttr(one(name + "_LOCAL") + ".matrixIn[1]"))
                     for name in bowdata.LIMBS}}
```

- [ ] **Step 4: Create `SkeldarAnim/maya_uebridge/bowimport.py`** (the solve half; Task 3 appends the flow):

```python
"""The game's bow clip onto the rigged bow, after the character's import (2026-12-03).

Spec `docs/superpowers/specs/2026-12-03-bow-import-design.md`: «экспорт анимации и лука и персонажа из
игры на наш лук и риг». The forward road of `bowpair`. The game's clip is imported as its own skeleton,
read frame by frame in `bow_base` space, and the bow's CONTROLS are solved and keyed so its joints stand
as the game's do - the switches stay as built and are never keyed. The rig is then measured against the
game and the clip's skeleton is deleted.
"""
import math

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
    cmds.cutKey(parts["weapon"], attribute="draw", clear=True)
    for node, attrs in ((parts["string"], _STRING), (parts["limb_top"], _ROTATE),
                        (parts["limb_bot"], _ROTATE), (parts["arrow"], _ARROW)):
        cmds.cutKey(node, attribute=list(attrs), clear=True)
    for attr in ("rotateX", "rotateY"):
        cmds.setAttr(parts["arrow"] + "." + attr, 0.0)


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
    """Arrow_CTRL's translate and roll at the current frame: the game's nock in Arrow_AIM's space (the
    aim keeps the axis through R; the control takes what the aim leaves free)."""
    base = _m(cmds.getAttr(parts["joints"]["bow_base"] + ".worldMatrix[0]"))
    aim = _m(cmds.getAttr(parts["aim"] + ".worldMatrix[0]"))
    local = row["arrow_nock"] * base * aim.inverse()
    return (local[12], local[13], local[14]), bowdata.fletch_roll((local[0], local[1], local[2]))


def measure(parts, frames, offset):
    """How far the rig stands from the game on its worst frame: limbs and string ends in degrees, the
    string centre and the arrow's tip in cm."""
    joints = parts["joints"]
    worst = {"limbs": 0.0, "string": 0.0, "ends": 0.0, "arrow": 0.0}
    for row in frames:
        cmds.currentTime(row["frame"] + offset, update=True)
        inverse = _m(cmds.getAttr(joints["bow_base"] + ".worldMatrix[0]")).inverse()
        for name in bowdata.LIMBS:
            worst["limbs"] = max(worst["limbs"], _angle(_m(cmds.getAttr(joints[name] + ".matrix")), row[name]))
        for name in bowdata.STRING_ENDS:
            worst["ends"] = max(worst["ends"], _angle(_m(cmds.getAttr(joints[name] + ".matrix")), row[name]))
        mid = _m(cmds.getAttr(joints["bow_string_mid"] + ".worldMatrix[0]")) * inverse
        worst["string"] = max(worst["string"], (_origin(mid) - _origin(row["bow_string_mid"])).length())
        nock = _m(cmds.getAttr(joints["arrow_nock"] + ".worldMatrix[0]")) * inverse
        worst["arrow"] = max(worst["arrow"], (_tip(nock) - _tip(row["arrow_nock"])).length())
    return worst


def apply_clip(weapon, ref, name, clip_fps=None, start=None):
    """The game's bow clip `ref` (an FBX path or a montage reference) onto the rigged bow `weapon`,
    its first frame on `start` (None: where the clip stands). The bow's earlier keys on the solved
    channels are cut first - the import replaces the take. The clip's skeleton is deleted whatever
    happens. Answers {"first", "last", "worst"}."""
    from maya_uebridge import rigimport   # lazy: rigimport hands its line back to this module
    namespace, info, source = rigimport.import_source(ref, name, clip_fps=clip_fps, set_timeline=False)
    try:
        if source is None or info.get("start") is None:
            raise RuntimeError("{0} brought no keyed skeleton".format(name))
        frames = game_frames(source, info["start"], info["end"])
    finally:
        if cmds.namespace(exists=":" + namespace.lstrip(":")):
            cmds.namespace(removeNamespace=":" + namespace.lstrip(":"), deleteNamespaceContent=True)
    offset = 0 if start is None else int(round(start)) - frames[0]["frame"]
    parts = bowrig.parts(weapon)
    now = cmds.currentTime(query=True)
    try:
        _cut(parts)
        spread = 0.0
        for row in frames:
            frame = row["frame"] + offset
            strength = (cmds.getAttr(weapon + ".autoBend", time=frame)
                        * cmds.getAttr(weapon + ".bendScale", time=frame))
            values, row_spread = solve_frame(row, parts["bind"], strength)
            spread = max(spread, row_spread)
            _key(weapon, ("draw",), frame, (values["draw"],))
            _key(parts["string"], _STRING, frame, values["string"])
            _key(parts["limb_top"], _ROTATE, frame, values["top"])
            _key(parts["limb_bot"], _ROTATE, frame, values["bot"])
        _euler_filter([parts["string"], parts["limb_top"], parts["limb_bot"]])
        # the arrow after the string: Arrow_AIM hangs on String_CTRL and must stand where it will play
        for row in frames:
            cmds.currentTime(row["frame"] + offset, update=True)
            translate, roll = _arrow_values(parts, row)
            _key(parts["arrow"], ("translateX", "translateY", "translateZ", "rotateZ"),
                 row["frame"] + offset, tuple(translate) + (roll,))
        _euler_filter([parts["arrow"]])
        worst = measure(parts, frames, offset)
        worst["spread"] = spread
    finally:
        cmds.currentTime(now, update=True)
    return {"first": float(frames[0]["frame"] + offset), "last": float(frames[-1]["frame"] + offset),
            "worst": worst}
```

- [ ] **Step 5: Run the verify script**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' docs/superpowers/plans/verify_bow_import.py $env:TEMP`
Expected: `18 of 18 gates passed` (5 per clip x 3, plus the draw keys, the round trip and the start-10 gate).
If a gate fails, debug with superpowers:systematic-debugging before changing a tolerance: the spec's
numbers (limbs 0.5 deg, string 0.1 cm, the axis through R) are the contract.

- [ ] **Step 6: Run the bow unit tests** (nothing they cover should move)

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest tests.test_bowdata tests.test_bow_markers tests.test_uebridge_bowpair -v`
Expected: all PASS.

- [ ] **Step 7: Commit**

```
git add SkeldarAnim/maya_scenesetup/bowrig.py SkeldarAnim/maya_uebridge/bowimport.py docs/superpowers/plans/verify_bow_import.py
git commit -F <message file>   # feat(bow): the game's bow clip solved onto the bow's controls
```
The commit body names the measured numbers from Step 5 (limbs, string, string ends, arrow tip per clip).

---

### Task 3: The pair after every landing - find or add the bow, fetch, apply

**Files:**
- Modify: `SkeldarAnim/maya_uebridge/bowimport.py` (append the flow)
- Modify: `SkeldarAnim/maya_uebridge/rigimport.py` (`retarget_imported`, just before `return line, ""`)
- Modify: `SkeldarAnim/maya_uebridge/skeletonimport.py` (`onto_existing`, `onto_skeleton` success returns)
- Create: `tests/test_uebridge_bowimport.py`
- Modify: `tests/test_uebridge_rigimport.py` (class `ThePress`), `tests/test_scenesetup_cliplabel.py` (class `EveryRoad`)
- Modify: `docs/superpowers/plans/verify_bow_import.py` (gates on the Manny rig)

**Interfaces:**
- Consumes: Task 1 (`import_pair`, `timing_note`, `import_line`, `CATALOG_KEY`, `PAIR_SLOT`, `MONTAGE_PAIR_PREFIX`,
  `RIGHT_HAND`), Task 2 (`apply_clip`); `equip.occupant(root, side) -> (weapon, where)`,
  `equip.to_hand(root, side, entry) -> str`, `catalog.by_key(key)`, `bowrig.HAND_ATTR`,
  `records.AnimRecord`, `records.with_slot`, `records.MONTAGE`, `window._export_from_editor(record) -> (ref, fps)`.
- Produces:
  - `bowimport.pair_record(pair) -> records.AnimRecord`
  - `bowimport.bow_of(root) -> (weapon or None, added note, refusal)`
  - `bowimport.after_landing(name, root, start, asks=None) -> str` (asks keys: `"bow_of"`, `"fetch"`, `"apply"`)
  - `bowimport.with_bow(line, name, root, start, asks=None) -> str`

- [ ] **Step 1: Write the failing unit tests** - `tests/test_uebridge_bowimport.py`:

```python
"""bowimport: the bow's game clip after a character's landing, every seam faked (2026-12-03)."""
import unittest

from maya_uebridge import bowimport, records


class AfterLanding(unittest.TestCase):

    def setUp(self):
        self.seen = []

    def asks(self, bow=("|r|Sparrow_Bow:Bow_CTRL", "", ""), **over):
        asks = {
            "bow_of": lambda root: self.seen.append(("bow_of", root)) or bow,
            "fetch": lambda record: self.seen.append(("fetch", record)) or ("C:/t/AS_BowRig_Draw.fbx", 30.0),
            "apply": lambda weapon, ref, name, clip_fps=None, start=None: self.seen.append(
                ("apply", weapon, ref, name, clip_fps, start)) or {
                    "first": 0.0, "last": 75.0,
                    "worst": {"limbs": 0.03, "string": 0.0, "ends": 1.4, "arrow": 1.2, "spread": 0.0}},
        }
        asks.update(over)
        return asks

    def land(self, name="AS_Bow_Draw", **over):
        return bowimport.after_landing(name, "|Manny:root", 0.0, self.asks(**over))

    def test_no_pair_touches_nothing(self):
        self.assertEqual(self.land("walk"), "")
        self.assertEqual(self.seen, [])

    def test_the_pair_lands_on_the_bow(self):
        line = self.land()
        self.assertEqual([s[0] for s in self.seen], ["bow_of", "fetch", "apply"])
        record = self.seen[1][1]
        self.assertEqual((record.name, record.package),
                         ("AS_BowRig_Draw", "/Game/Prototype/Weapons/Bow/Animation/Bow/AS_BowRig_Draw"))
        self.assertFalse(records.is_montage(record))
        self.assertEqual(self.seen[2][1:], ("|r|Sparrow_Bow:Bow_CTRL", "C:/t/AS_BowRig_Draw.fbx",
                                            "AS_BowRig_Draw", 30.0, 0.0))
        self.assertEqual(line, "bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within "
                               "0.03 deg, string 0.00 cm, string ends 1.40 deg, arrow tip 1.20 cm off the game")

    def test_a_montage_asks_for_the_bow_montage_in_its_slot(self):
        self.land("AM_Bow_Shot_UpperBody")
        record = self.seen[1][1]
        self.assertTrue(records.is_montage(record))
        self.assertEqual(records.montage_slot(record), "DefaultSlot")
        self.assertEqual(record.package, "/Game/Prototype/Weapons/Bow/Animation/Bow/AM_BowRig_Shot")

    def test_an_added_bow_is_said_first(self):
        line = self.land(bow=("|r|Sparrow_Bow:Bow_CTRL", "Sparrow Bow into Manny's left hand", ""))
        self.assertTrue(line.startswith("Sparrow Bow into Manny's left hand  |  bow: AS_BowRig_Draw on"), line)

    def test_a_refusal_fetches_nothing(self):
        line = self.land(bow=(None, "", "Sparrow Bow is in the right hand - the game's bow clips are for the left"))
        self.assertEqual(line, "bow: Sparrow Bow is in the right hand - the game's bow clips are for the left")
        self.assertEqual([s[0] for s in self.seen], ["bow_of"])

    def test_a_failed_fetch_is_said(self):
        def boom(record):
            raise RuntimeError("no asset at /Game/.../AS_BowRig_Sprint\nmore")
        line = self.land("AS_Bow_Sprint_Overlay", fetch=boom)
        self.assertEqual(line, "bow: AS_BowRig_Sprint did not come from Unreal - no asset at /Game/.../AS_BowRig_Sprint")

    def test_the_melee_sequence_carries_its_note(self):
        self.assertTrue(self.land("AS_Bow_Melee").endswith(
            "bow: AS_Bow_Melee's bow clip starts 4.8 frames early - import AM_Bow_Melee for the game's timing"))


class WithBow(unittest.TestCase):

    def test_no_pair_is_the_line_itself(self):
        self.assertEqual(bowimport.with_bow("walk retargeted", "walk", "|root", 0.0, asks={}), "walk retargeted")

    def test_the_fragment_follows_the_line(self):
        asks = {"bow_of": lambda root: (None, "", "why")}
        self.assertEqual(bowimport.with_bow("Draw retargeted", "AS_Bow_Draw", "|root", 0.0, asks),
                         "Draw retargeted  |  bow: why")

    def test_a_crash_in_the_bow_half_keeps_the_characters_line(self):
        def boom(root):
            raise RuntimeError("kaboom")
        self.assertEqual(bowimport.with_bow("Draw retargeted", "AS_Bow_Draw", "|root", 0.0, {"bow_of": boom}),
                         "Draw retargeted  |  bow: failed - kaboom")
```

Append to class `ThePress` in `tests/test_uebridge_rigimport.py`:

```python
    def test_retarget_imported_hands_its_line_to_the_bow(self):
        from maya_uebridge import bowimport
        saved = bowimport.with_bow
        self.addCleanup(setattr, bowimport, "with_bow", saved)
        seen = []
        bowimport.with_bow = lambda line, name, root, start, asks=None: seen.append((name, root, start)) or line + " +bow"
        plan, _ = rigimport.plan_press("new_rig")
        rig, mod, notes, _failure = rigimport.ready_rig(plan)
        namespace, info, source = rigimport.import_source("C:/t/A.fbx", "A")
        line, failure = rigimport.retarget_imported(rig, mod, namespace, info, source, "A")
        self.assertEqual(failure, "")
        self.assertTrue(line.endswith(" +bow"), line)
        self.assertEqual(seen, [("A", rig.skeleton_root, info.get("start"))])
```

Append to class `EveryRoad` in `tests/test_scenesetup_cliplabel.py` (its `_onto()` fixture already fakes both
skeleton landings):

```python
    def _bow_seen(self):
        from maya_uebridge import bowimport
        saved = bowimport.with_bow
        self.addCleanup(setattr, bowimport, "with_bow", saved)
        seen = []
        bowimport.with_bow = lambda line, name, root, start, asks=None: (
            seen.append((name, root, start)) or line + " +bow")
        return seen

    def test_a_new_skeleton_hands_its_line_to_the_bow(self):
        self._onto()
        seen = self._bow_seen()
        entry = types.SimpleNamespace(key="Manny_Skeleton", label="Manny UE5 [skeleton]")
        line, failure, _top = skeletonimport.onto_skeleton(
            entry, "A", {"start": 0.0, "end": 9.0}, "|A:root", "AS_Bow_Draw", None)
        self.assertEqual(failure, "")
        self.assertTrue(line.endswith(" +bow"), line)
        self.assertEqual(seen, [("AS_Bow_Draw", "|root1", 0.0)])

    def test_a_skeleton_in_the_scene_hands_its_line_to_the_bow(self):
        self._onto()
        seen = self._bow_seen()
        saved_links, saved_label = skeletonimport._links, skeletonimport.skeleton_label
        self.addCleanup(lambda: setattr(skeletonimport, "_links", saved_links))
        self.addCleanup(lambda: setattr(skeletonimport, "skeleton_label", saved_label))
        skeletonimport._links = lambda root: []
        skeletonimport.skeleton_label = lambda root: "root"
        line, failure = skeletonimport.onto_existing(
            "|root", "A", {"start": 0.0, "end": 9.0}, "|A:root", "AS_Bow_Draw",
            {"point": (0.0, 0.0, 0.0), "yaw": 0.0, "kept": True})
        self.assertEqual(failure, "")
        self.assertTrue(line.endswith(" +bow"), line)
        self.assertEqual(seen, [("AS_Bow_Draw", "|root", 0.0)])
```

- [ ] **Step 2: Run them to see them fail**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest tests.test_uebridge_bowimport tests.test_uebridge_rigimport tests.test_scenesetup_cliplabel -v`
Expected: `AttributeError: module 'maya_uebridge.bowimport' has no attribute 'after_landing'`; the three hook tests fail
on the missing `" +bow"`.

- [ ] **Step 3: Append the flow to `bowimport.py`**

```python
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


def bow_of(root):
    """(weapon, added, refusal) for the character `root`: the rigged bow in its left hand; none there
    and none in the right -> Sparrow Bow added to the left as Add Weapon puts it (after the bake, so
    the link takes weapon_l's fresh track); a bow in the right hand -> the refusal."""
    weapon = _held_bow(root, "L")
    if weapon:
        return weapon, "", ""
    if _held_bow(root, "R"):
        return None, "", bowdata.RIGHT_HAND
    from maya_scenesetup import catalog, equip
    added = equip.to_hand(root, "L", catalog.by_key(bowdata.CATALOG_KEY))
    weapon = _held_bow(root, "L")
    if not weapon:
        return None, "", "Sparrow Bow could not be added - " + added
    return weapon, added, ""


def _editor_fetch(record):
    from maya_uebridge import window   # lazy: the bridge's one export funnel and the editor it talks to
    return window._export_from_editor(record)


def after_landing(name, root, start, asks=None):
    """The bow's half after character clip `name` landed on `root` from frame `start`: "" when the
    clip has no bow pair, else the status fragment."""
    pair = bowdata.import_pair(name)
    if not pair:
        return ""
    asks = asks or {}
    weapon, added, refusal = asks.get("bow_of", bow_of)(root)
    if refusal:
        return "bow: " + refusal
    parts = [added]
    try:
        ref, fps = asks.get("fetch", _editor_fetch)(pair_record(pair))
    except Exception as error:      # noqa: BLE001 - uelink.UeBridgeError and its family
        parts.append("bow: {0} did not come from Unreal - {1}".format(pair, _first(error)))
        return "  |  ".join(part for part in parts if part)
    result = asks.get("apply", apply_clip)(weapon, ref, pair, clip_fps=fps, start=start)
    parts.append(bowdata.import_line(pair, _short(weapon), result["first"], result["last"], result["worst"]))
    parts.append(bowdata.timing_note(name))
    return "  |  ".join(part for part in parts if part)


def with_bow(line, name, root, start, asks=None):
    """`line` with the bow's fragment after it - `line` itself for a clip with no bow pair. A failure in
    the bow's half is said and never undoes the character's import."""
    if not bowdata.import_pair(name):
        return line
    try:
        fragment = after_landing(name, root, start, asks)
    except Exception as error:      # noqa: BLE001
        fragment = "bow: failed - " + _first(error)
    return "  |  ".join(part for part in (line, fragment) if part)
```

- [ ] **Step 4: Hook the three landing pieces**

`SkeldarAnim/maya_uebridge/rigimport.py`, `retarget_imported`, replace its last lines:

```python
    if placed:
        line = "{0}  |  {1}".format(line, placed)
    return line, ""
```
with
```python
    if placed:
        line = "{0}  |  {1}".format(line, placed)
    # the game's bow clip beside its character's (2026-12-03, maya_uebridge.bowimport)
    from maya_uebridge import bowimport   # lazy: bowimport imports this module back
    return bowimport.with_bow(line, name, rig.skeleton_root, info.get("start")), ""
```

`SkeldarAnim/maya_uebridge/skeletonimport.py`, `onto_existing`, replace
```python
    return _with_reason("  |  ".join(parts), decision), ""
```
with
```python
    from maya_uebridge import bowimport   # lazy: keeps the import graph flat
    return bowimport.with_bow(_with_reason("  |  ".join(parts), decision), name, root, start), ""
```

and in `onto_skeleton` replace
```python
    return _with_reason(line, decision), "", top
```
with
```python
    from maya_uebridge import bowimport   # lazy: keeps the import graph flat
    return bowimport.with_bow(_with_reason(line, decision), name, root, start), "", top
```

- [ ] **Step 5: Run the unit tests**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest tests.test_uebridge_bowimport tests.test_uebridge_rigimport tests.test_scenesetup_cliplabel tests.test_uebridge_skeletonimport tests.test_uebridge_lineimport tests.test_uebridge_autoimport tests.test_uebridge_listdrag -v`
Expected: all PASS (the other road suites prove a clip with no pair is untouched).

- [ ] **Step 6: Add the rig gates to `verify_bow_import.py`** - add to the imports
`from maya_scenesetup import bonedrive, catalog, character, equip, skeleton`, and at the end of `main()`:

```python
    # on the plugin's own rig: no bow -> one added to the left hand and the clip on it
    cmds.file(new=True, force=True)
    character.add_character(catalog.default_rig())
    root = skeleton.current_root()
    draw_fbx = SRC + "/AS_BowRig_Draw.fbx"
    fetched = []
    asks = {"fetch": lambda record: fetched.append(record) or (draw_fbx, 30.0)}
    line = bowimport.with_bow("AS_Bow_Draw retargeted", "AS_Bow_Draw", root, 0.0, asks)
    weapon, _where = equip.occupant(root, "L")
    gate(bool(weapon) and cmds.getAttr(weapon + "." + bowrig.HAND_ATTR) == "L"
         and cmds.keyframe(weapon, attribute="draw", query=True, keyframeCount=True) == 76,
         "no bow: Sparrow Bow added to the left hand, the clip on it", line)
    gate("bow: AS_BowRig_Draw on" in line and "left" in line.lower(), "the line says the bow was added and the clip landed")
    gate(fetched and fetched[0].name == "AS_BowRig_Draw", "the pair asked of the editor is AS_BowRig_Draw")
    # a montage asks for the bow's montage
    fetched[:] = []
    bowimport.with_bow("x", "AM_Bow_Draw_1P", root, 0.0, asks)
    gate(fetched and fetched[0].package.endswith("/AM_BowRig_Draw") and fetched[0].clip == "DefaultSlot",
         "a montage asks for AM_BowRig_Draw in DefaultSlot", str(fetched[:1]))
    # a clip with no pair leaves the bow as it is
    before = cmds.keyframe(weapon, attribute="draw", query=True, valueChange=True)
    gate(bowimport.with_bow("walk retargeted", "AS_Walk", root, 0.0, asks) == "walk retargeted"
         and cmds.keyframe(weapon, attribute="draw", query=True, valueChange=True) == before,
         "no pair: the line unchanged, the bow untouched")
    # the bow in the right hand: refused, nothing keyed on it
    equip.take_off(root, "L")
    equip.to_hand(root, "R", catalog.by_key(bowdata.CATALOG_KEY))
    right, _where = equip.occupant(root, "R")
    line = bowimport.with_bow("x", "AS_Bow_Draw", root, 0.0, asks)
    gate(line.endswith(bowdata.RIGHT_HAND) and not cmds.keyframe(right, attribute="draw", query=True,
                                                                  keyframeCount=True),
         "the bow in the right hand: refused, nothing keyed", line)
```

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' docs/superpowers/plans/verify_bow_import.py $env:TEMP`
Expected: `23 of 23 gates passed`.

- [ ] **Step 7: Commit**

```
git add SkeldarAnim/maya_uebridge/bowimport.py SkeldarAnim/maya_uebridge/rigimport.py SkeldarAnim/maya_uebridge/skeletonimport.py tests/test_uebridge_bowimport.py tests/test_uebridge_rigimport.py tests/test_scenesetup_cliplabel.py docs/superpowers/plans/verify_bow_import.py
git commit -F <message file>   # feat(bow): every landing of a game bow clip brings the bow's clip after it
```

---

### Task 4: The live fetch from the Atone editor

**Files:**
- Create: `docs/superpowers/plans/verify_bow_import_live.py`

**Interfaces:**
- Consumes: `bowimport.pair_record`, `bowimport._editor_fetch`, `bowimport.apply_clip`, the gates helper pattern.

Precondition: the Atone editor is running with the bridge's remote execution (it was at planning time, PID 68240).
The script only exports into the bridge's temp folder; it never saves an asset.

- [ ] **Step 1: Write the script** - `docs/superpowers/plans/verify_bow_import_live.py`:

```python
"""The bow's pair fetched LIVE from the running Atone editor and solved (mayapy standalone).

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/verify_bow_import_live.py

2026-12-03, spec `2026-12-03-bow-import-design.md`. The bridge's own export funnel
(`window._export_from_editor`, through `bowimport._editor_fetch`) brings AS_BowRig_Draw and the montage
AM_BowRig_Draw out of the editor into the bridge's temp folder - nothing is saved in the project - and each
is solved onto a freshly rigged bow.
"""
import os
import sys

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
import maya.standalone  # noqa: E402

maya.standalone.initialize(name="python")
import maya.cmds as cmds  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
PLUGIN = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(HERE))), "SkeldarAnim")
sys.path.insert(0, PLUGIN)
for plugin in ("fbxmaya", "matrixNodes", "quatNodes"):
    cmds.loadPlugin(plugin, quiet=True)

from maya_scenesetup import bowrig  # noqa: E402
from maya_uebridge import bowimport  # noqa: E402

FAILED = []
COUNT = [0]


def gate(ok, text, detail=""):
    COUNT[0] += 1
    print("{0} {1:02d} {2}{3}".format("PASS" if ok else "FAIL", COUNT[0], text,
                                      " - " + detail if detail else ""))
    if not ok:
        FAILED.append(COUNT[0])


def rigged_bow():
    cmds.file(new=True, force=True)
    cmds.currentUnit(time="ntsc")
    ns = bowrig.free_namespace()
    bow_root, arrow = bowrig.import_bow(os.path.join(PLUGIN, "assets", "Sparrow_Bow.fbx").replace("\\", "/"),
                                        os.path.join(PLUGIN, "assets", "Sparrow_Arrow.fbx").replace("\\", "/"),
                                        ns)
    weapon = cmds.ls(cmds.createNode("transform", name=ns + ":Bow_CTRL"), long=True)[0]
    rig = bowrig.build(weapon, bow_root, arrow, ns)
    return weapon, rig


def main():
    for pair in ("AS_BowRig_Draw", "AM_BowRig_Draw"):
        try:
            ref, fps = bowimport._editor_fetch(bowimport.pair_record(pair))
        except Exception as error:                      # noqa: BLE001
            gate(False, pair + ": fetched from the Atone editor", str(error))
            continue
        gate(bool(ref), pair + ": fetched from the Atone editor", "{0} @ {1} fps".format(ref, fps))
        weapon, rig = rigged_bow()
        result = bowimport.apply_clip(weapon, ref, pair, clip_fps=fps, start=0.0)
        worst = result["worst"]
        gate(worst["limbs"] < 0.5 and worst["string"] < 0.1,
             pair + ": solved within the contract", "limbs {0:.4f} deg, string {1:.5f} cm, frames {2:g}-{3:g}".format(
                 worst["limbs"], worst["string"], result["first"], result["last"]))


try:
    main()
finally:
    print("{0} of {1} gates passed".format(COUNT[0] - len(FAILED), COUNT[0]))
    maya.standalone.uninitialize()
    sys.stdout.flush()
    os._exit(1 if FAILED else 0)
```

- [ ] **Step 2: Run it**

Run: `& 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' docs/superpowers/plans/verify_bow_import_live.py`
Expected: `4 of 4 gates passed`. If `window` cannot be imported standalone, or the montage composite trips on the bow's
skeleton, that is a real bug in the road the animator will press: debug it (superpowers:systematic-debugging), fix it
in the module that owns it, add a unit test there, and rerun.

- [ ] **Step 3: Commit**

```
git add docs/superpowers/plans/verify_bow_import_live.py
git commit -F <message file>   # test(bow): the bow's pair fetched live from the Atone editor
```

---

### Task 5: Working notes, the whole suite, the push

**Files:**
- Modify: `CLAUDE.md` (the section "The rigged bow - the game's Sparrow bow in the left hand (2026-12-03)")
- Modify: `docs/superpowers/specs/2026-12-03-bow-import-design.md` (the status-line examples, to the shipped wording)

- [ ] **Step 1: Bring the spec's "Status line" section to the shipped words** - the line is
`bow: AS_BowRig_Draw on Sparrow_Bow:Bow_CTRL, frames 0-75 - limbs within 0.03 deg, string 0.00 cm, string ends 1.40
deg, arrow tip 1.20 cm off the game`; a failed fetch is `bow: AS_BowRig_Sprint did not come from Unreal - <the
editor's first line>`; a crash in the bow's half is `bow: failed - <first line>`.

- [ ] **Step 2: Add a bullet to the CLAUDE.md bow section** - "**The forward road** (`maya_uebridge/bowimport.py`,
spec `2026-12-03-bow-import-design.md`)": the three landing pieces hand their line to `bowimport.with_bow`; the pair
rule (`bowdata.import_pair`, 1P included, montage slot dropped); find-or-add in the character's left hand, refusal for
the right; the solve (draw = the pull along the draw path, String_CTRL the rest, limb FK three times the mean residual,
the arrow's translate and roll in Arrow_AIM space, switches never keyed); the measured numbers from Tasks 2 and 4; and
any trap found on the way as the next numbered trap after 338.

- [ ] **Step 3: Run the whole suite**

Run (PowerShell, from the worktree root):
```
$env:QT_QPA_PLATFORM = 'offscreen'; & 'C:\Program Files\Autodesk\Maya2027\bin\mayapy.exe' -m unittest discover -s tests -t . 
```
Expected: `OK` (the count is today's plus the new tests). Read the tail of the output; a failure anywhere is this
branch's until proven otherwise.

- [ ] **Step 4: Commit, rebase, rerun what the rebase touched, push**

```
git add CLAUDE.md docs/superpowers/specs/2026-12-03-bow-import-design.md
git commit -F <message file>   # docs(bow): the forward road in the working notes
git fetch origin
git rebase origin/main
```
If the rebase brought commits touching `bowrig.py`, `bowdata.py`, `rigimport.py`, `skeletonimport.py` or `bowpair.py`,
rerun Task 2 Step 5, Task 3 Step 5 and Step 6 before pushing. Then:
```
git push origin HEAD:main
```

- [ ] **Step 5: Hand the live look to the animator** - the final report lists what only their Maya can show: import
`AS_Bow_Draw` (and `AM_Bow_Draw`) from the bridge onto a rig with and without the bow, scrub it, edit a control, and
export it back.
