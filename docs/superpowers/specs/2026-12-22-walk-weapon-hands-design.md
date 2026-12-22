# Walk Builder: the Weapon tab a hand at a time, and the elbow

The animator, port 7005: «сейчас она не реагирует почему то на изменение ручек ... для случая когда у нас предметы в
обеих руках как два меча или щит и меч мы должны контролировать каждую руку отдельно ... гуляет локоть очень сильно».

- **The dead knobs were the direction segment**: Right was lit and the walker walked forward, so every knob went into
  a set nothing read. `panel._take` (a walker clicked) now puts it back to All, and `DIR_NOTE` says it otherwise.
- **Grip** (`weapon_grip`: Auto / Two-handed / Separate). `model.hands_apart` is the ONE rule - the card's blocks, the
  pose's grip (`asked_grip`) and `scene.animate`'s `keep_hold` all ask it. Auto: a weapon in each hand is two things.
- **Holds** (`weapon_type`, per hand) only sets that hand's starting values (`gait.WEAPON_STARTS`); the engine never
  reads it. A hand's own controls are `_control(name, side)`; Both / Left / Right does not touch them.
- **Elbow steady / Elbow out** (`_elbow_hints`): the elbow's orbit about the shoulder-hand line, read in the chest's
  frame. **They are laid on AFTER the rig pose's layer** (`Walk.steady_elbows`): inside the evaluation the layer, which
  turns the arm's bones in their parents' frames, carried the hand 1-4 cm off.
- Proof: `tests/test_walk_weapon_hands.py`; live on two walkers - the elbow 7.8 -> 2.7 cm in the chest, the hand 0.000,
  old settings key the same frames to 0.00001 cm.
