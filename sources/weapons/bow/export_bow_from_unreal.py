"""Export the game's bow, arrow and bow clips to this folder - run INSIDE the Unreal editor.

2026-12-03. Sent through the editor's Python (VibeUE `execute_python_code`, or the Output Log's
Python console) with the Atone project open. Writes, next to this file:

- `SKM_SparrowBow.fbx` - the bow's skeletal mesh on `SK_SparrowBow` (13 joints, root `bow_base`);
- `SM_SparrowArrow.fbx` - the nocked arrow (origin at the tail, +Z tail to tip);
- `AS_BowRig_Draw.fbx`, `_FullDraw.fbx`, `_Ready.fbx` - the bow's own clips, the auto-bend's
  calibration source (`docs/superpowers/plans/measure_bow_bend.py`);
- `bow_ue.json` - the character's `weapon_l_socket` on `SKM_Manny_Simple_3p` and the bow's
  reference pose, both in Unreal's axes.

`Exporter.run_asset_export_task` is the engine's own FBX exporter: Unreal's MCP toolsets have no
asset export (their `export_fbx` exports sequences).
"""
import json
import os

import unreal

OUT = os.path.dirname(os.path.abspath(__file__)) if "__file__" in globals() else unreal.Paths.project_saved_dir()
BOW = "/Game/Prototype/Weapons/Bow/Meshes/"
CLIPS = "/Game/Prototype/Weapons/Bow/Animation/Bow/"
CHARACTER = "/Game/Prototype/Characters/UE5_Mannequins/SKM_Manny_Simple_3p.SKM_Manny_Simple_3p"


def _export(asset_path, file_name, animation=False):
    task = unreal.AssetExportTask()
    task.object = unreal.load_asset(asset_path)
    task.filename = os.path.join(OUT, file_name)
    task.automated = True
    task.prompt = False
    task.replace_identical = True
    options = unreal.FbxExportOption()
    options.fbx_export_compatibility = unreal.FbxExportCompatibility.FBX_2020
    options.collision = False
    options.level_of_detail = False
    options.export_preview_mesh = False
    if animation:
        options.export_morph_targets = False
        options.export_local_time = True
    task.options = options
    if not unreal.Exporter.run_asset_export_task(task):
        raise RuntimeError("export failed: " + asset_path)


def main():
    _export(BOW + "SKM_SparrowBow.SKM_SparrowBow", "SKM_SparrowBow.fbx")
    _export(BOW + "SM_SparrowArrow.SM_SparrowArrow", "SM_SparrowArrow.fbx")
    for name in ("AS_BowRig_Draw", "AS_BowRig_FullDraw", "AS_BowRig_Ready"):
        _export(CLIPS + name + "." + name, name + ".fbx", animation=True)

    data = {}
    socket = unreal.load_asset(CHARACTER).find_socket("weapon_l_socket")
    quat = socket.relative_rotation.quaternion()
    data["weapon_l_socket"] = {
        "bone": str(socket.bone_name),
        "location": [socket.relative_location.x, socket.relative_location.y, socket.relative_location.z],
        "rotation_roll_pitch_yaw": [socket.relative_rotation.roll, socket.relative_rotation.pitch,
                                    socket.relative_rotation.yaw],
        "quaternion_xyzw": [quat.x, quat.y, quat.z, quat.w],
    }
    # Where hand_l stands in the socket's space on the character's reference pose: the Atone bow
    # plan measured (2.86, -7.68, -1.68) in bow_base space on the approved Full Draw 1P.
    character = unreal.load_asset(CHARACTER).skeleton
    body = unreal.AnimPoseExtensions.get_reference_pose(character)
    weapon_l = unreal.AnimPoseExtensions.get_bone_pose(body, "weapon_l", unreal.AnimPoseSpaces.WORLD)
    hand_l = unreal.AnimPoseExtensions.get_bone_pose(body, "hand_l", unreal.AnimPoseSpaces.WORLD)
    socket_world = unreal.Transform(socket.relative_location, socket.relative_rotation,
                                    unreal.Vector(1, 1, 1)).multiply(weapon_l)
    in_socket = hand_l.multiply(socket_world.inverse())
    data["hand_l_in_socket_reference_pose"] = [in_socket.translation.x, in_socket.translation.y,
                                               in_socket.translation.z]
    skeleton = unreal.load_asset(BOW + "SK_SparrowBow.SK_SparrowBow")
    pose = unreal.AnimPoseExtensions.get_reference_pose(skeleton)
    reference = {}
    for bone in unreal.AnimPoseExtensions.get_bone_names(pose):
        local = unreal.AnimPoseExtensions.get_bone_pose(pose, bone, unreal.AnimPoseSpaces.LOCAL)
        turn = local.rotation.rotator()
        reference[str(bone)] = {"translate": [local.translation.x, local.translation.y, local.translation.z],
                                "rotation_roll_pitch_yaw": [turn.roll, turn.pitch, turn.yaw]}
    data["bow_reference_local"] = reference
    # Atone/Docs/Plans/Weapons/2026-11-26-bow-poses-and-arrow-contact-plan.md, "Arrow contact rule".
    data["arrow_rest_point_bow_base"] = [2.1345, 0.0172, 4.3811]
    with open(os.path.join(OUT, "bow_ue.json"), "w") as handle:
        json.dump(data, handle, indent=1)


main()
