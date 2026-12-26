"""chat_media.png: an album, a video, voice messages and the recording strip, offscreen at 150 %."""
import math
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
from maya_chat import thumbs                                 # noqa: E402

M.app = lambda: app
t = M.Window("setUp")
t.setUp()
win, ses, cache = t.win, t.ses, t.t.cache


def scene(w, h, hue):
    im = QtGui.QImage(w, h, QtGui.QImage.Format_RGB32)
    p = QtGui.QPainter(im)
    g = QtGui.QLinearGradient(0, 0, 0, h)
    g.setColorAt(0, QtGui.QColor.fromHsv(hue, 120, 210))
    g.setColorAt(1, QtGui.QColor.fromHsv((hue + 30) % 360, 160, 80))
    p.fillRect(im.rect(), g)
    p.setBrush(QtGui.QColor(255, 255, 255, 60))
    p.setPen(QtCore.Qt.NoPen)
    p.drawEllipse(QtCore.QPointF(w * 0.7, h * 0.35), h * 0.15, h * 0.15)
    p.end()
    return im


for key, size, hue in (("b1", (640, 360), 20), ("b2", (360, 640), 200), ("b3", (500, 500), 120), ("w", (640, 360), 280)):
    fid = key * 8 if key != "w" else "w" * 16
    cache.put(fid, 1, thumbs.jpeg(scene(size[0], size[1], hue)))
for ms in ses.state.messages.values():
    for m in ms:
        f = m.get("file")
        if f and f["id"][0] in "bw":
            f["thumb_v"] = 1
        if f and f["kind"] == "voice":
            f["media"]["wave"] = [int(4 + 26 * abs(math.sin(i * 0.37) * math.cos(i * 0.11))) for i in range(64)]
ses.state.messages["dm"] = [m for m in ses.state.messages["dm"] if m["id"] not in ("ma", "mp")]
win.destroy()
from maya_chat import window as W                            # noqa: E402
win = W.ChatWindow(ses, scale=1.5)
win.root.resize(1180, 1250)
win.root.show()
win.open_chat("dm")
win.voice.MAKE = M.Fake
win.voice.start()
win.voice._levels = [abs(math.sin(i * 0.5)) * 0.9 for i in range(90)]
for _i in range(5):
    app.processEvents()
win.to_bottom()
image = QtGui.QImage(win.root.size(), QtGui.QImage.Format_ARGB32)
image.fill(QtGui.QColor("#1b1c1f"))
win.root.render(image)
print(image.save(os.path.join(HERE, "chat_media.png")))
win.destroy()
os._exit(0)
