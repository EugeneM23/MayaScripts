"""Follow cam (2026-12-10): the viewport's camera carried along with a walker during playback, and tumbled about
the walker, so a walk that travels (In place off) is watched in motion.

- While Maya plays, on every frame the camera moves by how far the walker's pelvis moved on the floor since the
  last frame - only that much, so the animator's orbit and framing are kept. Height is not followed (the bob
  would shake the view). Scrubbing and stepping move nothing: the camera only rides the playback.
- On every time change, playing or not, the camera's tumble pivot is put on the pelvis, and while the chip is on
  the tumble tool turns about the tumble pivot (`tumbleCtx -localTumble 0`, autoSetPivot off): a tumble orbits
  the walker. The tool's own settings are kept and given back when the chip goes off.
- Moves and the pivot go through the API: no undo step, no key, autoKey left alone. State on sys (a reloaded
  module must find its callback).
"""

import sys

FOLLOW = ("pelvis", "root")       # the bone a walker is followed by, the first its skeleton has
TUMBLE = "tumbleContext"


def _cmds():
    import maya.cmds as cmds
    return cmds


def _om():
    import maya.api.OpenMaya as om
    return om


def _state():
    st = getattr(sys, "_skeldar_followcam", None)
    if st is None:
        st = {}
        sys._skeldar_followcam = st
    for key in ("callback", "camera", "target", "last", "tumble", "pivot"):
        st.setdefault(key, None)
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


def _where(path, time=None):
    """Where `path` stands (x, y, z) at `time` (a frame; None: the current one). Read at the time itself: inside a
    time change the DG has not evaluated the new frame yet, and a plain read answers the old one. A walker's bones
    are keyed curves, so a context read is exact (no constraint to chase - trap 69)."""
    cmds = _cmds()
    if time is None:
        time = cmds.currentTime(query=True)
    m = cmds.getAttr(path + ".worldMatrix[0]", time=time)
    return float(m[12]), float(m[13]), float(m[14])


def _dag(path):
    om = _om()
    sel = om.MSelectionList()
    sel.add(path)
    return sel.getDagPath(0)


def _playing():
    try:
        return bool(_cmds().play(query=True, state=True))
    except Exception:                                       # noqa: BLE001
        return False


def _set_pivot(camera, point):
    """The camera's tumble pivot on `point` (world), through the API."""
    om = _om()
    shapes = _cmds().listRelatives(camera, shapes=True, type="camera", fullPath=True) or []
    if not shapes:
        return
    plug = om.MFnDependencyNode(_dag(shapes[0]).node()).findPlug("tumblePivot", False)
    for i, v in enumerate(point):
        plug.child(i).setDouble(v)


def _on_time(time=None, *_):
    st = _state()
    cmds = _cmds()
    target, camera = st["target"], st["camera"]
    try:
        if not (target and camera and cmds.objExists(target) and cmds.objExists(camera)):
            stop()
            return
        frame = time.asUnits(_om().MTime.uiUnit()) if time is not None else None
        x, y, z = _where(target, frame)
        last = st["last"]
        st["last"] = (x, z)
        if _playing() and last is not None:
            dx, dz = x - last[0], z - last[1]
            if abs(dx) > 1e-9 or abs(dz) > 1e-9:
                om = _om()
                om.MFnTransform(_dag(camera)).translateBy(om.MVector(dx, 0.0, dz), om.MSpace.kWorld)
        _set_pivot(camera, (x, y, z))
    except Exception:                                       # noqa: BLE001 - never break playback
        pass


def _tumble_about_pivot():
    """The tumble tool turned about the camera's tumble pivot; its own settings kept to give back."""
    cmds = _cmds()
    st = _state()
    try:
        if st["tumble"] is None:
            st["tumble"] = (cmds.tumbleCtx(TUMBLE, query=True, localTumble=True),
                            cmds.tumbleCtx(TUMBLE, query=True, autoSetPivot=True))
        cmds.tumbleCtx(TUMBLE, edit=True, localTumble=0)
        cmds.tumbleCtx(TUMBLE, edit=True, autoSetPivot=False)
    except Exception:                                       # noqa: BLE001 - no UI (batch)
        pass


def _tumble_back():
    st = _state()
    if st.get("tumble") is None:
        return
    local, auto = st["tumble"]
    try:
        cmds = _cmds()
        cmds.tumbleCtx(TUMBLE, edit=True, localTumble=int(local))
        cmds.tumbleCtx(TUMBLE, edit=True, autoSetPivot=bool(auto))
    except Exception:                                       # noqa: BLE001
        pass
    st["tumble"] = None


def start(root, camera=None):
    """The viewport's camera follows the walker `root` (its pelvis) during playback and tumbles about it. Returns
    the line."""
    stop()
    st = _state()
    om = _om()
    cmds = _cmds()
    try:
        st["target"] = target_of(root)
        st["camera"] = camera or viewport_camera()
        shapes = cmds.listRelatives(st["camera"], shapes=True, type="camera", fullPath=True)
        if not shapes:
            raise RuntimeError("Follow cam needs a viewport camera")
        pivot = cmds.getAttr(shapes[0] + ".tumblePivot")[0]
        st["pivot"] = tuple(pivot)
        x, y, z = _where(st["target"])
        st["last"] = (x, z)
        _set_pivot(st["camera"], (x, y, z))
        _tumble_about_pivot()
        st["callback"] = om.MDGMessage.addTimeChangeCallback(_on_time)
    except Exception:
        stop()
        raise
    short = lambda p: p.rsplit("|", 1)[-1]
    return "the camera %s follows %s in playback and tumbles about it" % (short(st["camera"]), short(st["target"]))


def stop():
    st = _state()
    if st["callback"] is not None:
        try:
            _om().MMessage.removeCallback(st["callback"])
        except Exception:                                   # noqa: BLE001
            pass
    _tumble_back()
    if st["pivot"] is not None:
        try:
            if _cmds().objExists(st["camera"]):
                _set_pivot(st["camera"], st["pivot"])
        except (RuntimeError, ValueError):
            pass  # a deleted or locked camera
    st.update(callback=None, camera=None, target=None, last=None, pivot=None)
    return "the camera follows nothing; the tumble tool as it was"
