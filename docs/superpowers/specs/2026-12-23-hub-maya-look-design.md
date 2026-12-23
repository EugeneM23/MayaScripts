# The hub in Maya's own look (2026-12-23)

The animator: «Давай для нашего плагина сделаем версию интерфейса в стиле стандартной маи а потом
интегрируем». Three clickable mockups (https://claude.ai/artifact/3KfPNHz5dpPUhZn4T82jRz): A Attribute Editor
tabs, B Tool Box (an icon strip and a Tool Settings panel), C shelf and option windows. Chosen: **B**.

## What it is

A second LOOK of the same skin, not a second builder: ⋮ -> **Look ▸ Skeldar / Maya** (optionVar
`skeldarAnimHub_look`, Skeldar by default). Every builder, control name and callback stays.

- `maya_hubstyle.TOKENS` is one dict every painted panel reads by reference, so `set_look(name)` changes it in
  place: Maya's greys (#444444 window, #2b2b2b field, #5d5d5d button and header, #5285a6 selection).
- `stylesheet()` adds Maya's shapes over the skin's rules in that look: filled grey buttons (the primary too),
  blue segments, a check box in place of a pill, corners of 2 px, section names as written.
- The rail is Maya's Tool Box, the card its Tool Settings: a flat header strip with the icon and the name. A
  floating window and the edge rail's card draw the same flat face (`maya_hubwindow`), no bevel and no wells.
- The mockup has Maya's own time slider, Channel Box and bars. So picking Maya also does "Use Maya interface",
  remembering what stood (`skeldarAnimHub_lookInterface`); picking Skeldar gives exactly that back. ⋮ -> Use
  Skeldar interface still brings our Time Bar into the Maya look.

Order of a switch (deferred: the press comes from what it deletes): the interface given back in the OLD colours,
the look changed, then the hub, its windows and an open Pose Library built again.

## Not built

A light title bar on our frameless windows; the AT bar (its colours are its own); the chat's bubbles.

## Proof

Unit tests; `docs/superpowers/plans/render_hub_maya_look.py` -> `hub_maya_look.png` (offscreen, 150 %).
