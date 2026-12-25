"""The list of chats: pinned, muted, archived, marked unread, folders, drafts (2026-12-25)."""
import os
import shutil
import tempfile
import unittest

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")

import tests  # noqa: F401
from tests import test_chat_window as T

from maya_chat import chatlist as L
from maya_chat import look, notify, records
from maya_chat import session as S
from maya_chat import store as St
from maya_chat import window as W

OWN = {"pin": 0, "mute": 0, "archived": False, "unread": False}


def chat(cid, at=0, unread=0, kind="dm", draft=None, **own):
    out = {"id": cid, "kind": kind, "name": cid, "unread": unread, "members": [],
           "last": {"at": at} if at else None, "prefs": dict(OWN, **own)}
    if draft:
        out["draft"] = draft
    return out


class Pure(unittest.TestCase):
    def test_the_pinned_first_the_last_pinned_on_top_a_draft_counts_as_new(self):
        rows = [chat("old", 1), chat("new", 9), chat("p1", 1, pin=5), chat("p2", 1, pin=7),
                chat("written", 2, draft={"text": "x", "at": 20}),
                chat("cleared", 2, draft={"text": "", "at": 30})]
        self.assertEqual([c["id"] for c in look.ordered(rows)],
                         ["p2", "p1", "written", "new", "cleared", "old"])

    def test_muted_until_or_for_ever(self):
        self.assertTrue(L.muted(chat("a", mute=-1), 100))
        self.assertTrue(L.muted(chat("a", mute=101), 100))
        self.assertFalse(L.muted(chat("a", mute=100), 100))
        self.assertFalse(L.muted({"id": "from an older server"}, 100))

    def test_the_icon_does_not_count_the_muted_and_the_archived(self):
        rows = [chat("a", unread=3), chat("b", unread=5, mute=-1), chat("c", unread=7, archived=True),
                chat("d"),
                dict(chat("e"), prefs=dict(OWN, unread=True))]
        self.assertEqual(look.total_unread(rows, 0), 4)

    def test_a_folder_shows_its_chats_the_archive_only_the_archived(self):
        f = [{"id": "x", "name": "Shots", "chats": ["a", "c"]}]
        a, b, c = chat("a"), chat("b", kind="group"), chat("c", archived=True)
        shown = lambda tab: [i["id"] for i in (a, b, c) if look.shows(i, tab, f)]  # noqa: E731
        self.assertEqual(shown("all"), ["a", "b"])
        self.assertEqual(shown("groups"), ["b"])
        self.assertEqual(shown("f:x"), ["a"])
        self.assertEqual(shown(L.ARCHIVE), ["c"])
        self.assertEqual([k for k, _n in L.tabs(f, look.TABS)], ["all", "dm", "groups", "f:x"])

    def test_folders_change_without_losing_each_other(self):
        f = [{"id": "x", "name": "X", "chats": ["a"]}, {"id": "y", "name": "Y", "chats": []}]
        self.assertEqual(L.with_chat(f, "y", "a", True)[1]["chats"], ["a"])
        self.assertEqual(L.with_chat(f, "x", "a", False)[0]["chats"], [])
        self.assertEqual([i["id"] for i in L.moved(f, "x", 1)], ["y", "x"])
        self.assertEqual(f[0]["chats"], ["a"])

    def test_records(self):
        ev = records.event({"kind": "prefs", "seq": 4, "chat_id": "a", "prefs": {"pin": 3, "archived": True}})
        self.assertEqual(ev["prefs"], dict(OWN, pin=3, archived=True))
        ev = records.event({"kind": "draft", "seq": 5, "chat_id": "a", "draft": {"text": "h", "at": 1}, "tag": "t"})
        self.assertEqual((ev["draft"]["text"], ev["tag"]), ("h", "t"))
        self.assertEqual(records.folders([{"id": "x", "name": "X", "chats": ["a"]}, 5, {"id": ""}]),
                         [{"id": "x", "name": "X", "chats": ["a"]}])


class Proto(object):
    def __init__(self):
        self.sent, self.up, self.outbox = [], True, []

    def push(self, frame):
        if self.up:
            self.sent.append(frame)
        return self.up


class Session(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp()
        self.addCleanup(shutil.rmtree, self.root, True)
        self.s = S.Session("https://x", St.Store(self.root), link_factory=lambda *a: None)
        self.s.state.me = {"id": "me"}
        self.s.api = object()
        self.s.protocol = Proto()
        self.s.state.chats = {"a": chat("a")}

    def test_a_draft_written_without_a_link_goes_with_the_next_one(self):
        self.s.protocol.up = False
        self.assertTrue(self.s.set_draft("a", "half"))
        self.s._on_draft({"chat_id": "a", "draft": {"text": "older", "at": 1}, "tag": "x"})
        self.assertEqual(L.draft(self.s.state.chats["a"]), "half")
        self.s.protocol.up = True
        self.s._push_drafts()
        self.s._push_drafts()
        self.assertEqual([f["text"] for f in self.s.protocol.sent], ["half"])

    def test_my_own_draft_come_back_changes_nothing_anothers_does(self):
        self.s.set_draft("a", "ab")
        self.s._on_draft({"chat_id": "a", "draft": {"text": "a", "at": 1}, "tag": self.s.tag})
        self.assertEqual(L.draft(self.s.state.chats["a"]), "ab")
        self.s._on_draft({"chat_id": "a", "draft": {"text": "Unreal", "at": 1}, "tag": "x"})
        self.assertEqual(L.draft(self.s.state.chats["a"]), "Unreal")

    def test_reading_takes_the_mark_away_even_with_nothing_new(self):
        c = self.s.state.chats["a"]
        c["prefs"]["unread"], c["read_upto"] = True, 4
        self.assertTrue(self.s.read("a"))
        self.assertEqual(self.s.protocol.sent[-1]["upto"], 4)
        self.assertFalse(c["prefs"]["unread"])
        self.assertFalse(self.s.read("a"))

    def test_folders_are_kept(self):
        self.s._on_folders({"folders": [{"id": "x", "name": "X", "chats": ["a"]}]})
        self.assertEqual(St.Store(self.root).folders()[0]["name"], "X")

    def test_a_chat_renamed_keeps_what_is_mine(self):
        self.s.state.chats["a"]["prefs"]["pin"] = 9
        self.s._on_chat({"chat": {"id": "a", "kind": "group", "name": "New", "members": []}})
        self.assertEqual(self.s.state.chats["a"]["prefs"]["pin"], 9)


class Window(unittest.TestCase):
    def setUp(self):
        T._app()
        W._VARS.clear() if hasattr(W, "_VARS") else None
        self.s = T.FakeSession()
        for c in self.s.state.chats.values():
            c["prefs"] = dict(OWN)
        self.win = W.ChatWindow(self.s)
        self.addCleanup(self.win.destroy)
        self.win.root.resize(900, 600)
        self.win.set_tab("all")
        self.win.refresh()

    def rows(self):
        return [r["id"] for r in self.win.list.rows if r["kind"] in ("chat", "archive")]

    def labels(self, cid="dm"):
        return [r[0] for r in L.chat_rows(self.win, cid) if r]

    def test_the_archive_is_a_row_that_opens(self):
        self.s.state.chats["dm2"]["prefs"]["archived"] = True
        self.win.refresh()
        self.assertEqual(self.rows(), ["archive:row", "dm"])
        self.assertEqual(self.win.list.rows[0]["time"], "3")
        self.win.show_archive(True)
        self.assertEqual(self.rows(), ["archive:row", "dm2"])
        self.assertIn(u"Вернуть из архива", self.labels("dm2"))
        self.s.state.chats["dm2"]["prefs"]["archived"] = False
        self.win.refresh()                      # the last one left: back to the list
        self.assertEqual(self.rows(), ["dm", "dm2"])

    def test_search_finds_the_archived(self):
        self.s.state.chats["dm2"]["prefs"]["archived"] = True
        self.win._searched("ann")
        self.assertEqual(self.rows(), ["dm2"])

    def test_the_menu_says_what_a_press_will_do(self):
        self.assertEqual(self.labels()[:4], [u"Закрепить", u"Без звука", u"Отметить непрочитанным", u"В архив"])
        self.s.state.chats["dm"]["prefs"].update(pin=5, mute=-1, unread=True)
        self.assertEqual(self.labels()[:3], [u"Открепить", u"Включить звук", u"Отметить прочитанным"])

    def test_presses(self):
        by = dict((r[0], r[1]) for r in L.chat_rows(self.win, "dm") if r)
        by[u"Закрепить"]()
        self.assertEqual(self.s.calls[-1], ("prefs", "dm", {"pin": True}))
        by[u"Без звука"][0][1]()
        until = self.s.calls[-1][2]["mute"]
        self.assertAlmostEqual(until, L.now_ms() + L.HOUR, delta=5000)
        by[u"Без звука"][2][1]()
        self.assertEqual(self.s.calls[-1][2], {"mute": -1})
        self.win.ask_name = lambda title, now: "Shots"
        by[u"В папку"][-1][1]()
        self.assertEqual(self.s.calls[-1], ("folders", [{"id": "", "name": "Shots", "chats": ["dm"]}]))

    def test_a_folder_is_a_tab_and_goes_when_it_is_deleted(self):
        self.s.state.folders = [{"id": "x", "name": "Shots", "chats": ["dm2"]}]
        self.win.set_tab("f:x")
        self.assertEqual(self.rows(), ["dm2"])
        self.assertFalse([r for r in self.win.list.rows if r["kind"] == "person"])
        self.s.state.folders = []
        self.win.refresh()
        self.assertEqual(self.win.tab, "all")

    def test_many_folders_scroll_and_the_chosen_is_in_sight(self):
        self.s.state.folders = [{"id": str(i), "name": "Folder %d" % i, "chats": []} for i in range(8)]
        self.win.tabs.resize(self.win.px(264), self.win.px(30))
        self.win.set_tab("f:7")
        rect = next(r for k, _l, r, _c in self.win.tabs.rects() if k == "f:7")
        self.assertTrue(0 <= rect.left() and rect.right() <= self.win.tabs.width() + 1)
        self.win.set_tab("all")
        self.assertEqual(self.win.tabs.rects()[0][2].left() >= 0, True)

    def test_a_draft_waits_in_its_chat(self):
        self.win.open_chat("dm")
        self.win.composer.setPlainText("half a thought")
        self.win.open_chat("dm2")
        self.assertEqual(self.win.composer.toPlainText(), "")
        self.assertIn(("draft", "dm", "half a thought"), self.s.calls)
        row = next(r for r in self.win.list.rows if r["id"] == "dm")
        self.assertEqual((row["prefix"], row["text"]), (L.DRAFT, "half a thought"))
        self.assertNotIn(("typing", "dm2"), self.s.calls)
        self.win.open_chat("dm")
        self.assertEqual(self.win.composer.toPlainText(), "half a thought")
        self.win.send_now()
        self.assertIn(("draft", "dm", ""), self.s.calls)

    def test_a_draft_from_unreal_shows_unless_something_is_typed_here(self):
        self.win.open_chat("dm")
        c = self.s.state.chats["dm"]
        c["draft"] = {"text": "from Unreal", "at": 5}
        self.win.refresh()
        self.assertEqual(self.win.composer.toPlainText(), "from Unreal")
        self.win.composer.setPlainText("from Unreal and mine")
        c["draft"] = {"text": "newer there", "at": 6}
        self.win.refresh()
        self.assertEqual(self.win.composer.toPlainText(), "from Unreal and mine")

    def test_an_edit_gives_the_draft_back(self):
        self.win.open_chat("dm")
        self.win.composer.setPlainText("mine to finish")
        self.win.start_edit(self.s.state.messages["dm"][1])
        self.assertEqual(self.win.composer.toPlainText(), "mine")
        self.win.cancel_bar()
        self.assertEqual(self.win.composer.toPlainText(), "mine to finish")
        self.assertNotIn(("draft", "dm", "mine"), self.s.calls)

    def test_a_muted_chat_tells_of_nothing(self):
        said = []
        old = notify.say, notify.ring
        notify.say, notify.ring = (lambda *a, **k: said.append(a) or True), (lambda: said.append("ring") or True)
        self.addCleanup(lambda: (setattr(notify, "say", old[0]), setattr(notify, "ring", old[1])))
        m = {"message": T.msg("n", 9, frm="ann", chat="dm2")}
        self.s.state.chats["dm2"]["prefs"]["mute"] = -1
        notify.heard(self.s, "message", m)
        self.assertEqual(said, [])
        self.s.state.chats["dm2"]["prefs"]["mute"] = 0
        notify.heard(self.s, "message", m)
        self.assertEqual(len(said), 2)


if __name__ == "__main__":
    unittest.main()
