"""maya_walk.files - a saved walk: the cycle as the model reads it (every joint's world on every frame) and each
bone's parent, canonical name and rest, in one gzip JSON file (format `skeldar.walk` 1). stdlib + numpy.

The design: docs/superpowers/specs/2026-10-12-walk-onto-any-skeleton-design.md.
"""
from contextlib import contextmanager
import gzip
import io
import json
import os
import re
import tempfile
import zlib

import numpy as np

FORMAT = "skeldar.walk"
VERSION = 1
SUFFIX = ".walk.gz"
# a skeleton is Manny's when its median bone length is within this of his (template_rests)
TEMPLATE_TOLERANCE = 0.01
SHORTEST = 1.0           # cm: a shorter bone does not vote
NOT_A_BONE = ("root", "pelvis")
HELPERS = ("ik_", "weapon_", "camera_", "interaction", "center_of_mass")


class Refusal(Exception):
    """A file this tool does not read; the message says why."""


def safe_name(name):
    """A file-safe walk name: anything but letters, digits, '_', '-', '.' becomes '_'."""
    return re.sub(r"[^A-Za-z0-9_.-]+", "_", name or "").strip("._") or "walk"


def path_for(folder, name):
    return os.path.join(folder, safe_name(name) + SUFFIX)


def names_in(folder):
    """The walks saved in `folder`, sorted (their names, no suffix)."""
    if not os.path.isdir(folder):
        return []
    return sorted(f[:-len(SUFFIX)] for f in os.listdir(folder) if f.endswith(SUFFIX))


@contextmanager
def atomic_file(path):
    """Commit only closed, complete files, even if two Maya sessions share the folder."""
    folder = os.path.dirname(path) or "."
    os.makedirs(folder, exist_ok=True)
    temp = tempfile.NamedTemporaryFile(dir=folder, suffix=".part", delete=False)
    try:
        with temp:
            yield temp
        os.replace(temp.name, path)
    finally:
        try:
            os.remove(temp.name)
        except FileNotFoundError:
            pass


def _compressed(handle, data):
    with gzip.GzipFile(filename="", mode="wb", fileobj=handle, mtime=0) as stream:
        with io.TextIOWrapper(stream, encoding="utf-8") as text:
            json.dump(data, text, allow_nan=False)


def save(path, clip, statics, start=0):
    """`clip` (walkmodel.Clip), `statics` {leaf: {"parent", "canonical", "rest" (16 floats)}} and the
    cycle's first frame `start` to `path`."""
    with atomic_file(path) as handle:
        write_walk(handle, clip, statics, start)


def write_walk(handle, clip, statics, start):
    """Use the same stream format for a file and the original animation held on a skeleton."""
    data = {
        "format": FORMAT, "version": VERSION, "name": clip.name, "fps": clip.fps, "start": int(start),
        "up": [float(v) for v in clip.up], "names": list(clip.names), "parents": list(clip.parents),
        "worlds": [[[round(float(v), 9) for v in m.reshape(16)] for m in joint] for joint in clip.worlds],
        "statics": dict((leaf, {"parent": b.get("parent"), "canonical": b.get("canonical"),
                                "rest": [float(v) for v in b["rest"]]}) for leaf, b in statics.items()),
    }
    _compressed(handle, data)


def load(path):
    """The saved walk as a dict: names, parents, worlds (J, F, 4, 4), fps, up, name, start, statics."""
    try:
        with gzip.open(path, "rt", encoding="utf-8") as handle:
            data = json.load(handle)
        if not isinstance(data, dict):
            raise ValueError("missing header")
        if data.get("format") != FORMAT or int(data.get("version", 0)) > VERSION:
            raise Refusal("%s is not a walk this tool reads (format %s, version %s)"
                          % (os.path.basename(path), data.get("format"), data.get("version")))
        count = len(data["names"])
        if not count or len(data["parents"]) != count or not isinstance(data["statics"], dict):
            raise ValueError("invalid skeleton")
        worlds = np.asarray(data["worlds"], float)
        if (worlds.ndim < 3 or worlds.shape[0] != count or not worlds.shape[1]
                or worlds.shape[2:] not in ((16,), (4, 4)) or not np.isfinite(worlds).all()):
            raise ValueError("invalid frame matrices")
        data["worlds"] = worlds.reshape(count, -1, 4, 4)
        data["start"] = int(data.get("start", 0))
        data["fps"] = float(data["fps"])
        if not np.isfinite(data["fps"]) or data["fps"] <= 0:
            raise ValueError("invalid frame rate")
    except (OSError, ValueError, EOFError, zlib.error, TypeError, KeyError, OverflowError) as error:
        raise Refusal("%s is not a saved walk (%s)" % (os.path.basename(path), error))
    return data


def clip_of(data, model):
    """The loaded walk as `model.Clip` (model: the walkmodel module)."""
    return model.Clip(data["names"], data["parents"], data["worlds"], data["fps"], data["up"], data["name"])


def template_rests(positions, parents, template):
    """{bone: Manny's bind (16 floats)} for a skeleton whose bones are Manny's, else None. Pure.

    `positions` {bone: (x, y, z)} at any frame (bone lengths do not depend on the pose), `parents`
    {bone: parent or None}, `template` {bone: {"parent", "world_matrix"}} (the plugin's
    assets/manny_skeleton_template.json). Manny's: the bones both share (helpers, the root-pelvis offset and
    bones under 1 cm left out) differ in length by a median of at most TEMPLATE_TOLERANCE, and the skeleton
    has every leg bone Manny has. Bones the template does not hold are left out of the answer."""
    diffs = []
    for bone, parent in parents.items():
        if parent is None or bone in NOT_A_BONE or bone.startswith(HELPERS):
            continue
        if bone not in template or parent not in template or template[bone].get("parent") != parent:
            continue
        mine = float(np.linalg.norm(np.array(positions[bone]) - np.array(positions[parent])))
        his = float(np.linalg.norm(np.array(template[bone]["world_matrix"][12:15]) -
                                   np.array(template[parent]["world_matrix"][12:15])))
        if max(mine, his) < SHORTEST:
            continue
        diffs.append(abs(mine - his) / max(mine, his))
    legs = ("thigh_l", "calf_l", "foot_l", "thigh_r", "calf_r", "foot_r")
    if len(diffs) < 10 or any(b not in parents for b in legs) or sorted(diffs)[len(diffs) // 2] > TEMPLATE_TOLERANCE:
        return None
    return dict((b, list(template[b]["world_matrix"])) for b in parents if b in template)


def read_template(path):
    """{bone: {"parent", "world_matrix"}} from the plugin's skeleton template file."""
    with open(path) as handle:
        joints = json.load(handle)["joints"]
    return dict((j["name"], {"parent": j.get("parent"), "world_matrix": [float(v) for v in j["world_matrix"]]})
                for j in joints)


# ---- poses ----

POSE_FORMAT = "skeldar.walkpose"
POSE_SUFFIX = ".wpose.gz"


def pose_path_for(folder, name):
    return os.path.join(folder, safe_name(name) + POSE_SUFFIX)


def pose_names_in(folder):
    """The poses saved in `folder`, sorted (their names, no suffix)."""
    if not os.path.isdir(folder):
        return []
    return sorted(f[:-len(POSE_SUFFIX)] for f in os.listdir(folder) if f.endswith(POSE_SUFFIX))


def save_pose(path, name, bones):
    """A pose: `bones` {leaf: {"parent", "canonical", "rest", "world"}} (16 floats each) under `name`."""
    data = {"format": POSE_FORMAT, "version": VERSION, "name": name,
            "bones": dict((leaf, {"parent": b.get("parent"), "canonical": b.get("canonical"),
                                  "rest": [float(v) for v in b["rest"]], "world": [float(v) for v in b["world"]]})
                          for leaf, b in bones.items())}
    with atomic_file(path) as handle:
        _compressed(handle, data)


def load_pose(path):
    """(name, bones) of a saved pose."""
    try:
        with gzip.open(path, "rt", encoding="utf-8") as handle:
            data = json.load(handle)
        if not isinstance(data, dict):
            raise ValueError("missing header")
        if data.get("format") != POSE_FORMAT or int(data.get("version", 0)) > VERSION:
            raise Refusal("%s is not a pose this tool reads" % os.path.basename(path))
        if not isinstance(data["name"], str) or not isinstance(data["bones"], dict):
            raise ValueError("invalid pose")
    except (OSError, ValueError, EOFError, zlib.error, TypeError, KeyError, OverflowError) as error:
        raise Refusal("%s is not a saved pose (%s)" % (os.path.basename(path), error))
    return data["name"], data["bones"]
