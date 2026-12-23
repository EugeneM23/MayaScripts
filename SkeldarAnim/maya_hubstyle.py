"""maya_hubstyle - the SkeldarAnim hub's look: palette, groups, stylesheet, marks.

The animator's ask (2026-09-28): «нарисовать кастомный красивый интерфейс ...
подумать над тем как сделать расположение кнопок более красивым». Picked in
the brainstorm: style B (our own dark charcoal, rounded cards, one orange
primary action per section, the palette as dots) and scheme 3 (the accordion
grouped into Scene / Animation / Look, a strip of icons that jumps to a
section).

2026-10-08: compact (variant B) - H, the status relay, the list rows; spec
docs/superpowers/specs/2026-10-08-hub-compact-and-edge-panel-design.md

This module is the look as DATA, stdlib only: the tokens, the groups, the
whole Qt stylesheet as text, and the marks -- a builder says what a control
IS (`mark(cmds.button(...), "primary", "plus")`) and the Qt layer
(`maya_hubqt`) turns that into a property the stylesheet selects on. A mark
costs nothing when the hub is built classic; the hub takes and drops them.

Two measured facts shape the stylesheet (2026-09-28, a probe window):

- no blanket descendant rules: `QFrame[skCard] QWidget {background:
  transparent}` outranked `QPushButton[skRole=primary]` and emptied every
  field and the primary button;
- no `QLabel` background: the colour slider's swatch
  (`QmayaColorSliderLabel`) is a QLabel and went invisible.

Pixels are PHYSICAL in Maya's Qt here (devicePixelRatio 1.0, logical DPI 144
on a 150 % display, the UI font 16 px), so every px is scaled by the display
factor Maya reports (`stylesheet(scale)`).

Spec: docs/superpowers/specs/2026-09-28-hub-skin-design.md
"""

import collections
import sys

import maya_hubcopy

# ------------------------------------------------------------------ tokens

TOKENS = {
    "panel": "#1f2023",         # the hub's background
    "card": "#2a2c30",          # a section card
    #  the card being worked in (2026-09-28); brighter the same evening
    #  («выделение активной панели должно быть ярче»): a lighter face and
    #  the accent itself as its outline
    "card_active": "#383a41",
    "card_edge": "#e07a36",
    "field": "#1b1c1f",         # fields, lists, segment tracks
    "field_hover": "#232428",
    "line": "#45474d",          # outlines, the checked segment
    "hover": "#34363b",
    "strip": "#17181a",         # the jump strip's track
    "text": "#e4e4e6",
    "text2": "#c9cacf",
    "muted": "#9a9ca3",
    "faint": "#77797f",
    "accent": "#e07a36",        # the one primary action per section
    "accent_hover": "#ea8a48",
    "on_accent": "#2a1405",
    "accent_tint": "#3a2a1f",
    "accent_text": "#f0a26b",
    "danger": "#e39a93",
    "danger_tint": "#3a2626",
    "status": "#24262a",
    "status_text": "#a9abb1",
    "ok": "#8fd19a",
    "ok_tint": "#223326",
    #  a block set into a card (2026-10-02: Connect, the source of the
    #  animations): a step darker than the card, a hairline round it
    "inset": "#232529",
    "inset_line": "#3a3c42",
    #  a tool row's icon (2026-10-13, the Tools card as a list): the card's
    #  own group colour, Animation's blue
    "tool_icon": "#7fa9e6",
    #  the card rules (2026-10-16): a switch is recessed - its track darker
    #  than the card with an edge, its lit segment a raised lighter thumb
    "track": "#17181a",
    "track_edge": "#26282c",
    "thumb": "#44474e",
}

# -------------------------------------------------------------------- looks

#  The same skin in Maya's own colours and shapes (2026-12-23, the animator:
#  «сделаем версию интерфейса в стиле стандартной маи»; variant B of the
#  mockups, the Tool Box). Spec: docs/superpowers/specs/
#  2026-12-23-hub-maya-look-design.md. TOKENS is read by reference by every
#  painted panel, so a look changes it in place.
LOOK_VAR = "skeldarAnimHub_look"
SKELDAR_LOOK = "skeldar"
MAYA_LOOK = "maya"
LOOKS = (SKELDAR_LOOK, MAYA_LOOK)
MAYA_TOKENS = {
    "panel": "#444444",         # Maya's window
    "card": "#494949",
    "card_active": "#525252",
    "card_edge": "#5285a6",
    "field": "#2b2b2b",
    "field_hover": "#323232",
    "line": "#666666",
    "hover": "#585858",
    "strip": "#434343",
    "text": "#eeeeee",
    "text2": "#dddddd",
    "muted": "#c0c0c0",
    "faint": "#a6a6a6",
    "accent": "#5285a6",        # Maya's selection blue
    "accent_hover": "#6096b8",
    "on_accent": "#ffffff",
    "accent_tint": "#3c5666",
    "accent_text": "#a9d3ee",
    "danger": "#eab0aa",
    "danger_tint": "#6a4a48",
    "status": "#373737",
    "status_text": "#cfcfcf",
    "ok": "#9fd6a7",
    "ok_tint": "#3b5040",
    "inset": "#404040",
    "inset_line": "#383838",
    "tool_icon": "#8fb8e8",
    "track": "#363636",
    "track_edge": "#2f2f2f",
    "thumb": "#5285a7",
}
#  what only Maya's shapes need: a button's face, a header strip's
MAYA_FACES = {"button": "#5d5d5d", "button_hover": "#6b6b6b",
              "header": "#4f4f4f", "handle": "#bdbdbd"}
MAYA_CORNER = 2             # logical px: no corner is rounder in Maya's look

_SKELDAR_TOKENS = dict(TOKENS)
_LOOK = [SKELDAR_LOOK]


def look():
    """The look the tokens stand in."""
    return _LOOK[0]


def maya_look():
    return _LOOK[0] == MAYA_LOOK


def set_look(name):
    """TOKENS turned, in place, into look `name`'s (an unknown one:
    Skeldar's). What is painted already keeps its colours until it is built
    again (maya_hub.set_look). Answers the look."""
    name = name if name in LOOKS else SKELDAR_LOOK
    TOKENS.update(MAYA_TOKENS if name == MAYA_LOOK else _SKELDAR_TOKENS)
    _LOOK[0] = name
    return name


def remembered_look():
    """The animator's look from Maya's prefs; Skeldar's outside Maya. This
    module imports no Maya: it asks a cmds that is loaded already."""
    cmds = sys.modules.get("maya.cmds")
    try:
        if cmds is not None and cmds.optionVar(exists=LOOK_VAR):
            value = cmds.optionVar(query=LOOK_VAR)
            return value if value in LOOKS else SKELDAR_LOOK
    except Exception:                                        # noqa: BLE001
        pass
    return SKELDAR_LOOK


def corner(value):
    """A painted corner's radius (any unit of logical px) in this look."""
    return min(value, MAYA_CORNER) if maya_look() else value


#  A panel may stand up before the hub does (a docked Time Bar, the Pose
#  Library): the look is there from the import on.
set_look(remembered_look())

#  The objectNames the stylesheet scopes by (hubqt names its widgets so).
ROOT = "skeldarAnimHubRoot"
#  a section's popup window's root: "skeldarAnimPopupRoot_<tag>" (maya_hubpop,
#  2026-10-09) - matched by prefix
POPUP_ROOT = "skeldarAnimPopupRoot"
HUB_CONTROL = "skeldarAnimHub"          # maya_hub.CONTROL, the workspaceControl
CONTENT = "skeldarHubContent"
VIEWPORT = "skeldarHubViewport"
SCROLL = "skeldarHubScrollArea"

# ------------------------------------------------------------------ groups

Group = collections.namedtuple("Group", "key label colour chip")

#  Scene orange, Animation blue, Look violet: the icon's colour and the chip
#  behind it. Settings (hotkeys, update) lives in the header of the skin.
GROUPS = (
    Group("scene", "Scene", "#f0a26b", "#4a3322"),
    Group("animation", "Animation", "#7fa9e6", "#23324a"),
    Group("look", "Look", "#c89be8", "#3a2a4a"),
    Group("settings", "Settings", "#9a9ca3", "#2d2f34"),
)

_GROUPS = dict((g.key, g) for g in GROUPS)


def group(key):
    return _GROUPS.get(key)


# ------------------------------------------------------------------- marks

#  What a builder may say a control IS.
ROLES = (
    "primary",      # the section's one main action: orange
    "secondary",    # an ordinary button that carries an icon
    "danger",       # a destructive action: red text
    "tool",         # a small square icon button beside a field
    "chip",         # a checkBox drawn as a pill, lit when on
    "segments",     # a row layout holding segments (layout=True)
    "fill",         # a row layout whose buttons share its width equally (layout=True;
                    # 2026-10-12, the Tools card: «растягивать вместе с интерфейсом»)
    "segment",      # an iconTextRadioButton inside `segments`
    "status",       # the section's status line
    "note",         # a one-line hint
    "context",      # a line of scene context inside the body
    "subtitle",     # a line the skin moves into the card's header
    "heading",      # a section's title inside a card (2026-10-01: «UE Connect»)
    "inset",        # a column set into the card as its own block (layout=True;
                    # 2026-10-02: Connect «визуально как-то отделить»)
    "swatch",       # a colour chip (see swatch())
    "swatchonly",   # a colorSliderGrp showing only its swatch
    "grip",         # a placeholder under a list the skin turns into a height grip (2026-10-08)
    "dot",          # a one-glyph state mark (● / ○) before a dropdown (2026-10-08)
    "flow",         # a flowLayout whose wrapped lines the skin keeps in its
                    # height (layout=True; live 2026-10-08: Maya kept one line's)
    #  2026-10-13, the Tools card as a list (variant C: «сделать все более
    #  понятно ... кнопки не должны быть такими оранжевыми»):
    "toolrow",      # a button drawn as a flat list row, its `hint` after the name
    "subhead",      # a subsection's head: a chevron, the name, its `hint` right
    "caption",      # a small muted label that stays visible (a `note` does not)
    "label",        # a row's label left of a field or a switch: muted
                    # (2026-10-16, the card rules)
    "columns",      # a row layout whose widgets - any, not only buttons - share
                    # its width equally (layout=True)
)

Mark = collections.namedtuple("Mark", "name role icon layout colour target hint",
                              defaults=(None, None))

_MARKS = []


def mark(name, role, icon=None, layout=False, hint=None):
    """Record that control `name` plays `role`; return `name`, so a creation
    call can be wrapped in place. `hint`: the explanation a `toolrow` or a
    `subhead` shows beside its name in the skin."""
    if role not in ROLES:
        raise ValueError("unknown hub role '{0}'".format(role))
    _MARKS.append(Mark(name, role, icon, bool(layout), None, None, hint))
    return name


def swatch(name, rgb):
    """Record a colour chip: a button the skin paints `rgb`, rounded."""
    _MARKS.append(Mark(name, "swatch", None, False, hex_of(rgb)))
    return name


def grip(name, list_name):
    """Record that placeholder `name` (8 px under a list) is that list's
    height grip (2026-10-08, «нужно сделать возможность раздвигать или
    сдвигать окошко по высоте»); the skin draws and drives it."""
    _MARKS.append(Mark(name, "grip", None, False, None, list_name))
    return name


def take_marks():
    """The marks recorded since the last call, in order; the list is cleared."""
    out = list(_MARKS)
    del _MARKS[:]
    return out


#  Whether the build running now is the skin's. A builder lays out ONE
#  arrangement for both hubs; the few things that differ -- a tool button
#  is an icon in the skin and a word in the classic hub, the skin's card
#  already has margins -- ask `pick`. Set by maya_hub around a skinned build.
_SKINNING = [False]


def set_skinning(on):
    _SKINNING[0] = bool(on)


def skinning():
    return _SKINNING[0]


def pick(skin, classic):
    """`skin` while the skin is being built, `classic` otherwise."""
    return skin if _SKINNING[0] else classic


def tool_label(text):
    """A tool button's label: none in the skin (its icon says it)."""
    return pick("", text)


def tool_width(classic):
    """A tool button's width: an icon's in the skin, the word's otherwise."""
    return pick(30, classic)


# ------------------------------------------------------------- compact (B)

#  The compact skin (2026-10-08, «сделаем его компактным»; variant B of the
#  brainstorm): the builders' control heights, logical px. The classic hub
#  keeps the numbers each builder passes as `classic`.
H = {"button": 24, "small": 22, "segment": 22, "field": 20}

#  A tool row's name column, logical px (2026-10-13): its hint starts this far
#  past the name's start - or past the name itself when the name is longer.
ROW_NAME = 72


def height(kind, classic):
    """A control's height: the compact one in the skin, `classic` otherwise."""
    return pick(H[kind], classic)


def row_spacing(classic=6):
    """A builder's column rowSpacing: 3 in the skin, `classic` otherwise."""
    return pick(3, classic)


# -------------------------------------------------------- the status relay

#  One message line for the whole hub (2026-10-08): a section's status writer
#  still writes its own control, and `tell`s the hub too. The skin listens
#  (maya_hubqt.Skin) and shows the text on its line with the card's icon; the
#  classic hub listens to nothing and keeps the status lines in the cards.
_LISTENERS = []


def listen(fn):
    """`fn(control, text, viewport)` is called by every `tell`; returns fn."""
    if fn not in _LISTENERS:
        _LISTENERS.append(fn)
    return fn


def unlisten(fn):
    if fn in _LISTENERS:
        _LISTENERS.remove(fn)


def tell(control, text, viewport=False):
    """Section status control `control` now says `text`. `viewport`: the
    writer shows it in the viewport itself (an inViewMessage), so the edge
    panel need not. Never raises; answers `text`.

    Inside a section popup (2026-10-09) the control is the copy's own, and
    its name is what the listeners get - so a copy's line is not the hub's
    card's (the hub's relay matches by name)."""
    control = maya_hubcopy.resolve(control)
    for fn in list(_LISTENERS):
        try:
            fn(control, text, viewport)
        except Exception:                                    # noqa: BLE001
            pass
    return text


# --------------------------------------------------------------- the lists

#  The file lists (the animations, Shared): 10 rows by default, 5..40 by the
#  grip, remembered per list (2026-10-08, «хотя бы 10 ... раздвигать или
#  сдвигать окошко по высоте»).
LIST_VAR = "skeldarAnimHub_listRows_{0}"
LIST_ROWS = 10
LIST_MIN = 5
LIST_MAX = 40


def clamp_rows(rows):
    return int(max(LIST_MIN, min(LIST_MAX, int(round(rows)))))


def rows_after_drag(start_rows, dy, row_px):
    """The rows a list shows after the grip moved `dy` px from where the
    press found it showing `start_rows`, whole rows, clamped. Pure."""
    if not row_px or row_px <= 0:
        return clamp_rows(start_rows)
    return clamp_rows(start_rows + float(dy) / float(row_px))


def list_height(rows, row_px, frame_px):
    """A list's height showing `rows` rows of `row_px`, plus its frame."""
    return int(round(rows * row_px + frame_px))



def mix(a, b, k):
    """Colour `k` (clamped 0..1) of the way from "#rrggbb" `a` to `b`."""
    k = min(1.0, max(0.0, float(k)))
    parts = []
    for i in (1, 3, 5):
        x, y = int(a[i:i + 2], 16), int(b[i:i + 2], 16)
        parts.append(int(round(x + (y - x) * k)))
    return "#{0:02x}{1:02x}{2:02x}".format(*parts)


# -------------------------------------------------------------------- pure

def hex_of(rgb):
    """(r, g, b) in 0..1 -> "#rrggbb", clamped."""
    parts = []
    for value in list(rgb)[:3]:
        value = min(1.0, max(0.0, float(value)))
        parts.append("%02x" % int(round(value * 255)))
    return "#" + "".join(parts)


def over_hub(names, control=HUB_CONTROL):
    """Whether a point whose widget ancestry carries `names` (objectNames,
    innermost first) lies on the hub itself - or on one of its section popups
    (2026-10-09, `POPUP_ROOT`): a drag released there does nothing
    (maya_hubqt.on_hub)."""
    return any(name in (ROOT, control) or name.startswith(POPUP_ROOT)
               for name in names or ())


def px(value, scale):
    """`value` logical pixels at display `scale`, never rounding a line away."""
    if value <= 0:
        return 0
    return max(1, int(value * scale + 0.5))


_SHEET = """
#{ROOT} {{ background: {panel}; }}
#{CONTENT}, #{VIEWPORT} {{ background: {panel}; }}
QScrollArea#{SCROLL} {{ background: {panel}; border: none; }}
QFrame[skCard="true"] {{ background: {card}; border-radius: {r8}px;
    border: {p2}px solid {card}; }}

QPushButton {{ background: transparent; border: {b1}px solid {line};
    border-radius: {r6}px; padding: {p2}px {p6}px; color: {text2}; }}
QPushButton:hover {{ background: {hover}; color: {text}; }}
QPushButton:pressed {{ background: {field}; }}
QPushButton:disabled {{ color: {faint}; border-color: {hover}; }}
QPushButton[skRole="primary"] {{ background: {accent}; border: none;
    color: {on_accent}; font-weight: bold; }}
QPushButton[skRole="primary"]:hover {{ background: {accent_hover}; }}
QPushButton[skRole="primary"]:pressed {{ background: {accent}; }}
QPushButton[skRole="danger"] {{ color: {danger}; }}
QPushButton[skRole="danger"]:hover {{ background: {danger_tint}; }}
QPushButton[skRole="tool"] {{ background: {field}; border: none;
    padding: {p3}px; }}
QPushButton[skRole="tool"]:hover {{ background: {hover}; }}
QWidget[skRole="segments"] {{ background: {track}; border-radius: {r6}px;
    border: {b1}px solid {track_edge}; }}
QWidget[skRole="inset"] {{ background: {inset}; border: {b1}px solid {inset_line};
    border-radius: {r8}px; }}
QPushButton[skRole="segment"] {{ background: transparent; border: none;
    border-radius: {r4}px; padding: {p2}px {p6}px; color: {muted}; }}
QPushButton[skRole="segment"]:hover {{ color: {text}; }}
QPushButton[skRole="segment"]:checked {{ background: {thumb}; color: {text};
    font-weight: bold; }}
/*  picked, not applied (2026-10-29, the Connections card): the thumb stays
    what the scene IS, the pick is outlined in the accent. After the :checked
    rule - equal specificity, so the later one wins  */
QPushButton[skRole="segment"][skState="want"] {{ background: {accent_tint};
    border: {b1}px solid {accent}; color: {accent_text}; font-weight: bold; }}

QComboBox {{ background: {field}; border: none; border-radius: {r6}px;
    padding: {p1}px {p6}px; color: {text}; }}
QComboBox:hover {{ background: {field_hover}; }}
QComboBox QAbstractItemView {{ background: {card}; color: {text};
    border: {b1}px solid {line}; selection-background-color: {accent_tint};
    selection-color: {accent_text}; }}
QLineEdit {{ background: {field}; border: {b1}px solid {field};
    border-radius: {r6}px; padding: {p1}px {p6}px; color: {text};
    selection-background-color: {accent_tint}; }}
QLineEdit:focus {{ border: {b1}px solid {accent}; }}
QListWidget {{ background: {field}; border: none; border-radius: {r6}px;
    color: {text2}; padding: {p2}px; }}
QListWidget::item:selected {{ background: {accent_tint}; color: {accent_text}; }}
QListWidget::item:hover {{ background: {field_hover}; }}

QCheckBox {{ color: {text2}; spacing: {p6}px; }}
QCheckBox::indicator {{ width: {p13}px; height: {p13}px; border-radius: {r3}px;
    background: {field}; border: {b1}px solid {line}; }}
QCheckBox::indicator:checked {{ background: {accent}; border: {b1}px solid {accent}; }}
QCheckBox[skRole="chip"] {{ background: {field}; border-radius: {r10}px;
    padding: {p2}px {p8}px; color: {muted}; }}
QCheckBox[skRole="chip"]:hover {{ color: {text}; }}
QCheckBox[skRole="chip"]:checked {{ background: {accent_tint}; color: {accent_text}; }}
QCheckBox[skRole="chip"][skState="want"] {{ background: {accent_tint};
    border: {b1}px solid {accent}; color: {accent_text}; }}
QCheckBox[skRole="chip"]::indicator {{ width: 0px; height: 0px; border: none;
    background: transparent; margin: 0px; }}
QRadioButton {{ color: {text2}; }}
QSlider::groove:horizontal {{ height: {p4}px; background: {field};
    border-radius: {r2}px; }}
QSlider::sub-page:horizontal {{ background: {accent}; border-radius: {r2}px; }}
QSlider::handle:horizontal {{ background: {text}; width: {p12}px;
    height: {p12}px; margin: -{p4}px 0px; border-radius: {r6}px; }}

QPushButton[skRole="secondary"] {{ color: {text2}; }}
QLabel[skRole="status"] {{ color: {status_text}; padding: {p2}px {p2}px; }}
QLabel[skRole="note"] {{ color: {muted}; }}
QLabel[skRole="context"] {{ color: {muted}; }}
QLabel[skRole="subtitle"] {{ color: {muted}; font-size: {small}px; }}
QLabel[skRole="heading"] {{ color: {muted}; font-weight: bold;
    font-size: {caption}px; padding: {p8}px 0px {p3}px 0px;
    border-bottom: {b1}px solid {hover}; }}
QLabel[skRole="label"] {{ color: {muted}; font-weight: normal; }}
QLabel[skRole="dot"] {{ color: {faint}; }}
QPushButton[skRole="toolrow"] {{ background: transparent; border: none;
    border-radius: {r5}px; padding: {p2}px {p6}px; text-align: left;
    color: {text}; }}
QPushButton[skRole="toolrow"]:hover {{ background: {hover}; }}
QPushButton[skRole="toolrow"]:pressed {{ background: {field}; }}
QPushButton[skRole="toolrow"][skState="wait"] {{ background: {accent};
    color: {on_accent}; font-weight: bold; }}
QPushButton[skRole="toolrow"][skState="wait"]:hover {{ background: {accent_hover}; }}
QLabel[skRole="rowhint"] {{ color: {faint}; font-size: {small}px; }}
QPushButton[skState="wait"] QLabel[skRole="rowhint"] {{ color: {on_accent}; }}
QPushButton[skRole="subhead"] {{ background: transparent; border: none;
    border-top: {b1}px solid {line}; border-radius: 0px; padding: {p4}px {p2}px;
    text-align: left; color: {text}; font-weight: bold; }}
QPushButton[skRole="subhead"]:hover {{ color: {accent_text}; }}
QLabel[skRole="headhint"] {{ color: {faint}; font-size: {small}px; }}
QLabel[skRole="caption"] {{ color: {faint}; font-size: {small}px; }}
QWidget[skRole="grip"] {{ background: transparent; border-radius: {r3}px; }}
QWidget[skRole="grip"]:hover {{ background: {hover}; }}
QLabel[skRole="messageicon"] {{ background: transparent; }}

QScrollBar:vertical {{ background: transparent; width: {p8}px; margin: 0px; }}
QScrollBar::handle:vertical {{ background: {line}; border-radius: {r4}px;
    min-height: {p24}px; }}
QScrollBar:horizontal {{ background: transparent; height: {p8}px; margin: 0px; }}
QScrollBar::handle:horizontal {{ background: {line}; border-radius: {r4}px;
    min-width: {p24}px; }}
QScrollBar::add-line, QScrollBar::sub-line {{ width: 0px; height: 0px; }}
QScrollBar::add-page, QScrollBar::sub-page {{ background: transparent; }}
QToolTip {{ background: {card}; color: {text}; border: {b1}px solid {line};
    padding: {p4}px; }}
QMenu {{ background: {card}; color: {text}; border: {b1}px solid {line};
    padding: {p4}px; }}
QMenu::item {{ padding: {p4}px {p16}px; border-radius: {r4}px; }}
QMenu::item:selected {{ background: {accent_tint}; color: {accent_text}; }}
QMenu::separator {{ height: {b1}px; background: {line}; margin: {p4}px {p8}px; }}

QLabel[skRole="logo"] {{ background: {accent}; color: {on_accent};
    border-radius: {r5}px; font-weight: bold; }}
QLabel[skRole="hubtitle"] {{ color: {text}; font-weight: bold; }}
QToolButton[skRole="headbtn"] {{ background: transparent; border: none;
    border-radius: {r6}px; padding: {p2}px; }}
QToolButton[skRole="headbtn"]:hover {{ background: {card}; }}
QToolButton[skRole="headbtn"]:checked {{ background: {accent_tint}; }}
QToolButton[skRole="headbtn"]::menu-indicator {{ image: none; width: 0px; }}
QToolButton[skRole="version"] {{ background: {card}; border: none;
    border-radius: {r9}px; padding: {p2}px {p8}px; color: {muted};
    font-size: {small}px; }}
QToolButton[skRole="version"]:hover {{ background: {hover}; color: {text}; }}
QToolButton[skRole="version"][skState="ok"] {{ background: {ok_tint}; color: {ok}; }}
QToolButton[skRole="version"][skState="new"] {{ background: {accent_tint};
    color: {accent_text}; }}
QWidget[skRole="message"] {{ background: {status}; border-radius: {r6}px;
    border-left: {p3}px solid {line}; }}
QWidget[skRole="message"][skTone="ok"] {{ border-left: {p3}px solid {ok}; }}
QWidget[skRole="message"][skTone="wait"] {{ border-left: {p3}px solid {accent}; }}
QWidget[skRole="message"][skTone="no"] {{ border-left: {p3}px solid {danger}; }}
QLabel[skRole="messagetext"] {{ color: {status_text}; }}
QWidget[skRole="strip"] {{ background: {strip}; border-radius: {r7}px; }}
QWidget[skRole="rail"] {{ background: {strip}; border-radius: {r7}px; }}
QToolButton[skRole="jump"] {{ background: transparent; border: none;
    border-radius: {r5}px; padding: {p1}px; }}
QToolButton[skRole="jump"]:hover {{ background: {card}; }}
QLabel[skRole="grouplabel"] {{ color: {muted}; font-size: {small}px; }}
QLabel[skRole="cardtitle"] {{ color: {text}; font-weight: bold; }}
"""


#  The message line's tone (2026-10-16, the card rules): what a status says
#  read from its words, the writers unchanged. Plain when unsure - a refusal
#  in other words stays plain, never green.
_DONE_WORDS = ("added", "applied", "baked", "deleted", "done", "equipped",
               "exported", "imported", "installed", "keyed", "moved",
               "released", "removed", "retargeted", "saved", "sent",
               "switched", "unequipped", "updated", "up to date", "created",
               "connected", "opened", "snapshot")
_WAIT_WORDS = ("waiting", "press finish", "then finish")
_NO_WORDS = ("refused", "refuses", "cannot", "can't", "could not",
             "couldn't", "failed", "nothing changed", "not found", "error",
             "is locked", "no rig", "nothing was")


def tone(text):
    """"ok" / "wait" / "no" / "" for a status `text` (the message line's
    coloured edge). Pure."""
    low = (text or "").strip().lower()
    if not low:
        return ""
    if any(word in low for word in _NO_WORDS):
        return "no"
    if any(word in low for word in _WAIT_WORDS):
        return "wait"
    if any(low.startswith(word) for word in _DONE_WORDS):
        return "ok"
    return ""


#  Maya's shapes over the skin's rules (2026-12-23): the same selectors, later
#  in the sheet, so each wins over the rule it replaces.
_MAYA_SHEET = """
QFrame[skCard="true"] {{ background: {panel}; border: none; border-radius: 0px; }}
QWidget[skRole="cardhead"] {{ background: {header}; }}
QPushButton {{ background: {button}; border: none; color: {text}; }}
QPushButton:hover {{ background: {button_hover}; color: {text}; }}
QPushButton:pressed {{ background: {field}; }}
QPushButton:disabled {{ background: {card}; color: {faint}; }}
QPushButton[skRole="primary"] {{ background: {button}; color: {text};
    font-weight: normal; }}
QPushButton[skRole="primary"]:hover {{ background: {button_hover}; }}
QPushButton[skRole="primary"]:pressed {{ background: {field}; }}
QPushButton[skRole="danger"]:hover {{ background: {danger_tint}; }}
QPushButton[skRole="secondary"] {{ color: {text}; }}
QPushButton[skRole="tool"] {{ background: {button}; }}
QPushButton[skRole="tool"]:hover {{ background: {button_hover}; }}
QWidget[skRole="segments"] {{ background: transparent; border: none; }}
QPushButton[skRole="segment"] {{ background: {button}; color: {text}; }}
QPushButton[skRole="segment"]:hover {{ background: {button_hover}; }}
QPushButton[skRole="segment"]:checked {{ background: {accent}; color: {on_accent};
    font-weight: normal; }}
QPushButton[skRole="segment"][skState="want"] {{ background: {accent_tint};
    border: {b1}px solid {accent_text}; color: {text}; font-weight: normal; }}
QComboBox {{ background: {button}; }}
QComboBox:hover {{ background: {button_hover}; }}
QComboBox QAbstractItemView {{ background: {field};
    selection-background-color: {accent}; selection-color: {on_accent}; }}
QLineEdit {{ selection-background-color: {accent}; }}
QListWidget::item:selected {{ background: {accent}; color: {on_accent}; }}
QCheckBox::indicator, QCheckBox[skRole="chip"]::indicator {{ width: {p13}px;
    height: {p13}px; background: {field}; border: none; border-radius: {b1}px; }}
QCheckBox::indicator:checked, QCheckBox[skRole="chip"]::indicator:checked {{
    background: {field}; border: none; {tick} }}
QCheckBox[skRole="chip"] {{ background: transparent; border: none;
    padding: {b1}px 0px; spacing: {p3}px; color: {text2}; }}
QCheckBox[skRole="chip"]:checked {{ background: transparent; color: {text}; }}
QCheckBox[skRole="chip"][skState="want"] {{ background: {accent_tint};
    border: {b1}px solid {accent_text}; color: {text}; }}
QSlider::sub-page:horizontal {{ background: {field}; }}
QSlider::handle:horizontal {{ background: {handle}; width: {p8}px;
    height: {p13}px; margin: -{p5}px 0px; border-radius: {b1}px; }}
QLabel[skRole="heading"] {{ color: {text}; font-size: {plain}px;
    border-bottom: none; padding: {p7}px 0px {p3}px 0px; }}
QLabel[skRole="label"] {{ color: {text2}; }}
QPushButton[skRole="toolrow"] {{ background: {button}; }}
QPushButton[skRole="toolrow"]:hover {{ background: {button_hover}; }}
QPushButton[skRole="toolrow"]:pressed {{ background: {field}; }}
QPushButton[skRole="toolrow"][skState="wait"] {{ background: {accent};
    font-weight: normal; }}
QLabel[skRole="rowhint"] {{ color: {muted}; }}
QPushButton[skRole="subhead"] {{ background: {header}; border: none;
    border-radius: {r2}px; }}
QPushButton[skRole="subhead"]:hover {{ background: {button}; color: {text}; }}
QLabel[skRole="headhint"] {{ color: {muted}; }}
QScrollBar:vertical, QScrollBar:horizontal {{ background: {track}; }}
QScrollBar::handle:vertical, QScrollBar::handle:horizontal {{ background: {button};
    border-radius: 0px; }}
QMenu {{ background: {panel}; border-radius: 0px; padding: {b1}px; }}
QMenu::item:selected {{ background: {accent}; color: {on_accent}; }}
QWidget[skRole="message"] {{ border-radius: 0px; }}
QWidget[skRole="rail"] {{ border: none; border-right: {b1}px solid {track};
    border-radius: 0px; }}
QToolButton[skRole="jump"]:hover {{ background: {hover}; }}
QToolButton[skRole="headbtn"]:hover {{ background: {hover}; }}
"""


def stylesheet(scale=1.0, tokens=None, arrow=None, tick=None):
    """The hub's whole Qt stylesheet at display `scale`. `arrow` is a file
    (an SVG the Qt layer writes) drawn as every dropdown's arrow, `tick` the
    one a check box shows in Maya's look."""
    values = dict(TOKENS)
    values.update(tokens or {})
    values.update(ROOT=ROOT, CONTENT=CONTENT, VIEWPORT=VIEWPORT,
                  SCROLL=SCROLL)
    for n in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 16, 24):
        values["p%d" % n] = px(n, scale)
        values["r%d" % n] = px(corner(n), scale)
    values["b1"] = px(1, scale)
    values["small"] = px(9.5, scale)     # the UI font is ~10.7 logical
    #  a section's caption: spaced capitals read as large as the text at
    #  this size (2026-10-16, the card rules)
    values["caption"] = px(8.5, scale)
    sheet = _SHEET.format(**values).strip() + "\n"
    if maya_look():
        values.update(MAYA_FACES)
        values["plain"] = px(10.7, scale)
        values["tick"] = ("image: url({0});".format(tick.replace("\\", "/"))
                          if tick else "")
        sheet += _MAYA_SHEET.format(**values).strip() + "\n"
    if arrow:
        sheet += ("QComboBox::drop-down {{ border: none; width: {0}px; }}\n"
                  "QComboBox::down-arrow {{ image: url({1}); width: {2}px; "
                  "height: {2}px; }}\n").format(px(18, scale),
                                                arrow.replace("\\", "/"),
                                                px(11, scale))
    return sheet
