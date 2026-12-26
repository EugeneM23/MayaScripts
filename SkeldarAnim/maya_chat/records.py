"""What the chat server sends, parsed strictly. Stdlib only - no Maya, no Qt (a test pins it).

Shapes are the server's own (server/chat/worker.js): a user, a message, a chat, an event. Anything
malformed is refused here, so nothing downstream ever draws a half-read record.
"""
import re

from . import spots

NICK = re.compile(r"^[a-z0-9_]{3,24}$")
LINK = re.compile(r"https?://[^\s<>\"']+")
TRAILING = ".,;:!?)]}'\""

# Events that carry a global seq, and the ones that never do.
SEQ_KINDS = ("message", "edited", "deleted", "read", "chat", "member_added", "member_removed",
             "friend_request", "request_sent", "friend_added", "friend_removed",
             "request_cancelled", "user", "user_gone", "reaction", "call",
             "pinned", "hidden", "prefs", "draft", "folders")
LIVE_KINDS = ("typing", "presence", "ack", "error", "resync", "caught_up", "call_signal")
SAVED = "saved_"          # the chat with oneself: this and the person's id
CALL_STATES = ("ringing", "live", "ended")
CALL_KINDS = ("audio", "video")


class Bad(ValueError):
    pass


def nick(text):
    """The nick folded to lower case, or None when it breaks the rule."""
    folded = str(text or "").strip().lstrip("@").lower()
    return folded if NICK.match(folded) else None


def _str(d, key, empty=True):
    value = d.get(key)
    if not isinstance(value, str) or (not empty and not value):
        raise Bad("%s is not text" % key)
    return value


def _int(d, key, default=None):
    value = d.get(key, default)
    if isinstance(value, bool) or not isinstance(value, int):
        raise Bad("%s is not a whole number" % key)
    return value


def _opt_str(d, key):
    value = d.get(key)
    if value is not None and not isinstance(value, str):
        raise Bad("%s is not text" % key)
    return value


def _dict(value):
    if not isinstance(value, dict):
        raise Bad("not a record")
    return value


def user(d):
    d = _dict(d)
    out = {"id": _str(d, "id", empty=False), "nick": _str(d, "nick", empty=False),
           "name": _str(d, "name"), "avatar_v": _int(d, "avatar_v", 0)}
    if "online" in d:
        out["online"] = bool(d["online"])
        out["last_seen"] = _int(d, "last_seen", 0)
    if "joined" in d:
        out["joined"] = _int(d, "joined", 0)
    if "relation" in d:
        out["relation"] = _opt_str(d, "relation")
    if "status" in d:
        out["status"] = status(d["status"])
    if "role" in d:
        out["role"] = _opt_str(d, "role") or ""         # in a group: "admin" or nothing
    return out


def status(value):
    """{emoji, text, until (ms, 0 for as long as it stands)}, or None."""
    if not isinstance(value, dict):
        return None
    emoji, text, until = value.get("emoji"), value.get("text"), value.get("until")
    emoji, text = (x if isinstance(x, str) else "" for x in (emoji, text))
    if not emoji and not text:
        return None
    return {"emoji": emoji, "text": text,
            "until": until if isinstance(until, int) and not isinstance(until, bool) else 0}


def reactions(value):
    """{emoji: [user id, ...]} - anything not that shape is dropped, an empty list too."""
    out = {}
    if not isinstance(value, dict):
        return out
    for emoji, people in value.items():
        if not isinstance(emoji, str) or not emoji or not isinstance(people, list):
            continue
        ids = []
        for uid in people:
            if isinstance(uid, str) and uid and uid not in ids:
                ids.append(uid)
        if ids:
            out[emoji] = ids
    return out


FILE_KINDS = ("scene", "fbx", "pose", "anim", "image", "unreal", "video", "voice")


def file(value):
    """A message's file {id, name, kind, bytes, zip, fps, range, expired}, or None for anything
    that is not one (the message keeps its text)."""
    if not isinstance(value, dict):
        return None
    try:
        out = {"id": _str(value, "id", empty=False), "name": _str(value, "name", empty=False),
               "kind": _str(value, "kind", empty=False), "bytes": _int(value, "bytes", 0),
               "zip": _int(value, "zip", 0), "expired": bool(value.get("expired"))}
    except Bad:
        return None
    if out["kind"] not in FILE_KINDS:
        return None
    fps = value.get("fps")
    out["fps"] = float(fps) if isinstance(fps, (int, float)) and not isinstance(fps, bool) else None
    rng = value.get("range")
    out["range"] = ([float(rng[0]), float(rng[1])] if isinstance(rng, list) and len(rng) == 2
                    and all(isinstance(v, (int, float)) and not isinstance(v, bool) for v in rng)
                    else None)
    v = value.get("thumb_v")
    out["thumb_v"] = v if isinstance(v, int) and not isinstance(v, bool) and v > 0 else 0
    sheet = value.get("sheet")
    out["sheet"] = None
    if isinstance(sheet, dict):
        try:
            grid = {"cells": int(sheet["cells"]), "columns": int(sheet["columns"]),
                    "step": int(sheet.get("step") or 1), "fps": float(sheet.get("fps") or 30.0)}
            if grid["cells"] >= 2 and grid["columns"] >= 1 and grid["step"] >= 1:
                out["sheet"] = grid
        except (KeyError, TypeError, ValueError):
            pass
    out["media"] = media(value.get("media"))
    return out


def media(value):
    """{seconds, size [w, h], wave [0..31]} of a picture, a video or a voice message: what is whole
    of it, else None."""
    if not isinstance(value, dict):
        return None
    def whole(v, least, most):
        return isinstance(v, int) and not isinstance(v, bool) and least <= v <= most
    out = {}
    s, size, wave = value.get("seconds"), value.get("size"), value.get("wave")
    if isinstance(s, (int, float)) and not isinstance(s, bool) and 0 < s <= 86400:
        out["seconds"] = float(s)
    if isinstance(size, (list, tuple)) and len(size) == 2 and all(whole(v, 1, 32768) for v in size):
        out["size"] = list(size)
    if isinstance(wave, (list, tuple)) and 0 < len(wave) <= 128 and all(whole(v, 0, 31) for v in wave):
        out["wave"] = list(wave)
    return out or None


def _uids(value):
    if not isinstance(value, list) or not all(isinstance(u, str) and u for u in value):
        raise Bad("a list of user ids")
    return list(value)


def call(d):
    """A call's view: {id, chat, by, kind, cid, state, members, declined, started_at, answered_at,
    ended_at}. Raises Bad."""
    d = _dict(d)
    state, kind = d.get("state"), d.get("kind")
    if state not in CALL_STATES or kind not in CALL_KINDS:
        raise Bad("call state or kind")
    return {"id": _str(d, "id", False), "chat": _str(d, "chat", False), "by": _str(d, "by", False),
            "kind": kind, "cid": d.get("cid") if isinstance(d.get("cid"), str) else "",
            "state": state, "members": _uids(d.get("members")),
            "declined": _uids(d.get("declined") or []), "started_at": _int(d, "started_at"),
            "answered_at": d["answered_at"] if isinstance(d.get("answered_at"), int)
            and not isinstance(d.get("answered_at"), bool) else None,
            "ended_at": d["ended_at"] if isinstance(d.get("ended_at"), int)
            and not isinstance(d.get("ended_at"), bool) else None}


def call_note(value):
    """A message's call line {id, kind, answered, seconds}, or None (a bad one too)."""
    if not isinstance(value, dict) or not isinstance(value.get("id"), str) \
            or value.get("kind") not in CALL_KINDS or not isinstance(value.get("answered"), bool) \
            or isinstance(value.get("seconds"), bool) or not isinstance(value.get("seconds"), int) \
            or value["seconds"] < 0:
        return None
    return {"id": value["id"], "kind": value["kind"], "answered": value["answered"],
            "seconds": value["seconds"]}


def forwarded(value):
    """Who wrote a forwarded message first, {id, name}, or None."""
    if not isinstance(value, dict) or not isinstance(value.get("name"), str) or not value["name"]:
        return None
    uid = value.get("id")
    return {"id": uid if isinstance(uid, str) else "", "name": value["name"]}


def message(d):
    d = _dict(d)
    edited = d.get("edited_at")
    if edited is not None:
        edited = _int(d, "edited_at")
    return {"id": _str(d, "id", empty=False), "chat": _str(d, "chat", empty=False),
            "seq": _int(d, "seq"), "from_id": _str(d, "from_id", empty=False),
            "cid": _opt_str(d, "cid"), "text": _str(d, "text"),
            "reply_to": _opt_str(d, "reply_to"), "at": _int(d, "at"),
            "edited_at": edited, "deleted": bool(d.get("deleted")),
            "reactions": reactions(d.get("reactions")), "file": file(d.get("file")),
            "call": call_note(d.get("call")), "fwd": forwarded(d.get("fwd")),
            "quote": _opt_str(d, "quote"), "album": _opt_str(d, "album"),
            "spot": spots.read(d.get("spot"))}


def chat(d):
    d = _dict(d)
    kind = _str(d, "kind")
    if kind not in ("dm", "group"):
        raise Bad("a chat is a dm or a group")
    members = d.get("members")
    if not isinstance(members, list):
        raise Bad("members is not a list")
    out = {"id": _str(d, "id", empty=False), "kind": kind, "name": _str(d, "name"),
           "admin": _opt_str(d, "admin"), "avatar_v": _int(d, "avatar_v", 0),
           "members": [user(m) for m in members]}
    if isinstance(d.get("about"), str):
        out["about"] = d["about"]
    if isinstance(d.get("rights"), dict):
        out["rights"] = dict((k, v) for k, v in d["rights"].items() if isinstance(v, bool))
    if "last" in d:
        out["last"] = message(d["last"]) if d["last"] is not None else None
    if "unread" in d:
        out["unread"] = _int(d, "unread")
    if "mentions" in d:
        out["mentions"] = _int(d, "mentions")       # of the unread, those that call me
    if "read_upto" in d:
        out["read_upto"] = _int(d, "read_upto")
    if isinstance(d.get("pins"), list):
        out["pins"] = merge([], [message(m) for m in d["pins"]])
    if isinstance(d.get("prefs"), dict):
        out["prefs"] = prefs(d["prefs"])
    if isinstance(d.get("draft"), dict):
        out["draft"] = draft(d["draft"])
    return out


def prefs(d):
    """One's own of a chat: {pin: when, mute: until (-1 for ever), archived, unread}."""
    d = _dict(d)
    return {"pin": _int(d, "pin", 0), "mute": _int(d, "mute", 0),
            "archived": bool(d.get("archived")), "unread": bool(d.get("unread"))}


def draft(d):
    d = _dict(d)
    return {"text": _str(d, "text"), "at": _int(d, "at", 0)}


def folders(raw):
    """[{id, name, chats}]; what cannot be read is left out."""
    out = []
    for f in raw if isinstance(raw, list) else []:
        try:
            f = _dict(f)
            out.append({"id": _str(f, "id", False), "name": _str(f, "name", False),
                        "chats": _uids(f.get("chats"))})
        except Bad:
            continue
    return out


def event(d):
    """A server frame as a clean dict, or None for anything malformed or unknown."""
    try:
        d = _dict(d)
        kind = d.get("kind")
        out = {"kind": kind}
        if kind in SEQ_KINDS:
            out["seq"] = _int(d, "seq")
        elif kind not in LIVE_KINDS:
            return None
        if kind == "message":
            out["message"] = message(d.get("message"))
        elif kind == "edited":
            out.update(chat_id=_str(d, "chat_id", False), id=_str(d, "id", False),
                       text=_str(d, "text"), edited_at=_int(d, "edited_at"))
        elif kind == "deleted":
            out.update(chat_id=_str(d, "chat_id", False), id=_str(d, "id", False))
        elif kind == "read":
            out.update(chat_id=_str(d, "chat_id", False), user_id=_str(d, "user_id", False),
                       upto=_int(d, "upto"))
        elif kind == "chat":
            out["chat"] = chat(d.get("chat"))
        elif kind == "member_added":
            out.update(chat_id=_str(d, "chat_id", False), user=user(d.get("user")))
        elif kind == "member_removed":
            out.update(chat_id=_str(d, "chat_id", False), user_id=_str(d, "user_id", False),
                       admin=_opt_str(d, "admin"))
        elif kind in ("friend_request", "request_sent", "friend_added", "user"):
            out["user"] = user(d.get("user"))
        elif kind in ("friend_removed", "user_gone"):
            out["user_id"] = _str(d, "user_id", False)
        elif kind == "request_cancelled":
            out.update(from_id=_str(d, "from_id", False), to_id=_str(d, "to_id", False))
        elif kind == "reaction":
            out.update(chat_id=_str(d, "chat_id", False), id=_str(d, "id", False),
                       user_id=_str(d, "user_id", False), emoji=_str(d, "emoji", False),
                       on=bool(d.get("on", True)))
        elif kind == "pinned":
            out.update(chat_id=_str(d, "chat_id", False), id=_str(d, "id", False),
                       user_id=_opt_str(d, "user_id"), on=bool(d.get("on")),
                       message=message(d["message"]) if d.get("message") else None)
        elif kind == "hidden":
            out.update(chat_id=_str(d, "chat_id", False), ids=_uids(d.get("ids")),
                       last=message(d["last"]) if d.get("last") else None,
                       unread=_int(d, "unread", 0), mentions=_int(d, "mentions", 0))
        elif kind == "prefs":
            out.update(chat_id=_str(d, "chat_id", False), prefs=prefs(d.get("prefs")))
        elif kind == "draft":
            out.update(chat_id=_str(d, "chat_id", False), draft=draft(d.get("draft")),
                       tag=_opt_str(d, "tag"))
        elif kind == "folders":
            out["folders"] = folders(d.get("folders"))
        elif kind == "call":
            out["call"] = call(d.get("call"))
        elif kind == "call_signal":
            if not isinstance(d.get("data"), dict):
                raise Bad("signal data")
            out.update({"call": _str(d, "call", False), "from": _str(d, "from", False),
                        "data": d["data"]})
        elif kind == "typing":
            out.update(chat_id=_str(d, "chat_id", False), user_id=_str(d, "user_id", False))
        elif kind == "presence":
            out.update(user_id=_str(d, "user_id", False), online=bool(d.get("online")),
                       last_seen=_int(d, "last_seen", 0))
        elif kind == "ack":
            out.update(cid=_str(d, "cid", False), id=_str(d, "id", False), seq=_int(d, "seq"))
        elif kind == "error":
            out.update(cid=_opt_str(d, "cid"), code=_str(d, "code"), text=_str(d, "text"))
        elif kind == "caught_up":
            out["seq"] = _int(d, "seq")
        return out
    except Bad:
        return None


def toggled(reacts, emoji, user_id, on):
    """A copy of {emoji: [ids]} with user_id put on or taken off emoji (no-op when already so)."""
    out = dict((k, list(v)) for k, v in (reacts or {}).items())
    ids = out.get(emoji, [])
    if on and user_id not in ids:
        out[emoji] = ids + [user_id]
    elif not on and user_id in ids:
        ids = [u for u in ids if u != user_id]
        if ids:
            out[emoji] = ids
        else:
            out.pop(emoji, None)
    return out


def merge(old, new):
    """Messages by seq, one per id; a later copy of an id (an edit, a delete) wins."""
    by_id = {}
    for m in list(old) + list(new):
        by_id[m["id"]] = m
    return sorted(by_id.values(), key=lambda m: (m["seq"], m["id"]))


def unread(chat_record, messages, me):
    upto = chat_record.get("read_upto", 0)
    return sum(1 for m in messages
               if m["seq"] > upto and m["from_id"] != me and not m.get("deleted"))


def runs(text):
    """The text as [(kind, piece)]: "link" for http(s) addresses, "text" for the rest."""
    out, at = [], 0
    for found in LINK.finditer(text or ""):
        url = found.group(0).rstrip(TRAILING)
        start, end = found.start(), found.start() + len(url)
        if not url or url.endswith("//"):
            continue
        if start > at:
            out.append(("text", text[at:start]))
        out.append(("link", url))
        at = end
    if at < len(text or ""):
        out.append(("text", text[at:]))
    return out
