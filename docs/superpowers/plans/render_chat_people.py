"""chat_people.png: a group's page, a group where only admins write, Settings with a status; offscreen at 150 %."""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
os.environ["QT_QPA_PLATFORM"] = "offscreen"
sys.path[:0] = [os.path.join(REPO, "SkeldarAnim"), REPO]
from PySide6 import QtCore, QtGui, QtWidgets                # noqa: E402

app = QtWidgets.QApplication([])
for f in ("segoeui.ttf", "segoeuib.ttf", "seguiemj.ttf"):
    QtGui.QFontDatabase.addApplicationFont("C:/Windows/Fonts/" + f)
app.setFont(QtGui.QFont("Segoe UI", 9))
from tests import test_chat_people as P                      # noqa: E402
from tests import test_chat_window as T                      # noqa: E402
from maya_chat import people, window as W                    # noqa: E402

T.BOB.update(name="Олег Бондарь", nick="oleg", status={"emoji": "🎯", "text": "В работе", "until": 0})
T.ANN.update(name="Нина", nick="nina", status={"emoji": "🌴", "text": "", "until": 0})
T.ME.update(name="Женя", nick="zhenya")


def shot(admin, pane):
    ses = T.FakeSession()
    ses.server = "https://chat"
    ses.read_people()
    ses.state.me["status"] = {"emoji": "🍽", "text": "На обеде", "until": 0}
    g = P.group(admin, ("bob",) if admin == "me" else ("ann",), about="Удары, комбо и всё про мечи",
                rights=dict(people.RIGHTS, write=admin == "me", add=admin == "me"))
    ses.state.chats["g_1"] = g
    ses.state.messages["g_1"] = [T.msg("a", 1, chat="g_1", text="Комбо готово, смотрите"),
                                 T.msg("b", 2, "me", "g_1", "Беру в работу"),
                                 T.msg("c", 3, chat="g_1", text="Заходите: https://chat/join/" + P.CODE)]
    win = W.ChatWindow(ses, scale=1.5)
    win.root.resize(1050, 1080)
    win.root.show()
    win.open_chat("g_1")
    if pane:
        win.show_pane(pane)
    for _i in range(5):
        app.processEvents()
    pic = win.root.grab().toImage()
    win.destroy()
    return pic


pics = [shot("me", "members"), shot("bob", None), shot("me", "settings")]
out = QtGui.QImage(sum(p.width() for p in pics) + 40, pics[0].height(), QtGui.QImage.Format_RGB32)
out.fill(QtGui.QColor("#0c0c0d"))
p, x = QtGui.QPainter(out), 0
for pic in pics:
    p.drawImage(x, 0, pic)
    x += pic.width() + 20
p.end()
out.save(os.path.join(HERE, "chat_people.png"))
