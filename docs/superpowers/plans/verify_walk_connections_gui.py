"""Smoke tests with real Maya controls. Only for a disposable, newly launched GUI Maya.

Set MAYA_APP_DIR and SKELDAR_QA_APP_DIR to the same fresh test folder before launch.
Run this file as __main__ from a lowest-priority deferred startup command. It leaves the
test rig in the disposable process. A copy of walks/asd.walk.gz is required.
"""
import os
from pathlib import Path
import sys

from maya import cmds

ROOT = Path(__file__).resolve().parents[3]


def walk_panel(folder):
    from maya_poselib import store
    from maya_walk import panel, scene

    scene.WALKS = str(folder / "walks")
    Path(scene.WALKS).mkdir(exist_ok=True)
    library = folder / "library"
    library.mkdir(exist_ok=True)
    cmds.optionVar(stringValue=(store.ROOT_VAR, str(library)))
    assert Path(panel._library()).resolve() == library.resolve()
    panel._remember("group", "run")
    window = cmds.window(title="Walk QA", widthHeight=(485, 700))
    try:
        cmds.scrollLayout(childResizable=True)
        panel.build_panel()
        assert not cmds.control(panel._group_tab("run"), exists=True)
        for group, _, _ in panel.GROUPS:
            panel.show_group(group)
            visible = [g for g, _, _ in panel.GROUPS
                       if cmds.columnLayout(panel._group_column(g), query=True, manage=True)]
            assert visible == [group], visible
        panel.show_group("run")
        assert panel._stored("group") != "run"
        print("Walk tabs OK", len(panel.GROUPS))
        source = Path(__file__).parent / "walkparam/walks/asd.walk.gz"
        header, frames = scene.wcards.card_of_walk(scene.wf.load(str(source)))
        card = store.write(str(library), "Walk cycles", "Шаг", header, frames=frames)
        print(panel.take_walk_card(card))
        cmds.file(str(ROOT / "SkeldarAnim/assets/Manny_Skeleton.ma"), i=True, namespace="QA", ignoreVersion=True)
        top = cmds.ls("QA:root", long=True)[0]
        cmds.select(top)
        print("Pick", panel.press_apply())
        assert top in scene.working()
        print("Rekey", panel.rekey_all())
        assert not scene.keys_changed(top)
        cmds.setKeyframe("QA:pelvis", attribute="translateY", time=(3,), value=120.0)
        assert scene.keys_changed(top)
        assert "Pick" in panel.take_walk_card(card)
        assert "Pick" in panel.remove_walk_card(card)
        assert abs(cmds.getAttr("QA:pelvis.translateY", time=3) - 120) < 1e-5
        print("Walk click and delete preserved the new keys")
    finally:
        cmds.deleteUI(window, window=True)


def connections_panel():
    import maya_rigs
    from maya_scenesetup import catalog, character, connections as cx

    cmds.file(new=True, force=True)
    cmds.playbackOptions(min=1, max=12, ast=1, aet=12)
    character.add_character(catalog.character_by_key("Manny_Rig"))
    rig = maya_rigs.rigs()[0]
    cmds.select(rig.main)
    window = cmds.window(title="Connections QA")
    try:
        cx.build_panel()
        for kind, side in ((cx.fkik.ARM, "L"), (cx.fkik.LEG, "R")):
            cmds.select(rig.main)
            box = cx.W_BOX.format(kind, side)
            cmds.checkBox(box, edit=True, value=True)
            cx._press_world(side, kind)()
            assert cx.picks(rig)[cx.pending.world_key(kind, side)]
            # A second tool completes the request while Apply is still pending.
            print("World on", cx.toggle_world(side, rig=rig, kind=kind))
            cmds.select(rig.main)
            assert cx.picks(rig)
            cx._press_limb_apply(side, kind)()
            worlds = []
            assert cx._limb_modes(rig, kind, worlds)[side] == cx.fkik.IK
            assert side in worlds and not cx.picks(rig), (worlds, cx.picks(rig))
            cmds.checkBox(box, edit=True, value=False)
            cx._press_world(side, kind)()
            assert cx.picks(rig)[cx.pending.world_key(kind, side)] is False
            cx._press_apply_body()
            worlds = []
            cx._limb_modes(rig, kind, worlds)
            assert side not in worlds and not cx.picks(rig), (worlds, cx.picks(rig))
            print("Connections row and Apply all OK", kind, side)
    finally:
        cmds.deleteUI(window, window=True)


if __name__ == "__main__":
    location = Path(os.environ["SKELDAR_QA_APP_DIR"]).resolve()
    if (cmds.about(batch=True) or Path(cmds.internalVar(userAppDir=True)).resolve() != location
            or cmds.file(query=True, sceneName=True) or cmds.file(query=True, modified=True)
            or cmds.ls(type="joint")):
        raise RuntimeError("Requires a disposable GUI Maya with an empty scene")
    sys.path.insert(0, str(ROOT / "SkeldarAnim"))
    walk_panel(location)
    connections_panel()
