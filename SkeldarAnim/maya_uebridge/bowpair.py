"""The rigged bow's own clip, exported beside the character's (2026-12-03).

Spec `docs/superpowers/specs/2026-12-03-bow-rig-design.md`: «в паре». After a character clip named
`AS_Bow_<Action>` has gone to Unreal, a scene holding the rigged bow (`maya_scenesetup.bowrig`)
sends the bow's joints too, as `AS_BowRig_<Action>` on the bow's own skeleton - reimported when it
exists, created when it does not. Called by both live roads (`uassetexport.export_to_uasset`, the
moveset's slot export) with the clip's name and range; answers one status fragment.

The bow is not exported where it stands: its root hangs under the hand's weapon space, and the FBX
exporter writes every ancestor into the file (trap 182). A temporary plain skeleton of the same 13
joints stands at world level with its root as Unreal's own clips import it (jointOrient -90 about
X, measured on AS_BowRig_Draw), each joint's channels connected from the live bone, and goes after
the export.
"""
import contextlib
import os

import maya.cmds as cmds

from maya_scenesetup import bowdata
from maya_uebridge import animexport
from maya_uebridge import animimport
from maya_uebridge import records
from maya_uebridge import uelink
from maya_uebridge import uescripts
from maya_uebridge.uasset_core import clear_read_only, is_read_only

TEMP_NAMESPACE = "skeldarBowExport"
ROOT_ORIENT = (-90.0, 0.0, 0.0)


def find_bow():
    """The active tab's rigged bow root (`bow_base` wearing the marker), else None.

    Searched recursively: in a scene tab the bow is `tab_x:Sparrow_Bow1:bow_base`, two namespaces
    deep, which `*:bow_base` never reaches (trap 70) - the bow went unexported (2026-12-15)."""
    from maya_scenetabs import scope
    joints = cmds.ls("bow_base", recursive=True, type="joint", long=True) or []
    for joint in scope.active_only(joints, cmds):
        if animimport.is_rigged_weapon(joint):
            return joint
    return None


def _temp_skeleton(bow_base):
    """The plain export copy of the bow's skeleton, driven by the live one. Returns its root."""
    if cmds.namespace(exists=":" + TEMP_NAMESPACE):
        cmds.namespace(removeNamespace=":" + TEMP_NAMESPACE, deleteNamespaceContent=True)
    cmds.namespace(add=TEMP_NAMESPACE, parent=":")
    live = [bow_base] + (cmds.listRelatives(bow_base, allDescendents=True, type="joint",
                                            fullPath=True) or [])
    live.sort(key=lambda path: path.count("|"))
    made = {}
    for path in live:
        leaf = path.split("|")[-1].split(":")[-1]
        parent = cmds.listRelatives(path, parent=True, fullPath=True)
        under = made.get(parent[0]) if parent and path != bow_base else None
        node = cmds.createNode("joint", name="{0}:{1}".format(TEMP_NAMESPACE, leaf),
                               parent=under) if under else \
            cmds.createNode("joint", name="{0}:{1}".format(TEMP_NAMESPACE, leaf))
        node = cmds.ls(node, long=True)[0]
        if path == bow_base:
            cmds.setAttr(node + ".jointOrient", *ROOT_ORIENT)
        else:
            cmds.setAttr(node + ".jointOrient", *cmds.getAttr(path + ".jointOrient")[0])
            cmds.setAttr(node + ".rotateOrder", cmds.getAttr(path + ".rotateOrder"))
            for plug in ("translate", "rotate", "scale"):
                cmds.connectAttr(path + "." + plug, node + "." + plug)
        made[path] = node
    return made[bow_base]


@contextlib.contextmanager
def _plain_root(root):
    """`root` named a plain `bow_base` in the root namespace while the export runs.

    `target_plain_names` gives the bones below their plain names, but a root it only frees from a
    digit or a file stem (`plain_root_name`) - measured: the file's root came out
    `skeldarBowExport:bow_base`, which Unreal's skeleton has no bone for. A node already holding
    the name is held aside and gets it back afterwards."""
    held = []
    for node in cmds.ls(":bow_base", long=True) or []:
        uuid = cmds.ls(node, uuid=True)[0]
        cmds.rename(node, "bow_base_skeldarHold#")
        held.append(uuid)
    try:
        yield cmds.ls(cmds.rename(root, ":bow_base"), long=True)[0]
    finally:
        for uuid in held:
            for node in cmds.ls(uuid, long=True) or []:
                cmds.rename(node, ":bow_base")


def export_bow(fbx_path, start, end, bow_base=None):
    """The bow's 13 joints baked over `start`..`end` into `fbx_path`, Unreal's layout."""
    bow_base = bow_base or find_bow()
    if not bow_base:
        raise RuntimeError("no rigged bow in the scene")
    root = _temp_skeleton(bow_base)
    uuid = cmds.ls(root, uuid=True)[0]
    try:
        with _plain_root(root) as plain:
            try:
                return animexport.export_hierarchy(fbx_path, root=plain, start=start, end=end,
                                                   layout=animexport.UNREAL_LAYOUT)
            finally:
                cmds.delete(cmds.ls(uuid, long=True))
    finally:
        for node in cmds.ls(uuid, long=True) or []:
            cmds.delete(node)
        if cmds.namespace(exists=":" + TEMP_NAMESPACE):
            cmds.namespace(removeNamespace=":" + TEMP_NAMESPACE, deleteNamespaceContent=True)


def fragment(name, payload):
    """The status line's piece for the bow's clip."""
    payload = payload or {}
    if not payload.get("ok") or payload.get("error"):
        return "bow: {0} failed - {1}".format(name, payload.get("error") or "the import did not run")
    done = "created" if payload.get("created") else "reimported"
    frames = payload.get("frames")
    return "bow: {0} {1}{2}{3}".format(name, done, " ({0} frames)".format(frames) if frames else "",
                                      records.cleared_note(payload))


def planned(clip, find=None):
    """The bow clip `after_character` would write for `clip`: "" with no rigged bow in the scene or
    no pair by name. Read-only - the confirm dialog names it before anything is written."""
    name = bowdata.pair_name(clip)
    return name if name and (find or find_bow)() else ""


def after_character(clip, start, end, content_dir, project, temp_folder, asks=None):
    """Send the bow's clip for character clip `clip`. "" when the scene has no rigged bow."""
    asks = asks or {}
    find = asks.get("find", find_bow)
    export = asks.get("export", export_bow)
    run_script = asks.get("run_script", uelink.run_script)
    bow = find()
    if not bow:
        return ""
    refusal = bowdata.pair_refusal(clip)
    if refusal:
        return "bow not paired: " + refusal
    name = bowdata.pair_name(clip)
    package = bowdata.pair_package(clip)
    if start is None or end is None:
        start, end = animexport.export_range()
    fbx = os.path.join(temp_folder, name + ".bow.fbx")
    try:
        export(fbx, start, end, bow)
    except (RuntimeError, OSError) as error:
        return "bow: {0} not exported - {1}".format(name, error)
    uasset = records.uasset_path_of(package, content_dir) if content_dir else ""
    if uasset and is_read_only(uasset):
        failure = clear_read_only(uasset)
        if failure:
            return "bow: {0} is read-only - {1}".format(name, failure)
    out = os.path.join(temp_folder, "bow_reimport.json")
    try:
        payload = run_script(uescripts.import_new_script(out, package, fbx, bowdata.PAIR_SKELETON),
                             out, project=project)
    except Exception as error:          # uelink.UeBridgeError and its family
        return "bow: {0} failed - {1}".format(name, error)
    return fragment(name, payload)
