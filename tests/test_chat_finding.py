"""The search, my own chat and the dressed text in the chat window (2026-12-25)."""
import unittest

from tests import test_chat_window as base
from tests.test_chat_window import NOW, msg

from maya_chat import dressing, emojiart, files, look, notify, records, searching, session as S
from maya_chat import window as W


class Session(base.FakeSession):
    """What the server would find, in place of the server."""
    answers = ()

    def search(self, query, chat=None, before=None):
        self.calls.append(("search", query, chat, before))
        if not self.answers:
            raise S._api.ChatError("offline", "no")
        return self.answers.pop(0)

    def load_to(self, chat, seq):
        self.calls.append(("load_to", chat, seq))
        self.state.messages[chat] = records.merge(
            [msg("old%d" % i, i, frm="ann", chat=chat, at=NOW - 10 ** 8) for i in range(-3, 1)],
            self.state.messages[chat])

    def open_saved(self):
        self.calls.append(("open_saved",))
        self.state.chats["saved_me"] = {"id": "saved_me", "kind": "dm", "name": "x", "members": [
            dict(base.ME)], "last": None, "unread": 0, "read_upto": 0, "admin": None, "avatar_v": 0}
        self.state.messages.setdefault("saved_me", [])
        return "saved_me"


@unittest.skipIf(base.QtWidgets is None, "no Qt")
class Case(unittest.TestCase):
    def setUp(self):
        self.qt = base._app()
        files.SPAWN = files.DEFER = lambda fn: fn()
        self.session = Session()
        self.session.answers = []
        self.session.state.me["nick"] = "myself"
        self.win = W.ChatWindow(self.session, scale=1.0)
        self.win.testing = True
        self.win.root.resize(900, 600)

    def tearDown(self):
        files.SPAWN = files.DEFER = None
        self.win.destroy()

    def called(self, what):
        return [c for c in self.session.calls if c[0] == what]


class Found(Case):
    def test_the_list_shows_what_was_found(self):
        old = msg("old0", 0, frm="ann", chat="dm2", text="**поправь** захват")
        self.session.answers = [([old], 7, True), ([msg("m1", 1, text="захват")], 0, False)]
        self.win.search.setText("захв")
        self.assertEqual(self.called("search"), [])          # not before the typing pauses
        self.win.finder.list.go()
        rows = self.win.list.rows
        self.assertEqual([r["kind"] for r in rows], ["head", "found", "more"])
        self.assertEqual(rows[0]["title"], "СООБЩЕНИЯ · 7")
        self.assertEqual(rows[1]["text"], "поправь захват")
        self.win.finder.list.go(more=True)
        self.assertEqual(self.called("search")[-1], ("search", "захв", None, old["at"]))
        self.assertEqual([r["kind"] for r in self.win.list.rows], ["head", "found", "found"])
        self.win.go_to(old)
        self.assertEqual((self.win.chat, self.win.feed.marked), ("dm2", "old0"))
        self.assertEqual(self.called("load_to"), [("load_to", "dm2", 0)])
        self.win.search.clear()
        self.assertFalse([r for r in self.win.list.rows if r["kind"] == "found"])

    def test_an_answer_to_an_older_question_is_dropped(self):
        held = []
        files.SPAWN = held.append
        self.win.search.setText("один")
        self.win.finder.list.go()
        self.win.search.setText("два")
        self.session.answers = [([msg("m1", 1)], 1, False)]
        held[0]()
        self.assertEqual(self.win.finder.list.found, [])

    def test_no_link_is_said(self):
        self.win.search.setText("захват")
        self.win.finder.list.go()
        self.assertEqual(self.win.list.rows[-1]["title"], "СООБЩЕНИЯ · нет связи")

    def test_through_one_chat(self):
        self.win.open_chat("dm")
        finder = self.win.finder
        finder.open()
        self.assertTrue(finder.bar.isVisibleTo(self.win.root) and not self.win.head.isVisibleTo(self.win.root))
        self.session.answers = [([msg("m2", 2, frm="me"), msg("m1", 1)], 2, False)]
        finder.field.setText("fir")
        finder.step(1)                                       # Enter asks at once
        self.assertEqual(self.called("search"), [("search", "fir", "dm", None)])
        self.assertEqual((finder.count.text(), self.win.feed.marked), ("1 из 2", "m2"))
        finder.step(1)
        self.assertEqual((finder.count.text(), self.win.feed.marked), ("2 из 2", "m1"))
        finder.step(1)
        self.assertEqual(finder.at, 1)
        self.assertTrue(finder.close())
        self.assertTrue(self.win.head.isVisibleTo(self.win.root))
        self.assertIsNone(self.win.feed.marked)


class Saved(Case):
    def test_my_own_chat(self):
        self.win.open_saved()
        c = self.session.state.chats["saved_me"]
        self.assertEqual(look.chat_title(c, "me"), "Избранное")
        self.assertEqual(look.chat_face(c, "me")["id"], "saved_me")
        self.assertEqual(self.win.chat_title.text(), "Избранное")
        self.assertFalse(self.win.call_voice.isVisibleTo(self.win.root))
        self.assertFalse(self.win.show_profile(look.chat_face(c, "me")))
        self.assertIn("Избранное", [r[0] for r in self.win.me_rows()])

    def test_a_message_kept(self):
        self.win.open_chat("dm")
        item = self.win.feed.items[-1]
        dict(self.win.menu_rows(item))["В Избранное"]()
        self.assertEqual(self.called("forward"), [("forward", "saved_me", "dm", ["m2"])])
        self.assertEqual(self.win.chat, "dm")
        self.win.forward([item.message])
        self.win.forward_to.add("saved_")
        self.assertTrue(self.win.forward_now())
        self.assertEqual(self.called("forward")[-1], ("forward", "saved_me", "dm", ["m2"]))


class Dressed(Case):
    def group(self, text):
        st = self.session.state
        st.chats["g"] = {"id": "g", "kind": "group", "name": "Shot", "admin": "me", "avatar_v": 0,
                         "members": [dict(base.ME, nick="myself"), dict(base.BOB), dict(base.ANN)],
                         "last": None, "unread": 0, "read_upto": 0}
        st.messages["g"] = [msg("g1", 1, frm="bob", chat="g", text=text)]
        self.win.open_chat("g")
        return next(b for b in self.win.feed.boxes if b.item.kind == "msg")

    def html(self, box):
        return box.doc.toHtml()

    def test_the_marks_are_drawn(self):
        box = self.group("**жир** `code` ||тайна|| @%s @nobody" % base.ANN["nick"])
        text = box.doc.toPlainText()
        self.assertIn("жир code ", text)
        html = self.html(box)
        cover = emojiart.COVER
        self.assertEqual((html.count("color:%s" % cover), "тайна" in html), (2, True))
        self.assertIn('href="nick:%s"' % base.ANN["nick"], html)
        self.assertNotIn("nick:nobody", html)
        dressing.press(self.win, box.item, "spoiler:0")
        box = next(b for b in self.win.feed.boxes if b.item.kind == "msg")
        self.assertNotIn(cover, self.html(box))
        dressing.press(self.win, box.item, "code:2")
        self.assertEqual(base.QtWidgets.QApplication.clipboard().text(), "code")
        self.assertFalse(dressing.press(self.win, box.item, "https://a.b"))

    def test_a_block_of_code_paints(self):
        box = self.group("вот:\n```\nfor x in y:\n    go()\n```\nи всё")
        self.assertIn("    go()", box.doc.toPlainText().replace(u"\xa0", " "))
        self.assertFalse(self.win.feed.grab().isNull())

    def test_keys_put_the_marks(self):
        self.group("x")
        c = self.win.composer
        c.setPlainText("one two")
        cur = c.textCursor()
        cur.setPosition(4), cur.setPosition(7, cur.MoveMode.KeepAnchor)
        c.setTextCursor(cur)
        self.assertTrue(dressing.dress(c, "**"))
        self.assertEqual((c.toPlainText(), c.textCursor().selectedText()), ("one **two**", "two"))
        dressing.dress(c, "**")
        self.assertEqual((c.toPlainText(), c.textCursor().selectedText()), ("one two", "two"))
        c.undo()
        self.assertEqual(c.toPlainText(), "one **two**")

    def test_a_name_from_the_list(self):
        self.group("x")
        c = self.win.composer
        c.insertPlainText("глянь @" + base.ANN["nick"][:2])
        names = self.win.names
        self.assertFalse(names.isHidden())
        self.assertEqual([u["id"] for u in names.people], ["ann"])
        self.assertFalse(names.grab().isNull())
        names.take(0)
        self.assertEqual(c.toPlainText(), "глянь @%s " % base.ANN["nick"])
        self.assertTrue(names.isHidden())

    def test_a_muted_chat_tells_of_my_name(self):
        self.group("x")
        self.win.open_chat("dm")
        c = self.session.state.chats["g"]
        c["prefs"] = {"pin": 0, "mute": -1, "archived": False, "unread": False}
        said = []
        old, notify.say = notify.say, lambda *a: said.append(a[1]) or True
        try:
            for text in ("просто", "**@%s** глянь" % "myself"):
                notify.heard(self.session, "message", {"message": msg("n", 9, chat="g", text=text)})
        finally:
            notify.say = old
        self.assertEqual(said, ["@%s глянь" % "myself"])
        c.update(unread=3, mentions=1)
        self.assertEqual(look.total_unread([c]), 1)


if __name__ == "__main__":
    unittest.main()
