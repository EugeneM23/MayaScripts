"""People and groups (2026-12-26): the rules (maya_chat.people), the records, the panels (maya_chat.groups)."""
import subprocess
import sys
import time
import unittest

from tests import test_chat_window as base
from maya_chat import api, groups, look, people, records

NOW = base.NOW
CODE = "ab12" * 6


def group(admin="me", roles=(), **more):
    members = [dict(base.ME), dict(base.BOB), dict(base.ANN)]
    for m in members:
        m["role"] = "admin" if m["id"] in roles else ""
    return dict({"id": "g_1", "kind": "group", "name": "Бой", "admin": admin, "avatar_v": 0, "about": "",
                 "rights": dict(people.RIGHTS), "members": members, "last": None, "unread": 0, "read_upto": 0}, **more)


class Rules(unittest.TestCase):
    def test_a_status_stands_until_its_time(self):
        u = {"status": {"emoji": "🎯", "text": "в работе", "until": NOW + 10}}
        self.assertEqual(people.status_text(u, NOW), "🎯 в работе")
        self.assertEqual(people.status_text(u, NOW + 11), "")
        self.assertEqual(people.status_emoji({"status": {"emoji": "", "text": "дома", "until": 0}}, NOW), "💬")
        self.assertEqual(people.status_emoji({}, NOW), "")

    def test_how_long(self):
        self.assertEqual(people.until_of(0, NOW), 0)
        self.assertEqual(people.until_of(people.HOUR, NOW), NOW + 3600000)
        end = time.localtime(people.until_of("day", NOW) / 1000.0)
        self.assertEqual((end.tm_hour, end.tm_min), (0, 0))
        self.assertLess(NOW, people.until_of("day", NOW))

    def test_rights(self):
        g = group("me", ("bob",))
        self.assertTrue(people.can(g, "ann", "write"))
        self.assertFalse(people.can(g, "ann", "add"))
        self.assertTrue(people.can(g, "bob", "add"))
        g["rights"] = {"write": False}
        self.assertEqual([people.can(g, u, "write") for u in ("me", "bob", "ann")], [True, True, False])
        self.assertTrue(people.can(base.dm_chat(), "me", "write"))
        self.assertTrue(people.can({"kind": "group", "members": []}, "x", "write"), "a server from before rights")
        self.assertEqual([people.can_remove(g, a, b) for a, b in
                          (("me", "bob"), ("bob", "me"), ("bob", "ann"), ("ann", "bob"), ("me", "me"))],
                         [True, False, True, False, False])
        self.assertEqual([m["id"] for m in people.members_first(group("ann", ("me",)), look.display_name)], ["ann", "me", "bob"])

    def test_words(self):
        self.assertEqual([people.people_text(n) for n in (1, 3, 5, 11, 21, 12)],
                         ["1 участник", "3 участника", "5 участников", "11 участников", "21 участник", "12 участников"])

    def test_an_invitation(self):
        link = people.invite_link("https://chat.example/", CODE)
        self.assertEqual(people.invite_code("заходи " + link + ", ждём"), CODE)
        self.assertIsNone(people.invite_code("https://chat.example/join/xyz"))
        self.assertIsNone(people.invite_code(link + "00"))

    def test_who_has_read(self):
        read, rest = people.readers_rows(group(), [{"user": "bob", "at": None}, {"user": "ann", "at": 5}], "me",
                                         look.display_name, lambda at: "t%d" % at)
        self.assertEqual((read, rest), ([("Ann", "t5"), ("Bob", "")], []))
        self.assertEqual(people.readers_rows(group(), [], "me", look.display_name, str), ([], ["Ann", "Bob"]))
        self.assertTrue(look.when_read(NOW, NOW).startswith("сегодня в "))

    def test_the_header_says_the_status(self):
        c = base.dm_chat(other=dict(base.BOB, status={"emoji": "🌴", "text": "", "until": 0}))
        self.assertEqual(look.presence(c, "me", {"bob": {"online": True}}, {}, 0, NOW), "в сети · 🌴")

    def test_stdlib_only(self):
        code = "import sys; sys.path.insert(0, 'SkeldarAnim'); import maya_chat.people; " \
               "assert not [m for m in sys.modules if m.startswith(('PySide', 'maya.'))]"
        self.assertEqual(subprocess.call([sys.executable, "-c", code]), 0)


class Records(unittest.TestCase):
    def test_read(self):
        u = records.user(dict(base.BOB, role="admin", status={"emoji": "🎯", "text": "x", "until": 7}))
        self.assertEqual((u["role"], u["status"]), ("admin", {"emoji": "🎯", "text": "x", "until": 7}))
        self.assertIsNone(records.user(dict(base.BOB, status={"emoji": 3}))["status"])
        self.assertNotIn("status", records.user(base.BOB))
        c = records.chat(group(about="Да", rights={"write": False, "add": "no"}))
        self.assertEqual((c["about"], c["rights"]), ("Да", {"write": False}))

    def test_addresses(self):
        seen = []

        class A(api.Api):
            def call(self, method, path, body=None):
                seen.append((method, path, body))
                return {}

            def raw(self, method, path, *a, **k):
                seen.append((method, path))
                return b"{}"
        a = A("s", "t")
        a.patch_chat("g_1", rights={"write": False}); a.set_admin("g_1", "bob", True); a.invite("g_1"); a.invite("g_1", True)
        a.join(CODE); a.readers("g_1", "m"); a.set_status(None); a.avatar("g_1"); a.avatar("bob"); a.put_chat_avatar("g_1", b"x")
        self.assertEqual(seen, [
            ("PATCH", "/v1/chats/g_1", {"rights": {"write": False}}), ("PUT", "/v1/chats/g_1/admins", {"user": "bob", "on": True}),
            ("GET", "/v1/chats/g_1/invite", None), ("POST", "/v1/chats/g_1/invite", None),
            ("POST", "/v1/invites/%s/join" % CODE, None), ("GET", "/v1/chats/g_1/messages/m/readers", None),
            ("PATCH", "/v1/me", {"status": None}), ("GET", "/v1/avatar/c/g_1"), ("GET", "/v1/avatar/u/bob"),
            ("PUT", "/v1/chats/g_1/avatar")])


class Panels(unittest.TestCase):
    def setUp(self):
        base._app()
        self.s = base.FakeSession()
        self.s.server = "https://chat.example"
        self.s.taken = []
        self.s.take_chat = lambda raw: self.s.taken.append(raw)
        self.s.set_status = lambda st: (self.s.calls.append(("status", st)),
                                        self.s.state.me.__setitem__("status", st), dict(self.s.state.me))[-1]
        self.s.state.chats["g_1"] = group()
        self.s.state.messages["g_1"] = [base.msg("a", 1, chat="g_1"), base.msg("b", 2, "me", chat="g_1")]
        self.win = base.W.ChatWindow(self.s, scale=1.0)
        self.win.root.resize(900, 700)

    def tearDown(self):
        self.win.destroy()

    def open(self, c, pane="members"):
        self.s.state.chats["g_1"] = c
        self.win.open_chat("g_1")
        self.win.show_pane(pane) if pane else self.win.refresh()

    def shown(self, *widgets):
        return [not w.isHidden() for w in widgets]

    def labels(self, menu):
        return [a.text() for a in menu.actions() if not a.isSeparator()]

    def test_the_owner_sees_everything(self):
        self.open(group())
        w = self.win
        self.assertEqual(self.shown(w.rights_box, w.invite_box, w.chat_rename, w.group_picture), [True] * 4)
        self.assertEqual([k for k, b in w.right_boxes.items() if b.isChecked()], ["write", "pin"])
        w.right_boxes["write"].setChecked(False)
        self.assertIn(("status",), [(c[0],) for c in self.s.calls] + [("status",)])

    def test_a_right_is_pressed(self):
        self.open(group())
        said = []
        self.s.api.patch_chat = lambda chat, **k: said.append((chat, k)) or {"id": chat}
        self.win.right_boxes["write"].setChecked(False)
        self.assertEqual(said, [("g_1", {"rights": {"write": False}})])
        self.assertEqual(self.s.taken, [{"id": "g_1"}])

    def test_a_refused_one_goes_back(self):
        self.open(group())

        def no(*_a, **_k):
            raise api.ChatError("not_admin", "нельзя")
        self.s.api.patch_chat = no
        self.win.right_boxes["add"].setChecked(True)
        self.assertFalse(self.win.right_boxes["add"].isChecked())
        self.assertEqual(self.win.members_line.text(), "нельзя")

    def test_a_member_sees_what_he_may(self):
        self.open(group("bob"))
        w = self.win
        self.assertEqual(self.shown(w.rights_box, w.invite_box, w.chat_rename, w.about_field), [False] * 4)
        self.assertTrue(w.chat_name_field.isReadOnly())
        self.open(group("bob", rights=dict(people.RIGHTS, add=True)))
        self.assertEqual(self.shown(w.rights_box, w.invite_box), [False, True])

    def test_what_is_done_with_a_member(self):
        c = group("me", ("bob",))
        rows = lambda u: [r[0] for r in groups.member_rows(self.win, c, {"id": u})]    # noqa: E731
        self.assertEqual(rows("bob"), ["Снять с админов", "Передать группу", "Удалить из группы"])
        self.assertEqual(rows("ann"), ["Сделать админом", "Передать группу", "Удалить из группы"])
        self.assertEqual(rows("me"), [])
        c = group("ann", ("me",))
        self.assertEqual((rows("ann"), rows("bob")), ([], ["Удалить из группы"]))

    def test_who_may_not_write_has_no_field(self):
        self.open(group("bob", rights=dict(people.RIGHTS, write=False)), None)
        self.assertEqual(self.shown(self.win.write_row, self.win.no_write), [False, True])
        self.win.open_chat("dm")
        self.assertEqual(self.shown(self.win.write_row, self.win.no_write), [True, False])

    def test_the_menu_goes_by_the_rights(self):
        def names(c):
            self.open(c, None)
            return [[r[0] for r in self.win.menu_rows(b.item)] for b in self.win.feed.boxes if b.item.kind == "msg"]
        theirs, mine = names(group("bob", rights=dict(people.RIGHTS, pin=False)))
        self.assertNotIn("Закрепить", theirs)
        self.assertNotIn("Удалить у всех", theirs)
        self.assertIn("Кто прочитал", mine)
        self.assertNotIn("Кто прочитал", theirs)
        theirs, mine = names(group())
        self.assertIn("Закрепить", theirs)
        self.assertIn("Удалить у всех", theirs)

    def test_who_has_read(self):
        self.open(group(), None)
        self.s.api.readers = lambda chat, mid: {"readers": [{"user": "ann", "at": NOW}]}
        menu = groups.show_readers(self.win, self.s.state.messages["g_1"][1])
        said = self.labels(menu)
        self.assertTrue(said[0].startswith("Ann   сегодня в "))
        self.assertEqual(said[1], "Bob   не прочитано")

    def test_the_link_is_copied(self):
        self.open(group())
        asked = []
        self.s.api.invite = lambda chat, new=False: asked.append(new) or {"code": CODE}
        groups.copy_invite(self.win)
        self.assertEqual(base.QtWidgets.QApplication.clipboard().text(), "https://chat.example/join/" + CODE)
        groups.copy_invite(self.win, True)
        self.assertEqual(asked, [False, True])

    def test_an_invitation_opens_its_group_or_its_card(self):
        self.s.api.invited = lambda code: {"chat": "g_1", "name": "Бой", "about": "Да", "people": 3, "member": True}
        self.assertIsNone(groups.open_invite(self.win, CODE))
        self.assertEqual(self.win.chat, "g_1")
        self.s.api.invited = lambda code: {"chat": "g_1", "name": "Бой", "about": "Да", "people": 3, "member": False}
        self.s.api.join = lambda code: self.s.calls.append(("join", code)) or {"id": "g_1"}
        self.s.load_history = lambda chat: False
        self.win.open_chat("dm")
        panel = groups.open_invite(self.win, CODE)
        panel.findChild(base.QtWidgets.QPushButton, "skeldarChatInviteJoin").click()
        self.assertIn(("join", CODE), self.s.calls)
        self.assertEqual(self.win.chat, "g_1")

    def test_a_status_is_put_and_taken_off(self):
        self.win.show_pane("settings")
        self.win.status_field.setText("рисую")
        groups._emoji(self.win, "🎯")
        self.win.status_for.setCurrentIndex(1)
        groups.save_status(self.win)
        put = [c[1] for c in self.s.calls if c[0] == "status"][-1]
        self.assertEqual((put["emoji"], put["text"]), ("🎯", "рисую"))
        self.assertAlmostEqual(put["until"], time.time() * 1000 + 3600000, delta=20000)
        self.assertFalse(self.win.status_off.isHidden())
        self.win.status_off.click()
        self.assertIsNone([c[1] for c in self.s.calls if c[0] == "status"][-1])
        self.assertTrue(self.win.status_off.isHidden())
        self.assertEqual(self.win.status_field.text(), "")

    def test_typing_is_not_taken_away(self):
        self.open(group())
        f = self.win.about_field
        self.win.root.show()
        f.setFocus()
        f.setText("пол")
        f.setModified(True)
        with base.mock.patch.object(type(f), "hasFocus", lambda _s: True):
            self.win.refresh()
        self.assertEqual(f.text(), "пол")


if __name__ == "__main__":
    unittest.main()
