# The Pose Library: cards that carry the weapons in the hands (2026-12-08)

The animator: «Нужно улучшить нашу студию поз она должна сохранять и загружать не только кости но и
оружие. У нас появился лук, который является отдельным ригом. Давай сделаем галочку в настройках
сохранения которая позволит сохранить анимацию или позу вместе с оружием в руках. и когда мы будем
применять эту анимацию на риг или просто драгэндропать на сцену то наш плагин будет смотреть на наличие
оружия и одновременно подгружать анимацию на оружие, а если оружия нету в сцене но оно есть в карточке
то тогда пускай наш плагин загрузит и оружие». Asked: a different weapon in that hand on the target is
**replaced** by the card's.

## What a card held before

Every bone, `weapon_r` / `weapon_l` among them: the weapon's place in the hand already travels (the
`helpers.Writer` keys the weapon that drives the bone). Which weapon, and the weapon's OWN controls - the
bow's `Draw`, `String_CTRL`, `Arrow_CTRL`, `LimbTop_FK`, `LimbBot_FK` and its switches - never did.

## Save: «With weapons»

A chip in the + Save panel (`skeldarPoseWeapons`, optionVar `skeldarPoseLibraryWeapons`, off by default,
remembered). On, a CHARACTER card gains `weapons`:

```
[{"key": "Sparrow_Bow", "label": "Sparrow Bow", "hand": "L",
  "controls": [objects record, ...]}]
```

- the weapons the character holds IN A HAND (`equip.occupant` "hand", either side), marked by the plugin
  and of a catalog row - one off the floor or out in the world (Connections' World) is left out;
- `controls`: the marked node and every transform below it that carries a NURBS curve (a control),
  recorded as objects are (`objects.pose_record` for a pose, `animcapture.object_curves` for an animation:
  its leaf name without the namespace, values or curves, layers kept as objects keep them). The marked
  node's translate / rotate / scale / visibility are left out: that is the place in the hand, which the
  bones carry. A plain weapon (a sword) has no control: its entry is the key and the hand alone.
- an objects card has no weapons; a card saved before this has none and applies as it did.

## Load: Apply, a drop on a character, a drop on the floor

`maya_poselib/weapons.py`:

1. **`ensure`**, before the press and its undo chunk, for each target and each card weapon - the hand
   swapped when Mirror is on: the target's own weapon of that key in that hand is used; an empty hand gets
   the card's weapon (`equip.to_hand`, Inventory's road: a rigged bow comes with its rig); another weapon in
   that hand is replaced the same way. A refusal (the hand rides a weapon in Connections, the file is
   missing) is named and the rest goes on.
2. The body is keyed as before; `weapon_l` / `weapon_r` put the weapon in the hand.
3. **`matched`**: each card control paired with the scene weapon's control of the same leaf name, handed to
   the existing objects road (`apply.card_objects` / `animapply._card_matched`), so the weapon's controls are
   keyed in the same chunk, on the active layer, with the same paste mode, and by the Original curves paste
   too. A control the weapon lacks is named.

Blend's preview and Selected only add no weapon (an import cannot be undone and must not happen mid-drag);
they key the controls of a weapon the target already holds. Mirror moves the weapon to the other hand and
leaves its control values unmirrored, said.

The line names what was added or replaced: «Sparrow Bow into Manny_Rig1's left hand».

## Costs

- Adding a weapon is a file import, which flushes Maya's undo queue (trap 115): a press that adds one is
  not undone by one Ctrl+Z; a press onto a target already holding the weapon is.
- The weapon's controls are paired by leaf name: a weapon of the same key built by another rig version
  with renamed controls leaves those out, named.

## Proof

- `tests/test_poselib_weapons.py`: the pure pairing and the hand rule on fakes.
- `docs/superpowers/plans/verify_poselib_weapons.py` (mayapy standalone): Manny_Rig holding the Sparrow
  Bow, its Draw and String_CTRL keyed; a pose and an animation saved with the weapons; onto a second rig
  with nothing in the hands (the bow is added, its controls land on the card's values / keys), onto one
  holding a Long Sword in the left hand (replaced), onto one already holding the bow (no import, one undo),
  mirrored (the right hand); a card saved without the chip adds nothing.
