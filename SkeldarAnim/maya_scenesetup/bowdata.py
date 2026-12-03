"""The Sparrow bow's numbers, measured from the game (2026-12-03) - no Maya here.

Spec `docs/superpowers/specs/2026-12-03-bow-rig-design.md`. Every vector is in Maya's axes in
`bow_base` space (Unreal's Y flips: the string centre stands at -15.34 there, +15.34 here).
"""
import math

JOINTS = ("bow_base",
          "bow_shaft_top_01", "bow_shaft_top_02", "bow_shaft_top_03", "bow_string_top", "rvn_bow_feathers_top",
          "bow_shaft_bott_01", "bow_shaft_bott_02", "bow_shaft_bott_03", "bow_string_bott", "rvn_bow_feathers_bott",
          "bow_string_mid", "arrow_nock")
LIMBS = ("bow_shaft_top_01", "bow_shaft_top_02", "bow_shaft_top_03",
         "bow_shaft_bott_01", "bow_shaft_bott_02", "bow_shaft_bott_03")
TOP = LIMBS[:3]
BOTTOM = LIMBS[3:]
STRING_ENDS = ("bow_string_top", "bow_string_bott")

BIND_MID = (0.0, 15.344656, 0.0)
# The game's full draw: the string centre's offset from rest on AS_BowRig_Draw's last frame.
FULL_DRAW = (-3.917, 59.1691, 7.6212)
FULL_TENSION = sum(v * v for v in FULL_DRAW) ** 0.5
DRAW_UNIT = tuple(v / FULL_TENSION for v in FULL_DRAW)

# The arrow rest point R: the nocked arrow's axis passes through it in every pose
# (Atone Docs/Plans/Weapons/2026-11-26-bow-poses-and-arrow-contact-plan.md, Y flipped).
REST_POINT = (2.1345, -0.0172, 4.3811)
# The nocked arrow's X (its fletching's roll) on the game's full draw, in bow_base space: across the
# bow, 8 deg off bow_base X (AS_BowRig_Draw's last frame, measure_bow_bend.json).
ARROW_ACROSS = (0.9913, 0.0758, 0.1079)


def mirrored_x(vector, mirrored):
    """`vector` with its X (across the bow) negated when the bow is held mirrored - the right hand:
    the arrow rests on the other side of the riser, the fletching rolls the other way."""
    return (-vector[0], vector[1], vector[2]) if mirrored else tuple(vector)

# `weapon_l_socket` on `weapon_l` (SKM_Manny_Simple_3p), Unreal's (x, y, z) / (qx, qy, qz, qw)
# mirrored in Y: (x, -y, z) / (-qx, qy, -qz, qw). sources/weapons/bow/bow_ue.json.
SOCKET_TRANSLATE = (7.688140, -0.565543, -1.699549)
SOCKET_QUATERNION = (-0.718161, 0.685432, -0.108715, -0.051077)

# Tension (cm along DRAW_UNIT) -> each limb bone's turn from its bind, XYZ degrees in its own
# frame, channels LIMBS x XYZ. docs/superpowers/plans/measure_bow_bend.py on the game's
# AS_BowRig_Draw: these 13 knots reproduce all 76 frames within 0.036 deg.
KNOTS = (
    (0.000, (0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000,
             0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000)),
    (0.466, (0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000,
             0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000)),
    (10.226, (-0.830, 0.000, 0.000, -1.152, 0.001, 0.002, -1.579, 0.000, 0.001,
              -0.830, 0.000, 0.000, -1.154, -0.001, 0.001, -1.576, -0.001, 0.000)),
    (15.252, (-1.474, 0.000, 0.000, -1.953, 0.010, 0.017, -2.505, 0.004, 0.010,
              -1.474, 0.000, 0.000, -1.977, -0.015, 0.016, -2.467, -0.006, 0.005)),
    (19.098, (-2.131, 0.000, 0.000, -2.722, 0.025, 0.039, -3.298, 0.010, 0.024,
              -2.131, 0.000, 0.000, -2.779, -0.034, 0.038, -3.209, -0.015, 0.012)),
    (22.288, (-2.855, 0.000, 0.000, -3.535, 0.044, 0.069, -4.060, 0.019, 0.043,
              -2.855, 0.000, 0.000, -3.636, -0.060, 0.067, -3.903, -0.027, 0.021)),
    (31.776, (-5.362, 0.000, 0.000, -6.292, 0.119, 0.180, -6.518, 0.052, 0.111,
              -5.362, 0.000, 0.000, -6.558, -0.155, 0.180, -6.106, -0.069, 0.057)),
    (46.338, (-8.628, 0.000, 0.000, -9.968, 0.216, 0.307, -9.991, 0.098, 0.189,
              -8.629, 0.000, 0.000, -10.431, -0.260, 0.320, -9.275, -0.115, 0.104)),
    (50.210, (-9.655, 0.000, 0.000, -11.100, 0.251, 0.349, -11.005, 0.114, 0.216,
              -9.655, 0.000, 0.000, -11.629, -0.295, 0.369, -10.184, -0.131, 0.121)),
    (55.784, (-11.289, 0.000, 0.000, -12.886, 0.308, 0.417, -12.572, 0.142, 0.258,
              -11.289, 0.000, 0.000, -13.525, -0.350, 0.450, -11.582, -0.155, 0.148)),
    (58.290, (-11.921, 0.000, 0.000, -13.588, 0.330, 0.442, -13.216, 0.153, 0.273,
              -11.921, 0.000, 0.000, -14.267, -0.369, 0.480, -12.164, -0.164, 0.159)),
    (59.080, (-11.994, 0.000, 0.000, -13.687, 0.331, 0.441, -13.349, 0.154, 0.273,
              -11.994, 0.000, 0.000, -14.367, -0.368, 0.481, -12.296, -0.164, 0.159)),
    (59.800, (-11.944, 0.000, 0.000, -13.665, 0.326, 0.434, -13.405, 0.152, 0.268,
              -11.944, 0.000, 0.000, -14.335, -0.362, 0.474, -12.368, -0.161, 0.157)),
)
MAX_TENSION = KNOTS[-1][0]

# The bow's own clips in the game, and the skeleton a new one is imported on.
PAIR_FOLDER = "/Game/Prototype/Weapons/Bow/Animation/Bow"
PAIR_SKELETON = "/Game/Prototype/Weapons/Bow/Meshes/SK_SparrowBow.SK_SparrowBow"
_CHARACTER_PREFIX = "AS_Bow_"
_BOW_PREFIX = "AS_BowRig_"


def channel(limb, axis):
    """The index of `limb`'s `axis` ("X"/"Y"/"Z") in a KNOTS row."""
    return LIMBS.index(limb) * 3 + "XYZ".index(axis)


def tension(offset):
    """The pull of a string centre `offset` cm from rest: along the draw direction, never below 0
    (the game's first frames pinch the string 4 cm sideways with the limbs still straight)."""
    return max(0.0, sum(o * u for o, u in zip(offset, DRAW_UNIT)))


def bend(pull):
    """Every limb channel's turn (degrees) at `pull` cm: linear between knots, held past the last."""
    if pull <= KNOTS[0][0]:
        return list(KNOTS[0][1])
    for (t0, v0), (t1, v1) in zip(KNOTS, KNOTS[1:]):
        if pull <= t1:
            k = (pull - t0) / (t1 - t0)
            return [a + (b - a) * k for a, b in zip(v0, v1)]
    return list(KNOTS[-1][1])


def extreme(index):
    """The channel's largest turn, sign kept - what its curve is normalised by (0.0: never moves)."""
    values = [row[index] for _t, row in KNOTS]
    return max(values, key=abs)


def pair_name(clip):
    """The bow's clip for a character clip: `AS_Bow_Draw` -> `AS_BowRig_Draw`, an `_Overlay`'s
    action likewise; "" for anything else, a first-person `_1P` clip included - the game plays one
    bow clip under both views and the third-person clip owns it."""
    if not clip.startswith(_CHARACTER_PREFIX) or clip.endswith("_1P"):
        return ""
    action = clip[len(_CHARACTER_PREFIX):]
    if action.endswith("_Overlay"):
        action = action[:-len("_Overlay")]
    return _BOW_PREFIX + action if action else ""


def pair_refusal(clip):
    """Why `clip` gets no bow clip, for the status line ("" when it does)."""
    if pair_name(clip):
        return ""
    if clip.startswith(_CHARACTER_PREFIX) and clip.endswith("_1P"):
        return "a 1P clip shares its 3P clip's bow"
    return "the clip is not AS_Bow_<Action>"


def pair_package(clip):
    name = pair_name(clip)
    return PAIR_FOLDER + "/" + name if name else ""


# ---- the forward road: the game's bow clip onto the rig (spec 2026-12-03-bow-import-design.md)

CATALOG_KEY = "Sparrow_Bow"
PAIR_SLOT = "DefaultSlot"              # the bow's montages carry one slot track
MONTAGE_PAIR_PREFIX = "AM_BowRig_"
_MONTAGE_PREFIX = "AM_Bow_"
_MONTAGE_SLOTS = ("DefaultSlot", "FullBody", "UpperBody", "1P")
ARROW_LENGTH = 85.0                    # SM_SparrowArrow, tail to tip
RIGHT_HAND = "Sparrow Bow is in the right hand - the game's bow clips are for the left"


def import_pair(name):
    """The game's bow record that plays beside character record `name`, "" when none does.

    `AS_Bow_<Action>`, its `_1P` and its `_Overlay` -> `AS_BowRig_<Action>` (the game plays one bow
    clip under both views); a montage record, slotted or not (`AM_Bow_Draw_UpperBody`,
    `records.with_slot`) -> the bow's montage `AM_BowRig_<Action>`."""
    if name.startswith(_MONTAGE_PREFIX):
        action = name[len(_MONTAGE_PREFIX):]
        for slot in _MONTAGE_SLOTS:
            if action.endswith("_" + slot):
                action = action[:-(len(slot) + 1)]
                break
        return MONTAGE_PAIR_PREFIX + action if action else ""
    if name.startswith(_CHARACTER_PREFIX):
        action = name[len(_CHARACTER_PREFIX):]
        for suffix in ("_1P", "_Overlay"):
            if action.endswith(suffix):
                action = action[:-len(suffix)]
                break
        return _BOW_PREFIX + action if action else ""
    return ""


def timing_note(name):
    """The one sequence pair the game does not start together: its AM_Bow_Melee cuts AS_Bow_Melee
    from 0.16 s while AS_BowRig_Melee starts at 0."""
    if import_pair(name) == _BOW_PREFIX + "Melee":
        return ("bow: AS_Bow_Melee's bow clip starts 4.8 frames early - import AM_Bow_Melee for the "
                "game's timing")
    return ""


def string_solve(offset):
    """(draw, remainder) for a string centre `offset` cm from rest: the slider takes the pull along
    the game's draw path, clamped 0..1, and String_CTRL the rest (a sideways pinch, a pull past full
    draw, a push behind rest)."""
    along = sum(o * u for o, u in zip(offset, DRAW_UNIT))
    draw = min(1.0, max(0.0, along / FULL_TENSION))
    return draw, tuple(o - draw * f for o, f in zip(offset, FULL_DRAW))


def limb_fk(residuals):
    """({"Top": xyz, "Bot": xyz}, spread): each limb FK control's rotate for the turns its three bones
    need on top of the auto-bend (`residuals`, degrees). The control spreads a third of its turn on
    each bone, so it carries three times their mean; `spread` is the largest bone's distance from it."""
    fk, spread = {}, 0.0
    for side, bones in (("Top", TOP), ("Bot", BOTTOM)):
        mean = [sum(residuals[bone][axis] for bone in bones) / 3.0 for axis in range(3)]
        fk[side] = tuple(3.0 * value for value in mean)
        for bone in bones:
            spread = max([spread] + [abs(residuals[bone][axis] - mean[axis]) for axis in range(3)])
    return fk, spread


def fletch_roll(x_axis):
    """Degrees about the arrow's own Z that turn its X onto `x_axis` (given in the aimed arrow's space)."""
    return math.degrees(math.atan2(x_axis[1], x_axis[0]))


def import_line(pair, weapon, first, last, worst):
    """The status line's piece for a bow clip that landed, with how far the rig stands from the game."""
    return ("bow: {0} on {1}, frames {2:g}-{3:g} - limbs within {4:.2f} deg, string {5:.2f} cm, "
            "string ends {6:.2f} deg, arrow tip {7:.2f} cm off the game").format(
        pair, weapon, first, last, worst["limbs"], worst["string"], worst["ends"], worst["arrow"])
