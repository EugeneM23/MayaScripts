"""The rigged bow: controls, switches and the auto-bend on the game's own skeleton (2026-12-03).

Spec `docs/superpowers/specs/2026-12-03-bow-rig-design.md`. Built on the imported `SKM_SparrowBow`
(its 13 joints and its skin untouched) under the node the pipeline treats as the weapon, which
becomes `Bow_CTRL`. Every node made here lives in the bow's namespace, so `remove` is one
namespace delete. The numbers come from `bowdata`; nothing in the rig is keyed, and only the
joints' baked channels ever leave for Unreal.

    weapon (Bow_CTRL: autoBend, bendScale, arrowRest)
      Socket_GRP            the game's weapon_l_socket, locked
        <bow root>          the FBX's own root, now at identity: bow_base and the skinned mesh
        String_DRAW         at rest + draw x the game's full draw
          String_CTRL       draw, stringAim -> bow_string_mid (parent constraint)
            Arrow_SPACE     the arrow at rest: +Z through R, X across the bow as the game rolls it
              Arrow_AIM     aimed through Rest_LOC as the string moves (weight arrowRest)
                Arrow_CTRL  -> arrow_nock (parent constraint): its shape lies on the arrow
        LimbTop_ZERO > LimbTop_FK, LimbBot_ZERO > LimbBot_FK
        Rest_LOC            the arrow rest point R
      <arrow mesh>          parent-constrained to arrow_nock
"""
import math

import maya.api.OpenMaya as om
import maya.cmds as cmds

from maya_scenesetup import bowdata, fbximport

ROOT_MARKER = "mayaRiggedWeapon"      # on bow_base: the UE bridge's root search skips it
SWITCHES = (("autoBend", 1.0, 0.0, 1.0), ("bendScale", 1.0, 0.0, 3.0), ("arrowRest", 1.0, 0.0, 1.0))
STRING_CHANNELS = (("draw", 0.0, 0.0, 1.0), ("stringAim", 1.0, 0.0, 1.0))
NAMESPACE = "Sparrow_Bow"
HAND_ATTR = "bowHand"                 # on Bow_CTRL: "L" / "R", the hand its socket stands it for
_TRS = ("translate", "rotate", "scale")
_YELLOW, _CYAN, _BLUE, _RED = 17, 18, 6, 13


def free_namespace(base=NAMESPACE):
    """`base`, or `base1`, `base2`... - the first name neither a namespace nor a node holds
    (trap 183: a node of the same name silently blocks the namespace). Made under the CURRENT
    namespace and answered as its full name with no leading colon: in a scene tab the current
    namespace is the tab's, the bow belongs in it, and an import or a createNode resolves its
    namespace against the current one while a lookup goes from the root (trap 254) - the bow
    landed in `tab:Sparrow_Bow` and was looked for in `Sparrow_Bow` (2026-12-15).
    """
    current = (cmds.namespaceInfo(currentNamespace=True, absoluteName=True) or ":").strip(":")
    prefix = current + ":" if current else ""
    name, n = base, 0
    while cmds.namespace(exists=":" + prefix + name) or cmds.objExists(":" + prefix + name):
        n += 1
        name = "{0}{1}".format(base, n)
    return prefix + name


def import_bow(bow_path, arrow_path, namespace):
    """Both FBX files into `namespace` (made here). Returns (bow_root, arrow), long names."""
    parent, _, leaf = namespace.rpartition(":")
    cmds.namespace(add=leaf, parent=":" + parent)
    fbximport.import_nodes(bow_path, namespace=":" + namespace)
    base = joint(namespace, "bow_base")
    bow_root = "|" + base.split("|")[1]
    new = fbximport.import_nodes(arrow_path, namespace=":" + namespace)
    meshes = [m for m in cmds.ls(new, type="mesh", long=True) or []
              if not cmds.getAttr(m + ".intermediateObject")]
    if not meshes:
        raise RuntimeError("no arrow mesh in " + arrow_path)
    arrow = cmds.listRelatives(meshes[0], parent=True, fullPath=True)[0]
    return bow_root, arrow


def joint(namespace, name):
    found = cmds.ls("{0}:{1}".format(namespace, name), type="joint", long=True)
    if not found:
        raise RuntimeError("the bow has no joint " + name)
    return found[0]


def is_rigged_root(node):
    """Whether `node` is a rigged weapon's root joint - never a character to export."""
    return bool(node) and cmds.attributeQuery(ROOT_MARKER, node=node, exists=True)


def remove(namespace):
    """Everything the bow brought and built, gone with its namespace."""
    if namespace and cmds.namespace(exists=":" + namespace):
        cmds.namespace(removeNamespace=":" + namespace, deleteNamespaceContent=True)


# ------------------------------------------------------------------ building blocks

def _unlock(node):
    for plug in _TRS:
        cmds.setAttr("{0}.{1}".format(node, plug), lock=False)
        for axis in "XYZ":
            cmds.setAttr("{0}.{1}{2}".format(node, plug, axis), lock=False)


def _lock(node, plugs=_TRS):
    for plug in plugs:
        for axis in "XYZ":
            cmds.setAttr("{0}.{1}{2}".format(node, plug, axis), lock=True, keyable=False,
                         channelBox=False)


def _group(name, parent, translate=(0.0, 0.0, 0.0), rotate=(0.0, 0.0, 0.0)):
    node = cmds.createNode("transform", name=name, parent=parent)
    node = cmds.ls(node, long=True)[0]
    cmds.setAttr(node + ".translate", *translate)
    cmds.setAttr(node + ".rotate", *rotate)
    return node


def _circle(radius, normal_axis, centre=(0.0, 0.0, 0.0), points=16):
    a, b = [i for i in range(3) if i != "XYZ".index(normal_axis)]
    out = []
    for k in range(points + 1):
        angle = 2.0 * math.pi * k / points
        p = list(centre)
        p[a] += radius * math.cos(angle)
        p[b] += radius * math.sin(angle)
        out.append(tuple(p))
    return out


def _add_shape(node, points, colour, matrix=None):
    """A degree-1 curve shape under `node`, its points in `node`'s space (through `matrix`)."""
    if matrix is not None:
        points = [tuple(om.MPoint(*p) * matrix)[:3] for p in points]
    temp = cmds.curve(degree=1, point=points)
    shape = cmds.listRelatives(temp, shapes=True, fullPath=True)[0]
    shape = cmds.parent(shape, node, relative=True, shape=True)[0]
    cmds.delete(temp)
    cmds.setAttr(shape + ".overrideEnabled", 1)
    cmds.setAttr(shape + ".overrideColor", colour)
    return shape


def _socket_matrix():
    q = bowdata.SOCKET_QUATERNION
    m = om.MTransformationMatrix()
    m.setRotation(om.MQuaternion(q[0], q[1], q[2], q[3]))
    m.setTranslation(om.MVector(*bowdata.SOCKET_TRANSLATE), om.MSpace.kTransform)
    return m


def _arrow_turn(mirrored):
    """The arrow's frame at rest in the string's (= bow_base's) axes, XYZ degrees: +Z from the nock
    through R, X across the bow as the game's full draw rolls the fletching - both across the other
    way for a mirrored (right-hand) bow."""
    z = (om.MVector(*bowdata.mirrored_x(bowdata.REST_POINT, mirrored)) - om.MVector(*bowdata.BIND_MID)).normal()
    across = om.MVector(*bowdata.mirrored_x(bowdata.ARROW_ACROSS, mirrored))
    x = (across - z * (across * z)).normal()
    y = z ^ x
    frame = om.MMatrix([x.x, x.y, x.z, 0.0, y.x, y.y, y.z, 0.0, z.x, z.y, z.z, 0.0, 0.0, 0.0, 0.0, 1.0])
    turn = om.MTransformationMatrix(frame).rotation()
    return tuple(math.degrees(v) for v in (turn.x, turn.y, turn.z))


# The bow's own mirror across its plane (its thickness is bow_base X) and the hands' behaviour mirror
# (UE's left hand: the mirrored right hand's three axes negated - bonedrive.BEHAVIOUR_MIRROR).
BOW_MIRROR = (-1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0)


def mirrored_socket(socket_here16, socket_game16, game_socket=None):
    """The socket that stands the bow in THIS hand as the world mirror of where the game's socket
    stands it in the game's hand. Pure but for OpenMaya.

    Wanted: P . B_here = Q . S . B_game . Mx, with B = the weapon bone's local matrix in its hand
    (`socket_*16`) times the hand, and the hands a behaviour pair H_game = F . H_here . Mx. So
    P = Q . S . B_game . F . B_here^-1 - the same algebra as `bonedrive.mirror_grip`, with the bow's
    thickness mirror Q in place of a blade's. Row vectors."""
    from maya_scenesetup import bonedrive
    game = om.MMatrix(game_socket) if game_socket is not None else _socket_matrix().asMatrix()
    product = (om.MMatrix(BOW_MIRROR) * game * om.MMatrix(socket_game16)
               * om.MMatrix(bonedrive.BEHAVIOUR_MIRROR) * om.MMatrix(socket_here16).inverse())
    return list(product)


def _set_locked_matrix(node, matrix16):
    _unlock(node)
    cmds.xform(node, matrix=list(matrix16), objectSpace=True)
    _lock(node)


def hold_in(weapon, drive_bone, game_bone="weapon_l"):
    """Stand the rigged bow `weapon` for the hand whose weapon bone is `drive_bone`.

    The game's own hand (`game_bone`) gets the game's socket as built. The other hand gets its
    mirror through this rig's two weapon bones (`mirrored_socket`), and the arrow rests on the
    other side of the riser: «а чего лук нельзя взять в правую руку?» (2026-12-03).
    Answers "L" or "R" - the hand the bow is held as."""
    namespace = weapon.split("|")[-1].rsplit(":", 1)[0]
    socket = cmds.ls("{0}:Socket_GRP".format(namespace), long=True)[0]
    rest = cmds.ls("{0}:Rest_LOC".format(namespace), long=True)[0]
    space = cmds.ls("{0}:Arrow_SPACE".format(namespace), long=True)[0]
    leaf = drive_bone.split("|")[-1]
    prefix, plain = (leaf.rsplit(":", 1) if ":" in leaf else ("", leaf))
    mirrored = plain.lower() != game_bone.lower()
    if mirrored:
        twin = game_bone if not prefix else prefix + ":" + game_bone
        found = [p for p in cmds.ls(twin, long=True) or []
                 if p.split("|")[1] == drive_bone.split("|")[1]]
        if not found:
            raise RuntimeError("no {0} beside {1} to mirror the bow's socket from".format(game_bone, leaf))
        # both bones read as every weapon's mirrored grip reads them (grips.sockets): at the current
        # frame, a bone following a weapon on the floor by its parked track (trap 83: no clip moves
        # a weapon bone in its hand - but a weapon the animator moved there bakes back onto it)
        from maya_scenesetup import grips
        _set_locked_matrix(socket, mirrored_socket(grips.socket_of(drive_bone), grips.socket_of(found[0])))
    else:
        _set_locked_matrix(socket, _socket_matrix().asMatrix())
    for node, plug, value in ((rest, "translate", bowdata.mirrored_x(bowdata.REST_POINT, mirrored)),
                              (space, "rotate", _arrow_turn(mirrored))):
        for axis, v in zip("XYZ", value):
            cmds.setAttr("{0}.{1}{2}".format(node, plug, axis), lock=False)
            cmds.setAttr("{0}.{1}{2}".format(node, plug, axis), v)
        _lock(node)
    if not cmds.attributeQuery(HAND_ATTR, node=weapon, exists=True):
        cmds.addAttr(weapon, longName=HAND_ATTR, dataType="string")
    hand = "R" if (plain.lower().endswith("_r")) else "L"
    cmds.setAttr(weapon + "." + HAND_ATTR, hand, type="string")
    return hand


def _weight_alias(constraint, index):
    return constraint + "." + cmds.listAttr(constraint, string="*W{0}".format(index))[0]


def _skinned_mesh(namespace):
    skins = cmds.ls("{0}:*".format(namespace), type="skinCluster")
    if len(skins) != 1:
        raise RuntimeError("the bow should have one skin, found {0}".format(len(skins)))
    shape = cmds.skinCluster(skins[0], query=True, geometry=True)[0]
    mesh = cmds.listRelatives(shape, parent=True, fullPath=True)[0]
    return skins[0], mesh


# ------------------------------------------------------------------ the rig

def _channel(node, name, default, low, high):
    if not cmds.attributeQuery(name, node=node, exists=True):
        cmds.addAttr(node, longName=name, attributeType="double", defaultValue=default,
                     minValue=low, maxValue=high, keyable=True)


def separate_string(weapon):
    """Upgrade a legacy bow in place. Keep the actual curves, including subframes and tangents.

    The existing String_DRAW group stays in the socket. Only the owner of the two
    scalar channels changes. Preflight both before touching either one.
    """
    string = parts(weapon)["string"]
    pending = []
    for spec in STRING_CHANNELS:
        old, new = (node + "." + spec[0] for node in (weapon, string))
        if cmds.objExists(new) and not cmds.objExists(old):
            continue
        if not cmds.objExists(old) or cmds.objExists(new):
            raise RuntimeError("Ambiguous or missing string channel: " + old)
        outputs = cmds.listConnections(old, source=False, destination=True, plugs=True) or []
        if not outputs or cmds.getAttr(old, lock=True) or any(cmds.getAttr(p, lock=True) for p in outputs):
            raise RuntimeError("Missing or locked string connection: " + old)
        source = cmds.connectionInfo(old, sourceFromDestination=True)
        pending.append((spec, old, new, source, outputs, cmds.getAttr(old)))
    if not pending:
        return string
    for node in (weapon, string):
        if cmds.referenceQuery(node, isNodeReferenced=True) or cmds.lockNode(node, query=True, lock=True)[0]:
            raise RuntimeError("Cannot upgrade a referenced or locked bow: " + node)
    cmds.undoInfo(openChunk=True, chunkName="Separate bow string")
    try:
        for spec, old, new, source, outputs, value in pending:
            _channel(string, *spec)
            if source:
                cmds.connectAttr(source, new)
            else:
                cmds.setAttr(new, value)
            for plug in outputs:
                cmds.connectAttr(new, plug, force=True)
            cmds.deleteAttr(old)
    finally:
        cmds.undoInfo(closeChunk=True)
    return string


def build(weapon, bow_root, arrow, namespace):
    """Rig the imported bow under `weapon`. Returns the controls and key nodes, long names."""
    for plugin in ("matrixNodes", "quatNodes"):
        if not cmds.pluginInfo(plugin, query=True, loaded=True):
            cmds.loadPlugin(plugin, quiet=True)
    previous = cmds.namespaceInfo(currentNamespace=True, absoluteName=True)
    cmds.namespace(set=":" + namespace)
    try:
        return _build(weapon, bow_root, arrow, namespace)
    finally:
        cmds.namespace(set=previous)


def _build(weapon, bow_root, arrow, namespace):
    j = {name: joint(namespace, name) for name in bowdata.JOINTS}
    for name in bowdata.JOINTS:
        if cmds.getAttr(j[name] + ".jointOrient")[0] != (0.0, 0.0, 0.0):
            raise RuntimeError(name + " has a joint orient - not the game's bow")
    bind = {name: tuple(cmds.getAttr(j[name] + ".rotate")[0]) for name in bowdata.JOINTS}
    bind_local = {name: om.MMatrix(cmds.xform(j[name], query=True, matrix=True, objectSpace=True))
                  for name in bowdata.JOINTS}

    socket_tm = _socket_matrix()
    socket = cmds.createNode("transform", name="Socket_GRP", parent=weapon)
    socket = cmds.ls(socket, long=True)[0]
    cmds.xform(socket, matrix=list(socket_tm.asMatrix()), objectSpace=True)
    _lock(socket)
    _unlock(bow_root)
    bow_root = cmds.ls(cmds.parent(bow_root, socket, relative=True)[0], long=True)[0]
    cmds.xform(bow_root, matrix=list(om.MMatrix()), objectSpace=True)
    _lock(bow_root)
    j = {name: joint(namespace, name) for name in bowdata.JOINTS}
    cmds.addAttr(j["bow_base"], longName=ROOT_MARKER, attributeType="bool", defaultValue=True)

    # The skin is deformed by its joints in world space: the mesh must keep the world matrix it
    # was bound at, or the hand's motion lands on it twice. The importer locked its plugs at both
    # levels (traps 51, 298).
    skin, mesh = _skinned_mesh(namespace)
    _unlock(mesh)
    cmds.setAttr(mesh + ".inheritsTransform", 0)
    cmds.xform(mesh, matrix=cmds.getAttr(skin + ".geomMatrix"), objectSpace=True)
    _lock(mesh)

    for spec in SWITCHES:
        _channel(weapon, *spec)
    bow_ring = _circle(9.0, "Z")
    _add_shape(weapon, bow_ring, _YELLOW, socket_tm.asMatrix())

    # ---- the string: draw along the game's path, the control on top
    draw = cmds.createNode("multiplyDivide", name="Draw_MUL")
    cmds.setAttr(draw + ".input1", *bowdata.FULL_DRAW)
    at_rest = cmds.createNode("plusMinusAverage", name="Draw_SUM")
    cmds.connectAttr(draw + ".output", at_rest + ".input3D[0]")
    cmds.setAttr(at_rest + ".input3D[1]", *bowdata.BIND_MID)
    string_draw = _group("String_DRAW", socket)
    cmds.connectAttr(at_rest + ".output3D", string_draw + ".translate")
    _lock(string_draw, ("rotate", "scale"))
    string = _group("String_CTRL", string_draw)
    for spec in STRING_CHANNELS:
        _channel(string, *spec)
    for axis in "XYZ":
        cmds.connectAttr(string + ".draw", draw + ".input2" + axis)
    _add_shape(string, [(-3, 0, -3), (3, 0, -3), (3, 0, 3), (-3, 0, 3), (-3, 0, -3)], _CYAN)
    _lock(string, ("scale",))
    cmds.parentConstraint(string, j["bow_string_mid"], maintainOffset=False, name="String_PC")

    # ---- tension: the string centre's offset along the draw direction, never below 0
    offset = cmds.createNode("plusMinusAverage", name="Tension_OFFSET")
    cmds.setAttr(offset + ".operation", 2)
    cmds.connectAttr(j["bow_string_mid"] + ".translate", offset + ".input3D[0]")
    cmds.setAttr(offset + ".input3D[1]", *bowdata.BIND_MID)
    dot = cmds.createNode("vectorProduct", name="Tension_DOT")
    cmds.setAttr(dot + ".operation", 1)
    cmds.setAttr(dot + ".normalizeOutput", 0)
    cmds.connectAttr(offset + ".output3D", dot + ".input1")
    cmds.setAttr(dot + ".input2", *bowdata.DRAW_UNIT)
    clamp = cmds.createNode("clamp", name="Tension_CLAMP")
    cmds.setAttr(clamp + ".maxR", 100000.0)
    cmds.connectAttr(dot + ".outputX", clamp + ".inputR")
    tension = clamp + ".outputR"

    strength = cmds.createNode("multDoubleLinear", name="Bend_STRENGTH")
    cmds.connectAttr(weapon + ".autoBend", strength + ".input1")
    cmds.connectAttr(weapon + ".bendScale", strength + ".input2")

    # ---- the limbs: a FK control each, its turn spread over the limb's three bones
    fk = {}
    for side, limbs in (("Top", bowdata.TOP), ("Bot", bowdata.BOTTOM)):
        first = limbs[0]
        zero = _group("Limb{0}_ZERO".format(side), socket,
                      translate=cmds.getAttr(j[first] + ".translate")[0], rotate=bind[first])
        _lock(zero)
        ctrl = _group("Limb{0}_FK".format(side), zero)
        _add_shape(ctrl, _circle(4.0, "Z", centre=(0.0, 2.3, 7.5)), _BLUE)
        _lock(ctrl, ("translate", "scale"))
        third = cmds.createNode("multiplyDivide", name="Limb{0}_THIRD".format(side))
        cmds.connectAttr(ctrl + ".rotate", third + ".input1")
        cmds.setAttr(third + ".input2", 1.0 / 3.0, 1.0 / 3.0, 1.0 / 3.0)
        for name in limbs:
            fk[name] = third + ".output"
        fk[side] = ctrl

    for name in bowdata.LIMBS:
        auto = cmds.createNode("multiplyDivide", name=name + "_AUTO")
        for axis in "XYZ":
            index = bowdata.channel(name, axis)
            peak = bowdata.extreme(index)
            cmds.connectAttr(strength + ".output", auto + ".input2" + axis)
            if peak == 0.0:
                cmds.setAttr(auto + ".input1" + axis, 0.0)
                continue
            curve = cmds.createNode("remapValue", name="{0}_{1}_CURVE".format(name, axis))
            cmds.connectAttr(tension, curve + ".inputValue")
            cmds.setAttr(curve + ".inputMax", bowdata.MAX_TENSION)
            cmds.setAttr(curve + ".outputMax", peak)
            for k, (pull, values) in enumerate(bowdata.KNOTS):
                cmds.setAttr("{0}.value[{1}].value_Position".format(curve, k), pull / bowdata.MAX_TENSION)
                cmds.setAttr("{0}.value[{1}].value_FloatValue".format(curve, k), values[index] / peak)
                cmds.setAttr("{0}.value[{1}].value_Interp".format(curve, k), 1)
            cmds.connectAttr(curve + ".outValue", auto + ".input1" + axis)
        total = cmds.createNode("plusMinusAverage", name=name + "_TURN")
        cmds.connectAttr(auto + ".output", total + ".input3D[0]")
        cmds.connectAttr(fk[name], total + ".input3D[1]")
        turn = cmds.createNode("composeMatrix", name=name + "_REL")
        cmds.connectAttr(total + ".output3D", turn + ".inputRotate")
        product = cmds.createNode("multMatrix", name=name + "_LOCAL")
        cmds.connectAttr(turn + ".outputMatrix", product + ".matrixIn[0]")
        rotation = om.MTransformationMatrix(bind_local[name])
        rotation.setTranslation(om.MVector(), om.MSpace.kTransform)
        cmds.setAttr(product + ".matrixIn[1]", list(rotation.asMatrix()), type="matrix")
        out = cmds.createNode("decomposeMatrix", name=name + "_ROT")
        cmds.connectAttr(product + ".matrixSum", out + ".inputMatrix")
        cmds.connectAttr(out + ".outputRotate", j[name] + ".rotate")

    # ---- the string's ends look at its centre
    for end in bowdata.STRING_ENDS:
        here = om.MVector(cmds.xform(j[end], query=True, worldSpace=True, translation=True))
        there = om.MVector(cmds.xform(j["bow_string_mid"], query=True, worldSpace=True, translation=True))
        world = om.MMatrix(cmds.getAttr(j[end] + ".worldMatrix[0]"))
        aim = ((there - here) * world.inverse()).normal()
        parent = cmds.listRelatives(j[end], parent=True, fullPath=True)[0]
        constraint = cmds.aimConstraint(j["bow_string_mid"], j[end], aimVector=tuple(aim),
                                        upVector=(1.0, 0.0, 0.0), worldUpType="objectrotation",
                                        worldUpVector=(1.0, 0.0, 0.0), worldUpObject=parent,
                                        maintainOffset=False, name=end + "_AIM")[0]
        cmds.setAttr(constraint + ".enableRestPosition", 1)
        cmds.setAttr(constraint + ".restRotate", *bind[end])
        cmds.connectAttr(string + ".stringAim", _weight_alias(constraint, 0))

    # ---- the arrow: on the string, its axis through the rest point
    rest = cmds.spaceLocator(name="Rest_LOC")[0]
    rest = cmds.ls(cmds.parent(rest, socket, relative=True)[0], long=True)[0]
    cmds.setAttr(rest + ".translate", *bowdata.REST_POINT)
    for axis in "XYZ":
        cmds.setAttr(rest + ".localScale" + axis, 1.5)
    _lock(rest)
    # The control hangs on the AIMED arrow, so its shape always lies on the arrow; arrowRest 0
    # leaves it at rest on the string.
    space = _group("Arrow_SPACE", string, rotate=_arrow_turn(False))
    _lock(space)
    aim_node = _group("Arrow_AIM", space)
    aim = cmds.aimConstraint(rest, aim_node, aimVector=(0.0, 0.0, 1.0), upVector=(1.0, 0.0, 0.0),
                             worldUpType="objectrotation", worldUpVector=(1.0, 0.0, 0.0),
                             worldUpObject=space, maintainOffset=False, name="Arrow_AIM_AC")[0]
    cmds.setAttr(aim + ".enableRestPosition", 1)
    cmds.setAttr(aim + ".restRotate", 0.0, 0.0, 0.0)
    cmds.connectAttr(weapon + ".arrowRest", _weight_alias(aim, 0))
    arrow_ctrl = _group("Arrow_CTRL", aim_node)
    _add_shape(arrow_ctrl, [(0, 0, 0), (0, 0, 85), (0, 0, 0), (3, 0, 4), (0, 0, 8), (-3, 0, 4), (0, 0, 0)], _RED)
    _lock(arrow_ctrl, ("scale",))
    cmds.parentConstraint(arrow_ctrl, j["arrow_nock"], maintainOffset=False, name="Arrow_PC")

    _unlock(arrow)
    arrow = cmds.ls(cmds.parent(arrow, weapon)[0], long=True)[0]
    cmds.parentConstraint(j["arrow_nock"], arrow, maintainOffset=False, name="ArrowMesh_PC")

    return {"weapon": weapon, "socket": socket, "bow_root": bow_root, "mesh": mesh,
            "string": cmds.ls(string, long=True)[0], "limb_top": cmds.ls(fk["Top"], long=True)[0],
            "limb_bot": cmds.ls(fk["Bot"], long=True)[0], "arrow": cmds.ls(arrow_ctrl, long=True)[0],
            "arrow_mesh": arrow, "rest": rest, "joints": j}


def parts(weapon):
    """The built rig's nodes by role, found again from its weapon (`Bow_CTRL`) by the bow's namespace,
    and each limb bone's bind rotation as the rig composes it (`<bone>_LOCAL.matrixIn[1]`)."""
    namespace = weapon.split("|")[-1].rsplit(":", 1)[0]

    def one(name):
        found = cmds.ls("{0}:{1}".format(namespace, name), long=True)
        if not found:
            raise RuntimeError("{0} has no {1} - not a rigged bow".format(weapon, name))
        return found[0]

    return {"weapon": weapon, "namespace": namespace, "string": one("String_CTRL"),
            "limb_top": one("LimbTop_FK"), "limb_bot": one("LimbBot_FK"), "arrow": one("Arrow_CTRL"),
            "aim": one("Arrow_AIM"), "joints": {name: joint(namespace, name) for name in bowdata.JOINTS},
            "bind": {name: om.MMatrix(cmds.getAttr(one(name + "_LOCAL") + ".matrixIn[1]"))
                     for name in bowdata.LIMBS}}
