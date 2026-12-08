"""The Pose Library's Save (2026-10-02): a pose dict built from the scene, and its thumbnail.

The animator: «если анимация относится к ригу то мы должны сохранять анимацию не контроллов а
костей». So a CHARACTER pose holds the BONES of one character (`scene.skeleton`: every bone, for
recognising the skeleton later, with the members the selection names), and on a rig source also
each unrolled limb bone's DRIVE - the bone as the rig's drive chain holds it, with the roll
AdvancedSkeleton moved into the twist joints put back (`rigsolve.drive_matrices`, trap 126), read
with the skeleton (`scene.skeleton`). Anything selected that is no character's makes an OBJECTS
pose instead: Studio Library's attribute pose, every keyable scalar unlocked attribute of each
selected transform.

`build_pose` refuses two characters at once («pick one character for a pose») - a card is the
bones of ONE skeleton; objects selected beside one character are left out of its pose, and the
note says so. `regions` are the save panel's chips: a chip the selection lit and the animator kept
keeps those members, one turned off drops them, and one turned ON that the selection did not
touch brings that region in whole (`region_members`) - so a chip always means what it shows.

Measured (2026-10-02, mayapy standalone): a pose of Manny_Rig reads in 0.13-0.17 s and is 57-61
KB of JSON (93 bones x rest + world, drives on the eight unrolled limb bones);
`build_pose(frame=12)` from frame 5 reads frame 12 and leaves the time at 5.

**The thumbnail** (`thumbnail`) is a playblast of the panel the animator looks at
(`maya_vpstudio.active_panel`), at its own port size (WYSIWYG for their camera), with the curves,
joints, locators, the clip labels (dimensions), the grid, the HUD, the manipulators and the
selection highlight switched off for the blast and put back (each queried first); centre-cropped
square, scaled to 640 px (320 until 2026-10-03, when a card under the mouse began to grow twice
its size), JPG. Viewport 2.0 loads textures while Maya is IDLE (trap 120): the
blast is repeated with idle events pumped between until two in a row are byte-identical - at least
three blasts (trap 120 measured two early blasts agreeing on a half-loaded texture), at most five.
Batch mode or no model panel: `(False, "no viewport for a thumbnail")`. Qt is imported inside
`thumbnail` only, so importing this module drags none in.

The blast's PIECES are functions here (2026-10-03, the animation card's review), because the
animation card's preview (`animcapture.preview`) blasts the same way over a range: the editor
flags read and set (`shown_flags`, `set_flags`), the playblast's options (`blast_options`), one
frame blasted (`blast_file`), the idle pump between blasts (`pump`), the centre square scaled
(`square_scaled`), the JPG written whole (`save_jpg`). Both call them; a fix to the blast lands
in both at once.

Spec: docs/superpowers/specs/2026-10-02-pose-library-design.md ("Save")
"""

import contextlib
import getpass
import os
import tempfile
import time

import maya.cmds as cmds

from maya_scenetabs import scope

from maya_poselib import keys
from maya_poselib import objects
from maya_poselib import scene
from maya_poselib.scene import heal_markers as _heal_markers
from maya_poselib import store

AUTHOR_VAR = "skeldarShareName"   # maya_share.AUTHOR_VAR: who the Shared card says is sending
HIDDEN = ("nurbsCurves", "joints", "locators", "dimensions", "grid", "manipulators",
          "headsUpDisplay", "selectionHiliteDisplay", "handles", "ikHandles", "deformers",
          "motionTrails", "cameras", "lights", "follicles", "nParticles")
THUMB_SIZE = 640
JPG_QUALITY = 92                  # the card's thumbnail
BLAST_QUALITY = 95                # the raw blast it is cut from
LEAST_BLASTS, MOST_BLASTS = 3, 5
SMALLEST_PORT = 16                # px: a port smaller than this is a hidden window (trap 105)
NO_VIEWPORT = "no viewport for a thumbnail"
#  The backdrop a card's picture is shot on (2026-10-15, the animator: «Мы должны делать превью с
#  разным фоном для поз оранжевый для анимаций голубой а не закрашивать всю карточку каким-то
#  оверлеем»): the viewport's background colours set for the blast and put back after - the
#  character shot as it is, on its card type's colour
BACKDROPS = {"pose": (0.86, 0.47, 0.19), "anim": (0.33, 0.60, 0.83)}
BACKDROP_COLOURS = ("background", "backgroundTop", "backgroundBottom")
#  ... and painted as a studio backdrop (the same day: «Добавь красивый градиент на фон или
#  студийный свет»): a playblast cannot draw a gradient (it takes the flat colour - Viewport
#  Studio's lesson), but its PNG keeps the background TRANSPARENT, so the blast is a PNG and the
#  character is laid over a radial light painted here (`studio`): a pool of light a little above
#  the middle, the colour, and the corners falling to dark. A blast with no alpha (a renderer
#  that fills it) shows the flat backdrop colour as before.
STUDIO_CENTRE = (0.5, 0.40)       # where the pool of light stands, fractions of the picture
STUDIO_RADIUS = 0.78              # its reach, a fraction of the picture's side
STUDIO_LIGHT = 0.42               # the centre: the colour this far toward white
STUDIO_DARK = 0.38                # the corners: the colour times this
STUDIO_FLOOR = 0.18               # a soft floor glow under the character (its strength)
NO_BONE = "no bone of %s in the pose of %s"


# ------------------------------------------------------------------ pure

def region_members(bones, members, regions):
    """The members a card holds once the region chips are read, in skeleton order.

    `regions` None: the members as they are. Otherwise a member stays when its region
    (`scene.bone_regions`) is one of `regions`; a region in `regions` that NO member touches
    comes in whole (its bones of `scene.whole_body`). An empty list leaves nothing."""
    if regions is None:
        return list(members)
    wanted = set(regions)
    region = scene.bone_regions(bones)
    present = set(members)
    touched = set(region.get(m) for m in present)
    kept = set(m for m in present if region.get(m) in wanted)
    kept.update(b for b in scene.whole_body(bones)
                if region.get(b) in wanted and region.get(b) not in touched)
    return [b for b in bones if b in kept]


def square(width, height):
    """(x, y, side) of the largest square centred in a `width` x `height` picture."""
    side = min(width, height)
    return (width - side) // 2, (height - side) // 2, side


def settle(blast, pump, least=LEAST_BLASTS, most=MOST_BLASTS):
    """(picture, blasts taken, settled): `blast()` repeated, `pump()` between, until two in a row
    agree after at least `least`; at most `most`, the last one then answered unsettled."""
    previous, count = None, 0
    while True:
        picture = blast()
        count += 1
        if count >= least and picture == previous:
            return picture, count, True
        if count >= most:
            return picture, count, False
        previous = picture
        pump()


# ------------------------------------------------------------------ the card's common fields

def author():
    """Who saves the card: the name the Shared card goes by (`skeldarShareName`), else the
    Windows user."""
    try:
        if cmds.optionVar(exists=AUTHOR_VAR):
            name = (cmds.optionVar(query=AUTHOR_VAR) or "").strip()
            if name:
                return name
    except Exception:                                        # noqa: BLE001
        pass
    try:
        return getpass.getuser()
    except Exception:                                        # noqa: BLE001
        return os.environ.get("USERNAME", "")


def _common(kind):
    path = scope.scene_name(cmds)
    return {"format": store.FORMAT, "version": store.VERSION, "kind": kind, "name": "Pose",
            "created": time.strftime("%Y-%m-%dT%H:%M:%S"), "author": author(),
            "scene": os.path.basename(path), "frame": float(cmds.currentTime(query=True)),
            "fps": cmds.currentUnit(query=True, time=True)}


@contextlib.contextmanager
def _at(frame):
    """The scene at `frame` for the length of the block (a real time change: a constrained bone
    read with `getAttr(time=)` does not follow its rig, trap 69), the time put back after."""
    now = cmds.currentTime(query=True)
    if frame is None or abs(float(frame) - now) < 1e-9:
        yield now
        return
    tweaks = keys.Tweaks()          # coming back re-evaluates the frame: its tweaks put back
    cmds.currentTime(frame)
    try:
        yield frame
    finally:
        cmds.currentTime(now)
        tweaks.restore()


# ------------------------------------------------------------------ the poses

def character_pose(ref, nodes, regions=None):
    """(data, note): the pose of the character `ref` as `nodes` (the selection's parts of it)
    name its bones, narrowed by `regions` when given; (None, refusal) when nothing is left. A
    rig's drives come with its skeleton (`scene.skeleton`: `rigsolve.drive_matrices`)."""
    notes = []
    bones, convention = scene.skeleton(ref, notes)
    members = scene.members_of(ref, nodes, bones)
    members = region_members(bones, members, regions)
    if not members:
        return None, NO_BONE % (", ".join(regions or ()) or "the selection", ref.label)
    records = {}
    for name, bone in bones.items():
        record = {"parent": bone["parent"], "canonical": bone["canonical"],
                  "rest": bone["rest"], "world": bone["world"],
                  "rotateOrder": bone["rotateOrder"]}
        if bone.get("drive"):
            record["drive"] = bone["drive"]
        records[name] = record
    data = _common("character")
    data.update({"character": scene.identity(ref, convention), "bones": records,
                 "members": members, "regions": scene.regions_of(bones, members),
                 "objects": []})
    line = "%s: %d of %d bones" % (scene.describe([ref], []), len(members), len(bones))
    if data["regions"]:
        line += " - " + ", ".join(data["regions"])
    return data, " | ".join([line] + notes)


def objects_pose(nodes, own=()):
    """The objects pose of `nodes` (transforms; a shape or component names its transform): per
    object a record (`objects.pose_record`: its leaf name without the namespace, its long path, the
    value of every keyable, scalar, unlocked attribute of the transform and of its shape); `own`
    the paths that are the card's character's own objects."""
    data = _common("objects")
    data["objects"] = object_records(nodes, own)
    return data


def object_records(nodes, own=()):
    """[record] of the transforms `nodes` name, each once, in order (`objects.pose_record`)."""
    records, seen, own = [], set(), set(own or ())
    for node in nodes or ():
        path = scene.dag_object(node)
        if path is None or path in seen:
            continue
        seen.add(path)
        records.append(objects.pose_record(path, path in own, cmds))
    return records


def build_pose(selection=None, regions=None, frame=None, weapons=False):
    """(data, note): the pose the selection makes at `frame` (the current frame when None) - a
    character pose when its BODY parts touch exactly one character (`scene.split`), holding
    the objects selected beside it (a camera, a prop - not the Camera Setup camera, the body's) in its
    `objects`; else an objects pose of its transforms, else (None, "select a character or
    objects"). Two characters: (None, "pick one character for a pose"). `weapons` («With
    weapons», 2026-12-08): a character pose also keeps the weapons its character holds in the hands
    (`weapons.capture_pose`)."""
    _heal_markers()
    with _at(frame):
        refs, body, loose = scene.split(selection)
        if len(refs) > 1:
            return None, scene.MANY
        paths = [path for path, _owner in loose]
        if refs:
            ref = refs[0]
            data, note = character_pose(ref, body, regions)
            if data is not None and weapons:
                from maya_poselib import weapons as weapon_cards
                data["weapons"] = weapon_cards.capture_pose(ref)
                note += " | " + weapon_cards.saved_line(data["weapons"])
            if data is not None and paths:
                own = [path for path, owner in loose if scene.owned(ref, owner)]
                data["objects"] = object_records(paths, own)
                note += " | + %s" % scene.describe([], paths)
            return data, note
        if paths:
            data = objects_pose(paths)
            return data, scene.describe([], paths)
        return None, scene.NOTHING


# ------------------------------------------------------------------ the blast's pieces

def _port(panel):
    """(width, height) of a model panel's port, or None."""
    import maya.api.OpenMayaUI as omui
    try:
        view = omui.M3dView.getM3dViewFromModelPanel(panel)
        return view.portWidth(), view.portHeight()
    except RuntimeError:
        return None


def shown_flags(panel):
    """{flag: shown} of HIDDEN as `panel`'s editor shows them now, each asked on its own; a
    flag the editor does not know is left out - neither hidden for a blast nor put back."""
    shown = {}
    for flag in HIDDEN:
        try:
            shown[flag] = cmds.modelEditor(panel, query=True, **{flag: True})
        except Exception:                                    # noqa: BLE001
            continue
    return shown


def set_flags(panel, values):
    """`panel`'s editor flags set to `values` ({flag: shown}), each on its own: one the editor
    refuses stops none of the others."""
    for flag, value in values.items():
        try:
            cmds.modelEditor(panel, edit=True, **{flag: value})
        except Exception:                                    # noqa: BLE001
            pass


def pump(qt):
    """Maya's idle queue and Qt's events turned once - between two blasts: Viewport 2.0 loads
    textures only while Maya is IDLE (trap 120). `qt` is `maya_hubqt.qt()`."""
    import maya.utils
    maya.utils.processIdleEvents()
    qt.QtWidgets.QApplication.processEvents()


def blast_options(panel, width, height):
    """The playblast flags every blast of the library takes: JPG images at BLAST_QUALITY, the
    port's own size at 100 % (WYSIWYG for the animator's camera), offscreen, no viewer and no
    ornaments, overwriting, the cache cleared, from `panel`."""
    return dict(format="image", compression="png", quality=BLAST_QUALITY,
                widthHeight=(width, height), percent=100, viewer=False, showOrnaments=False,
                offScreen=True, forceOverwrite=True, clearCache=True, editorPanelName=panel)


def blast_file(options, frame, path):
    """The bytes of ONE playblast of `frame` into the file `path`, with `options`
    (`blast_options`), the viewport refreshed first - what `settle` compares, blast after
    blast."""
    cmds.refresh(force=True)
    cmds.playblast(frame=[frame], completeFilename=path, **options)
    with open(path, "rb") as handle:
        return handle.read()


def square_scaled(qt, image, size):
    """`image` (a QImage) centre-cropped square (`square`) and scaled to `size` px with smooth
    filtering. `qt` is `maya_hubqt.qt()` (a QImage needs no QApplication)."""
    x, y, side = square(image.width(), image.height())
    return image.copy(x, y, side, side).scaled(
        size, size, qt.QtCore.Qt.IgnoreAspectRatio, qt.QtCore.Qt.SmoothTransformation)


def save_jpg(image, path, quality):
    """(ok, note): `image` (a QImage) written as a JPG at `quality` to `path` - through `path +
    ".part"` and `os.replace`, so a reader never sees half a file; the `.part` is gone whatever
    happens."""
    part = path + ".part"
    try:
        if not image.save(part, "JPG", quality):
            return False, "could not write " + path
        os.replace(part, path)
    finally:
        try:
            os.remove(part)
        except OSError:
            pass
    return True, ""


@contextlib.contextmanager
def backdrop(kind):
    """The viewport's background the `kind` card's colour (`BACKDROPS`: "pose" orange, "anim"
    blue; anything else the pose's) for the length of a blast: the flat colour AND the gradient's
    two (a playblast takes the flat one, the viewport the gradient while it is on), the gradient
    off; each read first and put back after, whatever happened. A colour Maya refuses is left
    as it was."""
    colour = BACKDROPS.get(kind) or BACKDROPS["pose"]
    saved = {}
    for name in BACKDROP_COLOURS:
        try:
            saved[name] = list(cmds.displayRGBColor(name, query=True))[:3]
        except Exception:                                    # noqa: BLE001
            continue
    try:
        gradient = cmds.displayPref(query=True, displayGradient=True)
    except Exception:                                        # noqa: BLE001
        gradient = None
    try:
        for name in saved:
            try:
                cmds.displayRGBColor(name, *colour)
            except Exception:                                # noqa: BLE001
                pass
        if gradient:
            try:
                cmds.displayPref(displayGradient=False)
            except Exception:                                # noqa: BLE001
                pass
        yield
    finally:
        for name, value in saved.items():
            try:
                cmds.displayRGBColor(name, *value)
            except Exception:                                # noqa: BLE001
                pass
        if gradient:
            try:
                cmds.displayPref(displayGradient=True)
            except Exception:                                # noqa: BLE001
                pass


# ------------------------------------------------------------------ the thumbnail

def thumbnail(path, size=THUMB_SIZE, kind="pose"):
    """(ok, note): the active model panel blasted at the current frame into a `size` px square
    JPG at `path` (written atomically), on the `kind` card's backdrop (`backdrop`). Batch mode,
    no panel, a hidden port: (False, why)."""
    if cmds.about(batch=True):
        return False, NO_VIEWPORT
    import maya_vpstudio
    panel = maya_vpstudio.active_panel()
    port = _port(panel) if panel else None
    if not port:
        return False, NO_VIEWPORT
    width, height = port
    if width < SMALLEST_PORT or height < SMALLEST_PORT:
        return False, "the viewport is %dx%d - too small for a thumbnail" % (width, height)
    import maya_hubqt
    qt = maya_hubqt.qt()
    if qt is None:
        return False, "no Qt for a thumbnail"
    raw = os.path.join(tempfile.gettempdir(),
                       "skeldar_pose_thumbnail_%d.png" % os.getpid()).replace("\\", "/")
    options = blast_options(panel, width, height)
    shown = shown_flags(panel)

    #  a playblast steps the time to its frame - the current one - and may re-evaluate it, which
    #  throws away the animator's unkeyed tweaks on keyed channels; Save reads the pose AFTER the
    #  snapshot, so they are read first and set back (a GUI Maya only: not measured here, mayapy
    #  has no viewport to blast - the final review asked)
    tweaks = keys.Tweaks()
    try:
        set_flags(panel, dict((flag, False) for flag in shown))
        with backdrop(kind):
            _picture, count, settled = settle(
                lambda: blast_file(options, cmds.currentTime(query=True), raw),
                lambda: pump(qt))
    finally:
        set_flags(panel, shown)
        tweaks.restore()
    try:
        ok, note = square_jpg(qt, raw, path, size, kind)
    finally:
        try:
            os.remove(raw)
        except OSError:
            pass
    if not ok:
        return False, note
    return True, "thumbnail from %s (%dx%d, %d blast%s%s)" % (
        panel, width, height, count, "" if count == 1 else "s",
        "" if settled else ", textures still loading")


def studio_stops(kind):
    """[(position 0..1, (r, g, b) 0..255)]: the radial light of the `kind` card's backdrop -
    the centre light (the colour STUDIO_LIGHT toward white), the colour itself, the corners dark
    (the colour times STUDIO_DARK). Pure."""
    base = BACKDROPS.get(kind) or BACKDROPS["pose"]

    def byte(value):
        return int(round(max(0.0, min(1.0, value)) * 255))
    light = tuple(byte(c + (1.0 - c) * STUDIO_LIGHT) for c in base)
    mid = tuple(byte(c) for c in base)
    dark = tuple(byte(c * STUDIO_DARK) for c in base)
    return [(0.0, light), (0.5, mid), (1.0, dark)]


def studio(qt, image, kind):
    """`image` (a QImage, a blast with a transparent background) laid over the `kind` card's
    studio backdrop (`studio_stops`: a radial light, a soft floor glow) - a new opaque QImage of
    its size. An image with no alpha comes back as it is drawn: opaque over the light."""
    core, gui = qt.QtCore, qt.QtGui
    w, h = image.width(), image.height()
    out = gui.QImage(w, h, gui.QImage.Format_RGB32)
    painter = gui.QPainter(out)
    try:
        painter.setRenderHint(gui.QPainter.Antialiasing)
        side = float(max(w, h))
        centre = core.QPointF(w * STUDIO_CENTRE[0], h * STUDIO_CENTRE[1])
        light = gui.QRadialGradient(centre, side * STUDIO_RADIUS)
        for at, rgb in studio_stops(kind):
            light.setColorAt(at, gui.QColor(*rgb))
        painter.fillRect(0, 0, w, h, gui.QBrush(light))
        glow = gui.QRadialGradient(core.QPointF(w * 0.5, h * 0.92), side * 0.45)
        glow.setColorAt(0.0, gui.QColor(255, 255, 255, int(255 * STUDIO_FLOOR)))
        glow.setColorAt(1.0, gui.QColor(255, 255, 255, 0))
        painter.fillRect(0, 0, w, h, gui.QBrush(glow))
        painter.drawImage(0, 0, image)
    finally:
        painter.end()
    return out


def square_jpg(qt, source, path, size=THUMB_SIZE, kind="pose"):
    """(ok, note): the picture at `source` centre-cropped square and scaled to `size` px with
    smooth filtering (`square_scaled`), written as a JPG at `path` (`save_jpg`: through `path +
    ".part"` and `os.replace`, so a reader never sees half a file). `qt` is `maya_hubqt.qt()` (a
    QImage needs no QApplication)."""
    image = qt.QtGui.QImage(source)
    if image.isNull():
        return False, "the playblast wrote nothing readable"
    return save_jpg(studio(qt, square_scaled(qt, image, size), kind), path, JPG_QUALITY)
