"""The weapon table: what can be attached, and where it goes.

The target bone is a property of the entry rather than a constant in the code,
so a shield later is one line with `weapon_l` and no logic to touch. `scale` is
here for the same reason: a model that arrives at the wrong size is a fact
about that model, not something the animator should retype every time.

Paths are written with forward slashes. The FBX plugin is driven through MEL,
where a backslash starts an escape.
"""
import collections
import os
import string

# `frame` (2026-09-24) is the model's own turn on its bone, XYZ degrees: where
# zero grip stands it, the node's axes on the geometry (bonedrive.FRAME_ROTATE).
# The identity for a model already on the bone's axes -- every row but one.
# `texture` (2026-09-28) is the shipped image the weapon arrives in instead of
# a palette colour (colour.paint_texture); "" for every row that has none.
# `kind` (2026-12-03, the Sparrow bow) is "mesh" - one static model, the leftovers of its file
# deleted - or "rigged": a skinned weapon with its own skeleton and controls (maya_scenesetup.bowrig),
# imported whole into a namespace of its own. Either hand holds it; its `bone` names the hand its
# game socket is for, and the other hand gets that socket's mirror (bowrig.hold_in).
Weapon = collections.namedtuple("Weapon",
                                "key label path bone scale frame texture kind",
                                defaults=((0.0, 0.0, 0.0), "", "mesh"))

# The characters Add Character can put into the scene (2026-09-01). A table
# for the same reason the weapons are one: a third skeleton is a row, not a
# branch. `kind` (2026-09-07) is "rig" or "skeleton": the animator's ask was
# to add the AdvancedSkeleton rig and keep the bare skeletons, «пометим их
# как скелеты, а риг как риг». The `legacy` column -- a fallback to the
# animator's own files under Animations/, Manny's infected original among
# them -- went on 2026-09-28: the plugin reads nothing outside its folder,
# and the sources live in the repository's sources/ (never shipped).
# `textured` (2026-09-28, the Orc D) marks a row that arrives in its OWN
# materials -- Unreal's textures, shipped under assets/ and named relatively in
# the asset -- rather than in a palette colour (colour.relink_images).
# `model` (2026-09-30, the portrait grid) groups the rows by what they look
# like: one portrait per model, the kind chosen by a [Rig | Skeleton] switch.
# `part` (2026-10-27, the second Creep's right arm and head) marks a row that is a PART of a body: the
# UE bone its rig's RootX_M stands for (`spine_05`), "" for a whole character.  The Auto card never
# matches a part - a full-body clip must not land on an arm.
Character = collections.namedtuple("Character", "key label file kind textured model part",
                                   defaults=(False, "", ""))

_LEGAL = frozenset(string.ascii_letters + string.digits + "_")

# Two dirnames up from this file is the container that holds both the
# packages and assets/ -- true in the repo and in an installed copy alike.
_CONTAINER = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


CHARACTERS = [
    # The AdvancedSkeleton rig over Manny (built 2026-09-04..05), the working
    # character since 2026-09-07: 93 UE bones under `root`, the rig under
    # `Group`, the meshes at world level. Each one arrives in its OWN
    # namespace since 2026-09-08 (`Manny_Rig`, `Manny_Rig1`, ...): the
    # retarget addresses a rig by name (`Main`, `ControlSet`, `FKWrist_R`),
    # and the namespace is what keeps those names one node each. Textured
    # since 2026-09-30 («для нашего мени рига и скелета найдем текстуры ...
    # точно так же как и для орка»): Unreal's own UE5 mannequin maps (the Orc
    # Marauder pack's demo copy, our UVs exactly) at 2048, two materials by
    # Unreal's two slots, the chest logo baked in (assets/Manny/;
    # make_manny_textured_assets.py dressed the .ma in place).
    Character("Manny_Rig", "Manny [rig]", "Manny_Rig.ma", "rig", textured=True,
              model="Manny"),
    # The Creep creature's AdvancedSkeleton rig (2026-09-24): Manny's 90 UE bone
    # names on a creature's proportions, bound in the UE A-pose, the bones rigid
    # (orientation-only constraints), the meshes in the rig's own Geometry group,
    # and `Group.skeldarRetarget = "rotation"` -- its retarget copies rotations
    # only. Built from the animator's scene by make_creep_rig_asset.py. Since
    # 2026-09-28 the skeleton in the layout of the Creep's own FBX -- `root`
    # under a Null `Armature` turned -90 X («как в файле, единообразно», «и риг
    # крипа тоже»; make_creep_armature_layout.py). Textured since 2026-09-30
    # («Вот текстуры для крипа давай сделаем тоже самое что и для мени», «Весь
    # Крип»): the body, the head and the back/arms set of its own Cascadeur FBX,
    # whose UVs its meshes carry, at 2048 (assets/Creep/; dressed in place by
    # make_creep_textured_assets.py, the pipeline's last step).
    Character("Creep_Rig", "Creep [rig]", "Creep_Rig.ma", "rig", textured=True,
              model="Creep"),
    # The Orc Marauder D (2026-09-28, «еще один вариант орка ... SK_Orc_Marauder_D ... материал с
    # текстурами»): the Orc rig -- the Unreal asset's AdvancedSkeleton rig on Manny's bone names
    # with its own proportions (neck 1.39x, upper arm 1.07x), Manny's four helper bones, the
    # shoulder pads riding their clavicles, the Creep's procedure and rotation-only mark -- with
    # D's mesh re-skinned onto its game joints (D's skeleton is F's to 0.0; the skirt's
    # cloth-simulation proxy dropped), in materials carrying Unreal's own textures at 2048 with its
    # material maths baked in (assets/Orc_D/, the animator's pick: «2048, JPG»). Built by
    # make_orc_d_rig_asset.py from sources/orc/Orc_Rig.ma -- the untextured «Orc [rig]», which left
    # the plugin the same day («орка без текстур уберем из плагина он больше не нужен»).
    Character("Orc_D_Rig", "Orc D [rig]", "Orc_D_Rig.ma", "rig", textured=True,
              model="Orc_D"),
    # The draft player character (2026-10-21, «риг драфтового персонажа его нужно встроить в наш
    # пайплайн и добавить карточку в скелеты и в риг ... Сам персонаж по умолчанию пусть будет без
    # одежды»): the animator's draft body, skinned on Manny's skeleton (its bind is the rig's build
    # pose to 4e-14), in Manny_Rig's place of Manny's meshes -- the same rig, so a UE clip retargets
    # exactly -- naked: its outfit is four clothing rows of ARMOR below. One atlas, the artist's own
    # (assets/Playerchar/). Built by docs/superpowers/plans/make_playerchar_assets.py from
    # sources/playerchar/. After Manny's rows: the Auto card ties to table order, and a Manny clip
    # stays Manny's.
    Character("Playerchar_Rig", "Playerchar [rig]", "Playerchar_Rig.ma", "rig",
              textured=True, model="Playerchar"),
    # Atone's main hero (2026-11-20, «взяти актуального головного перонажа з проекту Атон ... і
    # скелет і ріг і одяг, наплічники окремо»): what BP_Character wears,
    # SK_MainHeroProto_Skinned4 on SK_Mannequin_proto -- Manny's body bones to 0.07 cm, so on
    # Manny_Rig as the Playerchar is. The character is the head, eyes, arms and the suit with its
    # boots (without the suit there is no torso); its outfit is six clothing rows of ARMOR below,
    # the shoulder pads a row of their own. Built by docs/superpowers/plans/make_mainhero_assets.py
    # from sources/mainhero/ (export_mainhero_from_unreal.py; the cloth sections through Geometry
    # Script, Unreal's FBX export drops them). After Manny's rows: the Auto card ties to table order.
    Character("MainHero_Rig", "Main Hero [rig]", "MainHero_Rig.ma", "rig",
              textured=True, model="MainHero"),
    # The second Creep (2026-10-27, «новый крип его нужно встроить в наш пайплайн, риг скелет,
    # карточки»; asked, a second Creep beside the first, in a palette colour): Unreal's
    # SK_Creep_skinned, Manny's bone names on its own body (the pelvis 5.3 cm lower than the first
    # Creep's, calves and forearms shorter), one mesh in three slots; its textures are not on this
    # machine. Its own AdvancedSkeleton rig by the Creep's procedure (rotation-only), the weapon
    # sockets turned into UE's convention, Manny's camera bones added. Built by
    # docs/superpowers/plans/make_creep2_source.py -> rebuild_creep2_rig.py -> make_creep2_assets.py
    # from sources/creep2/. After the first Creep's rows: the Auto card ties to table order.
    Character("Creep2_Rig", "Creep 2 [rig]", "Creep2_Rig.ma", "rig", model="Creep2"),
    # The second Creep's body as the animator cut it (2026-10-27, «разрезанного персонажа ... насадить
    # само тело на риг ... свой риг скелет и карточки»): Creep_Split/Creep_Body.fbx - the whole skeleton,
    # the mesh without the right arm and the head - on Creep 2's own rig and skeleton, its weights the
    # FBX's. A whole character (no `part`), Creep 2's twin: after Creep 2's rows, so the Auto card ties
    # to Creep 2. Built by docs/superpowers/plans/make_creep2_body_assets.py.
    Character("Creep2_Body_Rig", "Creep 2 Body [rig]", "Creep2_Body_Rig.ma", "rig", model="Creep2_Body"),
    # The second Creep's right arm with its shoulder and its head cut at mid neck (2026-10-27, «руку
    # и голову ... риг на адванцед скелетоне и встроить в наш пайплайн как и персонажей ... рука на
    # правую руку голова на голову»): each skinned to its own skeleton from the character's `root`
    # (root > clavicle_r ..., root > neck_01 > neck_02 > head), an AdvancedSkeleton rig whose game
    # bones follow by point + orient + scale as Manny's (an FK translation stretches the bone), and
    # `part` = the chest: a clip lands on a part where the clip's body would hold it.  Built by
    # docs/superpowers/plans/as_creep_part_procedure.py -> make_creep_part_assets.py from
    # Animations/Rigs/Characters/Creep_Split/.  Spec 2026-10-27-creep-arm-head-parts-design.md.
    Character("Creep2_ArmR_Rig", "Creep 2 Arm R [rig]", "Creep2_ArmR_Rig.ma", "rig",
              model="Creep2_ArmR", part="spine_05"),
    Character("Creep2_Head_Rig", "Creep 2 Head [rig]", "Creep2_Head_Rig.ma", "rig",
              model="Creep2_Head", part="spine_05"),
    # The Swordman (2026-11-01, the animator's own character on a 3ds Max Biped skeleton:
    # «перенесем на наш скелет (только сохраним пропорции) и сделаем риг и ретаргет»).
    # OUR 55 bone names -- everything but the fingers («всё кроме пальцев») -- on HIS bind,
    # his body's skin REWIRED onto them (never re-bound), and his own AdvancedSkeleton rig
    # by the Creep's procedure with Manny's ik_hand rule. His sword and shield left the rig
    # and are catalog weapon rows. Built by docs/superpowers/plans/make_swordman_source.py
    # -> rebuild_swordman_rig.py -> make_swordman_assets.py from sources/swordman/.
    # Spec 2026-11-01-swordman-design.md.
    Character("Swordman_Rig", "Swordman [rig]", "Swordman_Rig.ma", "rig",
              textured=True, model="Swordman"),
    # The Fighter (2026-11-11, «новый персонаж и оружие для него. Нужно интегрировать в наш
    # пайплайн по всем правилам»; asked, his OWN skeleton plus the camera bones, a palette
    # colour - his textures are on a drive not on this machine). Unreal's SK_Fighter_proto6:
    # 80 joints on UE names but spine_01..04, no metacarpals, one thigh and one calf twist a leg,
    # helm and jaw; 184 cm, longer limbs than Manny's. His own AdvancedSkeleton rig by the Creep's
    # procedure (rotation-only, Creep 2's position follows), Spine5 and the metacarpals ghosts
    # that drive no bone; Manny's camera bones added. Built by docs/superpowers/plans/
    # make_fighter_source.py -> rebuild_fighter_rig.py -> make_fighter_assets.py from
    # sources/fighter/. Spec 2026-11-11-fighter-design.md. His skin since 2026-11-30 is
    # SK_Brute_proto11's (make_fighter_reskin.py: the same skeleton, the jaw onto its turn).
    Character("Fighter_Rig", "Fighter [rig]", "Fighter_Rig.ma", "rig", model="Fighter"),
    # PlayerMale (2026-12-09, «нужно интегрировать персонажа в наш пайплайн»): the Lugal hero out of
    # the Unity project (PlayerMale_v6.fbx), on HIS OWN skeleton - Unity's Humanoid avatar maps it by
    # bone name - 57 joints `Root > Hip > Spine1..4 ...` plus weapon_r / weapon_l in UE's axes, at x10
    # (175 cm; the Unity export divides again). His own AdvancedSkeleton rig by the 2026-09-05
    # procedure, a head switch on Main (Head 1..3), his Unity textures. Built by
    # docs/superpowers/plans/make_playermale_assets.py + rebuild_playermale_rig.py from
    # sources/playermale/. Spec 2026-12-09-playermale-native-design.md.
    Character("PlayerMale_Rig", "PlayerMale [rig]", "PlayerMale_Rig.ma", "rig",
              textured=True, model="PlayerMale"),
    # The same two meshes in the same maps as the rig (2026-09-30).
    Character("Manny", "Manny UE5 [skeleton]", "Manny_Skeleton.ma",
              "skeleton", textured=True, model="Manny"),
    # The Creep without its rig (2026-09-24, «не только риг хантера, а и чистый
    # скелет»): the same 90 bones in the same bind, skinned -- built from
    # Creep_Rig.ma by make_creep_skeleton_asset.py, nothing of AdvancedSkeleton
    # left in it. Since 2026-09-28 laid out as the Creep's own FBX
    # (Animations/Rigs/Characters/Creep_Skeleton.fbx): `root` under a Null
    # `Armature`, the five meshes at the top beside it.
    # The same five meshes in the same maps as the rig (2026-09-30).
    Character("Creep", "Creep [skeleton]", "Creep_Skeleton.ma", "skeleton",
              textured=True, model="Creep"),
    # The same body without its rig (2026-10-21), made from Playerchar_Rig.ma the Creep
    # skeleton's way.
    Character("Playerchar", "Playerchar [skeleton]", "Playerchar_Skeleton.ma", "skeleton",
              textured=True, model="Playerchar"),
    # The same body without its rig (2026-11-20), the Playerchar skeleton's way.
    Character("MainHero", "Main Hero [skeleton]", "MainHero_Skeleton.ma", "skeleton",
              textured=True, model="MainHero"),
    # The second Creep without its rig (2026-10-27), made from Creep2_Rig.ma the Creep skeleton's way.
    Character("Creep2", "Creep 2 [skeleton]", "Creep2_Skeleton.ma", "skeleton", model="Creep2"),
    Character("Creep2_Body", "Creep 2 Body [skeleton]", "Creep2_Body_Skeleton.ma", "skeleton",
              model="Creep2_Body"),
    # The two parts without their rigs (2026-10-27), read from their FBX: `Armature` > root, the mesh beside.
    Character("Creep2_ArmR", "Creep 2 Arm R [skeleton]", "Creep2_ArmR_Skeleton.ma", "skeleton",
              model="Creep2_ArmR", part="spine_05"),
    Character("Creep2_Head", "Creep 2 Head [skeleton]", "Creep2_Head_Skeleton.ma", "skeleton",
              model="Creep2_Head", part="spine_05"),
    # The Swordman without his rig (2026-11-01), made from Swordman_Rig.ma the Creep
    # skeleton's way: |root with his 55 bones, |Swordman_Body beside it.
    Character("Swordman", "Swordman [skeleton]", "Swordman_Skeleton.ma", "skeleton",
              textured=True, model="Swordman"),
    # The Fighter without his rig (2026-11-11): |root with his 82 joints, |Fighter_Body beside it.
    Character("Fighter", "Fighter [skeleton]", "Fighter_Skeleton.ma", "skeleton", model="Fighter"),
    # PlayerMale without his rig (2026-12-09): |Root with his 59 joints, the body and heads beside it.
    Character("PlayerMale", "PlayerMale [skeleton]", "PlayerMale_Skeleton.ma", "skeleton",
              textured=True, model="PlayerMale"),
    # 68 joints, exported once from /Game/SwordAnimsetPro/UE4_Mannequin/
    # Mesh/SK_Mannequin in the animator's own project: spine_01..03, no
    # metacarpals, no neck_02, one twist per segment. The pack animations
    # (Longsword/SwordAnimsetPro, ~1200 clips) all run on it.
    Character("UE4_Mannequin", "UE4 Mannequin [skeleton]",
              "UE4_Mannequin.fbx", "skeleton", model="UE4_Mannequin"),
]


# The portrait grid (2026-09-30, «сетка с портретами»): one portrait per MODEL,
# in this order, the kind chosen by a [Rig | Skeleton] switch above it. A row
# is (model, kind): Orc D has no skeleton, the UE4 Mannequin no rig.
Model = collections.namedtuple("Model", "key label")
KINDS = ("rig", "skeleton")

# The Auto card (2026-10-02, «сделаем карточку рига и скелета со знаком вопроса ... если он найдет
# скелет который совпадает с нашим то перенесем анимацию на наш риг или скелет, если ... совпадений
# нету то импортируем в сцену родной риг или скелет»): a portrait with no row of its own, pickable in
# both kinds. An import with it picked puts the clip on OUR rig / skeleton of that kind whose
# skeleton the clip's is (maya_uebridge.skeletonmatch), else brings the clip in its own skeleton.
# Spec: docs/superpowers/specs/2026-10-02-auto-character-import-design.md.
AUTO = "Auto"

MODELS = [Model("Manny", "Manny"), Model("Creep", "Creep"), Model("Creep2", "Creep 2"),
          Model("Creep2_Body", "Creep 2 Body"),
          Model("Creep2_ArmR", "Creep 2 Arm R"), Model("Creep2_Head", "Creep 2 Head"),
          Model("Orc_D", "Orc D"), Model("Playerchar", "Playerchar"),
          Model("MainHero", "Main Hero"),
          Model("Swordman", "Swordman"),
          Model("Fighter", "Fighter"),
          Model("PlayerMale", "PlayerMale"),
          Model("UE4_Mannequin", "UE4 Mannequin"), Model(AUTO, "Auto")]


def is_auto(model):
    """Whether `model` (a key) is the Auto card."""
    return model == AUTO


def model_by_key(key):
    for model in MODELS:
        if model.key == key:
            return model
    return None


def model_of(entry):
    """The Model a character row shows, or None."""
    return model_by_key(getattr(entry, "model", "") or "")


def character_for(model, kind):
    """The row of `model` in `kind`, or None when the model has no such row (the Auto card has
    none in either kind: it is not a character, it finds one)."""
    for entry in CHARACTERS:
        if entry.model == model and entry.kind == kind:
            return entry
    return None


def kinds_of(model):
    """The kinds `model` ships in, in KINDS order - every kind for the Auto card, which brings
    whatever the clip it imports turns out to be."""
    if is_auto(model):
        return KINDS
    return tuple(kind for kind in KINDS if character_for(model, kind))


def rows_of_kind(kind):
    """The catalog rows of `kind`, in table order: what the Auto card matches a clip among."""
    return [entry for entry in CHARACTERS if entry.kind == kind]


def default_model():
    """The model the grid opens on: the default rig's."""
    return default_rig().model


def portrait_path(model):
    """The model's square portrait (256 px PNG with alpha), under assets/.
    Rendered once by docs/superpowers/plans/make_character_portraits.py."""
    return asset_path("character_portraits/{0}.png".format(model))


def character_labels():
    """Dropdown labels, in table order."""
    return [entry.label for entry in CHARACTERS]


def character_by_label(label):
    for entry in CHARACTERS:
        if entry.label == label:
            return entry
    return None


def character_by_key(key):
    for entry in CHARACTERS:
        if entry.key == key:
            return entry
    return None


def character_keys():
    """Every character's key, in table order."""
    return [entry.key for entry in CHARACTERS]


def default_character():
    """The Manny SKELETON.

    `character_path()` with no argument has always meant Manny_Skeleton.ma,
    and `verify_add_character.py` and three test modules ask it that
    way -- so this keeps answering the skeleton even though the
    rig is row 0 and the dropdown's default since 2026-09-07.
    """
    return character_by_key("Manny")


def default_rig():
    """The AdvancedSkeleton rig: what the dropdown opens on and what the
    UE bridge adds when the scene has none."""
    return CHARACTERS[0]


def is_rig(entry):
    return entry.kind == "rig"


def character_file(entry):
    """Where a character's scene is: the plugin's assets/, and only there.

    A missing copy still answers its path, so the refusal names the file
    rather than reading as a bug.
    """
    return os.path.join(_CONTAINER, "assets", entry.file).replace("\\", "/")


def character_path(entry=None):
    """The working character scene. No argument still means Manny.

    Deliberately: `verify_add_character.py` and three test modules ask
    this question and none of them is about the dropdown.
    """
    return character_file(entry or default_character())


def asset_path(name):
    """`name` -- a file, or a path under it like "Orc_D/Orc_D_Body_Color.jpg" -- in
    the plugin's assets/, forward slashes (they reach MEL).

    The weapon rows compute it once at import: the table holds a plain absolute
    path, and `missing()` says when the file is not there. No fallback outside
    the plugin since 2026-09-28. A textured character's images are resolved
    through it at Add (2026-09-28), so they land on the installed copy.
    """
    return os.path.join(_CONTAINER, "assets", name).replace("\\", "/")


_asset_path = asset_path


WEAPONS = [
    Weapon("LongSword_02", "Long Sword 02", _asset_path("LongSword_02.fbx"),
           "weapon_r", 1.0),
    # 2026-09-08, the animator's Spear1 exported onto the sword's axes: the
    # shaft along +Y with the head at +Y, the blade's width on X, its
    # thickness on Z, the origin on the shaft where the model's author put
    # it (59 cm above the butt). 266 cm long, so the scale is 1.0.
    Weapon("Spear_01", "Spear 01", _asset_path("Spear_01.fbx"), "weapon_r", 1.0),
    # 2026-09-28, the animator's Spear_03.fbx + Halberd_A.tga («это должно
    # выдаваться сразу с текстурой»), built by
    # docs/superpowers/plans/make_spear03_asset.py: the LOD0 alone, a quarter
    # turn about Y onto the sword's axes (the head's width on X), 199.6 cm
    # with the origin at Spear 01's fraction of the length from the butt
    # (0.2233, the animator's pick), the TGA as a lossless PNG. The first row
    # that arrives in its texture rather than a palette colour.
    Weapon("Spear_03", "Spear 03", _asset_path("Spear_03.fbx"), "weapon_r", 1.0,
           texture=_asset_path("Spear_03.png")),
    # 2026-09-17, the animator's Dagger.fbx exported onto the same axes by
    # docs/superpowers/plans/make_dagger_asset.py: blade along +Y with the
    # tip at +Y, the grip going -Y, the guard's width on X, the thickness
    # on Z, the grip centred on the origin. The model is 114 cm; the
    # animator asked for it two and a half times smaller (45.7 cm), and a
    # size correction is exactly what this column is for.
    Weapon("Dagger_01", "Dagger 01", _asset_path("Dagger_01.fbx"), "weapon_r", 0.4),
    # 2026-09-24, the Creep's own sword out of its rig («добавим меч хантера в список
    # нашего оружия»), blade AND grip (make_creep_sword_fbx.py): in the model's own
    # axes like every row -- blade +Y (tip at +98.1), guard X, thickness Z, the origin
    # where the Creep holds it, 124.0 cm long: the size the creature holds it at, its
    # arm's 1.32 scale kept in the points (2026-09-25, «меч крипа стал меньше чем был
    # изначально»). It stands in the Creep's hand turned 45 deg about the
    # bone's Y (the animator's grip that day), and that turn is its FRAME, not its
    # points: zero grip puts it there with the node's axes on the geometry («чтобы оси
    # соответствовали направлению геометрии, но меч сохранил свою позу в руке»).
    Weapon("Creep_Sword", "Creep Sword", _asset_path("Creep_Sword.fbx"), "weapon_r", 1.0,
           (0.0, 45.0, 0.0)),
    # 2026-11-01, the Swordman's own two out of his scene («оружие должно быть в вепон
    # боне а не так как сейчас» -- he carried both as plain DAG children of the palm
    # joints), by docs/superpowers/plans/make_swordman_weapons.py. Both are exported in
    # the seat a default row stands a weapon in at zero grip (R(SOCKET_TURN) . W_bone),
    # so neither needs a frame or a stored grip: Add Weapon puts each back in his fist
    # exactly where he holds it, measured to 1.5e-05 cm. Their points carry the 2.54 his
    # pelvis scaled them by, so the sword is the 117.2 cm blade he actually swings and
    # not the 46 cm its own geometry reads (trap 86). Both wear his body's atlas: he,
    # his sword and his shield share one 256 px map in the UV set his model came with.
    Weapon("Swordman_Sword", "Swordman Sword", _asset_path("Swordman_Sword.fbx"),
           "weapon_r", 1.0, texture=_asset_path("Swordman/Swordman_Color.jpg")),
    Weapon("Swordman_Shield", "Swordman Shield", _asset_path("Swordman_Shield.fbx"),
           "weapon_l", 1.0, texture=_asset_path("Swordman/Swordman_Color.jpg")),
    # 2026-11-11, the Fighter's two-handed Titan Axe (sources/fighter/TitanAxe_2H_01.fbx) by
    # docs/superpowers/plans/make_titan_axe_asset.py: it already lay in the model axes every row
    # uses (the head +Y, its width on X, thickness on Z) with the origin on the haft 30 cm under
    # the head - the grip; only the haft centred and a plain material (its textures are on a drive
    # not on this machine). 175.5 cm, scale 1. The right hand holds it; the left joins through
    # Connections or Walk Builder's hold.
    Weapon("Titan_Axe", "Titan Axe", _asset_path("Titan_Axe.fbx"), "weapon_r", 1.0),
    # 2026-12-03, the game's bow (Atone's SKM_SparrowBow on its own 13-joint SK_SparrowBow,
    # sources/weapons/bow/; spec 2026-12-03-bow-rig-design.md): «встроить лук к нам в пайплайн как
    # оружие для левой руки», and the same day «а чего лук нельзя взять в правую руку?»: either hand.
    # Rigged: it arrives with its controls and switches, its arrow on the string. Its frame (-90
    # about X) cancels SOCKET_TURN, so zero grip stands the node exactly on the hand's weapon bone,
    # and the game's weapon_l_socket (mirrored for the right hand) lives inside the rig.
    Weapon("Sparrow_Bow", "Sparrow Bow", _asset_path("Sparrow_Bow.fbx"), "weapon_l", 1.0,
           (-90.0, 0.0, 0.0), "", "rigged"),
]

# The rigged bow's arrow, imported beside it (2026-12-03).
ARROW_ASSET = _asset_path("Sparrow_Arrow.fbx")

# 2026-09-30, «по умолчанию все виды оружия вставлялись в руку правильно без
# офсетов»: every rig's weapon bone is UE's weapon_r (measured: the grip line
# pinky -> index along its +Z, the palm normal along -Y, on Manny and the Orc D;
# the Creep's were turned to match), while every row above lies in its model's
# own axes (blade +Y, width X, thickness Z). This quarter turn takes the one
# into the other; a row's `frame` is the model's OWN extra turn before it (the
# Creep Sword's 45 about its blade). bonedrive.socket_frame composes the two.
SOCKET_TURN = (90.0, 0.0, 0.0)


# The armor table (2026-10-01, the Armor card: «отдельную панель Armor в
# которой пока будет только техно лимб но позже мы добавим еще разные
# варианты одежды и брони ... выделять предмет нажимать кнопочку equip и он
# будет добавляться к нашему персонажу в заранее указанное место»). A row is
# a rigid piece riding one bone: `bone` is where it is equipped, `slot` what
# it occupies on a character -- Equip takes off whatever that slot held, so a
# second plate for the same forearm is a row with the same slot. The model's
# points are already in the bone's local axes at its place, so equipped it
# stands at identity in its space (`armor.equip`) and its channels read 0.
# `kind` (2026-10-21, the Playerchar's clothes) is "rigid" -- such a piece --
# or "skinned": clothing skinned to the game skeleton's bones by name, its file
# a group of skinned meshes and the skeleton they were bound on; Equip rewires
# the skins onto the wearer's bones (a skeleton of the same proportions only),
# and `bone` is just the bone its armor space follows.
RIGID, SKINNED = "rigid", "skinned"
# A row whose `texture` is OWN arrives in the materials its asset carries (several images, named
# relatively and pointed at the installed copy on Equip - `colour.relink_images`), never one image
# laid over the whole piece (2026-12-09, PlayerMale's outfits wear two or three maps each).
OWN = "own"
Armor = collections.namedtuple("Armor", "key label path bone slot texture kind",
                               defaults=("", RIGID))

ARMOR = [
    # Atone's Tech Limb (2026-10-01): the SKELETAL shield the game animates
    # (SKM_Techlimb_Shield on SK_Techlimb_Shield: Root, Main, 36 rim joints;
    # the evening's ask: «в игре у нас есть скелет для щита»), on the
    # techlimb's equip socket `lowerarm_l` -- no socket of that name on the
    # Manny meshes, so the game snaps the actor onto the bone, the shield at
    # identity on it -- in the game's Block Idle (the clips force root lock:
    # Root on the bone, Main 21 cm down the forearm), posed by
    # docs/superpowers/plans/make_techlimb_shield_asset.py in a group standing
    # for the bone's space. The morning's static plate (Tech_Limb.fbx) is
    # retired.
    Armor("Tech_Limb", "Tech Limb", _asset_path("Armor/Tech_Limb_Shield.ma"),
          "lowerarm_l", "left_forearm"),
    # The Playerchar's outfit as clothing (2026-10-21, «ему нужно сделать броню шлем щит штаны
    # как одежду и поместить карточки в раздел армор»; asked: four cards, the body alone is the
    # character, the same skeleton only): the animator's draft meshes skinned on Manny's bones,
    # in the character's atlas. Built by docs/superpowers/plans/make_playerchar_assets.py --
    # the helmet with its face guard and chain veil; the tunic, cloak, shoulder and belt chains,
    # shoulder pads, belt, bracers and strap; the round shield on the back; the pants with boots.
    Armor("Playerchar_Helmet", "Helmet", _asset_path("Armor/Playerchar_Helmet.ma"),
          "head", "head", _asset_path("Playerchar/Playerchar_Color.jpg"), SKINNED),
    Armor("Playerchar_Armor", "Body Armor", _asset_path("Armor/Playerchar_Armor.ma"),
          "spine_03", "torso", _asset_path("Playerchar/Playerchar_Color.jpg"), SKINNED),
    Armor("Playerchar_Shield", "Shield", _asset_path("Armor/Playerchar_Shield.ma"),
          "spine_05", "back", _asset_path("Playerchar/Playerchar_Color.jpg"), SKINNED),
    Armor("Playerchar_Pants", "Pants", _asset_path("Armor/Playerchar_Pants.ma"),
          "pelvis", "legs", _asset_path("Playerchar/Playerchar_Color.jpg"), SKINNED),
    # Atone's main hero's outfit as clothing (2026-11-20, «і одяг, наплічники окремо»): Unreal's
    # material slots of SK_MainHeroProto_Skinned4 grouped into pieces, in the hero's own colour maps
    # (assets/MainHero/). Built by docs/superpowers/plans/make_mainhero_assets.py.
    Armor("MainHero_Helmet", "Hero Helmet", _asset_path("Armor/MainHero_Helmet.ma"),
          "head", "head", _asset_path("MainHero/MainHero_Chains_Color.jpg"), SKINNED),
    Armor("MainHero_Chainmail", "Hero Chainmail", _asset_path("Armor/MainHero_Chainmail.ma"),
          "neck_01", "neck", _asset_path("MainHero/MainHero_Chains_Color.jpg"), SKINNED),
    Armor("MainHero_Shoulders", "Hero Shoulders", _asset_path("Armor/MainHero_Shoulders.ma"),
          "spine_05", "shoulders", _asset_path("MainHero/MainHero_Chains_Color.jpg"), SKINNED),
    Armor("MainHero_Chains", "Hero Chains", _asset_path("Armor/MainHero_Chains.ma"),
          "spine_05", "chest", _asset_path("MainHero/MainHero_Chains_Color.jpg"), SKINNED),
    Armor("MainHero_Cape", "Hero Cape", _asset_path("Armor/MainHero_Cape.ma"),
          "spine_03", "back", _asset_path("MainHero/MainHero_Outfit_Color.jpg"), SKINNED),
    Armor("MainHero_Skirt", "Hero Skirt", _asset_path("Armor/MainHero_Skirt.ma"),
          "pelvis", "waist", _asset_path("MainHero/MainHero_Outfit_Color.jpg"), SKINNED),
    # PlayerMale's hair, outfits and details (2026-12-09), each in the materials its asset carries
    # (catalog.OWN: an outfit wears two or three maps). Built by make_playermale_assets.py armor <key>.
    Armor("PlayerMale_Hair1", "PlayerMale Hair 1", _asset_path("Armor/PlayerMale_Hair1.ma"),
          "Head", "pm_hair", OWN, SKINNED),
    Armor("PlayerMale_Hair2", "PlayerMale Hair 2", _asset_path("Armor/PlayerMale_Hair2.ma"),
          "Head", "pm_hair", OWN, SKINNED),
    Armor("PlayerMale_Hair3", "PlayerMale Hair 3", _asset_path("Armor/PlayerMale_Hair3.ma"),
          "Head", "pm_hair", OWN, SKINNED),
    Armor("PlayerMale_Hair4", "PlayerMale Hair 4", _asset_path("Armor/PlayerMale_Hair4.ma"),
          "Head", "pm_hair", OWN, SKINNED),
    Armor("PlayerMale_Outfit1", "PlayerMale Outfit 1", _asset_path("Armor/PlayerMale_Outfit1.ma"),
          "Spine3", "pm_outfit", OWN, SKINNED),
    Armor("PlayerMale_Outfit2", "PlayerMale Outfit 2", _asset_path("Armor/PlayerMale_Outfit2.ma"),
          "Spine3", "pm_outfit", OWN, SKINNED),
    Armor("PlayerMale_Outfit3", "PlayerMale Outfit 3", _asset_path("Armor/PlayerMale_Outfit3.ma"),
          "Spine3", "pm_outfit", OWN, SKINNED),
    Armor("PlayerMale_Outfit4", "PlayerMale Outfit 4", _asset_path("Armor/PlayerMale_Outfit4.ma"),
          "Spine3", "pm_outfit", OWN, SKINNED),
    Armor("PlayerMale_Skirt", "PlayerMale Skirt", _asset_path("Armor/PlayerMale_Skirt.ma"),
          "Hip", "pm_skirt", OWN, SKINNED),
    Armor("PlayerMale_Pants", "PlayerMale Pants", _asset_path("Armor/PlayerMale_Pants.ma"),
          "Hip", "pm_pants", OWN, SKINNED),
    Armor("PlayerMale_Pants2", "PlayerMale Pants 2", _asset_path("Armor/PlayerMale_Pants2.ma"),
          "Hip", "pm_pants", OWN, SKINNED),
    Armor("PlayerMale_PantsSmall", "PlayerMale Small Pants", _asset_path("Armor/PlayerMale_PantsSmall.ma"),
          "Hip", "pm_pants", OWN, SKINNED),
    Armor("PlayerMale_Turban", "PlayerMale Turban", _asset_path("Armor/PlayerMale_Turban.ma"),
          "Head", "pm_headwear", OWN, SKINNED),
    Armor("PlayerMale_Helmet", "PlayerMale Helmet", _asset_path("Armor/PlayerMale_Helmet.ma"),
          "Head", "pm_headwear", OWN, SKINNED),
    Armor("PlayerMale_Headband", "PlayerMale Headband", _asset_path("Armor/PlayerMale_Headband.ma"),
          "Head", "pm_headwear", OWN, SKINNED),
    Armor("PlayerMale_Crown", "PlayerMale Crown", _asset_path("Armor/PlayerMale_Crown.ma"),
          "Head", "pm_headwear", OWN, SKINNED),
    Armor("PlayerMale_FaceScarf", "PlayerMale Face Scarf", _asset_path("Armor/PlayerMale_FaceScarf.ma"),
          "Head", "pm_face", OWN, SKINNED),
    Armor("PlayerMale_ChestScarf", "PlayerMale Chest Scarf", _asset_path("Armor/PlayerMale_ChestScarf.ma"),
          "Spine3", "pm_scarf", OWN, SKINNED),
]


def armor_labels():
    """The armor rows' labels, in table order."""
    return [entry.label for entry in ARMOR]


def armor_by_key(key):
    for entry in ARMOR:
        if entry.key == key:
            return entry
    return None


def armor_by_label(label):
    for entry in ARMOR:
        if entry.label == label:
            return entry
    return None


def armor_icon_path(key):
    """A row's square icon (256 px PNG with alpha), under assets/. Rendered by
    docs/superpowers/plans/make_armor_icons.py."""
    return asset_path("armor_icons/{0}.png".format(key))


def labels():
    """Dropdown labels, in table order."""
    return [entry.label for entry in WEAPONS]


def by_label(label):
    for entry in WEAPONS:
        if entry.label == label:
            return entry
    return None


def by_key(key):
    for entry in WEAPONS:
        if entry.key == key:
            return entry
    return None


SIDES = ("R", "L")


def side_bone(bone, side):
    """The drive bone `side`'s hand uses for a row whose bone is `bone`. Pure.

    The rows name the right hand's bone (`weapon_r`); the left hand takes its
    twin (2026-09-29, two weapons per character): a trailing `_r` becomes `_l`
    and back. A bone with no side suffix is its own twin.
    """
    if side == "L" and bone.endswith("_r"):
        return bone[:-2] + "_l"
    if side == "R" and bone.endswith("_l"):
        return bone[:-2] + "_r"
    return bone


def is_rigged(entry):
    return getattr(entry, "kind", "mesh") == "rigged"


def missing(entry):
    """The entry's model -- or its texture -- if not on disk, "" if both are."""
    if not os.path.isfile(entry.path):
        return entry.path
    texture = getattr(entry, "texture", "")
    if texture == OWN:
        return ""
    return texture if texture and not os.path.isfile(texture) else ""


def node_key(text):
    """`text` reduced to a legal Maya node name.

    The key is not only a string in an attribute: it names the aim manifest
    (`RigPicker_aim_<key>` reaches `cmds.sets`) and an optionVar. A space, a
    dot or a leading digit there is a traceback later, on a press that has
    nothing to do with this one.
    """
    safe = "".join(c if c in _LEGAL else "_" for c in text)
    if not safe:
        return "weapon"
    return "_" + safe if safe[0].isdigit() else safe


def entry_for_path(path, bone):
    """An entry for a file the table knows nothing about.

    The key and the label come from the file's stem, so the offsets dialled
    in for it are remembered the way any weapon's are. The bone is the
    caller's -- the dropdown's, in the window -- and the scale is 1.0 rather
    than that entry's: a size correction is a fact about one known model, and
    quietly applying the sword's to somebody else's file is a surprise.
    """
    stem = os.path.splitext(os.path.basename(path.replace("\\", "/")))[0]
    key = node_key(stem)
    return Weapon(key, key, path, bone, 1.0)
