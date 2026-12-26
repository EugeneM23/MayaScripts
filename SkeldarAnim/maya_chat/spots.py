"""A message that points at a frame (2026-12-26, the messenger's step 8: «ответ на кадр»).

A spot is {app: "maya" | "unreal", name, path, project, frame, to, fps}: the scene or the
sequence a message speaks of. Its words and its reading are pure; `take` and `go` ask Maya.
A Maya spot carries the scene's NAME alone: a path on somebody's disk opens nothing for the
others and is nobody's business.
"""
import os

APPS = ("maya", "unreal")
SCENES = (".ma", ".mb", ".fbx")


def _number(value):
    return isinstance(value, (int, float)) and not isinstance(value, bool) and abs(value) < 1e7


def read(d):
    """A spot off the server or the cache, or None: a broken one leaves its message whole."""
    if not isinstance(d, dict) or d.get("app") not in APPS:
        return None
    name, frame, to, fps = (d.get(k) for k in ("name", "frame", "to", "fps"))
    if not isinstance(name, str) or not name or not _number(frame) or not _number(fps) or fps <= 0:
        return None
    return {"app": d["app"], "name": name, "path": d["path"] if isinstance(d.get("path"), str) else "",
            "project": d["project"] if isinstance(d.get("project"), str) else "",
            "frame": frame, "to": to if _number(to) and to > frame else None, "fps": fps}


def title(spot):
    stem, ext = os.path.splitext(spot["name"])
    return stem if ext.lower() in SCENES else spot["name"]


def _frame(value):
    return ("%.2f" % value).rstrip("0").rstrip(".")


def words(spot):
    """«Attack_01, кадр 48», «Attack_01, кадры 48-60»."""
    if spot.get("to") is not None:
        return u"%s, кадры %s-%s" % (title(spot), _frame(spot["frame"]), _frame(spot["to"]))
    return u"%s, кадр %s" % (title(spot), _frame(spot["frame"]))


def alone(message):
    """The message says the frame and nothing else: its text is the spot's own words."""
    spot = (message or {}).get("spot")
    return bool(spot) and (message.get("text") or "").strip() == words(spot)


# ---------------------------------------------------------------------- Maya

def take():
    """(spot, ""), or (None, why): the frame - the highlighted range - the animator stands on."""
    import maya.cmds as cmds
    import maya.mel as mel
    from maya_overrig import overrig
    from maya_scenetabs import scope
    path = scope.scene_name(cmds)
    if not path:
        return None, u"Сначала сохраните сцену: у кадра должно быть имя сцены"
    frame, to = cmds.currentTime(query=True), None
    marked = overrig.slider_selection() if not cmds.about(batch=True) else None
    if marked:
        frame, to = marked[0], marked[1] - 1          # the slider answers the frame past the last
    return read({"app": "maya", "name": os.path.basename(path), "frame": round(frame, 2),
                 "to": round(to, 2) if to is not None else None,
                 "fps": mel.eval("currentTimeUnitToFPS")}), ""


def _same(path, spot):
    return bool(path) and os.path.splitext(os.path.basename(path))[0].lower() == title(spot).lower()


def go(spot):
    """The scene of that name - the open one, else a tab - put on the frame; the line to say."""
    import maya.cmds as cmds
    import maya.mel as mel
    from maya_scenetabs import scope
    if not _same(scope.scene_name(cmds), spot):
        from maya_scenetabs import session, switching
        tab = next((t for t in session.state()["tabs"] if _same(t.get("path"), spot)), None)
        if tab is None:
            if spot["app"] == "unreal":
                return u"Это кадр секвенции Unreal %s: откройте его в чате Unreal" % title(spot)
            return u"Откройте сцену %s, потом нажмите ещё раз: %s" % (spot["name"], words(spot))
        switching.switch(tab["ns"])
    k = float(mel.eval("currentTimeUnitToFPS")) / spot["fps"]
    cmds.currentTime(round(spot["frame"] * k, 3), edit=True)
    from maya_timebar import scene
    scene.set_highlight((round(spot["frame"] * k), round(spot["to"] * k))
                        if spot.get("to") is not None else None)
    return words(spot)
