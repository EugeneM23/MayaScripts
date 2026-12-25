"""The search in the chats, as in Telegram (2026-12-25): the messages found stand in the list
under the chats and the people; inside a chat a bar in the header's place goes through them.

The server looks (session.search, on a thread); every word typed begins a word of the message
or of its file's name.
"""
import maya_hubstyle as hubstyle

from . import look, markup

WAIT_MS = 300           # the typing pauses this long before the server is asked


def _w():
    from . import window
    return window


class Finder(object):
    """What is being looked for: `list` in every chat, `chat` in the open one."""

    def __init__(self, win):
        self.win = win
        self.list = Hunt(self, lambda: None)
        self.chat = Hunt(self, lambda: win.chat)
        self.at = 0             # which of the chat's found messages the feed stands on

    # -------------------------------------------------------------- the list
    def typed(self, query):
        self.list.ask(query)

    def rows(self):
        """The list's rows of found messages under their head."""
        win, hunt = self.win, self.list
        if not hunt.query or win.tab.startswith("f:") or win.in_archive:
            return []
        if hunt.error:
            return [{"id": "head:found", "kind": "head", "title": "СООБЩЕНИЯ · " + hunt.error}]
        if not hunt.found:
            return []
        W, me = _w(), win.me_id()
        rows = [{"id": "head:found", "kind": "head", "title": "СООБЩЕНИЯ · %d" % hunt.total}]
        for m in hunt.found:
            c = win.session.state.chats.get(m["chat"])
            if c is None:
                continue
            mine = m["from_id"] == me
            text = dict(m, text=markup.snippet(m["text"], hunt.query))
            rows.append({
                "id": "found:" + m["id"], "kind": "found", "message": m, "chat": c,
                "title": look.chat_title(c, me), "user": look.chat_face(c, me),
                "preview": look.message_text(text), "text": look.message_text(text),
                "prefix": "Вы" if mine else win.name_in(c, m["from_id"])
                if c.get("kind") == "group" else "",
                "time": look.clock(m["at"], W._now_ms()), "unread": 0, "typing": False})
        if hunt.more:
            rows.append({"id": "found:more", "kind": "more", "title": "Показать ещё", "time": ""})
        return rows

    # -------------------------------------------------------------- the chat's bar
    def build(self):
        W, win = _w(), self.win
        w = W._q().QtWidgets
        px = win.px
        bar = w.QFrame()
        bar.setObjectName("skeldarChatFindBar")
        bar.setFixedHeight(px(50))
        lay = w.QHBoxLayout(bar)
        lay.setContentsMargins(px(10), 0, px(8), 0)
        lay.setSpacing(px(6))
        off = W._button("", "tool", "x", "skeldarChatFindOff", win.scale, "Закрыть поиск (Esc)")
        off.clicked.connect(lambda *_a: self.close())
        lay.addWidget(off)
        self.field = field_class()(self)
        self.field.setFont(W._font(self.field.font(), px(11.5)))
        self.field.textChanged.connect(self._typed)
        lay.addWidget(self.field, 1)
        self.count = W._label("", None, "skeldarChatFindCount")
        self.count.setStyleSheet("color: {0};".format(hubstyle.TOKENS["muted"]))
        lay.addWidget(self.count)
        for name, icon, by, tip in (("skeldarChatFindOlder", "arrow-up", 1, "Раньше (Enter)"),
                                    ("skeldarChatFindNewer", "arrow-down", -1,
                                     "Позже (Shift+Enter)")):
            go = W._button("", "tool", icon, name, win.scale, tip)
            go.clicked.connect(lambda *_a, by=by: self.step(by))
            lay.addWidget(go)
        bar.hide()
        self.bar = bar
        return bar

    def is_open(self):
        return self.bar.property("skOpen") is True

    def open(self):
        if self.win.chat is None:
            return
        self.bar.setProperty("skOpen", True)
        self.win.paint_picks()
        self.field.setFocus()
        self.field.selectAll()

    def close(self):
        """False when it was not open."""
        if not self.is_open():
            return False
        self.bar.setProperty("skOpen", False)
        self.field.blockSignals(True)
        self.field.clear()
        self.field.blockSignals(False)
        self.chat.stop()
        self.paint()
        self.win.feed.mark(None)
        self.win.paint_picks()
        self.win.composer.setFocus()
        return True

    def _typed(self, text):
        self.at = 0
        self.chat.ask(text)
        self.paint()

    def step(self, by):
        """To the next found message further back (1) or nearer (-1)."""
        hunt = self.chat
        if hunt.waiting():
            return hunt.go()
        to = self.at + by
        if to >= len(hunt.found) and hunt.more:
            self.at = len(hunt.found)
            return hunt.go(more=True)
        if 0 <= to < len(hunt.found):
            self.at = to
            self.show()

    def show(self):
        self.paint()
        if self.at < len(self.chat.found):
            self.win.go_to(self.chat.found[self.at])

    def paint(self):
        hunt = self.chat
        text = hunt.error
        if hunt.query and not text and not hunt.busy:
            text = "%d из %d" % (self.at + 1, hunt.total) if hunt.found else "ничего"
        self.count.setText(text)

    def came(self, hunt, more):
        """An answer: the list is drawn again, or the feed goes to what the chat has."""
        if hunt is self.list:
            self.win.refresh()
        elif self.is_open():
            if not more:
                self.at = 0
            self.show()


class Hunt(object):
    """One question at a time: asked when the typing pauses, an answer to an older one dropped."""

    def __init__(self, finder, chat):
        self.finder, self.where = finder, chat
        self.query, self.error = "", ""
        self.found, self.total, self.more = [], 0, False
        self.busy = False
        self.turn = 0
        self.timer = None

    def stop(self):
        self.turn += 1
        self.query, self.error, self.busy = "", "", False
        self.found, self.total, self.more = [], 0, False
        if self.timer is not None:
            self.timer.stop()

    def waiting(self):
        return self.timer is not None and self.timer.isActive()

    def ask(self, query):
        query = " ".join(str(query or "").split())
        if query == self.query:
            return
        self.stop()
        self.query = query
        if len(query.lstrip("@")) < 2:
            return
        self.busy = True
        if self.timer is None:
            QtCore = _w()._q().QtCore
            self.timer = QtCore.QTimer(self.finder.win.root)
            self.timer.setSingleShot(True)
            self.timer.setInterval(WAIT_MS)
            self.timer.timeout.connect(self.go)
        self.timer.start()

    def go(self, more=False):
        from . import files
        if self.timer is not None:
            self.timer.stop()
        self.turn += 1
        turn, query, chat = self.turn, self.query, self.where()
        before = self.found[-1]["at"] if more and self.found else None
        self.busy = True
        session = self.finder.win.session

        def look_for():
            error, answer = "", ([], 0, False)
            try:
                answer = session.search(query, chat, before)
            except Exception as exc:                         # noqa: BLE001
                error = "нет связи" if getattr(exc, "code", "") == "offline" else "поиск недоступен"

            def back():
                if turn != self.turn or self.finder.win.root is None:
                    return
                self.busy, self.error = False, error
                self.found = (self.found if more else []) + answer[0]
                self.total, self.more = (max(self.total, len(self.found)) if more
                                         else answer[1]), answer[2]
                self.finder.came(self, more)
            files.defer(back)
        files.spawn(look_for)


_CLASSES = {}


def field_class():
    if "field" not in _CLASSES:
        q = _w()._q()
        QtCore, QtWidgets = q.QtCore, q.QtWidgets

        class FindField(QtWidgets.QLineEdit):
            def __init__(self, finder):
                super(FindField, self).__init__()
                self.finder = finder
                self.setObjectName("skeldarChatFindField")
                self.setPlaceholderText("Поиск в этом чате")

            def keyPressEvent(self, event):                # noqa: N802
                key = event.key()
                if key == QtCore.Qt.Key_Escape:
                    self.finder.close()
                elif key in (QtCore.Qt.Key_Return, QtCore.Qt.Key_Enter, QtCore.Qt.Key_Up,
                             QtCore.Qt.Key_Down):
                    back = key == QtCore.Qt.Key_Down or event.modifiers() & QtCore.Qt.ShiftModifier
                    self.finder.step(-1 if back else 1)
                else:
                    super(FindField, self).keyPressEvent(event)

        _CLASSES["field"] = FindField
    return _CLASSES["field"]
