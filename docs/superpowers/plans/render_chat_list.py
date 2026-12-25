"""The list of chats offscreen at 150 % (2026-12-25): the archive's row, pinned, muted, a draft, a mark,
folders as tabs; the archive opened. Writes chat_list.png beside this file.

    mayapy docs/superpowers/plans/render_chat_list.py
"""
import copy
import os
import render_chat_look_a as A
from PySide6 import QtGui, QtWidgets

W, SCALE = A.W, A.SCALE


def main():
    ses = A.scene()
    chats = ses.state.chats
    keys = list(chats)
    for c in chats.values():
        c["prefs"] = {"pin": 0, "mute": 0, "archived": False, "unread": False}
    old = copy.deepcopy(chats[keys[-1]])
    old.update(id="old", kind="group", name="Старый проект", unread=2)
    old["prefs"]["archived"] = True
    chats["old"] = old
    chats[keys[-1]]["prefs"].update(mute=-1)
    chats[keys[-1]]["unread"] = 4
    chats[keys[1]]["prefs"].update(pin=5)
    chats[keys[1]]["unread"] = 0
    if len(keys) > 2:
        chats[keys[2]]["draft"] = {"text": "Захват поправлю, но", "at": 1}
        chats[keys[2]]["prefs"]["unread"] = True
        chats[keys[2]]["unread"] = 0
    ses.state.folders = [{"id": "f1", "name": "Бой", "chats": keys[:2]},
                         {"id": "f2", "name": "Аутсорс", "chats": []}]
    setattr(A.sys, A.avatars._ATTR, A.avatars.Cache(A.tempfile.mkdtemp(), lambda: None))
    win = W.ChatWindow(ses, scale=SCALE)
    win.root.resize(int(760 * SCALE), int(560 * SCALE))
    win.root.show()
    win.open_chat("dm")
    shots = []
    for step in (lambda: win.set_tab("all"), lambda: win.show_archive(True), lambda: win.set_tab("f:f1")):
        step()
        A.settle(win)
        QtWidgets.QApplication.processEvents()
        shots.append(win.left.grab().toImage())
    out = QtGui.QImage(sum(s.width() + 16 for s in shots) + 16, shots[0].height() + 32, QtGui.QImage.Format_ARGB32)
    out.fill(QtGui.QColor("#0c0d0e"))
    p = QtGui.QPainter(out)
    x = 16
    for s in shots:
        p.drawImage(x, 16, s)
        x += s.width() + 16
    p.end()
    path = os.path.join(A.HERE, "chat_list.png")
    out.save(path)
    print("wrote", path)
    win.destroy()


if __name__ == "__main__":
    main()
