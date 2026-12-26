"""The microphone at the composer (2026-12-26). With nothing written the send button is a microphone:
held, it records until it is let go (off the button - thrown away); a short press records until the
next press. While it records a strip stands where the text was: a bin, how long, how loud."""
import time

import maya_hubqt as hubqt
import maya_hubstyle as hubstyle

from . import media

HELD_S = 0.4
_CLASSES = {}


def _w():
    from . import window
    return window


def _strip_class():
    if "strip" not in _CLASSES:
        q = _w()._q()
        QtCore, QtGui, QtWidgets = q.QtCore, q.QtGui, q.QtWidgets

        class Strip(QtWidgets.QWidget):
            def __init__(self, voice, parent=None):
                super(Strip, self).__init__(parent)
                self.voice = voice
                self.setObjectName("skeldarChatVoice")
                self.setFocusPolicy(QtCore.Qt.ClickFocus)
                self.setFixedHeight(hubstyle.px(34, voice.win.scale))
                self.hide()

            def bin_rect(self):
                h = self.height()
                return QtCore.QRectF(0, 0, h, h)

            def mousePressEvent(self, event):              # noqa: N802
                pos = event.position() if hasattr(event, "position") else QtCore.QPointF(event.pos())
                if self.bin_rect().contains(pos):
                    self.voice.cancel()

            def keyPressEvent(self, event):                # noqa: N802
                if event.key() == QtCore.Qt.Key_Escape:
                    self.voice.cancel()
                elif event.key() in (QtCore.Qt.Key_Return, QtCore.Qt.Key_Enter):
                    self.voice.send()
                else:
                    super(Strip, self).keyPressEvent(event)

            def paintEvent(self, event):                   # noqa: N802
                W = _w()
                rec, win = self.voice.rec, self.voice.win
                if rec is None:
                    return
                px = lambda n: hubstyle.px(n, win.scale)      # noqa: E731
                p = QtGui.QPainter(self)
                try:
                    p.setRenderHint(QtGui.QPainter.Antialiasing)
                    r = QtCore.QRectF(self.rect()).adjusted(0.5, 0.5, -0.5, -0.5)
                    p.setPen(QtGui.QPen(W._colour("track_edge"), 1))
                    p.setBrush(W._colour("field"))
                    p.drawRoundedRect(r, r.height() / 2, r.height() / 2)
                    side = px(17)
                    c = self.bin_rect().center()
                    pic = hubqt.pixmap("trash", hubstyle.TOKENS["danger"], side)
                    p.drawPixmap(QtCore.QRectF(c.x() - side / 2.0 + px(2), c.y() - side / 2.0, side, side),
                                 pic, QtCore.QRectF(pic.rect()))
                    x = self.height() + px(6)
                    p.setPen(QtCore.Qt.NoPen)
                    p.setBrush(W._colour("danger"))
                    p.drawEllipse(QtCore.QPointF(x + px(4), r.center().y()), px(4), px(4))
                    x += px(14)
                    p.setFont(W._font(self.font(), px(11.5), True))
                    p.setPen(W._colour("text"))
                    said = media.seconds_text(rec.seconds())
                    p.drawText(QtCore.QRectF(x, 0, px(60), self.height()), QtCore.Qt.AlignVCenter, said)
                    x += QtGui.QFontMetrics(p.font()).horizontalAdvance("00:00") + px(8)
                    p.setFont(W._font(self.font(), px(10)))
                    hint = u"Отпустите в стороне — отмена" if self.voice.held else u"Esc — отмена"
                    hw = QtGui.QFontMetrics(p.font()).horizontalAdvance(hint)
                    p.setPen(W._colour("muted"))
                    right = r.right() - px(14)
                    if right - hw > x + px(60):
                        p.drawText(QtCore.QRectF(right - hw, 0, hw + 1, self.height()),
                                   QtCore.Qt.AlignVCenter, hint)
                        right -= hw + px(12)
                    step = px(4)
                    count = max(0, int((right - x) // step))
                    p.setPen(QtCore.Qt.NoPen)
                    p.setBrush(W._colour("accent"))
                    last = self.voice.levels()[-count:] if count else []
                    for i, v in enumerate(last):
                        h = max(px(2), min(1.0, v) * (self.height() - px(12)))
                        p.drawRoundedRect(QtCore.QRectF(right - (len(last) - i) * step,
                                                        r.center().y() - h / 2.0, px(2), h), px(1), px(1))
                finally:
                    p.end()

        _CLASSES["strip"] = Strip
    return _CLASSES["strip"]


class Voice(object):
    """The recording of one window."""

    MAKE = staticmethod(lambda label: media.Recorder(label))       # tests put their own here

    def __init__(self, win):
        self.win = win
        self.rec = None
        self.held = False
        self._down = 0.0
        self._mine = False          # the press under way began (or ended) a recording: no click
        self._levels = []
        q = _w()._q()
        self.strip = _strip_class()(self)
        self.timer = q.QtCore.QTimer(self.strip)
        self.timer.setInterval(60)
        self.timer.timeout.connect(self._beat)

    def on(self):
        return self.rec is not None

    def levels(self):
        return self._levels

    def ready(self):
        """The button is a microphone: nothing is written, nothing is edited."""
        return not self.on() and not self.win.editing and not self.win.spot \
            and not self.win.composer.toPlainText().strip()

    def _beat(self):
        if self.rec is None:
            self.timer.stop()
            return
        got, self.rec.levels = self.rec.levels, []
        self._levels.append(max(got) if got else (self._levels[-1] * 0.8 if self._levels else 0.0))
        self.strip.update()
        if self.rec.seconds() >= media.LONGEST:
            self.send()

    # -------------------------------------------------------- the button
    def pressed(self):
        self._mine = False
        if self.on():
            self._mine = True
            self.send()
        elif self.ready() and self.win.chat:
            self._mine = True
            self.held = True
            self._down = time.monotonic()
            self.start()

    def released(self, inside):
        if not (self.on() and self.held):
            return
        self.held = False
        if time.monotonic() - self._down < HELD_S:
            self.strip.setFocus()
            self.strip.update()
            return                          # a short press: it goes on by itself
        if inside:
            self.send()
        else:
            self.cancel()

    def clicked(self):
        """True when the click was the microphone's, not a send."""
        mine, self._mine = self._mine, False
        return mine

    # -------------------------------------------------------- the recording
    def start(self):
        self.win.stop_playing()
        rec = self.MAKE(_w().get_var(media.MIC_LABEL_VAR) or "")
        try:
            why = rec.start()
        except Exception as exc:                             # noqa: BLE001
            why = str(exc)
        if why:
            self.held = False
            self.win.say(why)
            return False
        self.rec, self._levels = rec, []
        self.win.say("")
        self.win.field.hide()
        self.win.clip_button.hide()
        self.strip.show()
        self.timer.start()
        self.win._paint_send()
        return True

    def _over(self):
        rec, self.rec = self.rec, None
        self.held = False
        self.timer.stop()
        self.strip.hide()
        self.win.field.show()
        self.win.clip_button.show()
        self.win._paint_send()
        return rec

    def cancel(self):
        if self.rec is None:
            return False
        self._over().cancel()
        return True

    def send(self):
        if self.rec is None:
            return None
        rec = self._over()
        seconds = rec.seconds()
        samples = rec.stop()
        if seconds < media.SHORTEST or len(samples) < media.RATE * media.SHORTEST * 0.5:
            self.win.say(u"Слишком коротко: удерживайте микрофон, пока говорите")
            return None
        from . import files
        win = self.win
        cid = win._sent_file(lambda: files.send_voice(win.session, win.chat, samples, win.reply_to),
                             "voice")
        if cid:
            win.reply_to = win.quote = None
            win._paint_bar()
        return cid
