"""The chat's frame address in a real Maya (mayapy standalone): taken from the scene, gone to in
the open scene, in another scene tab and in another frame rate."""
import os
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
sys.path.insert(0, os.path.join(REPO, "SkeldarAnim"))
os.environ["MAYA_APP_DIR"] = tempfile.mkdtemp(prefix="chat_spots_app_")
import maya.standalone                                       # noqa: E402
maya.standalone.initialize()
import maya.cmds as cmds                                     # noqa: E402
from maya_chat import spots                                  # noqa: E402

bad = []


def gate(name, ok, seen=""):
    print("%s  %s  %s" % ("ok  " if ok else "FAIL", name, seen))
    if not ok:
        bad.append(name)


folder = tempfile.mkdtemp(prefix="chat_spots_")


def scene(name, unit="ntsc"):
    cmds.file(new=True, force=True)
    cmds.currentUnit(time=unit)
    cmds.polyCube()
    path = os.path.join(folder, name).replace("\\", "/")
    cmds.file(rename=path)
    cmds.file(save=True, type="mayaAscii")
    return path


cmds.file(new=True, force=True)
gate("an untitled scene has no address", spots.take()[0] is None, spots.take()[1])
other = scene("Walk.ma", "film")
scene("Combo_L_04.ma")
cmds.currentTime(48)
spot, why = spots.take()
gate("the frame, the scene's name, its rate", spot and (spot["name"], spot["frame"], spot["fps"]) ==
     ("Combo_L_04.ma", 48, 30.0), why or spots.words(spot))
gate("no path of this computer in it", folder.replace("\\", "/") not in str(spot) and spot["path"] == "")
cmds.currentTime(3)
gate("gone to", spots.go(spot) == spots.words(spot) and cmds.currentTime(q=True) == 48)
spots.go(dict(spot, frame=48, to=96, fps=60.0))
gate("another rate, a range", cmds.currentTime(q=True) == 24
     and cmds.playbackOptions(q=True, selectionStartTime=True) == 24
     and cmds.playbackOptions(q=True, selectionEndTime=True) == 48)
line = spots.go(dict(spot, name="Run.ma"))
gate("one that is not open is only named", "Run.ma" in line and cmds.currentTime(q=True) == 24, line)

from maya_scenetabs import opening, scope                    # noqa: E402
opening.open_tab(other)
gate("Walk is the tab in front", "Walk" in scope.scene_name(cmds), scope.scene_name(cmds))
line = spots.go(spot)
gate("its tab is switched to, on the frame", "Combo_L_04" in scope.scene_name(cmds)
     and cmds.currentTime(q=True) == 48, line)
spots.go(dict(spot, app="unreal", name="walk", frame=30, fps=30.0))
gate("a sequence of Unreal by its name, in the tab's own rate", "Walk" in scope.scene_name(cmds)
     and cmds.currentTime(q=True) == 24, "%s %s" % (scope.scene_name(cmds), cmds.currentTime(q=True)))
print("%d of 9 gates failed" % len(bad))
sys.stdout.flush()
os._exit(1 if bad else 0)
