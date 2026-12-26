"""chat_spots.png: messages that point at a frame, and one about to go, offscreen at 150 %."""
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
from tests import test_chat_media as M                       # noqa: E402
from tests import test_chat_spots as T                       # noqa: E402
from maya_chat import thumbs                                 # noqa: E402

M.app = T.app = lambda: app
t = T.Window("setUp")
t.setUp()
win, ses, V = t.win, t.ses, t.t.T
im = QtGui.QImage(640, 360, QtGui.QImage.Format_RGB32)
p = QtGui.QPainter(im)
g = QtGui.QLinearGradient(0, 0, 0, 360)
g.setColorAt(0, QtGui.QColor("#5b7391"))
g.setColorAt(1, QtGui.QColor("#2b3440"))
p.fillRect(im.rect(), g)
p.end()
t.t.cache.put("s" * 16, 1, thumbs.jpeg(im))
rows = [m for m in ses.state.messages["dm"] if m["id"] in ("s1", "s2")]
rows[0]["file"]["thumb_v"], rows[0]["file"]["media"] = 1, {"size": [640, 360]}
me = (ses.state.me or {}).get("id")
rows += [dict(V.msg("s3", 22, text=u"И тут посмотри, кисть догоняет рукоять"), spot=T.UE, from_id=me),
         dict(V.msg("s4", 23, text=""), spot=T.SPOT, from_id=me, file=dict(rows[0]["file"]))]
ses.state.messages["dm"] = rows
win.destroy()
from maya_chat import window as W                            # noqa: E402
win = W.ChatWindow(ses, scale=1.5)
win.root.resize(1180, 1250)
win.root.show()
win.open_chat("dm")
t.win = win
t.take(im)
win.composer.setPlainText(u"а здесь стопа скользит")
for _i in range(5):
    app.processEvents()
win.to_bottom()
image = QtGui.QImage(win.root.size(), QtGui.QImage.Format_ARGB32)
image.fill(QtGui.QColor("#1b1c1f"))
win.root.render(image)
print(image.save(os.path.join(HERE, "chat_spots.png")))
sys.stdout.flush()
win.destroy()
os._exit(0)
