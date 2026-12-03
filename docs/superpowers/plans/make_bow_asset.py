"""Ship the game's bow and arrow as the plugin's assets (2026-12-03), and check them (mayapy).

    & 'C:\\Program Files\\Autodesk\\Maya2027\\bin\\mayapy.exe' docs/superpowers/plans/make_bow_asset.py

`sources/weapons/bow/SKM_SparrowBow.fbx` -> `SkeldarAnim/assets/Sparrow_Bow.fbx` and
`SM_SparrowArrow.fbx` -> `Sparrow_Arrow.fbx`, byte for byte: the rig is built at Add Weapon
(maya_scenesetup.bowrig), so the files stay exactly what Unreal exported (`export_bow_from_unreal.py`).
Then each copy is imported in a fresh scene and asserted: the bow is the 13 joints of
`bowdata.JOINTS` and one skinned mesh; the arrow is one mesh 85 cm along its own +Z.
"""
import os
import shutil
import sys

import maya.standalone

maya.standalone.initialize(name="python")
import maya.cmds as cmds  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
PLUGIN = os.path.join(REPO, "SkeldarAnim")
sys.path.insert(0, PLUGIN)
cmds.loadPlugin("fbxmaya", quiet=True)

from maya_scenesetup import bowdata, fbximport  # noqa: E402

SOURCE = os.path.join(REPO, "sources", "weapons", "bow")
COPIES = (("SKM_SparrowBow.fbx", "Sparrow_Bow.fbx"), ("SM_SparrowArrow.fbx", "Sparrow_Arrow.fbx"))


def main():
    for source, target in COPIES:
        shutil.copyfile(os.path.join(SOURCE, source), os.path.join(PLUGIN, "assets", target))

    cmds.file(new=True, force=True)
    fbximport.import_nodes(os.path.join(PLUGIN, "assets", "Sparrow_Bow.fbx").replace("\\", "/"))
    joints = sorted(j.split("|")[-1] for j in cmds.ls(type="joint"))
    assert joints == sorted(bowdata.JOINTS), joints
    skins = cmds.ls(type="skinCluster")
    assert len(skins) == 1, skins
    assert not cmds.ls(type="animCurve"), "the bow carries keys"

    cmds.file(new=True, force=True)
    fbximport.import_nodes(os.path.join(PLUGIN, "assets", "Sparrow_Arrow.fbx").replace("\\", "/"))
    shapes = [s for s in cmds.ls(type="mesh") if not cmds.getAttr(s + ".intermediateObject")]
    assert len(shapes) == 1, shapes
    low = cmds.getAttr(shapes[0] + ".boundingBoxMin")[0]    # the shape's own space
    high = cmds.getAttr(shapes[0] + ".boundingBoxMax")[0]
    length = high[2] - low[2]
    assert abs(length - 84.956) < 0.01 and abs(low[2]) < 0.01, (low, high)
    print("bow and arrow shipped: {0} joints, arrow {1:.2f} cm along +Z".format(len(joints), length))


try:
    main()
finally:
    maya.standalone.uninitialize()
