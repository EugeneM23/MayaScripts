"""Several messages at once in the chat window offscreen at 150 % (2026-12-25): the pinned bar with
forwarded and quoted messages, the picked ones, the Forward pane, the part of a message. Writes
chat_several.png beside this file.

    mayapy docs/superpowers/plans/render_chat_several.py
"""
import os
import render_chat_look_a as A
from PySide6 import QtCore, QtGui, QtWidgets
from maya_chat import several

W, SCALE = A.W, A.SCALE


def main():
    ses = A.scene()
    dm = ses.state.messages["dm"]
    dm[4]["fwd"] = {"id": "zoe", "name": "Зоя"}
    dm[3]["fwd"] = {"id": "max", "name": "Макс"}
    dm[5]["quote"] = "надо поправить захват"
    ses.state.chats["dm"]["pins"] = [dm[0], dm[3], dm[4]]
    setattr(A.sys, A.avatars._ATTR, A.avatars.Cache(A.tempfile.mkdtemp(), lambda: None))
    win = W.ChatWindow(ses, scale=SCALE)
    win.root.resize(int(760 * SCALE), int(560 * SCALE))
    win.root.show()
    win.open_chat("dm")
    A.settle(win)
    shots = [win.root.grab().toImage()]
    win.feed.set_picks({"b7", "b8", "b11"})
    A.settle(win)
    QtWidgets.QApplication.processEvents()
    shots.append(win.root.grab().toImage())
    win.forward(win.chosen_messages())
    win.forward_to = {"g"}
    A.settle(win)
    QtWidgets.QApplication.processEvents()
    shots.append(win.root.grab().toImage())
    win.open_chat("dm")
    panel = several.quote_part(win, dm[4], QtCore.QPoint(20, 20))
    edit = panel.findChild(QtWidgets.QPlainTextEdit)
    c = edit.textCursor()
    c.setPosition(26)
    c.setPosition(47, QtGui.QTextCursor.KeepAnchor)
    edit.setTextCursor(c)
    shots.append(panel.grab().toImage())
    pad = 16
    w = max(shots[0].width() * 2 + pad * 3, 10)
    h = shots[0].height() * 2 + pad * 3
    out = QtGui.QImage(w, h, QtGui.QImage.Format_ARGB32)
    out.fill(QtGui.QColor("#0c0d0e"))
    p = QtGui.QPainter(out)
    for i, img in enumerate(shots):
        p.drawImage(pad + (i % 2) * (shots[0].width() + pad),
                    pad + (i // 2) * (shots[0].height() + pad), img)
    p.end()
    path = os.path.join(A.HERE, "chat_several.png")
    out.save(path)
    print("wrote", path)
    win.destroy()


if __name__ == "__main__":
    main()
