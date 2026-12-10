"""Follow camera (2026-12-10): the viewport's camera carried along with a walker, so a walk that travels (In place
off) is watched in motion while the camera can still be tumbled, panned and zoomed as usual.

On every time change (playback, scrubbing, a step) the camera is moved by how far the walker's pelvis moved on
the floor since the last one - only that much, so the animator's own orbit and framing are kept. Height is not
followed (the bob would shake the view). The move goes through the API: no undo step, no key, autoKey left alone.
The state lives on sys (a reloaded module must find its callback).
"""

import sys

FOLLOW = ("pelvis", "root")       # the bone a walker is followed by, the first its skeleton has


def _cmds():
    import maya.cmds as cmds
    return cmds


def _om():
    import maya.api.OpenMaya as om
    return om


def _state():
    st = getattr(sys, "_skeldar_followcam", None)
    if st is None:
        st = {"callback": None, "camera": None, "target": None, "last": None}
        sys._skeldar_followcam = st
    return st


def active():
    return _state()["callback"] is not None


def target_of(root):
    """The joint a walker is followed by: its pelvis, else its top joint."""
    cmds = _cmds()
    below = cmds.listRelatives(root, allDescendents=True, type="joint", fullPath=True) or []
    for leaf in FOLLOW:
        for path in [root] + below:
            if path.rsplit("|", 1)[-1].split(":")[-1] == leaf:
                return path
    return root


def viewport_camera():
    """The camera transform of the viewport worked in: the model panel with focus, else the first one shown."""
    cmds = _cmds()
    panel = cmds.getPanel(withFocus=True)
    if not panel or cmds.getPanel(typeOf=panel) != "modelPanel":
        shown = [p for p in (cmds.getPanel(visiblePanels=True) or []) if cmds.getPanel(typeOf=p) == "modelPanel"]
        panel = shown[0] if shown else None
    camera = cmds.modelPanel(panel, query=True, camera=True) if panel else "persp"
    if cmds.objectType(camera) == "camera":
        camera = cmds.listRelatives(camera, parent=True, fullPath=True)[0]
    return cmds.ls(camera, long=True)[0]


def _floor(path, time=None):
    """Where `path` stands on the floor (x, z) at `time` (a frame; None: the current one). Read at the time
    itself: inside a time change the DG has not evaluated the new frame yet, and a plain read answers the old
    one. A walker's bones are keyed curves, so a context read is exact (no constraint to chase - trap 69)."""
    cmds = _cmds()
    if time is None:
        time = cmds.currentTime(query=True)
    m = cmds.getAttr(path + ".worldMatrix[0]", time=time)
    return float(m[12]), float(m[14])


def _dag(path):
    om = _om()
    sel = om.MSelectionList()
    sel.add(path)
    return sel.getDagPath(0)


def _on_time(time=None, *_):
    st = _state()
    cmds = _cmds()
    target, camera = st["target"], st["camera"]
    if not (target and camera and cmds.objExists(target) and cmds.objExists(camera)):
        stop()
        return
    try:
        frame = time.asUnits(_om().MTime.uiUnit()) if time is not None else None
        x, z = _floor(target, frame)
        last = st["last"]
        st["last"] = (x, z)
        if last is None:
            return
        dx, dz = x - last[0], z - last[1]
        if abs(dx) < 1e-9 and abs(dz) < 1e-9:
            return
        om = _om()
        om.MFnTransform(_dag(camera)).translateBy(om.MVector(dx, 0.0, dz), om.MSpace.kWorld)
    except Exception:                                       # noqa: BLE001 - never break playback
        pass


def start(root, camera=None):
    """The viewport's camera follows the walker `root` (its pelvis) from now on. Returns the line."""
    stop()
    st = _state()
    om = _om()
    st["target"] = target_of(root)
    st["camera"] = camera or viewport_camera()
    st["last"] = _floor(st["target"])
    st["callback"] = om.MDGMessage.addTimeChangeCallback(_on_time)
    short = lambda p: p.rsplit("|", 1)[-1]
    return "the camera %s follows %s - tumble it as usual" % (short(st["camera"]), short(st["target"]))


def stop():
    st = _state()
    if st["callback"] is not None:
        try:
            _om().MMessage.removeCallback(st["callback"])
        except Exception:                                   # noqa: BLE001
            pass
    st.update(callback=None, target=None, last=None)
    return "the camera follows nothing"
