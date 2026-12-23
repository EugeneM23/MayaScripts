"""The hub in Maya's own look (2026-12-23, variant B), offscreen at 150 %, into hub_maya_look.png:
the rail with the Tools card docked, the same card in the edge rail, and Animation Setup's real
portrait grid under stand-in controls. The Tools card is its real builder's calls (render_tools_card).

    $env:QT_QPA_PLATFORM='offscreen'; mayapy docs/superpowers/plans/render_hub_maya_look.py
"""

import os
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import render_tools_card as tools                       # noqa: E402  (sets the paths up)
from PySide6 import QtGui, QtWidgets                    # noqa: E402

import maya_hub as hub                                  # noqa: E402
import maya_hubqt as hubqt                              # noqa: E402
import maya_hubstyle as hubstyle                        # noqa: E402

SCALE, W, H = tools.SCALE, 560, 1330


def setup_card(layout, controls):
    """Stand-ins for Animation Setup's controls, marked as its builder marks them."""
    s = lambda n: hubstyle.px(n, SCALE)                 # noqa: E731

    def add(widget, name, role, icon=None, box=layout, is_layout=False):
        widget.setObjectName(name)
        controls[name] = widget
        box.addWidget(widget)
        box.addSpacing(s(3)) if box is layout else None
        if role:
            hubstyle.mark(name, role, icon, layout=is_layout)
        return widget

    def row(name, role, words, on=0):
        host = QtWidgets.QWidget()
        inner = QtWidgets.QHBoxLayout(host)
        inner.setContentsMargins(0, 0, 0, 0)
        add(host, name, role, is_layout=True)
        for i, (word, kind, icon) in enumerate(words):
            b = QtWidgets.QPushButton(word)
            if kind == "segment":
                b.setCheckable(True)
                b.setChecked(i == on)
            add(b, "%s_%d" % (name, i), kind, icon, inner)

    add(QtWidgets.QLabel("Character"), "h1", "heading")
    row("kind", "segments", [("Rig", "segment", None), ("Skeleton", "segment", None)])
    import maya_chargrid
    grid = maya_chargrid.make_grid(types.SimpleNamespace(scale=lambda: SCALE), kind="rig", selected="Manny")
    grid.setFixedHeight(int(grid.height_for(W - s(50))))
    layout.addWidget(grid)
    layout.addSpacing(s(3))
    row("acts", "fill", [("Add Manny rig", "primary", "plus"), ("Camera", "secondary", "camera"),
                         ("Delete", "danger", "trash")])
    add(QtWidgets.QLabel("Animation"), "h2", "heading")
    row("src", "segments", [("Unreal", "segment", None), ("Unity", "segment", None),
                            ("Folder", "segment", None)])
    combo = QtWidgets.QComboBox()
    combo.addItem("Atone (5.8)")
    add(combo, "proj", None)
    search = QtWidgets.QLineEdit()
    search.setPlaceholderText("search name or folder")
    add(search, "find", None)
    clips = QtWidgets.QListWidget()
    clips.addItems(["AS_Longsword_Attack_Right_3P", "AS_Longsword_Idle_3P", "AS_Dagger_Idle_01",
                    "AS_Creep_Jog_B_Loop"])
    clips.setCurrentRow(0)
    clips.setFixedHeight(s(100))
    add(clips, "clips", None)
    row("onto", "segments", [("Selected rig", "segment", None), ("A new rig", "segment", None)])
    for name, text, role in (("tl", "Set the timeline to the clip", None),
                             ("w", "World", "chip")):
        box = QtWidgets.QCheckBox(text)
        box.setChecked(True)
        add(box, name, role)
    slider = QtWidgets.QSlider(hubqt.qt().QtCore.Qt.Horizontal)
    slider.setValue(40)
    add(slider, "sl", None)
    add(QtWidgets.QPushButton("Import AS_Longsword_Attack_Right_3P"), "imp", "primary", "download")


def render(shown, windowed):
    controls = {}
    saved = (hubqt.find, hubqt.path_of)
    hubqt.find = lambda name, layout=False: controls.get(name)
    hubqt.path_of = lambda obj: obj.objectName()
    host = QtWidgets.QWidget()
    QtWidgets.QVBoxLayout(host).setContentsMargins(0, 0, 0, 0)
    try:
        skin = hubqt.Skin(host, scale=SCALE, callbacks={}, layout="rail", windowed=windowed)
        for sec in hub.card_sections():
            grp = hubstyle.group(sec.group)
            skin.add_jump(sec.key, sec.label, sec.icon, grp.colour, group=sec.group)
        sec = hub.section(shown)
        grp = hubstyle.group(sec.group)
        card = skin.add_card(sec.key, sec.label, sec.icon, grp.colour, grp.chip, collapsible=False)
        if shown == "tools":
            fake, marks, lit = tools._built(True)
            tools._replay(fake, card.body_layout, controls)
            for name, state in lit:
                hubqt.set_state(name, state)
        else:
            hubstyle.take_marks()
            setup_card(card.body_layout, controls)
            marks = hubstyle.take_marks()
        hubqt.apply_marks(marks, card, SCALE)
        skin.finish(hubstyle.stylesheet(SCALE, arrow=hub._arrow(hubqt), tick=hub._tick(hubqt)))
        skin.show_card(shown)
        skin.say("Knot added on Manny_Rig:FKWrist_R", source=None)
        host.resize(W, H)
        host.show()
        for _ in range(5):
            QtWidgets.QApplication.processEvents()
        return host.grab()
    finally:
        hubqt.find, hubqt.path_of = saved


def main():
    app = QtWidgets.QApplication.instance() or QtWidgets.QApplication([])
    font_id = QtGui.QFontDatabase.addApplicationFont(r"C:\Windows\Fonts\segoeui.ttf")
    font = QtGui.QFont(QtGui.QFontDatabase.applicationFontFamilies(font_id)[0])
    font.setPixelSize(16)
    app.setFont(font)
    hubstyle.set_look(hubstyle.MAYA_LOOK)
    pictures = [render("tools", False), render("characters", False), render("tools", True)]
    sheet = QtGui.QImage((W + 24) * 3 - 24, H, QtGui.QImage.Format_ARGB32)
    sheet.fill(QtGui.QColor("#6f7f8f"))                  # a viewport behind the edge rail
    painter = QtGui.QPainter(sheet)
    for i, picture in enumerate(pictures):
        painter.drawPixmap(i * (W + 24), 0, picture)
    painter.end()
    path = os.path.join(HERE, "hub_maya_look.png")
    sheet.save(path)
    print(path)


if __name__ == "__main__":
    main()
