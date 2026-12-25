"""The chat's search, my own chat and the dressed text, drawn offscreen at 150 %:
mayapy render_chat_finding.py [out folder]."""
import os
import sys

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
sys.path[:0] = [ROOT, os.path.join(ROOT, "SkeldarAnim")]
from PySide6 import QtGui, QtWidgets                          # noqa: E402

app = QtWidgets.QApplication.instance() or QtWidgets.QApplication([])
for name in ("segoeui", "segoeuib", "segoeuii", "seguisb", "consola", "consolab"):
    QtGui.QFontDatabase.addApplicationFont("C:/Windows/Fonts/%s.ttf" % name)
app.setFont(QtGui.QFont("Segoe UI", 9))
from tests import test_chat_finding as T                      # noqa: E402
from tests.test_chat_window import NOW, msg                   # noqa: E402

out = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.abspath(__file__))
case = T.Dressed("test_the_marks_are_drawn")
case.setUp()
win, st = case.win, case.session.state
win.destroy()
win = case.win = T.W.ChatWindow(case.session, scale=1.5)
win.testing = True
win.root.resize(1290, 900)
case.group("x")
texts = [("bob", "@myself глянь **захват** в 3 кадре, там __кисть__ ~~вывернута~~ уже почти"),
         ("me", "Поправил 👍 `FKWrist_R.rotateZ` = 12, ссылка https://atone.gg/shot_10"),
         ("ann", "Скрипт, если что:\n```\nfor c in cmds.ls(sl=True):\n    cmds.setAttr(c + '.rz', 12)\n```\nзапускать на рестах"),
         ("bob", "А в конце ||героя убивают|| — @ann не читай")]
st.messages["g"] = [msg("g%d" % i, i + 1, frm=f, chat="g", text=t, at=NOW - 60000 * (9 - i))
                    for i, (f, t) in enumerate(texts)]
st.chats["g"].update(last=st.messages["g"][-1], unread=0)
st.chats["dm2"].update(unread=12, mentions=2)
case.session.open_saved()
st.messages["saved_me"] = [dict(msg("s1", 1, frm="me", chat="saved_me", text="Реф: **прыжок** с кинжалом"),
                                fwd={"id": "bob", "name": "Bob"})]
st.chats["saved_me"]["last"] = st.messages["saved_me"][0]
case.session.answers = [([st.messages["g"][0], msg("o1", 1, frm="ann", chat="dm2", at=NOW - 9 * 10 ** 8,
                          text="Когда вернёшься, посмотри ещё раз на **захват** меча, левая рука проскальзывает")], 7, True)]
win.open_chat("g")


def shot(name):
    for _i in range(4):
        app.processEvents()
    win.root.grab().save(os.path.join(out, name))


win.composer.setPlainText("Готово, @")
win.composer.moveCursor(QtGui.QTextCursor.End)
win.names.follow()
shot("chat_dressed.png")
win.names.hide()
win.composer.clear()
win.search.setText("захват")
win.finder.list.go()
win.go_to(st.messages["g"][0])
shot("chat_found.png")
win.search.clear()
win.finder.open()
case.session.answers = [([st.messages["g"][2], st.messages["g"][0]], 2, False)]
win.finder.field.setText("за")
win.finder.chat.go()
shot("chat_found_in_one.png")
win.open_saved()
shot("chat_saved.png")
case.tearDown()
os._exit(0)
