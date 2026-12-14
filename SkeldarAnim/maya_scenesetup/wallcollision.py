"""Wall collision: the game character's collision capsule, drawn round a character (2026-12-14).

The animator: «поруч камерою кнопку вмикання і вимикання колізії стіни. Перенеси її сюди з
проекту Atone (wall colision) щоб я могла відслідковувати коли персонаж не переходить межу».

In Atone what stops a character at a wall is BP_Character's `CollisionCylinder`, a
CapsuleComponent: radius 54 (BP_Character, BlueprintExports/Characters/BP_Character.json), half
height 88 (ACharacter's default, Engine/Source/Runtime/Engine/Private/Character.cpp - the blueprint
does not override it), and the mesh hangs 90 below its centre (`CharacterMesh0` RelativeLocation
z -90). So the capsule's centre stands 90 cm over the root bone and spans 2..178 cm; nothing of
the body may pass its round side into a wall.

`toggle(root)` puts a wire capsule `<ns>:WallCollision` on the character, or takes it away. It
follows the root's place (a pointConstraint, no offset), keeps its own axes (the capsule turns
with the actor's yaw in the game, and a capsule about a vertical axis is the same however turned),
draws in reference display (a marquee never takes it, trap 188) and stands in the character group,
so Delete character takes it and an export never sees it.
"""

import math

import maya.cmds as cmds

MARKER = "skeldarWallCollision"          # on the capsule: the root's UUID
NAME = "WallCollision"

RADIUS = 54.0
HALF_HEIGHT = 88.0
CENTRE = 90.0
COLOUR = (0.35, 1.0, 0.55)
SEGMENTS = 32


# -------------------------------------------------------------------- pure

def circle(radius, y, segments=SEGMENTS):
    """A closed circle on the floor's plane at height `y`."""
    return [(radius * math.cos(2 * math.pi * i / segments), y,
             radius * math.sin(2 * math.pi * i / segments)) for i in range(segments + 1)]


def outline(radius, half_height, centre, angle, segments=SEGMENTS):
    """The capsule's outline in the vertical plane at `angle` about Y: a closed stadium."""
    straight = max(0.0, half_height - radius)
    top, bottom = centre + straight, centre - straight
    dx, dz = math.cos(angle), math.sin(angle)
    half = segments // 2
    points = []
    for i in range(half + 1):                      # the top cap, one side over to the other
        a = math.pi * i / half
        r, y = radius * math.cos(a), top + radius * math.sin(a)
        points.append((r * dx, y, r * dz))
    for i in range(half + 1):                      # the bottom cap back
        a = math.pi + math.pi * i / half
        r, y = radius * math.cos(a), bottom + radius * math.sin(a)
        points.append((r * dx, y, r * dz))
    points.append(points[0])
    return points


def capsule_lines(radius=RADIUS, half_height=HALF_HEIGHT, centre=CENTRE):
    """Every polyline of the wire capsule, in the root's frame (Y up, cm)."""
    straight = max(0.0, half_height - radius)
    lines = [circle(radius, centre - straight), circle(radius, centre),
             circle(radius, centre + straight), circle(radius, 0.0)]
    lines += [outline(radius, half_height, centre, a)
              for a in (0.0, math.pi / 4, math.pi / 2, 3 * math.pi / 4)]
    return lines


def capsule_name(root):
    """`<namespace>:WallCollision` beside the root (absolute, trap 254)."""
    leaf = root.split("|")[-1]
    ns = leaf.rpartition(":")[0]
    return ":" + (ns + ":" if ns else "") + NAME


# ------------------------------------------------------------------- scene

def _uuid(node):
    found = cmds.ls(node, uuid=True) or []
    return found[0] if found else None


def find(root):
    """The capsules standing on `root`, long paths."""
    uuid = _uuid(root)
    if not uuid:
        return []
    found = []
    for node in cmds.ls("*." + MARKER, recursive=True, objectsOnly=True, long=True) or []:
        try:
            if cmds.getAttr(node + "." + MARKER) == uuid:
                found.append(node)
        except Exception:                                        # noqa: BLE001
            pass
    return found


def _shapes(node, lines):
    for points in lines:
        temp = cmds.curve(degree=1, point=list(points))
        shape = cmds.listRelatives(temp, shapes=True, fullPath=True)[0]
        cmds.parent(shape, node, shape=True, relative=True)
        cmds.delete(temp)
    leaf = node.split("|")[-1].split(":")[-1]
    for i, shape in enumerate(cmds.listRelatives(node, shapes=True, fullPath=True) or []):
        shape = cmds.rename(shape, "%sShape%d" % (leaf, i + 1))
        path = (cmds.ls(shape, long=True) or [shape])[0]
        cmds.setAttr(path + ".overrideEnabled", 1)
        cmds.setAttr(path + ".overrideDisplayType", 0)
        cmds.setAttr(path + ".overrideRGBColors", 1)
        cmds.setAttr(path + ".overrideColorRGB", *COLOUR)
        try:
            cmds.setAttr(path + ".lineWidth", 1.5)
        except Exception:                                        # noqa: BLE001
            pass


def make(root):
    """A capsule on `root`; its long path."""
    node = cmds.createNode("transform", name=capsule_name(root), skipSelect=True)
    uuid = _uuid(node)
    cmds.addAttr(node, longName=MARKER, dataType="string")
    cmds.setAttr(node + "." + MARKER, _uuid(root), type="string")
    _shapes(node, capsule_lines())
    cmds.setAttr(node + ".overrideEnabled", 1)
    cmds.setAttr(node + ".overrideDisplayType", 2)               # unselectable (trap 188)
    try:
        from maya_scenesetup import chargroup
        chargroup.park(cmds.ls(uuid, long=True)[0], root)
    except Exception:                                            # noqa: BLE001
        pass
    node = cmds.ls(uuid, long=True)[0]
    cmds.pointConstraint(root, node, maintainOffset=False)
    for attr in ("t", "r", "s"):
        for axis in "xyz":
            cmds.setAttr("%s.%s%s" % (node, attr, axis), lock=True, keyable=False,
                         channelBox=False)
    return cmds.ls(uuid, long=True)[0]


def toggle(root):
    """The capsule on `root` on or off. A message for the status line."""
    leaf = root.split("|")[-1]
    cmds.undoInfo(openChunk=True, chunkName="skeldarWallCollision")
    try:
        standing = find(root)
        if standing:
            cmds.delete(standing)
            return "wall collision off - %s" % leaf
        make(root)
        return ("wall collision on - %s: the game's capsule, radius %g, height %g cm "
                "(nothing of the body passes its side into a wall)"
                % (leaf, RADIUS, 2 * HALF_HEIGHT))
    finally:
        cmds.undoInfo(closeChunk=True)
