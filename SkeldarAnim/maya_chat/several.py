"""Several messages at once, as in Telegram (2026-12-25): the bar over the picked ones, the pinned
bar, the Forward pane, the quote of a part, the delete menu. The window (window.py) holds them;
what the feed picks is `feed.picks`.
"""
import maya_hubqt as hubqt
import maya_hubstyle as hubstyle

from . import look, markup

_CLASSES = {}


def _w():
    from . import window
    return window


# ------------------------------------------------------------------ the bar over the picked

def picks_head(win):
    """In the header's place while messages are picked: how many, Forward, Copy, Delete."""
    W = _w()
    w = W._q().QtWidgets
    px = win.px
    bar = w.QFrame()
    bar.setObjectName("skeldarChatPicksHead")
    bar.setFixedHeight(px(50))
    lay = w.QHBoxLayout(bar)
    lay.setContentsMargins(px(10), 0, px(8), 0)
    lay.setSpacing(px(6))
    off = W._button("", "tool", "x", "skeldarChatUnpick", win.scale, "Снять выделение (Esc)")
    off.clicked.connect(lambda *_a: win.unpick())
    lay.addWidget(off)
    win.picks_label = W._label("", None, "skeldarChatPicksCount")
    win.picks_label.setFont(W._font(win.picks_label.font(), px(12.5), True))
    win.picks_label.setStyleSheet("color: {0};".format(hubstyle.TOKENS["text"]))
    lay.addWidget(win.picks_label, 1)
    go = W._button("Переслать", "primary", "arrow-forward-up", "skeldarChatForward", win.scale)
    go.clicked.connect(lambda *_a: win.forward(win.chosen_messages()))
    lay.addWidget(go)
    copy = W._button("", "tool", "copy", "skeldarChatCopyPicks", win.scale, "Скопировать (Ctrl+C)")
    copy.clicked.connect(lambda *_a: win.copy_picks())
    lay.addWidget(copy)
    drop = W._button("", "tool", "trash", "skeldarChatDeletePicks", win.scale, "Удалить (Delete)")
    drop.clicked.connect(lambda *_a: win.delete_menu(win.chosen_messages()))
    lay.addWidget(drop)
    bar.hide()
    return bar


# ------------------------------------------------------------------ the pinned

def _pins_class():
    if "pins" not in _CLASSES:
        W = _w()
        q = W._q()
        QtCore, QtGui, QtWidgets = q.QtCore, q.QtGui, q.QtWidgets

        class PinsBar(QtWidgets.QWidget):
            """One pinned message; a press goes to it and shows the one before it."""

            def __init__(self, win):
                super(PinsBar, self).__init__()
                self.win = win
                self.over = False
                self.setObjectName("skeldarChatPins")
                self.setFixedHeight(win.px(40))
                self.setMouseTracking(True)
                self.setCursor(QtCore.Qt.PointingHandCursor)
                self.setToolTip("К этому сообщению. Ещё раз - к предыдущему закреплённому")
                lay = QtWidgets.QHBoxLayout(self)
                lay.setContentsMargins(0, 0, win.px(8), 0)
                lay.addStretch(1)
                self.button = W._button("", "tool", "pin", "skeldarChatPinsAll", win.scale,
                                        "Все закреплённые, открепить")
                self.button.clicked.connect(lambda *_a: win.pins_menu())
                lay.addWidget(self.button)

            def enterEvent(self, event):                   # noqa: N802
                self.over = True
                self.update()

            def leaveEvent(self, event):                   # noqa: N802
                self.over = False
                self.update()

            def mousePressEvent(self, event):              # noqa: N802
                if event.button() == QtCore.Qt.LeftButton:
                    self.win.press_pin()

            def paintEvent(self, event):                   # noqa: N802
                pins = self.win.pins()
                at = look.pin_shown(pins, self.win.pin_at)
                p = QtGui.QPainter(self)
                try:
                    p.setRenderHint(QtGui.QPainter.Antialiasing)
                    p.fillRect(self.rect(), W._colour("hover" if self.over else "panel"))
                    p.setPen(W._colour("track_edge"))
                    p.drawLine(0, self.height() - 1, self.width(), self.height() - 1)
                    if at is None:
                        return
                    px = self.win.px
                    lit = look.pin_strips(len(pins), at)
                    gap = px(2)
                    h = (px(30) - gap * (len(lit) - 1)) / float(len(lit))
                    p.setPen(QtCore.Qt.NoPen)
                    for i, on in enumerate(lit):
                        p.setBrush(W._colour("accent" if on else "line"))
                        p.drawRoundedRect(QtCore.QRectF(px(12), px(5) + i * (h + gap), px(3), h),
                                          px(1), px(1))
                    left, room = px(24), self.button.x() - px(24) - px(6)
                    font = W._font(self.font(), px(10.5), True)
                    p.setFont(font)
                    p.setPen(W._colour("accent_text"))
                    title = "Закреплено" if len(pins) == 1 else \
                        "Закреплено %d из %d" % (at + 1, len(pins))
                    p.drawText(QtCore.QRectF(left, px(4), room, px(16)),
                               QtCore.Qt.AlignLeft | QtCore.Qt.AlignVCenter, title)
                    from . import emojiart
                    emojiart.draw_line(p, QtCore.QRectF(left, px(20), room, px(16)),
                                       look.message_text(pins[at]),
                                       W._font(self.font(), px(10.5)), W._colour("text2"))
                finally:
                    p.end()

        _CLASSES["pins"] = PinsBar
    return _CLASSES["pins"]


def pins_bar(win):
    bar = _pins_class()(win)
    bar.hide()
    return bar


# ------------------------------------------------------------------ to whom

def build_forward(win):
    """The Forward pane: whom (any number, chats and people), a word of mine, Переслать."""
    W = _w()
    w = W._q().QtWidgets
    page, lay = win._pane_box("Переслать", "skeldarChatForwardPane")
    win.forward_title = page.findChild(w.QLabel)
    win.forward_search = w.QLineEdit()
    win.forward_search.setObjectName("skeldarChatForwardSearch")
    win.forward_search.setPlaceholderText("Кому")
    win.forward_search.textChanged.connect(lambda *_a: fill_forward(win))
    lay.addWidget(win.forward_search)
    body = w.QWidget()
    body.setObjectName("skeldarChatForwardBody")
    win.forward_rows = w.QVBoxLayout(body)
    win.forward_rows.setContentsMargins(0, 0, 0, 0)
    win.forward_rows.setSpacing(win.px(3))
    lay.addWidget(win._scroll(body, "skeldarChatForwardArea"), 1)
    win.forward_line = W._label("", "status", "skeldarChatForwardLine", wrap=True)
    lay.addWidget(win.forward_line)
    foot = w.QHBoxLayout()
    win.forward_word = w.QLineEdit()
    win.forward_word.setObjectName("skeldarChatForwardWord")
    win.forward_word.setPlaceholderText("Добавить сообщение")
    win.forward_word.returnPressed.connect(win.forward_now)
    foot.addWidget(win.forward_word, 1)
    go = W._button("Переслать", "primary", "send", "skeldarChatForwardGo", win.scale)
    go.clicked.connect(lambda *_a: win.forward_now())
    foot.addWidget(go)
    lay.addLayout(foot)
    return page


def fill_forward(win):
    """The rows: chats newest first, then everybody I have no chat with."""
    W = _w()
    w = W._q().QtWidgets
    win._clear(win.forward_rows)
    n = len(win.parcel[1]) if win.parcel else 0
    win.forward_title.setText("Переслать сообщение" if n == 1 else "Переслать сообщения: %d" % n)
    st, me = win.session.state, win.me_id()
    chats, people = look.directory(win.chats(), getattr(st, "people", []), me, st.online,
                                   win.forward_search.text(), W._now_ms())
    rows = [(c["id"], look.chat_title(c, me),
             look.chat_face(c, me)) for c in chats if not look.is_saved(c)]
    #  «Избранное» stands first, whether it was ever opened or not
    if win.forward_search.text().strip().lower() in look.SAVED_NAME.lower():
        rows.insert(0, (look.records.SAVED, look.SAVED_NAME, {"id": look.records.SAVED}))
    rows += [("person:" + u["id"], look.display_name(u), u) for u in people]
    if not rows:
        win.forward_rows.addWidget(W._label("Никого не нашлось", "note"))
    for key, title, user in rows:
        row = w.QWidget()
        lay = w.QHBoxLayout(row)
        lay.setContentsMargins(0, 0, 0, 0)
        lay.addWidget(W.avatar_widget_class()(win, user, win.px(26)))
        box = w.QCheckBox(title)
        box.setObjectName("skeldarChatForwardTo")
        box.setProperty("skTo", key)
        box.setChecked(key in win.forward_to)
        box.toggled.connect(lambda on, k=key: (win.forward_to.add(k) if on
                                               else win.forward_to.discard(k)))
        lay.addWidget(box, 1)
        win.forward_rows.addWidget(row)
    win.forward_rows.addStretch(1)


# ------------------------------------------------------------------ a part of a message

def quote_part(win, message, point):
    """A small panel with the message's text: what is selected in it is answered or copied."""
    W = _w()
    q = W._q()
    w, Qt = q.QtWidgets, q.QtCore.Qt
    px = win.px
    panel = w.QFrame(win.root, Qt.Popup)
    panel.setObjectName("skeldarChatPart")
    panel.setAttribute(Qt.WA_DeleteOnClose, True)
    panel.setFixedWidth(px(380))
    lay = w.QVBoxLayout(panel)
    lay.setContentsMargins(px(10), px(8), px(10), px(10))
    lay.setSpacing(px(6))
    lay.addWidget(W._label("Выделите часть сообщения", None))
    words = markup.plain(message.get("text"), True)
    text = w.QPlainTextEdit(words)
    text.setObjectName("skeldarChatPartText")
    text.setReadOnly(True)
    text.setTextInteractionFlags(Qt.TextSelectableByMouse | Qt.TextSelectableByKeyboard)
    text.setFont(W._font(text.font(), px(11.5)))
    lines = min(12, max(3, words.count("\n") + 1 + len(words) // 48))
    text.setFixedHeight(lines * text.fontMetrics().lineSpacing() + px(14))
    lay.addWidget(text)

    def part():
        # Qt gives a selection's line breaks as U+2029
        return text.textCursor().selectedText().replace(u"\u2029", "\n").strip()

    def answer(*_a):
        words = part()
        if words:
            panel.close()
            win.start_reply(message, words)

    def copy(*_a):
        words = part()
        if words:
            panel.close()
            win.copy_text(words)

    row = w.QHBoxLayout()
    go = W._button("Ответить на неё", "primary", "corner-up-left", "skeldarChatPartReply", win.scale)
    go.clicked.connect(answer)
    row.addWidget(go)
    take = W._button("Скопировать", None, "copy", "skeldarChatPartCopy", win.scale)
    take.clicked.connect(copy)
    row.addWidget(take)
    row.addStretch(1)
    lay.addLayout(row)
    panel.setStyleSheet(
        "#skeldarChatPart {{ background: {0}; border: 1px solid {1}; }}"
        " #skeldarChatPart QLabel {{ color: {2}; }}"
        " #skeldarChatPartText {{ background: {3}; color: {2}; border: 1px solid {1};"
        " border-radius: {4}px; selection-background-color: {5}; }}".format(
            hubstyle.TOKENS["panel"], hubstyle.TOKENS["line"], hubstyle.TOKENS["text"],
            hubstyle.TOKENS["field"], px(6), hubstyle.TOKENS["accent"]))
    panel.adjustSize()
    x, y = W.clamp_into(point.x(), point.y(), panel.width(), panel.height(), W._screen_area((point.x(), point.y())))
    panel.move(int(x), int(y))
    panel.show()
    text.setFocus()
    win._part = panel
    return panel


# ------------------------------------------------------------------ menus

def menu(win, rows, point):
    """A menu of (label, fn, enabled, tip); a None is a line."""
    W = _w()
    out = W._q().QtWidgets.QMenu(win.root)
    out.setObjectName("skeldarChatMenu")
    out.setToolTipsVisible(True)
    for row in rows:
        if row is None:
            out.addSeparator()
            continue
        label, fn, on, tip = row
        act = out.addAction(label)
        W._menu_icon(act, label.split(" (")[0], win.scale)
        act.setEnabled(on)
        act.setToolTip(tip)
        act.triggered.connect(lambda *_a, f=fn: f())
    out.popup(point)
    win._menu = out
    return out
