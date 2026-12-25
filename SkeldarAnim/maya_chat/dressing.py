"""Writing a dressed message (2026-12-25): the marks put round a selection by a key or from the
right button's menu, and the list of a group's members that comes up on @. The marks themselves
are markup.py's.
"""
from . import look, markup

_CLASSES = {}
MOST = 6                # names shown at once


def _w():
    from . import window
    return window


def marks():
    """[(label, token, the key as shown, Qt key, with Shift)]; every one with Ctrl."""
    K = _w()._q().QtCore.Qt
    return [(u"Жирный", "**", "Ctrl+B", K.Key_B, False),
            (u"Курсив", "__", "Ctrl+I", K.Key_I, False),
            (u"Зачёркнутый", "~~", "Ctrl+Shift+X", K.Key_X, True),
            (u"Код", "`", "Ctrl+Shift+M", K.Key_M, True),
            (u"Спойлер", "||", "Ctrl+Shift+P", K.Key_P, True)]


def token_of(event):
    """The mark a key press asks for, or None."""
    K = _w()._q().QtCore.Qt
    mods = event.modifiers()
    if not mods & K.ControlModifier or mods & K.AltModifier:
        return None
    shift = bool(mods & K.ShiftModifier)
    return next((token for _l, token, _s, key, sh in marks()
                 if event.key() == key and shift == sh), None)


def dress(composer, token):
    """The selection between the marks, or out of them; a block of code when it has several lines."""
    cur = composer.textCursor()
    if not cur.hasSelection():
        return False
    start, end = cur.selectionStart(), cur.selectionEnd()
    text = composer.toPlainText()
    if token == "`" and "\n" in text[start:end]:
        token = "```"
    new, a, b = markup.wrapped(text, start, end, token)
    #  only what differs is typed over, as one edit, so Ctrl+Z takes it back
    most = min(len(text), len(new))
    head = next((i for i in range(most) if text[i] != new[i]), most)
    tail = next((i for i in range(most - head) if text[-1 - i] != new[-1 - i]), most - head)
    cur.setPosition(head)
    cur.setPosition(len(text) - tail, cur.MoveMode.KeepAnchor)
    cur.insertText(new[head:len(new) - tail])
    cur.setPosition(a)
    cur.setPosition(b, cur.MoveMode.KeepAnchor)
    composer.setTextCursor(cur)
    return True


def fill_menu(composer, menu):
    """The marks on the right button's menu of the field."""
    menu.addSeparator()
    sub = menu.addMenu(u"Оформление")
    on = composer.textCursor().hasSelection()
    sub.setEnabled(on)
    for label, token, key, _k, _s in marks():
        act = sub.addAction(label + "\t" + key)
        act.triggered.connect(lambda *_a, t=token: dress(composer, t))
    return sub


# ------------------------------------------------------------------ @

def callable_members(chat, me_id, word):
    """Whom @word may mean in a group: the nick's beginning first, then the name's."""
    if (chat or {}).get("kind") != "group":
        return []
    word = word.lower()
    out = []
    for u in chat.get("members") or []:
        nick, name = (u.get("nick") or "").lower(), look.display_name(u).lower()
        if u.get("id") == me_id or not nick:
            continue
        if nick.startswith(word):
            out.append((0, name, u))
        elif any(w.startswith(word) for w in name.split()):
            out.append((1, name, u))
    return [u for _o, _n, u in sorted(out, key=lambda x: x[:2])]


def names_class():
    if "names" not in _CLASSES:
        W = _w()
        q = W._q()
        QtCore, QtGui, QtWidgets = q.QtCore, q.QtGui, q.QtWidgets

        class Names(QtWidgets.QWidget):
            """The members an @ may mean, over the field; it never takes the keyboard."""

            def __init__(self, win):
                super(Names, self).__init__(win.root)
                self.win = win
                self.people, self.at, self.spot = [], 0, None
                self.setObjectName("skeldarChatNames")
                self.setMouseTracking(True)
                self.setCursor(QtCore.Qt.PointingHandCursor)
                self.hide()

            def follow(self):
                """What stands before the cursor decides."""
                c = self.win.composer
                cur = c.textCursor()
                spot = None if cur.hasSelection() or not c.hasFocus() and not self.win.testing \
                    else markup.calling(c.toPlainText(), cur.position())
                chat = self.win.session.state.chats.get(self.win.chat)
                self.people = callable_members(chat, self.win.me_id(), spot[1])[:MOST] if spot else []
                self.spot, self.at = spot, 0
                if not self.people:
                    self.hide()
                    return
                px = self.win.px
                corner = self.win.field.mapTo(self.win.root, QtCore.QPoint(0, 0))
                h = len(self.people) * px(34) + px(8)
                self.setGeometry(corner.x(), corner.y() - h - px(6),
                                 min(px(280), self.win.field.width()), h)
                self.show()
                self.raise_()
                self.update()

            def key(self, event):
                """The arrows, Enter, Tab and Esc while it is up; True when taken."""
                if self.isHidden():
                    return False
                K = QtCore.Qt
                if event.key() in (K.Key_Up, K.Key_Down):
                    self.at = (self.at + (1 if event.key() == K.Key_Down else -1)) % len(self.people)
                    self.update()
                elif event.key() in (K.Key_Return, K.Key_Enter, K.Key_Tab):
                    self.take(self.at)
                elif event.key() == K.Key_Escape:
                    self.hide()
                else:
                    return False
                return True

            def take(self, i):
                cur = self.win.composer.textCursor()
                cur.setPosition(self.spot[0])
                cur.setPosition(self.spot[0] + 1 + len(self.spot[1]), cur.MoveMode.KeepAnchor)
                cur.insertText("@" + self.people[i]["nick"] + " ")
                self.win.composer.setTextCursor(cur)
                self.hide()

            def _row(self, event):
                pos = event.position() if hasattr(event, "position") else event.pos()
                i = int((pos.y() - self.win.px(4)) // self.win.px(34))
                return i if 0 <= i < len(self.people) else None

            def mouseMoveEvent(self, event):               # noqa: N802
                i = self._row(event)
                if i is not None and i != self.at:
                    self.at = i
                    self.update()

            def mousePressEvent(self, event):              # noqa: N802
                i = self._row(event)
                if i is not None and event.button() == QtCore.Qt.LeftButton:
                    self.take(i)

            def paintEvent(self, event):                   # noqa: N802
                px, s = self.win.px, self.win.scale
                p = QtGui.QPainter(self)
                try:
                    p.setRenderHint(QtGui.QPainter.Antialiasing)
                    p.setPen(QtGui.QPen(W._colour("line"), 1))
                    p.setBrush(W._colour("panel"))
                    p.drawRoundedRect(QtCore.QRectF(self.rect()).adjusted(.5, .5, -.5, -.5),
                                      px(8), px(8))
                    for i, u in enumerate(self.people):
                        r = QtCore.QRectF(px(4), px(4) + i * px(34), self.width() - px(8), px(34))
                        if i == self.at:
                            p.setPen(QtCore.Qt.NoPen)
                            p.setBrush(W._colour("card_active"))
                            p.drawRoundedRect(r, px(6), px(6))
                        side = px(24)
                        W.paint_avatar(p, QtCore.QRectF(r.left() + px(6), r.center().y() - side / 2.0,
                                                        side, side), u, s)
                        font = W._font(self.font(), px(11), True)
                        p.setFont(font)
                        p.setPen(W._colour("text"))
                        x = r.left() + px(38)
                        name = QtGui.QFontMetrics(font).elidedText(
                            look.display_name(u), QtCore.Qt.ElideRight, int(r.width() * 0.55))
                        p.drawText(QtCore.QRectF(x, r.top(), r.width(), r.height()),
                                   QtCore.Qt.AlignVCenter, name)
                        x += QtGui.QFontMetrics(font).horizontalAdvance(name) + px(8)
                        p.setFont(W._font(self.font(), px(10.5)))
                        p.setPen(W._colour("muted"))
                        p.drawText(QtCore.QRectF(x, r.top(), r.right() - x, r.height()),
                                   QtCore.Qt.AlignVCenter, "@" + u["nick"])
                finally:
                    p.end()

        _CLASSES["names"] = Names
    return _CLASSES["names"]


def press(win, item, href):
    """A press on a dressed piece of a message: a name opens the card, code is copied, a spoiler
    opens. False for a plain link."""
    kind, _colon, what = href.partition(":")
    if kind == "nick":
        user = next((u for u in win.feed.members() if u.get("nick") == what), None)
        if user:
            win.show_profile(user)
    elif kind == "code":
        win.copy_text(markup.pieces(item.text)[int(what)].text)
        win.say("Код скопирован")
    elif kind == "spoiler":
        win.feed.uncover(item, int(what))
    else:
        return False
    return True
