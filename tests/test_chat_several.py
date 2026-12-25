"""Several messages at once in maya_chat (2026-12-25): picking, forwarding, pinning, quoting a
part, deleting for oneself - the records, the session and the window."""
from unittest import mock

import tests.test_chat_session as TS
import tests.test_chat_window as T

import unittest

from PySide6 import QtCore, QtGui, QtWidgets

from maya_chat import look
from maya_chat import records as r
from maya_chat import several

LEFT, NONE, CTRL = QtCore.Qt.LeftButton, QtCore.Qt.NoButton, QtCore.Qt.ControlModifier


class Records(unittest.TestCase):
    def test_a_message_carries_its_first_writer_and_the_part_it_quotes(self):
        m = r.message(dict(TS.msg("a", 1), fwd={"id": "ann", "name": "Ann"}, quote="part"))
        self.assertEqual((m["fwd"], m["quote"]), ({"id": "ann", "name": "Ann"}, "part"))
        self.assertEqual(look.fwd_text(m), "Переслано от: Ann")
        plain = r.message(dict(TS.msg("a", 1), fwd="Ann"))
        self.assertIsNone(plain["fwd"])
        self.assertEqual(look.fwd_text(plain), "")

    def test_a_chat_carries_its_pins_only_when_the_server_says_them(self):
        self.assertNotIn("pins", r.chat(TS.chat()))
        c = r.chat(dict(TS.chat(), pins=[TS.msg("b", 5), TS.msg("a", 2)]))
        self.assertEqual([m["id"] for m in c["pins"]], ["a", "b"])

    def test_the_events(self):
        on = r.event({"kind": "pinned", "seq": 4, "chat_id": "dm", "id": "a", "user_id": "bob",
                      "on": True, "message": TS.msg("a", 1)})
        self.assertTrue(on["on"] and on["message"]["id"] == "a")
        gone = r.event({"kind": "hidden", "seq": 5, "chat_id": "dm", "ids": ["a"], "last": None,
                        "unread": 0})
        self.assertEqual(gone["ids"], ["a"])
        self.assertIsNone(r.event({"kind": "hidden", "seq": 5, "chat_id": "dm", "ids": "a"}))


class Look(unittest.TestCase):
    def test_the_pin_shown_and_its_strips(self):
        self.assertIsNone(look.pin_shown([], 0))
        self.assertEqual([look.pin_shown([1, 2, 3], at) for at in (None, 0, 9)], [2, 0, 2])
        self.assertEqual(look.pin_strips(1, 0), [True])
        self.assertEqual(look.pin_strips(3, 1), [False, True, False])
        for at in range(20):
            lit = look.pin_strips(20, at)
            self.assertEqual((len(lit), sum(lit)), (6, 1))

    def test_a_transcript_names_who_and_when_only_for_several(self):
        one, two = T.msg("a", 1, text="first"), dict(T.msg("b", 2, frm="me", text="look"),
                                                     file={"name": "Run.ma"})
        self.assertEqual(look.transcript([one], str), "first")
        self.assertEqual(look.transcript([two], str), "Run.ma\nlook")
        both = look.transcript([one, two], str.upper)
        self.assertRegex(both, r"^BOB, \d\d\.\d\d\.\d{4} \d\d:\d\d\nfirst\n\nME, .*\nRun\.ma\nlook$")

    def test_a_quote_shows_its_part(self):
        original = T.msg("a", 1, text="one two three")
        self.assertEqual(look.quote_text({"quote": "two"}, original), "two")
        self.assertEqual(look.quote_text({}, original), "one two three")
        self.assertEqual(look.quote_text({"quote": "two"}, dict(original, deleted=True)),
                         "сообщение удалено")
        self.assertEqual(look.quote_text({"quote": "two"}, None), "two")

    def test_a_forwarded_one_is_not_edited(self):
        mine = T.msg("a", 1, frm="me")
        sent = dict(T.msg("b", 2, frm="me"), fwd={"id": "bob", "name": "Bob"})
        self.assertEqual(look.last_mine([mine, sent], "me")["id"], "a")


class Session(TS.Base):
    def open(self):
        ses = self.session()
        ses.protocol.opened()
        ses.link.sent[:] = []
        return ses

    def test_forward_waits_in_the_outbox_until_the_server_has_it(self):
        ses = self.session()                    # no link yet
        ses.forward("dm2", "dm", ["m%d" % i for i in range(130)])
        held = self.store.outbox()
        self.assertEqual([len(m["ids"]) for m in held], [100, 30])
        self.assertEqual((held[0]["type"], held[0]["chat"], held[0]["from"]), ("forward", "dm2", "dm"))
        ses.stop()
        again = self.session()                  # a restart: not drawn as a message of mine
        self.assertEqual(again.state.pending, {})
        again.protocol.opened()
        self.assertEqual([f["type"] for f in again.link.frames()], ["hello", "forward", "forward"])
        for f in held:
            self.frame(again, {"kind": "ack", "cid": f["cid"], "id": "x", "seq": 30})
        self.assertEqual(self.store.outbox(), [])

    def test_pins_follow_the_events_an_edit_and_a_delete(self):
        ses = self.open()
        self.assertTrue(ses.pin("dm", "m1", True))
        self.assertEqual(ses.link.frames()[-1], {"type": "pin", "chat": "dm", "id": "m1", "on": True})

        def pinned(mid, on, seq):
            self.frame(ses, {"kind": "pinned", "seq": seq, "chat_id": "dm", "id": mid,
                             "user_id": "bob", "on": on, "message": TS.msg(mid, seq) if on else None})
        pinned("m9", True, 23)
        pinned("m1", True, 21)
        ids = lambda: [m["id"] for m in ses.state.chats["dm"]["pins"]]      # noqa: E731
        self.assertEqual(ids(), ["m1", "m9"])
        self.assertTrue(ses.pinned("dm", "m1"))
        self.frame(ses, {"kind": "edited", "seq": 24, "chat_id": "dm", "id": "m1", "text": "new",
                         "edited_at": 5})
        self.assertEqual(ses.state.chats["dm"]["pins"][0]["text"], "new")
        self.frame(ses, {"kind": "chat", "seq": 25, "chat": {k: v for k, v in TS.chat().items()
                                                             if k in ("id", "kind", "name", "admin", "members")}})
        self.assertEqual(ids(), ["m1", "m9"], "a chat event without pins keeps them")
        self.frame(ses, {"kind": "deleted", "seq": 26, "chat_id": "dm", "id": "m1"})
        self.assertEqual(ids(), ["m9"])
        pinned("m9", False, 27)
        self.assertEqual(ids(), [])

    def test_hidden_ones_leave_the_chat_and_the_disk(self):
        ses = self.open()
        self.frame(ses, {"kind": "message", "seq": 21, "message": TS.msg("m2", 2)})
        self.assertTrue(ses.hide("dm", ["m2"]))
        self.assertEqual(ses.link.frames()[-1], {"type": "hide", "chat": "dm", "ids": ["m2"]})
        self.frame(ses, {"kind": "hidden", "seq": 22, "chat_id": "dm", "ids": ["m2"],
                         "last": TS.msg("m1", 1), "unread": 1})
        self.assertEqual([m["id"] for m in ses.state.messages["dm"]], ["m1"])
        self.assertEqual([m["id"] for m in self.store.messages("dm")], ["m1"])
        self.assertEqual((ses.state.chats["dm"]["last"]["id"], ses.state.chats["dm"]["unread"]),
                         ("m1", 1))

    def test_a_resync_drops_what_was_hidden_meanwhile(self):
        self.store.set_messages("dm", [TS.msg("old", 1), TS.msg("gone", 3), TS.msg("new", 9)])
        self.store.set_chats([TS.chat()])
        with mock.patch.object(TS.FakeApi, "history", lambda *a, **k: [TS.msg("m2", 2), TS.msg("m4", 4)]):
            ses = self.session()
        self.assertEqual([m["id"] for m in ses.state.messages["dm"]], ["old", "m2", "m4", "new"])

    def test_a_quoted_part_goes_with_the_reply_and_through_a_retry(self):
        ses = self.open()
        cid = ses.send("dm", "yes", reply_to="m1", quote="hi")
        self.assertEqual(ses.link.frames()[-1]["quote"], "hi")
        self.frame(ses, {"kind": "error", "cid": cid, "code": "x", "text": "no"})
        self.assertTrue(ses.retry(cid))
        self.assertEqual(ses.link.frames()[-1]["quote"], "hi")
        ses.send("dm", "plain")
        self.assertNotIn("quote", ses.link.frames()[-1])


class Window(T.Base):
    def setUp(self):
        super(Window, self).setUp()
        self.ses.state.messages["dm"] = [T.msg("m%d" % i, i, frm="me" if i % 3 == 0 else "bob",
                                               text="line %d" % i) for i in range(1, 9)]
        self.win.open_chat("dm")
        self.settle()

    def settle(self):
        for _ in range(3):
            QtWidgets.QApplication.processEvents()
        self.win.refresh()

    def box(self, mid):
        return next(b for b in self.win.feed.boxes if b.item.kind == "msg"
                    and b.item.message.get("id") == mid)

    def send(self, kind, point, button=LEFT, buttons=LEFT, mods=QtCore.Qt.NoModifier):
        feed = self.win.feed
        e = QtGui.QMouseEvent(kind, QtCore.QPointF(point),
                              QtCore.QPointF(feed.mapToGlobal(point.toPoint())), button, buttons, mods)
        {QtCore.QEvent.MouseButtonPress: feed.mousePressEvent,
         QtCore.QEvent.MouseMove: feed.mouseMoveEvent,
         QtCore.QEvent.MouseButtonRelease: feed.mouseReleaseEvent}[kind](e)

    def click(self, point, mods=QtCore.Qt.NoModifier):
        self.send(QtCore.QEvent.MouseButtonPress, point, mods=mods)
        self.send(QtCore.QEvent.MouseButtonRelease, point, buttons=NONE, mods=mods)

    def beside(self, mid):
        """A point of the message's row off its bubble."""
        b = self.box(mid)
        x = b.bubble.left() - 60 if b.item.mine else b.bubble.right() + 60
        return QtCore.QPointF(x, b.rect.center().y())

    def rows(self, mid):
        return dict(self.win.menu_rows(self.box(mid).item))

    def test_ctrl_picks_then_a_plain_click_does_and_escape_lets_go(self):
        self.click(self.beside("m2"))
        self.assertFalse(self.win.feed.picks, "a plain click picks nothing")
        self.click(self.box("m2").bubble.center(), CTRL)
        self.assertEqual(self.win.feed.picks, {"m2"})
        self.assertTrue(self.win.picks_head.isVisible())
        self.assertFalse(self.win.head.isVisible())
        self.click(self.beside("m3"))
        self.assertEqual([m["id"] for m in self.win.chosen_messages()], ["m2", "m3"])
        self.assertEqual(self.win.picks_label.text(), "Выбрано: 2")
        self.click(self.beside("m2"))
        self.assertEqual(self.win.feed.picks, {"m3"})
        self.key(QtCore.Qt.Key_Escape)
        self.assertFalse(self.win.feed.picks)
        self.assertTrue(self.win.head.isVisible())

    def test_a_drag_over_the_messages_picks_them_and_back_lets_go(self):
        for start in ("beside", "bubble"):
            self.win.unpick()
            a = self.beside("m3") if start == "beside" else self.box("m3").bubble.center()
            self.send(QtCore.QEvent.MouseButtonPress, a)
            self.send(QtCore.QEvent.MouseMove, a + QtCore.QPointF(30, 1), NONE)
            self.assertFalse(self.win.feed.picks, "sideways is no sweep")
            self.send(QtCore.QEvent.MouseMove, self.beside("m6"), NONE)
            self.assertEqual(self.win.feed.picks, {"m3", "m4", "m5", "m6"})
            self.send(QtCore.QEvent.MouseMove, self.beside("m4"), NONE)
            self.assertEqual(self.win.feed.picks, {"m3", "m4"})
            self.send(QtCore.QEvent.MouseButtonRelease, self.beside("m4"), buttons=NONE)
            self.assertEqual(self.win.feed.picks, {"m3", "m4"})
            self.assertFalse(self.win.feed.sweep_timer.isActive())

    def test_a_sweep_at_the_edge_scrolls(self):
        self.ses.state.messages["dm"] = [T.msg("m%d" % i, i, text="line %d" % i) for i in range(1, 60)]
        self.win.refresh()
        self.settle()
        bar = self.win.feed_area.verticalScrollBar()
        bar.setValue(0)
        self.win._pending_scroll = None
        a = self.beside("m2")
        self.send(QtCore.QEvent.MouseButtonPress, a)
        high = self.win.feed_area.viewport().height()
        self.send(QtCore.QEvent.MouseMove, QtCore.QPointF(a.x(), high - 2), NONE)
        before, n = bar.value(), len(self.win.feed.picks)
        for _ in range(20):
            self.win.feed._sweep_on()
        self.assertGreater(bar.value(), before)
        self.assertGreater(len(self.win.feed.picks), n)

    def test_the_marks_and_the_tint_are_drawn(self):
        def shot():
            return self.win.feed.grab().toImage()
        plain = shot()
        self.win.feed.pick("m4")
        picked = shot()
        spot = self.beside("m4").toPoint()
        other = self.beside("m5").toPoint()
        self.assertNotEqual(plain.pixelColor(spot), picked.pixelColor(spot))
        self.assertEqual(plain.pixelColor(other), picked.pixelColor(other))
        ring = self.win.feed._mark_rect(self.box("m5"))
        edge = QtCore.QPoint(int(ring.left()) + 1, int(ring.center().y()))
        self.assertNotEqual(plain.pixelColor(edge), picked.pixelColor(edge))

    def test_ctrl_c_copies_them_and_delete_opens_the_menu(self):
        self.win.feed.set_picks({"m1", "m3"})
        self.key(QtCore.Qt.Key_C, CTRL)
        text = QtWidgets.QApplication.clipboard().text()
        self.assertTrue(text.startswith("Bob, ") and "line 1\n\nMe, " in text, text)
        self.assertFalse(self.win.feed.picks)
        for picks, mine in (({"m1", "m3"}, False), ({"m3", "m6"}, True)):
            self.win.feed.set_picks(picks)
            self.key(QtCore.Qt.Key_Delete)
            acts = self.win._menu.actions()
            self.assertEqual([x.text() for x in acts], ["Удалить у себя (2)", "Удалить у всех (2)"])
            self.assertEqual(acts[1].isEnabled(), mine)
            self.win._menu.close()
        with mock.patch("maya_hubsound.deleted"):
            acts[1].trigger()
            self.assertEqual(self.ses.calls[-2:], [("delete", "dm", "m3"), ("delete", "dm", "m6")])
            self.win.feed.set_picks({"m1", "m2"})
            self.win.hide_messages(self.win.chosen_messages())
        self.assertEqual(self.ses.calls[-1], ("hide", "dm", ["m1", "m2"]))
        self.assertFalse(self.win.feed.picks)

    def test_the_menu_of_one_and_of_several(self):
        bob, mine = self.rows("m1"), self.rows("m3")
        self.assertNotIn("Удалить у всех", bob)
        self.assertIn("Удалить у всех", mine)
        self.assertIn("Удалить у себя", bob)
        bob["Выбрать"]()
        self.assertEqual(self.win.feed.picks, {"m1"})
        self.assertEqual(list(self.rows("m1")), ["Переслать… (1)", "Скопировать (1)", "Удалить… (1)",
                                                 "Снять выделение"])
        self.assertIn("Ответить", self.rows("m2"))

    def test_forwarded_to_a_chat_and_to_somebody_new_with_a_word(self):
        self.win.feed.set_picks({"m2", "m1"})
        self.win.forward(self.win.chosen_messages())
        self.assertEqual(self.win.right.currentWidget().objectName(), "skeldarChatForwardPane")
        self.assertIn("2", self.win.forward_title.text())
        boxes = dict((b.property("skTo"), b) for b in
                     self.win.right.findChildren(QtWidgets.QCheckBox, "skeldarChatForwardTo"))
        self.assertEqual(set(boxes), {"saved_", "dm", "dm2", "person:carl"})
        self.assertFalse(self.win.forward_now())
        self.assertIn("кому", self.win.forward_line.text())
        boxes["dm2"].setChecked(True)
        self.win.forward_word.setText("гляньте")
        self.assertTrue(self.win.forward_now())
        self.assertIn(("send", "dm2", "гляньте", None), self.ses.calls)
        self.assertIn(("forward", "dm2", "dm", ["m1", "m2"]), self.ses.calls)
        self.assertEqual((self.win.chat, self.win.pane), ("dm2", "chat"))
        self.assertFalse(self.win.feed.picks)
        self.win.open_chat("dm")
        self.win.forward([self.ses.state.messages["dm"][0]])
        self.win.forward_to = {"dm2", "person:carl"}
        self.assertTrue(self.win.forward_now())
        self.assertIn(("open_dm", "carl"), self.ses.calls)
        self.assertEqual(self.win.chat, "dm", "several: the chat they came from stays")
        self.assertIn("2", self.win.line.text())

    def test_a_forwarded_message_names_its_writer_and_is_not_edited(self):
        plain = self.box("m3").bubble.height()
        self.ses.state.messages["dm"][2]["fwd"] = {"id": "ann", "name": "Ann"}
        self.win.refresh()
        self.assertEqual(self.box("m3").fwd_at[1], "Переслано от: Ann")
        self.assertGreater(self.box("m3").bubble.height(), plain)
        self.assertNotIn("Изменить", self.rows("m3"))
        self.assertIn("Изменить", self.rows("m6"))

    def test_the_pinned_bar_goes_round_them(self):
        self.assertFalse(self.win.pins_bar.isVisible())
        self.rows("m2")["Закрепить"]()
        self.assertEqual(self.ses.calls[-1], ("pin", "dm", "m2", True))
        ms = self.ses.state.messages["dm"]
        self.ses.state.chats["dm"]["pins"] = [ms[1], ms[4], ms[6]]
        self.win.refresh()
        self.assertTrue(self.win.pins_bar.isVisible())
        self.assertIn("Открепить", self.rows("m2"))
        went = []
        with mock.patch.object(self.win, "scroll_to_message", went.append):
            for _ in range(4):
                self.win.press_pin()
        self.assertEqual(went, ["m7", "m5", "m2", "m7"])
        menu = self.win.pins_menu()
        self.assertEqual([a.text() for a in menu.actions() if not a.isSeparator()],
                         ["line 7", "line 5", "line 2", "Открепить это"])
        menu.actions()[-1].trigger()
        menu.close()
        self.assertEqual(self.ses.calls[-1], ("pin", "dm", "m5", False))
        self.win.pins_bar.grab()

    def test_a_part_is_answered(self):
        panel = several.quote_part(self.win, dict(self.ses.state.messages["dm"][0],
                                                  text="one two\nthree"), QtCore.QPoint(10, 10))
        text = panel.findChild(QtWidgets.QPlainTextEdit)
        go = panel.findChild(QtWidgets.QPushButton, "skeldarChatPartReply")
        go.click()
        self.assertIsNone(self.win.reply_to, "nothing selected yet")
        cursor = text.textCursor()
        cursor.setPosition(4)
        cursor.setPosition(13, QtGui.QTextCursor.KeepAnchor)
        text.setTextCursor(cursor)
        go.click()
        self.assertEqual((self.win.reply_to, self.win.quote), ("m1", "two\nthree"))
        self.assertIn("two three", self.win.bar_sub.text())
        self.win.composer.setPlainText("yes")
        self.win.send_now()
        self.assertEqual(self.ses.calls[-1], ("send", "dm", "yes", "m1", "two\nthree"))
        self.assertIsNone(self.win.quote)

    def test_a_message_further_up_is_fetched_page_by_page(self):
        pages = [[T.msg("p%d" % i, -i, text="old") for i in range(9, 0, -1)],
                 [T.msg("q%d" % i, -10 - i, text="older") for i in range(9, 0, -1)]]

        def load(chat):
            page = pages.pop(0) if pages else []
            self.ses.state.messages["dm"] = page + self.ses.state.messages["dm"]
            return len(page)
        self.ses.load_history = load
        self.assertTrue(self.win.scroll_to_message("q5"))
        self.settle()
        area = self.win.feed_area
        y = self.win.feed.top_of("q5") - area.verticalScrollBar().value()
        self.assertTrue(0 <= y < area.viewport().height(), y)

    def test_no_link_is_said(self):
        self.ses.pin = lambda *a: False
        self.assertFalse(self.win.pin("m1", True))
        self.assertEqual(self.win.line.text(), "Нет связи")

    def test_another_chat_lets_them_go(self):
        self.win.feed.pick("m1")
        self.win.open_chat("dm2")
        self.assertFalse(self.win.feed.picks)
        self.assertTrue(self.win.head.isVisible())


if __name__ == "__main__":
    unittest.main()
