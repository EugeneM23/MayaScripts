"""One chat session per Maya: the account, the state, the live link, the listeners.

The session applies every server event to `state` and the disk cache, then tells its listeners
fn(kind, data) - the window (plan 3) draws from `state` and never talks to the server itself.

A send is kept as a PENDING message (state "sending") and in the outbox until its ack; the message
event that comes before the ack replaces it. A refused send stays pending as "failed" with the
server's text, and `retry(cid)` sends it again.

HTTP calls run where they are called (on Maya's main thread); each is one short request.
"""
import os
import sys
import time
import uuid

from . import api as _api
from . import markup, records, spots
from . import store as _store

TYPING_S = 3     # at most one typing frame a chat this often
HISTORY = 50
BATCH = 100      # messages a forward or a hide names at once (the server's limit)
STUN = [{"urls": ["stun:stun.cloudflare.com:3478"]}]
TURN_EARLY_S = 3600          # ask again an hour before the credentials expire
TURN_RETRY_S = 300           # after a failure, STUN for five minutes


class State(object):
    def __init__(self):
        self.status = "signed_out"      # signed_out | connecting | online | offline
        self.me = None
        self.chats = {}                 # id -> chat
        self.messages = {}              # chat id -> [message] by seq
        self.pending = {}               # chat id -> [local message, "state" sending | failed]
        self.friends = {"friends": [], "incoming": [], "outgoing": []}
        self.people = []                # everybody but me, read by read_people()
        self.online = {}                # user id -> {"online", "last_seen"}
        self.typing = {}                # chat id -> {user id: monotonic time}
        self.reads = {}                 # chat id -> {user id: upto}
        self.folders = []               # my own: [{id, name, chats}]
        self.downloads = {}             # file id -> {state, progress, error, then} (files.py)
        self.calls = {}                 # call id -> view (calls.py)


def _now_ms():
    return int(time.time() * 1000)


class Session(object):
    def __init__(self, server, store, api_factory=_api.Api, link_factory=None):
        from . import link as _link
        self.server = server
        self.store = store
        self.api_factory = api_factory
        self.link_factory = link_factory or _link.QtLink
        self._link_module = _link
        self.state = State()
        self.api = None
        self.link = None
        self.protocol = None
        self.listeners = []
        self._typed = {}
        self.tag = uuid.uuid4().hex     # my own drafts are known by it when they come back

    # ---------------------------------------------------------------- listeners
    def listen(self, fn):
        if fn not in self.listeners:
            self.listeners.append(fn)

    def unlisten(self, fn):
        if fn in self.listeners:
            self.listeners.remove(fn)

    def tell(self, kind, data=None):
        for fn in list(self.listeners):
            try:
                fn(kind, data)
            except Exception as exc:  # a listener's failure must not stop the session
                sys.stderr.write("maya_chat: a listener failed on %s: %s\n" % (kind, exc))

    # ---------------------------------------------------------------- the account
    def start(self):
        """Signed in from the cache when it holds a token; the live link and a fresh read."""
        token = self.store.token()
        if not token:
            self._status("signed_out")
            return False
        self._load_cache()
        self._connect(token)
        try:
            self.resync()
        except _api.ChatError as exc:
            if exc.code == "bad_token":
                self.sign_out()
                return False
        return True

    def sign_in(self, nick, name=None):
        folded = records.nick(nick)
        if folded is None:
            raise _api.ChatError("bad_nick", "A nick is 3-24 letters a-z, digits or _")
        answer = self.api_factory(self.server).register(folded)
        return self._signed_in(answer["token"], answer["user"])

    def sign_in_code(self, code):
        """The token from another machine (its code)."""
        token = str(code or "").strip()
        me = self.api_factory(self.server, token).me()
        return self._signed_in(token, me)

    def _signed_in(self, token, me):
        self.stop()
        self.state = State()
        self.store.set_token(token)
        self.store.set_me(records.user(me))
        self.store.set_since(0)
        self.store.set_outbox([])
        self.start()
        return self.state.me

    def code(self):
        """This account's sign-in code, to sign in on another machine."""
        return self.store.token()

    def end_calls(self):
        """The call window hangs up and the rings stop (signing out, the session closing):
        told as "calls_end" while the link is still up, so the leave reaches the server."""
        self.tell("calls_end")

    def sign_out(self):
        self.end_calls()
        self.stop()
        self.store.forget()
        self.state = State()
        self._status("signed_out")

    def stop(self):
        if self.link is not None:
            self.link.stop()
        self.link = None
        self.protocol = None

    def _status(self, status):
        if self.state.status != status:
            self.state.status = status
            self.tell("status", status)

    # ---------------------------------------------------------------- the cache
    def _load_cache(self):
        st = self.state
        st.me = self.store.me()
        st.chats = {c["id"]: c for c in self.store.chats() if isinstance(c, dict) and "id" in c}
        st.messages = {cid: self.store.messages(cid) for cid in st.chats}
        st.folders = records.folders(self.store.folders())
        st.pending = {}
        for msg in self.store.outbox():
            if msg.get("type") != "send":
                continue                    # a forward waits in the outbox, never in the feed
            st.pending.setdefault(msg["chat"], []).append(self._pending_of(msg))

    def _pending_of(self, msg):
        return {"cid": msg["cid"], "chat": msg["chat"], "text": msg["text"],
                "reply_to": msg.get("reply_to"), "quote": msg.get("quote"),
                "at": msg.get("at") or _now_ms(),
                "from_id": (self.state.me or {}).get("id"), "state": "sending", "error": None,
                "file": records.file(msg.get("file_meta")) if msg.get("file") else None,
                "album": msg.get("album"), "spot": spots.read(msg.get("spot")),
                "upload": None}

    def _save_chats(self):
        self.store.set_chats(self.state.chats.values())

    def _save_outbox(self):
        if self.protocol is not None:
            self.store.set_outbox(self.protocol.outbox)

    # ---------------------------------------------------------------- the link
    def _connect(self, token):
        self.api = self.api_factory(self.server, token)
        p = self._link_module.Protocol(since=self.store.since(), outbox=self.store.outbox())
        p.on_event = self._event
        p.on_ack = self._ack
        p.on_error = self._error
        p.on_resync = self._resync_frame
        p.on_caught_up = self._caught_up
        p.on_state = self._link_state
        self.protocol = p
        self._status("connecting")
        self.link = self.link_factory(self.server, token, p)
        self.link.start()

    def _link_state(self, state):
        self._status({"open": "online", "connecting": "connecting"}.get(state, "offline"))

    def _caught_up(self, seq):
        self._push_drafts()
        self.store.set_since(self.protocol.since)
        # the catch-up replays every newcomer of the last 30 days, accounts deleted since among
        # them (the test runs' - 170 of them once): the server's own list is the one to show
        try:
            self.read_people(tell=False)
        except _api.ChatError:
            pass
        self.tell("caught_up", seq)

    def _resync_frame(self):
        try:
            self.resync()
        except _api.ChatError as exc:
            self.tell("error", {"code": exc.code, "text": exc.text})

    def resync(self):
        """Everything again over HTTP: me, the chats, the newest messages, the friends."""
        st = self.state
        me = records.user(self.api.me())
        st.me = me
        self.store.set_me(me)
        answer = self.api.chats()
        chats = {}
        for raw in answer.get("chats", []):
            try:
                c = records.chat(raw)
            except records.Bad:
                continue
            chats[c["id"]] = c
            mine = (st.chats.get(c["id"]) or {}).get("draft") or {}
            if mine.get("waits"):
                c["draft"] = mine           # written while there was no link
        st.chats = chats
        if "folders" in answer:
            self._on_folders({"folders": records.folders(answer["folders"])})
        # a call that has not ended is learnt again from its events; one held from before a
        # resync may have ended unseen
        st.calls = {k: v for k, v in (st.calls or {}).items() if v.get("state") == "ended"}
        for cid in list(st.messages):
            if cid not in chats:
                st.messages.pop(cid, None)
        for cid in chats:
            fresh = [records.message(m) for m in self.api.history(cid, limit=HISTORY)]
            held = st.messages.get(cid, [])
            if fresh:
                #  hidden for me while away: not among the server's newest any more
                ids = set(m["id"] for m in fresh)
                lo, hi = fresh[0]["seq"], fresh[-1]["seq"]
                lo, hi = min(lo, hi), max(lo, hi)
                held = [m for m in held if m["id"] in ids or not lo <= m["seq"] <= hi]
            st.messages[cid] = records.merge(held, fresh)
            self.store.set_messages(cid, st.messages[cid])
        self._save_chats()
        try:
            self.read_people(tell=False)
        except _api.ChatError:
            pass
        seq = int(answer.get("seq") or 0)
        if self.protocol is not None:
            self.protocol.since = max(self.protocol.since, seq)
            self.store.set_since(self.protocol.since)
        self.tell("resync")

    def _read_friends(self):
        answer = self.api.friends()
        st = self.state
        st.friends = {k: [records.user(u) for u in answer.get(k, [])]
                      for k in ("friends", "incoming", "outgoing")}
        for u in st.friends["friends"]:
            if "online" in u:
                st.online[u["id"]] = {"online": u["online"], "last_seen": u["last_seen"]}

    def read_people(self, tell=True):
        """Everybody in the studio but me, with presence."""
        if self.api is None or self.state.me is None:
            raise _api.ChatError("signed_out", "Sign in first")
        st = self.state
        st.people = [records.user(u) for u in self.api.people()]
        for u in st.people:
            if "online" in u:
                st.online[u["id"]] = {"online": u["online"], "last_seen": u["last_seen"]}
        if tell:
            self.tell("people")
        return st.people

    # ---------------------------------------------------------------- events
    def _event(self, e):
        handler = getattr(self, "_on_" + e["kind"], None)
        if handler is not None:
            handler(e)
        if "seq" in e and self.protocol is not None:
            self.store.set_since(self.protocol.since)
        self.tell(e["kind"], e)

    def _on_message(self, e):
        m = e["message"]
        st = self.state
        chat = m["chat"]
        known = any(x["id"] == m["id"] for x in st.messages.get(chat, []))
        st.messages[chat] = records.merge(st.messages.get(chat, []), [m])
        self.store.set_messages(chat, st.messages[chat])
        mine = st.me is not None and m["from_id"] == st.me["id"]
        if mine and m.get("cid"):
            self._drop_pending(chat, m["cid"])
        c = st.chats.get(chat)
        if c is None:
            self._refresh_chats()
            return
        if not c.get("last") or c["last"]["seq"] <= m["seq"]:
            c["last"] = m
        if mine:
            c["read_upto"] = max(c.get("read_upto", 0), m["seq"])
        elif not known:
            c["unread"] = c.get("unread", 0) + 1
            if self.calls_me(m):
                c["mentions"] = c.get("mentions", 0) + 1
        self.state.typing.get(chat, {}).pop(m["from_id"], None)
        self._save_chats()

    def calls_me(self, message):
        """Whether the message names me, @nick."""
        return markup.names(message.get("text"), (self.state.me or {}).get("nick"))

    def _change(self, chat, mid, **fields):
        msgs = self.state.messages.get(chat, [])
        for i, m in enumerate(msgs):
            if m["id"] == mid:
                msgs[i] = dict(m, **fields)
                c = self.state.chats.get(chat)
                if c and c.get("last") and c["last"]["id"] == mid:
                    c["last"] = msgs[i]
                    self._save_chats()
                self.store.set_messages(chat, msgs)
                return

    def _pins(self, chat, change):
        """The chat's pinned messages through `change(list)`."""
        c = self.state.chats.get(chat)
        if c is not None and "pins" in c:
            c["pins"] = change(c["pins"])
            self._save_chats()

    def _on_pinned(self, e):
        c = self.state.chats.get(e["chat_id"])
        if c is None:
            return
        rest = [m for m in c.get("pins", []) if m["id"] != e["id"]]
        add = [e["message"]] if e["on"] and e["message"] else []
        c["pins"] = records.merge(rest, add)
        self._save_chats()

    def _on_hidden(self, e):
        """Messages I deleted for myself, here or on another machine."""
        chat, gone = e["chat_id"], set(e["ids"])
        st = self.state
        st.messages[chat] = [m for m in st.messages.get(chat, []) if m["id"] not in gone]
        self.store.set_messages(chat, st.messages[chat])
        c = st.chats.get(chat)
        if c is None:
            return
        c["last"], c["unread"], c["mentions"] = e["last"], e["unread"], e["mentions"]
        if "pins" in c:
            c["pins"] = [m for m in c["pins"] if m["id"] not in gone]
        self._save_chats()

    def _on_prefs(self, e):
        c = self.state.chats.get(e["chat_id"])
        if c is not None:
            c["prefs"] = e["prefs"]
            self._save_chats()

    def _on_draft(self, e):
        c = self.state.chats.get(e["chat_id"])
        if c is None or e.get("tag") == self.tag or (c.get("draft") or {}).get("waits"):
            return
        c["draft"] = e["draft"]
        self._save_chats()

    def _on_folders(self, e):
        self.state.folders = e["folders"]
        self.store.set_folders(e["folders"])

    def set_prefs(self, chat, **what):
        """pin / archived / unread: a bool; mute: until when (ms), -1 for ever, 0 not."""
        self._need()
        return self.protocol.push(dict({"type": "prefs", "chat": chat}, **what))

    def set_folders(self, folders):
        self._need()
        return self.protocol.push({"type": "folders", "list": folders})

    def set_draft(self, chat, text):
        """What is written and not sent; without a link it waits and goes with the next one."""
        c = self.state.chats.get(chat)
        text = text if (text or "").strip() else ""
        if c is None or ((c.get("draft") or {}).get("text") or "") == text:
            return False
        c["draft"] = {"text": text, "at": _now_ms(), "waits": True}
        self._push_drafts()
        self._save_chats()
        self.tell("draft_local", {"chat_id": chat})
        return True

    def _push_drafts(self):
        for cid, c in self.state.chats.items():
            d = c.get("draft") or {}
            if d.get("waits") and self.protocol is not None and self.protocol.push(
                    {"type": "draft", "chat": cid, "text": d["text"], "tag": self.tag}):
                c["draft"] = {"text": d["text"], "at": d["at"]}

    def _on_edited(self, e):
        self._change(e["chat_id"], e["id"], text=e["text"], edited_at=e["edited_at"])
        self._pins(e["chat_id"], lambda pins: [
            dict(m, text=e["text"]) if m["id"] == e["id"] else m for m in pins])

    def _on_deleted(self, e):
        self._change(e["chat_id"], e["id"], text="", deleted=True)
        self._pins(e["chat_id"], lambda pins: [m for m in pins if m["id"] != e["id"]])

    def _on_read(self, e):
        chat = e["chat_id"]
        st = self.state
        st.reads.setdefault(chat, {})[e["user_id"]] = e["upto"]
        c = st.chats.get(chat)
        if c is not None and st.me is not None and e["user_id"] == st.me["id"]:
            c["read_upto"] = max(c.get("read_upto", 0), e["upto"])
            c["unread"] = records.unread(c, st.messages.get(chat, []), st.me["id"])
            c["mentions"] = sum(1 for m in st.messages.get(chat, []) if m["seq"] > c["read_upto"]
                                and m["from_id"] != st.me["id"] and self.calls_me(m))
            self._save_chats()

    def _on_chat(self, e):
        c = e["chat"]
        old = self.state.chats.get(c["id"], {})
        for key in ("last", "unread", "mentions", "read_upto", "pins", "prefs", "draft"):
            if key not in c and key in old:
                c[key] = old[key]
        c.setdefault("unread", 0)
        c.setdefault("read_upto", 0)
        self.state.chats[c["id"]] = c
        self.state.messages.setdefault(c["id"], self.store.messages(c["id"]))
        self._save_chats()

    def take_chat(self, raw):
        """A chat the server answered a press with, as if its event had come."""
        c = records.chat(raw)
        self._on_chat({"chat": c})
        self.tell("chat", {"chat": self.state.chats[c["id"]]})

    def set_status(self, status):
        """My status {emoji, text, until}, None takes it off; everybody hears it."""
        me = records.user(self.api.set_status(status))
        self._on_user({"user": me})
        self.tell("user", {"user": me})
        return me

    def _on_member_added(self, e):
        c = self.state.chats.get(e["chat_id"])
        if c is None:
            self._refresh_chats()
            return
        if not any(u["id"] == e["user"]["id"] for u in c["members"]):
            c["members"].append(e["user"])
            self._save_chats()

    def _on_member_removed(self, e):
        st = self.state
        chat = e["chat_id"]
        if st.me is not None and e["user_id"] == st.me["id"]:
            st.chats.pop(chat, None)
            st.messages.pop(chat, None)
            st.pending.pop(chat, None)
        elif chat in st.chats:
            c = st.chats[chat]
            c["members"] = [u for u in c["members"] if u["id"] != e["user_id"]]
            c["admin"] = e.get("admin")
        self._save_chats()

    def _friend_lists(self, user=None, drop=None):
        lists = self.state.friends
        for key in lists:
            lists[key] = [u for u in lists[key] if u["id"] not in (drop or ())]
        return lists

    def _on_friend_request(self, e):
        self._friend_lists(drop=[e["user"]["id"]])["incoming"].append(e["user"])

    def _on_request_sent(self, e):
        self._friend_lists(drop=[e["user"]["id"]])["outgoing"].append(e["user"])

    def _on_friend_added(self, e):
        self._friend_lists(drop=[e["user"]["id"]])["friends"].append(e["user"])

    def _on_friend_removed(self, e):
        self._friend_lists(drop=[e["user_id"]])

    def _on_request_cancelled(self, e):
        me = (self.state.me or {}).get("id")
        other = e["to_id"] if e["from_id"] == me else e["from_id"]
        lists = self.state.friends
        lists["incoming"] = [u for u in lists["incoming"] if u["id"] != other]
        lists["outgoing"] = [u for u in lists["outgoing"] if u["id"] != other]

    def _on_user(self, e):
        u = e["user"]
        st = self.state
        if st.me is not None and st.me["id"] == u["id"]:
            st.me = dict(st.me, **u)
            self.store.set_me(st.me)
        for lst in list(st.friends.values()) + [st.people]:
            for i, x in enumerate(lst):
                if x["id"] == u["id"]:
                    lst[i] = dict(x, **u)
        if (st.me is None or st.me["id"] != u["id"])                 and not any(x["id"] == u["id"] for x in st.people):
            st.people.append(dict(u))           # a newcomer: everybody sees everybody
        for c in st.chats.values():
            for i, x in enumerate(c["members"]):
                if x["id"] == u["id"]:
                    c["members"][i] = dict(x, **u)
        self._save_chats()

    def _on_user_gone(self, e):
        """An account was deleted: it leaves every list."""
        gone = e["user_id"]
        st = self.state
        st.people = [u for u in st.people if u["id"] != gone]
        for k in list(st.friends):
            st.friends[k] = [u for u in st.friends[k] if u["id"] != gone]
        st.online.pop(gone, None)

    def _on_presence(self, e):
        st = self.state
        seen = {"online": e["online"], "last_seen": e["last_seen"]}
        st.online[e["user_id"]] = seen
        for lst in (list(st.friends.values()) + [st.people]
                    + [c["members"] for c in st.chats.values()]):
            for i, x in enumerate(lst):
                if x["id"] == e["user_id"]:
                    lst[i] = dict(x, **seen)

    def _on_reaction(self, e):
        self._react_local(e["chat_id"], e["id"], e["emoji"], e["user_id"], e["on"])

    def _react_local(self, chat, mid, emoji, user_id, on):
        st = self.state
        msgs = st.messages.get(chat, [])
        for i, m in enumerate(msgs):
            if m["id"] == mid:
                msgs[i] = dict(m, reactions=records.toggled(m.get("reactions"), emoji, user_id, on))
                self.store.set_messages(chat, msgs)
                c = st.chats.get(chat)
                if c is not None and (c.get("last") or {}).get("id") == mid:
                    c["last"] = msgs[i]
                return msgs[i]
        return None

    def react(self, chat, message_id, emoji):
        """My reaction on a message toggled; answers whether it is on now (None offline)."""
        self._need()
        m = next((x for x in self.state.messages.get(chat, []) if x["id"] == message_id), None)
        if m is None or m.get("deleted"):
            return None
        me = self.state.me["id"]
        on = me not in (m.get("reactions") or {}).get(emoji, [])
        if not self.protocol.push({"type": "react", "chat": chat, "id": message_id,
                                   "emoji": emoji, "on": on}):
            return None
        self._react_local(chat, message_id, emoji, me, on)
        self.tell("reaction", {"chat_id": chat, "id": message_id, "user_id": me,
                               "emoji": emoji, "on": on, "local": True})
        return on

    def set_avatar(self, data, content_type="image/jpeg"):
        """My picture uploaded; the server's user event brings avatar_v to everybody."""
        self._need()
        me = records.user(self.api.put_avatar(data, content_type))
        self.state.me = dict(self.state.me, **me)
        self.store.set_me(self.state.me)
        self._on_user({"user": me})
        self.tell("user", {"user": me})
        return me

    def _on_typing(self, e):
        self.state.typing.setdefault(e["chat_id"], {})[e["user_id"]] = time.monotonic()

    def _refresh_chats(self):
        try:
            answer = self.api.chats()
        except _api.ChatError:
            return
        for raw in answer.get("chats", []):
            try:
                c = records.chat(raw)
            except records.Bad:
                continue
            if c["id"] not in self.state.chats:
                self.state.chats[c["id"]] = c
                self.state.messages[c["id"]] = [records.message(m) for m in self.api.history(c["id"])]
                self.store.set_messages(c["id"], self.state.messages[c["id"]])
        self._save_chats()

    # ---------------------------------------------------------------- acks and refusals
    def _drop_pending(self, chat, cid):
        rows = self.state.pending.get(chat, [])
        self.state.pending[chat] = [p for p in rows if p["cid"] != cid]
        if not self.state.pending[chat]:
            self.state.pending.pop(chat, None)

    def _find_pending(self, cid):
        for rows in self.state.pending.values():
            for p in rows:
                if p["cid"] == cid:
                    return p
        return None

    def _ack(self, e):
        p = self._find_pending(e["cid"])
        if p is not None:
            self._drop_pending(p["chat"], e["cid"])
        self._save_outbox()
        self.tell("ack", e)

    def _error(self, e):
        p = self._find_pending(e["cid"]) if e.get("cid") else None
        if p is not None:
            p["state"] = "failed"
            p["error"] = e["text"]
            self._save_outbox()
            self.tell("failed", dict(e, chat=p["chat"]))
        else:
            self.tell("error", e)
        if e.get("code") == "bad_token":
            self.sign_out()

    # ---------------------------------------------------------------- calls (2026-10-22)
    def _call_frame(self, frame, must=True):
        self._need()
        frame = dict(frame, cid="call-" + uuid.uuid4().hex[:16])
        if not self.protocol.push(frame):
            if must:
                raise _api.ChatError("offline", "Нет связи с сервером")
            return None
        return frame["cid"]

    def start_call(self, chat, kind):
        return self._call_frame({"type": "call_start", "chat": chat, "kind": kind})

    def join_call(self, call_id):
        return self._call_frame({"type": "call_join", "call": call_id})

    def decline_call(self, call_id):
        return self._call_frame({"type": "call_decline", "call": call_id}, must=False)

    def leave_call(self, call_id):
        try:
            return self._call_frame({"type": "call_leave", "call": call_id}, must=False) is not None
        except _api.ChatError:
            return False

    def call_signal(self, call_id, to, data):
        if self.protocol is None:
            return False
        return bool(self.protocol.push({"type": "call_signal", "call": call_id, "to": to, "data": data}))

    def turn_servers(self, now=None):
        now = time.time() if now is None else now
        held = getattr(self, "_turn", None)
        if held and now < held[0]:
            return held[1], held[2]
        try:
            body = self.api.turn()
            servers = list(body.get("ice_servers") or STUN)
            ttl = int(body.get("ttl") or 3600)
            self._turn = (now + max(60, ttl - TURN_EARLY_S), servers, bool(body.get("turn")))
        except Exception:                                   # noqa: BLE001 - a call goes on without TURN
            self._turn = (now + TURN_RETRY_S, list(STUN), False)
        return self._turn[1], self._turn[2]

    def calls_here(self):
        """Ids of the calls this Maya has a window in (kept on disk: a crash leaves them)."""
        try:
            return list(self.store.calls_here())
        except Exception:                                   # noqa: BLE001
            return []

    def call_here(self, call_id, on):
        """Mark / unmark a call this Maya is in."""
        try:
            self.store.set_call_mark(call_id, on)
        except Exception:                                   # noqa: BLE001
            pass

    def _on_call(self, e):
        from . import calls as _calls
        self.state.calls = _calls.merge(self.state.calls, e["call"])

    # ---------------------------------------------------------------- what the animator does
    def _need(self):
        if self.protocol is None or self.state.me is None:
            raise _api.ChatError("signed_out", "Sign in first")

    def send(self, chat, text, reply_to=None, quote=None, spot=None):
        """The message's cid; it shows at once as pending and goes when the link is up.
        `quote`: the part of the answered message it answers; `spot`: the frame it speaks of -
        with nothing else said, its words are the text."""
        self._need()
        text = str(text or "").strip() or (spots.words(spot) if spot else "")
        if not text:
            return None
        cid = uuid.uuid4().hex
        msg = {"type": "send", "chat": chat, "cid": cid, "text": text, "reply_to": reply_to,
               "at": _now_ms()}
        if reply_to and quote:
            msg["quote"] = quote
        if spot:
            msg["spot"] = spot
        self.state.pending.setdefault(chat, []).append(self._pending_of(msg))
        self.protocol.queue(msg)
        self._save_outbox()
        self.tell("pending", {"chat": chat, "cid": cid})
        return cid

    # ---------------------------------------------------------------- several at once (2026-12-25)
    def forward(self, to, chat, ids):
        """Messages of `chat` into the chat `to`, each naming who wrote it; kept until the
        server has them, so they go when the link is back."""
        self._need()
        ids = list(ids)
        for i in range(0, len(ids), BATCH):
            self.protocol.queue({"type": "forward", "chat": to, "from": chat,
                                 "cid": uuid.uuid4().hex, "ids": ids[i:i + BATCH]})
        self._save_outbox()
        return bool(ids)

    def pinned(self, chat, message_id):
        pins = (self.state.chats.get(chat) or {}).get("pins") or []
        return any(m["id"] == message_id for m in pins)

    def pin(self, chat, message_id, on):
        """Pinned for everybody in the chat, or taken off; False offline."""
        self._need()
        return self.protocol.push({"type": "pin", "chat": chat, "id": message_id, "on": bool(on)})

    def hide(self, chat, ids):
        """Deleted for me alone; False offline."""
        self._need()
        ids = list(ids)
        return all([self.protocol.push({"type": "hide", "chat": chat, "ids": ids[i:i + BATCH]})
                    for i in range(0, len(ids), BATCH)])

    # ---------------------------------------------------------------- files (2026-10-22)
    def add_upload(self, chat, cid, text, f, local, album=None, reply_to=None, spot=None):
        """A file message pending while its file uploads (files.py drives it)."""
        self._need()
        p = {"cid": cid, "chat": chat, "text": str(text or "").strip(), "reply_to": reply_to,
             "at": _now_ms(), "from_id": (self.state.me or {}).get("id"), "state": "sending",
             "error": None, "file": f, "album": album, "spot": spot,
             "upload": {"local": local, "id": None, "phase": "zip", "progress": 0.0,
                        "cancelled": False}}
        self.state.pending.setdefault(chat, []).append(p)
        self.tell("pending", {"chat": chat, "cid": cid})
        return p

    def upload_done(self, cid, f):
        """The file is on the server: the message goes out like any other (and into the outbox)."""
        p = self._find_pending(cid)
        if p is None:
            return False
        p["upload"] = None
        p["file"] = f
        self.protocol.queue(self._frame(p))
        self._save_outbox()
        self.tell("pending", {"chat": p["chat"], "cid": cid})
        return True

    def upload_failed(self, cid, text):
        p = self._find_pending(cid)
        if p is None:
            return False
        p["state"], p["error"] = "failed", text
        self.tell("failed", {"chat": p["chat"], "cid": cid, "text": text})
        return True

    def drop_upload(self, cid):
        p = self._find_pending(cid)
        if p is None:
            return False
        self._drop_pending(p["chat"], cid)
        self.tell("pending", {"chat": p["chat"], "cid": cid})
        return True

    def _frame(self, p):
        msg = {"type": "send", "chat": p["chat"], "cid": p["cid"], "text": p["text"],
               "reply_to": p["reply_to"], "at": p["at"]}
        if p.get("reply_to") and p.get("quote"):
            msg["quote"] = p["quote"]
        if p.get("spot"):
            msg["spot"] = p["spot"]
        if p.get("file") and p["file"].get("id"):
            msg["file"] = p["file"]["id"]
            msg["file_meta"] = dict(p["file"])
            if p.get("album"):
                msg["album"] = p["album"]
        return msg

    def retry(self, cid):
        p = self._find_pending(cid)
        if p is None or p["state"] != "failed":
            return False
        if p.get("upload"):
            from . import files
            return files.start(self, cid)
        p["state"], p["error"] = "sending", None
        self.protocol.queue(self._frame(p))
        self._save_outbox()
        self.tell("pending", {"chat": p["chat"], "cid": cid})
        return True

    def discard(self, cid):
        """A failed (or still waiting) message thrown away."""
        p = self._find_pending(cid)
        if p is None:
            return False
        if p.get("upload"):
            from . import files
            files.cancel(self, cid)
            if p.get("state") != "failed":
                return True       # the thread stops at its next part, then the pending goes
        self._drop_pending(p["chat"], cid)
        if self.protocol is not None:
            self.protocol.outbox = [m for m in self.protocol.outbox if m.get("cid") != cid]
        self._save_outbox()
        self.tell("pending", {"chat": p["chat"], "cid": cid})
        return True

    def edit(self, chat, message_id, text):
        self._need()
        return self.protocol.push({"type": "edit", "chat": chat, "id": message_id, "text": text})

    def delete(self, chat, message_id):
        self._need()
        return self.protocol.push({"type": "delete", "chat": chat, "id": message_id})

    def read(self, chat):
        """Everything in the chat read; False when nothing new or offline."""
        self._need()
        c = self.state.chats.get(chat)
        msgs = self.state.messages.get(chat, [])
        marked = bool(((c or {}).get("prefs") or {}).get("unread"))
        if c is None or not (msgs or marked):
            return False
        upto = msgs[-1]["seq"] if msgs else 0
        if upto <= c.get("read_upto", 0) and not marked:
            return False
        upto = max(upto, c.get("read_upto", 0))
        if not self.protocol.push({"type": "read", "chat": chat, "upto": upto}):
            return False
        c["read_upto"] = upto
        c["unread"] = c["mentions"] = 0
        if marked:
            c["prefs"] = dict(c["prefs"], unread=False)
        self._save_chats()
        self.tell("read_local", {"chat_id": chat, "upto": upto})
        return True

    def typing(self, chat):
        self._need()
        now = time.monotonic()
        if now - self._typed.get(chat, -TYPING_S) < TYPING_S:
            return False
        if self.protocol.push({"type": "typing", "chat": chat}):
            self._typed[chat] = now
            return True
        return False

    def open_saved(self):
        """«Избранное», the chat with myself, made on the first asking."""
        self._need()
        cid = records.SAVED + self.state.me["id"]
        return cid if cid in self.state.chats else self._opened(self.api.saved())

    def open_dm(self, user_id):
        self._need()
        return self._opened(self.api.dm(user_id))

    def _opened(self, raw):
        c = records.chat(raw)
        self.state.chats[c["id"]] = dict(self.state.chats.get(c["id"], {}), **c)
        self.state.messages.setdefault(c["id"], [])
        self._save_chats()
        self.tell("chat", {"chat": c})
        return c["id"]

    def search(self, query, chat=None, before=None):
        """(messages, how many in all, whether there are more): in one chat or in all of them,
        the newest first. Touches nothing here, so a thread may ask."""
        api = self.api
        if api is None:
            raise _api.ChatError("signed_out", "Sign in first")
        answer = api.search(query, chat, before)
        found = []
        for raw in answer.get("messages") or []:
            try:
                found.append(records.message(raw))
            except records.Bad:
                continue
        return found, int(answer.get("total") or 0), bool(answer.get("more"))

    def load_to(self, chat, seq):
        """Everything from the message number `seq` on held, however far back it is."""
        self._need()
        for _turn in range(20):
            msgs = self.state.messages.get(chat, [])
            if msgs and msgs[0]["seq"] <= seq:
                break
            before = msgs[0]["seq"] if msgs else None
            older = [records.message(m) for m in self.api.history(
                chat, before=before, limit=1000, since=max(1, seq - 20))]
            if not older:
                break
            self.state.messages[chat] = records.merge(msgs, older)
            if older[0]["seq"] <= seq or len(older) < 100:
                break
        self.store.set_messages(chat, self.state.messages.get(chat, []))

    def load_history(self, chat):
        """Older messages before the oldest held; how many came."""
        self._need()
        msgs = self.state.messages.get(chat, [])
        before = msgs[0]["seq"] if msgs else None
        older = [records.message(m) for m in self.api.history(chat, before=before, limit=HISTORY)]
        self.state.messages[chat] = records.merge(msgs, older)
        self.store.set_messages(chat, self.state.messages[chat])
        self.tell("history", {"chat": chat, "count": len(older)})
        return len(older)


# -------------------------------------------------------------------- one per Maya
def _base():
    try:
        from maya import cmds
        return os.path.join(cmds.internalVar(userAppDir=True), "SkeldarChat")
    except Exception:
        return os.path.join(os.path.expanduser("~"), "SkeldarChat")


def get():
    """The session of this Maya, kept on sys (module reloads keep it)."""
    held = getattr(sys, "_skeldar_chat", None)
    if held is not None:
        return held
    from . import server
    url = server()
    made = Session(url, _store.Store.for_server(_base(), url))
    sys._skeldar_chat = made
    made.start()
    return made


def close():
    held = getattr(sys, "_skeldar_chat", None)
    if held is not None:
        held.end_calls()
        held.stop()
        del sys._skeldar_chat
    try:
        from . import notify
        notify.uninstall()
    except Exception:                                        # noqa: BLE001
        pass
