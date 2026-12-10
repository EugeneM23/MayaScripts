"""The Run Builder card: the selected looping run rebuilt from knobs, keyed back onto its skeleton.

A released slider re-keys the skeleton the card works on (the selection's, else the last one built); Apply
does the same; Restore gives the kept keys back; Take keys again forgets them and keeps what the skeleton
carries now (after Walk Builder re-keyed it).
"""

from . import model

OPTION = "skeldarRun_"
HUB_SECTION = "runbuilder"
SUBTITLE = "skeldarRunSubtitle"
STATUS = "skeldarRunStatus"
APPLY_BTN = "skeldarRunApply"
RESTORE_BTN = "skeldarRunRestore"
TAKE_BTN = "skeldarRunTake"
RESET_BTN = "skeldarRunReset"
JOB = {}

GROUPS = (
    ("Flight", (
        ("air_time", "Air time, x", 0.01, "How long both feet stay off the ground: the flight's own time slowed"),
        ("jump_time", "Jump time, x", 0.01, "The whole jump - the push, the flight, the landing - slowed or sped"),
        ("jump_height", "Jump height, cm", 0.1, "The body lifted over the jump; planted feet stay planted"),
        ("jump_length", "Jump length, x", 0.01, "The feet in the air spread further fore and aft of the pelvis"),
    )),
    ("Landing", (
        ("dip", "Pelvis dip, cm", 0.1, "The pelvis sinks further after each landing (negative: less)"),
        ("dip_time", "Dip length, fr", 0.1, "How many frames the dip takes to come back"),
    )),
    ("Left fingers", (
        ("fingers_l", "Strength, x", 0.01, "The left fingers' own motion: 0 still, 1 the clip's, 2 twice as much"),
        ("fingers_random", "Random", 0.01, "Each stride its own finger strength, at random"),
    )),
    ("Loop", (
        ("strides", "Strides", 1.0, "How many strides the loop runs (0: as many as the clip has)"),
        ("variation", "Variation", 0.01, "Every stride a little different - timing, arms, spine, pelvis, feet. "
                                         "0 none, 1 broken"),
        ("seed", "Seed", 1.0, "Another set of random strides"),
    )),
)


def _cmds():
    import maya.cmds as cmds
    return cmds


def _control(name):
    return OPTION + name + "Slider"


def _stored(name, default):
    cmds = _cmds()
    key = OPTION + name
    return cmds.optionVar(q=key) if cmds.optionVar(exists=key) else default


def values():
    cmds = _cmds()
    out = {}
    for name, default in model.DEFAULTS:
        if cmds.floatSliderGrp(_control(name), exists=True):
            value = cmds.floatSliderGrp(_control(name), q=True, value=True)
            cmds.optionVar(floatValue=(OPTION + name, value))
        else:
            value = _stored(name, default)
        out[name] = float(value)
    return out


def _say(message):
    cmds = _cmds()
    if cmds.text(STATUS, exists=True):
        cmds.text(STATUS, e=True, label=message)
    try:
        import maya_hub
        maya_hub.say(message, "ok")
    except Exception:                                       # noqa: BLE001
        pass
    print("Run Builder: " + message)
    return message


def _targets():
    from . import scene
    tops = scene.selected_tops()
    if tops:
        return tops
    last = getattr(scene._state(), "get")("last")
    if last and _cmds().objExists(last):
        return [last]
    return []


def _press(run):
    from . import scene
    try:
        return _say(run())
    except scene.Refusal as error:
        return _say(str(error))


def press_apply(*_):
    def run():
        from . import scene
        tops = _targets()
        if not tops:
            return "Select a skeleton carrying a looping run (in place)."
        k = values()
        lines = []
        for root in tops:
            lines.append(scene.apply(root, k))
            scene._state()["last"] = root
        refresh()
        return "\n".join(lines)
    return _press(run)


def slider_changed(*_):
    from . import scene
    tops = [t for t in _targets() if scene.has_source(t)]
    if not tops:
        values()
        return _say("Set for the next Apply.")
    return press_apply()


def press_restore(*_):
    def run():
        from . import scene
        tops = [t for t in _targets() if scene.has_source(t)]
        if not tops:
            return "Select a skeleton Run Builder built."
        out = [scene.restore(t) for t in tops]
        refresh()
        return "\n".join(out)
    return _press(run)


def press_take(*_):
    def run():
        from . import scene
        tops = scene.selected_tops()
        if not tops:
            return "Select the skeleton whose keys to take."
        out = [scene.take_again(t) for t in tops]
        refresh()
        return "\n".join(out)
    return _press(run)


def press_reset(*_):
    cmds = _cmds()
    for name, default in model.DEFAULTS:
        cmds.optionVar(floatValue=(OPTION + name, default))
        if cmds.floatSliderGrp(_control(name), exists=True):
            cmds.floatSliderGrp(_control(name), e=True, value=default)
    return slider_changed()


def refresh(*_):
    from . import scene
    cmds = _cmds()
    if not cmds.text(SUBTITLE, exists=True):
        return
    tops = scene.selected_tops()
    if tops:
        root = tops[0]
        state = "built - its own keys kept" if scene.has_source(root) else "not built yet"
        text = "%s: %s" % (scene.label(root), state)
    else:
        built = scene.built()
        text = ("Built: " + ", ".join(scene.label(b) for b in built)) if built else \
            "Select a skeleton carrying a looping run (in place)"
    cmds.text(SUBTITLE, e=True, label=text)


def _button(name, label, role, icon, tip, press):
    import maya_hubstyle as hubstyle
    return hubstyle.mark(_cmds().button(name, label=label, annotation=tip,
                                        height=hubstyle.height("button", 28),
                                        command=lambda *_: press()), role, icon)


def build_panel():
    import maya_hubstyle as hubstyle
    cmds = _cmds()
    column = cmds.columnLayout(adjustableColumn=True, rowSpacing=hubstyle.row_spacing(4),
                               columnOffset=("both", hubstyle.pick(0, 8)))
    hubstyle.mark(cmds.text(SUBTITLE, label="", align="left"), "subtitle")
    defaults = dict(model.DEFAULTS)
    for heading, rows in GROUPS:
        hubstyle.mark(cmds.text(label=heading, align="left"), "heading")
        for name, label, step, tip in rows:
            low, high = model.RANGES[name]
            integer = name in ("strides", "seed")
            cmds.floatSliderGrp(_control(name), label=label, field=True, minValue=low, maxValue=high,
                                fieldMinValue=low, fieldMaxValue=high, step=step,
                                precision=0 if integer else 2,
                                value=float(_stored(name, defaults[name])),
                                columnWidth3=hubstyle.pick((100, 46, 110), (100, 50, 150)), adjustableColumn=3,
                                height=hubstyle.height("small", 22), annotation=tip,
                                changeCommand=slider_changed)
    cmds.rowLayout(numberOfColumns=2, adjustableColumn=1, columnAttach=[(1, "both", 0), (2, "both", 4)])
    _button(APPLY_BTN, "Apply", "primary", "run", "The selected run rebuilt with these knobs", press_apply)
    _button(RESET_BTN, "Reset", "secondary", "refresh", "Every knob back to the clip's own", press_reset)
    cmds.setParent("..")
    cmds.rowLayout(numberOfColumns=2, adjustableColumn=1, columnAttach=[(1, "both", 0), (2, "both", 4)])
    _button(RESTORE_BTN, "Restore keys", "secondary", "arrow-back-up",
            "The skeleton's own keys back, as they were before Run Builder", press_restore)
    _button(TAKE_BTN, "Take keys again", "secondary", "download",
            "Forget the kept keys and keep what the skeleton carries now (after Walk Builder re-keyed it)",
            press_take)
    cmds.setParent("..")
    hubstyle.mark(cmds.text(STATUS, label="", align="left", wordWrap=True, height=54), "status")
    cmds.setParent("..")
    start()
    refresh()
    return column


def _card_key():
    import maya_hubcopy as hubcopy
    scope = hubcopy.current()
    return "" if scope is None else scope.tag


def start():
    import maya_hubcopy as hubcopy
    import maya_hubqt
    cmds = _cmds()
    standing = set(scope.tag for scope in hubcopy.live())
    for key in [k for k in JOB if k and k not in standing]:
        del JOB[key]
    old = JOB.pop(_card_key(), None)
    if old is not None:
        try:
            if cmds.scriptJob(exists=old):
                cmds.scriptJob(kill=old, force=True)
        except Exception:                                    # noqa: BLE001
            pass
    JOB[_card_key()] = cmds.scriptJob(event=["SelectionChanged", maya_hubqt.seen_only(STATUS, refresh)],
                                      parent=STATUS)


def is_open():
    return bool(_cmds().text(STATUS, exists=True))


def show_window():
    import maya_hub
    return maya_hub.show(HUB_SECTION)
