"""Drag into Maya with the legacy Sparrow Bow selected. The scene stays unsaved."""


def onMayaDroppedPythonFile(*_args):
    import os
    import runpy
    import maya.cmds as cmds

    bows = set()
    for node in cmds.ls(selection=True, long=True, objectsOnly=True) or []:
        for parent in node.split("|")[1:]:
            if parent.split(":")[-1] == "Bow_CTRL":
                path = node.split("|" + parent, 1)[0] + "|" + parent
                if cmds.objExists(path + ".autoBend") and cmds.objExists(path + ".arrowRest"):
                    bows.add(path)
                break
    if len(bows) != 1:
        cmds.warning("Select one Sparrow Bow (Bow_CTRL or String_CTRL) and drop this file again.")
        return
    # Maya may still have the old plugin in memory. Read the new migration
    # without reloading the UI or replacing any of the scene's controls.
    module = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                          "SkeldarAnim", "maya_scenesetup", "bowrig.py")
    string = runpy.run_path(module)["separate_string"](bows.pop())
    print("Draw and String Aim are on " + string)
