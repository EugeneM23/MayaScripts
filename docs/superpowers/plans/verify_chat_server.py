"""The chat server against staging (plan 2026-10-19-chat-server).

    $env:CHAT_SERVER = 'https://skeldar-chat-staging.<sub>.workers.dev'
    mayapy docs/superpowers/plans/verify_chat_server.py all        (or a phase name)

Every user it makes is named zzt_<hex>_<label> and deleted at the end (DELETE /v1/me).
"""
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
import uuid

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "chat"))
import wsclient  # noqa: E402

SERVER = os.environ.get("CHAT_SERVER", "").rstrip("/")
RUN = uuid.uuid4().hex[:6]
GATES = []


def gate(name, ok, detail=""):
    GATES.append((name, bool(ok)))
    print("%s %s%s" % ("PASS" if ok else "FAIL", name, (" - %s" % (detail,)) if detail != "" else ""))


def call(method, path, token=None, body=None, raw=None, ctype=None, timeout=20):
    headers = {"user-agent": "skeldar-chat-verify/1"}
    data = None
    if body is not None:
        data = json.dumps(body).encode()
        headers["content-type"] = "application/json"
    if raw is not None:
        data = raw
        headers["content-type"] = ctype
    if token:
        headers["authorization"] = "Bearer " + token
    req = urllib.request.Request(SERVER + path, data=data, method=method, headers=headers)
    try:
        with urllib.request.urlopen(req, timeout=timeout) as answer:
            return answer.status, answer.read(), answer.headers.get("content-type", "")
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read(), exc.headers.get("content-type", "")


def jcall(method, path, token=None, body=None, raw=None, ctype=None):
    status, data, ctype_ = call(method, path, token, body, raw, ctype)
    return status, (json.loads(data) if data and "json" in ctype_ else data)


class Users(object):
    made = []

    @classmethod
    def make(cls, label):
        nick = "zzt_%s_%s" % (RUN, label)
        for _ in range(8):          # the phases run side by side from one address: its limit is waited out
            status, doc = jcall("POST", "/v1/register", body={"nick": nick, "name": label.title()})
            if status != 429:
                break
            time.sleep(3)
        if status != 200:
            raise RuntimeError("register %s answered %s %s" % (nick, status, doc))
        cls.made.append(doc["token"])
        return doc["token"], doc["user"]

    @classmethod
    def clean(cls):
        for token in cls.made:
            call("DELETE", "/v1/me", token)


def ws(token):
    return wsclient.WS(SERVER.replace("https://", "wss://") + "/v1/ws", token)


# ------------------------------------------------------------------ phases

def phase_signin():
    status, doc = jcall("GET", "/v1/health")
    gate("health answers", status == 200 and doc.get("ok") is True, doc)
    token, user = Users.make("alice")
    gate("register gives a skc_ token and a user", token.startswith("skc_") and user["nick"].endswith("_alice"), user)
    status, doc = jcall("POST", "/v1/register", body={"nick": user["nick"].upper()})
    gate("a taken nick is refused, whatever its case", status == 409 and doc.get("error") == "nick_taken", doc)
    status, doc = jcall("POST", "/v1/register", body={"nick": "a b"})
    gate("a bad nick is refused", status == 400 and doc.get("error") == "bad_nick", doc)
    status, doc = jcall("POST", "/v1/register", body={"nick": "admin"})
    gate("a reserved nick is refused", status == 409 and doc.get("error") == "nick_taken", doc)
    status, doc = jcall("GET", "/v1/me", token)
    gate("the token signs in", status == 200 and doc.get("id") == user["id"], doc)
    status, doc = jcall("GET", "/v1/me", "skc_wrong")
    gate("a wrong token is refused", status == 401 and doc.get("error") == "bad_token", doc)
    status, doc = jcall("GET", "/v1/me")
    gate("no token is refused", status == 401, doc)


PNG = (b"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00\x1f\x15\xc4\x89"
       b"\x00\x00\x00\rIDATx\x9cc\xf8\x0f\x00\x00\x01\x01\x00\x05\x18\xd8N\x00\x00\x00\x00IEND\xaeB`\x82")


def phase_profile():
    token, user = Users.make("bob")
    status, doc = jcall("PATCH", "/v1/me", token, {"name": "  Bob Builder  "})
    gate("a name is trimmed and kept", status == 200 and doc["name"] == "Bob Builder", doc)
    status, doc = jcall("PATCH", "/v1/me", token, {"name": "   "})
    gate("an empty name is refused", status == 400 and doc.get("error") == "bad_name", doc)
    status, doc = jcall("PUT", "/v1/me/avatar", token, raw=PNG, ctype="image/png")
    gate("a PNG avatar is taken, its version up", status == 200 and doc["avatar_v"] == 1, doc)
    status, data, ctype = call("GET", "/v1/avatar/u/" + user["id"], token)
    gate("the avatar comes back byte for byte", status == 200 and data == PNG and ctype == "image/png", ctype)
    status, doc = jcall("PUT", "/v1/me/avatar", token, raw=b"GIF89a....", ctype="image/gif")
    gate("a picture that is not JPEG or PNG is refused", status == 400 and doc.get("error") == "bad_picture", doc)
    status, doc = jcall("PUT", "/v1/me/avatar", token, raw=PNG + b"\0" * (256 * 1024), ctype="image/png")
    gate("an avatar over 256 KB is refused", status == 413 and doc.get("error") == "too_big", doc)


def phase_friends():
    ta, a = Users.make("fa")
    tb, b = Users.make("fb")
    tc, c = Users.make("fc")
    status, doc = jcall("GET", "/v1/users?q=zzt_%s_f" % RUN, ta)
    nicks = sorted(u["nick"] for u in doc.get("users", []))
    gate("search by prefix finds the others, not me", status == 200 and nicks == sorted([b["nick"], c["nick"]]), nicks)
    status, doc = jcall("GET", "/v1/users?q=zzt%25", ta)
    gate("a % in the query is a letter, not a wildcard", status == 200 and doc["users"] == [], doc)
    status, doc = jcall("POST", "/v1/friends/request", ta, {"nick": b["nick"]})
    gate("a request is sent", status == 200 and doc["state"] == "requested", doc)
    status, doc = jcall("GET", "/v1/friends", tb)
    gate("the other sees it incoming", [u["id"] for u in doc["incoming"]] == [a["id"]], doc)
    status, doc = jcall("POST", "/v1/friends/accept", tb, {"user": a["id"]})
    gate("accept", status == 200, doc)
    status, doc = jcall("GET", "/v1/friends", ta)
    gate("they are friends both ways", [u["id"] for u in doc["friends"]] == [b["id"]] and not doc["outgoing"], doc)
    status, doc = jcall("POST", "/v1/friends/request", tc, {"nick": a["nick"]})
    status, doc = jcall("POST", "/v1/friends/request", ta, {"nick": c["nick"]})
    gate("asking someone who already asked you makes you friends", doc.get("state") == "friends", doc)
    status, doc = jcall("DELETE", "/v1/friends/" + c["id"], ta)
    status, doc = jcall("GET", "/v1/friends", tc)
    gate("remove takes the friend off both lists", doc["friends"] == [], doc)
    jcall("POST", "/v1/friends/request", tc, {"nick": b["nick"]})
    status, doc = jcall("POST", "/v1/friends/cancel", tc, {"user": b["id"]})
    status, doc = jcall("GET", "/v1/friends", tb)
    gate("cancel takes the request back", doc["incoming"] == [], doc)
    jcall("POST", "/v1/friends/request", tc, {"nick": b["nick"]})
    jcall("POST", "/v1/friends/decline", tb, {"user": c["id"]})
    status, doc = jcall("GET", "/v1/friends", tc)
    gate("decline clears the sender's outgoing", doc["outgoing"] == [], doc)
    status, doc = jcall("POST", "/v1/friends/request", ta, {"nick": a["nick"]})
    gate("asking yourself is refused", status == 400 and doc.get("error") == "self", doc)
    status, doc = jcall("POST", "/v1/friends/request", ta, {"nick": "zzt_nobody_here"})
    gate("an unknown nick is refused", status == 404 and doc.get("error") == "no_user", doc)


def friends_of(*pairs):
    for (ta, a), (tb, b) in pairs:
        jcall("POST", "/v1/friends/request", ta, {"nick": b["nick"]})
        jcall("POST", "/v1/friends/accept", tb, {"user": a["id"]})


def phase_chats():
    A, B, C, D = (Users.make(x) for x in ("ca", "cb", "cc", "cd"))
    friends_of((A, B), (A, C))
    status, doc = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": D[1]["id"]})
    gate("a dm with anybody, no friendship asked (2026-10-20)", status == 200 and doc["kind"] == "dm", doc)
    status, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    gate("a dm with a friend", status == 200 and dm["kind"] == "dm" and len(dm["members"]) == 2, dm)
    status, again = jcall("POST", "/v1/chats", B[0], {"kind": "dm", "with": A[1]["id"]})
    gate("the same dm from the other side, never a second", again.get("id") == dm["id"], again)
    status, doc = jcall("POST", "/v1/chats", A[0], {"kind": "group", "name": "G", "members": [D[1]["id"]]})
    gate("a group with anybody", status == 200 and len(doc["members"]) == 2, doc)
    status, g = jcall("POST", "/v1/chats", A[0], {"kind": "group", "name": " Crypt anim ", "members": [B[1]["id"]]})
    gate("a group, its creator the admin", status == 200 and g["admin"] == A[1]["id"] and g["name"] == "Crypt anim", g)
    status, doc = jcall("PATCH", "/v1/chats/" + g["id"], B[0], {"name": "Mine"})
    gate("a member who is not admin cannot rename", status == 403 and doc.get("error") == "not_admin", doc)
    status, doc = jcall("PATCH", "/v1/chats/" + g["id"], A[0], {"name": "Crypt"})
    gate("the admin renames", status == 200 and doc["name"] == "Crypt", doc)
    status, doc = jcall("POST", "/v1/chats/%s/members" % g["id"], A[0], {"user": C[1]["id"]})
    gate("the admin adds a friend", status == 200 and len(doc["members"]) == 3, doc)
    status, doc = jcall("POST", "/v1/chats/%s/members" % g["id"], B[0], {"user": A[1]["id"]})
    gate("a non-admin cannot add", status == 403, doc)
    status, doc = jcall("DELETE", "/v1/chats/%s/members/%s" % (g["id"], C[1]["id"]), A[0])
    status, chats = jcall("GET", "/v1/chats", C[0])
    gate("a removed member no longer has the group", g["id"] not in [c["id"] for c in chats["chats"]], chats)
    status, doc = jcall("DELETE", "/v1/chats/%s/members/%s" % (g["id"], A[1]["id"]), A[0])
    status, chats = jcall("GET", "/v1/chats", B[0])
    group = [c for c in chats["chats"] if c["id"] == g["id"]]
    gate("an admin who leaves hands the group on", group and group[0]["admin"] == B[1]["id"], group)
    gate("GET /v1/chats carries the newest event seq", isinstance(chats.get("seq"), int) and chats["seq"] > 0, chats.get("seq"))
    status, doc = jcall("GET", "/v1/chats/%s/messages" % g["id"], A[0])
    gate("someone who left cannot read the history", status == 403 and doc.get("error") == "not_member", doc)
    status, doc = jcall("PUT", "/v1/chats/%s/avatar" % g["id"], B[0], raw=PNG, ctype="image/png")
    status, data, ctype = call("GET", "/v1/avatar/c/" + g["id"], B[0])
    gate("a group avatar", status == 200 and data == PNG, ctype)


def phase_live():
    A, B, S = Users.make("la"), Users.make("lb"), Users.make("ls")
    friends_of((A, B))
    status, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    seq0 = jcall("GET", "/v1/chats", B[0])[1]["seq"]
    wa, wb = ws(A[0]), ws(B[0])
    wb.send({"type": "hello", "since": seq0})
    done, _ = wb.until(lambda e: e["kind"] == "caught_up")
    gate("hello answers caught_up", done is not None and done["seq"] >= seq0, done)
    wa.send_text("ping")
    seen, deadline = [], time.time() + 5  # a presence event can arrive first
    while time.time() < deadline and "pong" not in seen:
        try:
            seen.append(wa.recv_text(max(0.05, deadline - time.time())))
        except OSError:
            break
    gate("ping answers pong", "pong" in seen, seen[-3:])
    t0 = time.time()
    wa.send({"type": "send", "chat": dm["id"], "cid": "c1", "text": "hello  "})
    ack, _ = wa.until(lambda e: e["kind"] == "ack")
    got, _ = wb.until(lambda e: e["kind"] == "message")
    gate("the other gets the message within 1 s", got is not None and time.time() - t0 < 1.0, round(time.time() - t0, 3))
    gate("the text is trimmed, the ack names it", got and got["message"]["text"] == "hello" and ack["id"] == got["message"]["id"], (ack, got))
    wa.send({"type": "send", "chat": dm["id"], "cid": "c1", "text": "hello"})
    again, _ = wa.until(lambda e: e["kind"] == "ack")
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], A[0])[1]["messages"]
    gate("the same cid twice is one message", again["id"] == ack["id"] and len(msgs) == 1, len(msgs))
    wa.send({"type": "send", "chat": dm["id"], "cid": "c2", "text": "re", "reply_to": ack["id"]})
    reply, _ = wb.until(lambda e: e["kind"] == "message")
    gate("a reply carries its original", reply and reply["message"]["reply_to"] == ack["id"], reply)
    wa.send({"type": "edit", "chat": dm["id"], "id": ack["id"], "text": "hello there"})
    ed, _ = wb.until(lambda e: e["kind"] == "edited")
    gate("an edit reaches the other", ed and ed["text"] == "hello there" and ed["edited_at"], ed)
    wb.send({"type": "edit", "chat": dm["id"], "id": ack["id"], "text": "mine now"})
    err, _ = wb.until(lambda e: e["kind"] == "error")
    gate("editing someone else's message is refused", err and err["code"] == "not_yours", err)
    wb.send({"type": "read", "chat": dm["id"], "upto": reply["message"]["seq"]})
    rd, _ = wa.until(lambda e: e["kind"] == "read")
    gate("a read mark reaches the sender", rd and rd["user_id"] == B[1]["id"] and rd["upto"] == reply["message"]["seq"], rd)
    wa.send({"type": "typing", "chat": dm["id"]})
    ty, _ = wb.until(lambda e: e["kind"] == "typing")
    gate("typing reaches the other, with no seq", ty and "seq" not in ty, ty)
    wa.send({"type": "delete", "chat": dm["id"], "id": reply["message"]["id"]})
    de, _ = wb.until(lambda e: e["kind"] == "deleted")
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], B[0])[1]["messages"]
    gate("a delete leaves an empty, deleted message", de and msgs[-1]["deleted"] and msgs[-1]["text"] == "", msgs[-1])
    last_seen = got["seq"]
    wb.close()
    wa.send({"type": "send", "chat": dm["id"], "cid": "c3", "text": "while you were away"})
    wa.until(lambda e: e["kind"] == "ack")
    wb = ws(B[0])
    wb.send({"type": "hello", "since": last_seen})
    done, seen = wb.until(lambda e: e["kind"] == "caught_up")
    texts = [e["message"]["text"] for e in seen if e["kind"] == "message"]
    gate("hello since a seq brings what was missed", "while you were away" in texts and "re" in texts, texts)
    wb.send({"type": "hello", "since": 0})
    rs, _ = wb.until(lambda e: e["kind"] == "resync")
    gate("hello since 0 asks for a resync", rs is not None, rs)
    ws_s = ws(S[0])
    ws_s.send({"type": "send", "chat": dm["id"], "cid": "x", "text": "let me in"})
    err, _ = ws_s.until(lambda e: e["kind"] == "error")
    gate("a stranger cannot write into the chat", err and err["code"] == "not_member", err)
    wa.send({"type": "send", "chat": dm["id"], "cid": "big", "text": "y" * 4001})
    err, _ = wa.until(lambda e: e["kind"] == "error")
    gate("a text over 4000 characters is refused", err and err["code"] == "too_long", err)
    for i in range(25):
        wa.send({"type": "send", "chat": dm["id"], "cid": "flood%d" % i, "text": "x"})
    flood = wa.events(3)
    gate("more than 20 messages in 10 s are refused", any(e["kind"] == "error" and e["code"] == "too_many" for e in flood))
    jcall("DELETE", "/v1/friends/" + B[1]["id"], A[0])
    time.sleep(11)
    wa.events(0.5)
    wa.send({"type": "send", "chat": dm["id"], "cid": "c9", "text": "still?"})
    err, seen9 = wa.until(lambda e: e["kind"] in ("error", "ack"))
    err = err if err and err["kind"] == "error" else None
    gate("a dm keeps going without friendship", err is None, err)
    for w in (wa, wb, ws_s):
        w.close()


def phase_presence():
    A, B = Users.make("pa"), Users.make("pb")
    friends_of((A, B))
    wa = ws(A[0])
    wa.send({"type": "hello", "since": jcall("GET", "/v1/chats", A[0])[1]["seq"]})
    wa.until(lambda e: e["kind"] == "caught_up")
    wb = ws(B[0])
    on, _ = wa.until(lambda e: e["kind"] == "presence" and e["user_id"] == B[1]["id"])
    gate("a friend coming online is announced", on and on["online"] is True, on)
    jcall("PATCH", "/v1/me", B[0], {"name": "Renamed"})
    ev, _ = wa.until(lambda e: e["kind"] == "user" and e["user"]["id"] == B[1]["id"])
    gate("a name change reaches everybody", ev and ev["user"]["name"] == "Renamed", ev)
    wb.close()
    off, _ = wa.until(lambda e: e["kind"] == "presence" and e["user_id"] == B[1]["id"] and not e["online"], 10)
    gate("going offline is announced with last_seen", off and off["last_seen"] > 0, off)
    friends = jcall("GET", "/v1/friends", A[0])[1]["friends"]
    gate("the friends list says offline and when", friends and friends[0]["online"] is False and friends[0]["last_seen"] > 0, friends)
    wa.close()



def phase_people():
    A, B, C = Users.make("qa"), Users.make("qb"), Users.make("qc")
    friends_of((A, B))
    status, doc = jcall("GET", "/v1/people", A[0])
    mine = {u["nick"]: u for u in doc.get("users", []) if u["nick"].startswith("zzt_%s_q" % RUN)}
    gate("people lists everybody but me", status == 200 and sorted(mine) == sorted([B[1]["nick"], C[1]["nick"]]), sorted(mine))
    gate("people says who is a friend", mine.get(B[1]["nick"], {}).get("relation") == "friend"
         and mine.get(C[1]["nick"], {}).get("relation") is None, mine)
    gate("people carries presence", all("online" in u and "last_seen" in u for u in mine.values()), mine)
    wa = ws(A[0])
    wa.send({"type": "hello", "since": jcall("GET", "/v1/chats", A[0])[1]["seq"]})
    wa.until(lambda e: e["kind"] == "caught_up")
    wc = ws(C[0])
    on, _ = wa.until(lambda e: e["kind"] == "presence" and e["user_id"] == C[1]["id"])
    gate("a stranger coming online is heard too", on and on["online"] is True, on)
    wc.close()
    wa.close()


def phase_react():
    A, B, C = Users.make("ra"), Users.make("rb"), Users.make("rc")
    status, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    wa, wb = ws(A[0]), ws(B[0])
    for w, t in ((wa, A[0]), (wb, B[0])):
        w.send({"type": "hello", "since": jcall("GET", "/v1/chats", t)[1]["seq"]})
        w.until(lambda e: e["kind"] == "caught_up")
    wa.send({"type": "send", "chat": dm["id"], "cid": "r1", "text": "react to me"})
    ack, _ = wa.until(lambda e: e["kind"] == "ack")
    wb.send({"type": "react", "chat": dm["id"], "id": ack["id"], "emoji": "👍", "on": True})
    ev, _ = wa.until(lambda e: e["kind"] == "reaction")
    gate("a reaction reaches the other, with a seq", ev and ev["emoji"] == "👍" and ev["on"]
         and ev["user_id"] == B[1]["id"] and isinstance(ev.get("seq"), int), ev)
    wa.send({"type": "react", "chat": dm["id"], "id": ack["id"], "emoji": "👍", "on": True})
    wa.until(lambda e: e["kind"] == "reaction" and e["user_id"] == A[1]["id"])
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], A[0])[1]["messages"]
    gate("history carries the reactions in order", msgs[-1].get("reactions") ==
         {"👍": [B[1]["id"], A[1]["id"]]}, msgs[-1].get("reactions"))
    wb.send({"type": "react", "chat": dm["id"], "id": ack["id"], "emoji": "👍", "on": False})
    off, _ = wa.until(lambda e: e["kind"] == "reaction" and not e["on"])
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], A[0])[1]["messages"]
    gate("a reaction taken off", off and msgs[-1]["reactions"] == {"👍": [A[1]["id"]]}, msgs[-1])
    wb.send({"type": "react", "chat": dm["id"], "id": ack["id"], "emoji": "ok", "on": True})
    err, _ = wb.until(lambda e: e["kind"] == "error")
    gate("a word is not a reaction", err and err["code"] == "bad_emoji", err)
    wc = ws(C[0])
    wc.send({"type": "react", "chat": dm["id"], "id": ack["id"], "emoji": "🔥", "on": True})
    err, _ = wc.until(lambda e: e["kind"] == "error")
    gate("someone outside the chat cannot react", err and err["code"] == "not_member", err)
    wa.send({"type": "delete", "chat": dm["id"], "id": ack["id"]})
    wa.until(lambda e: e["kind"] == "deleted")
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], A[0])[1]["messages"]
    gate("a deleted message loses its reactions", msgs[-1]["reactions"] == {}, msgs[-1])
    for w in (wa, wb, wc):
        w.close()


def phase_newcomer():
    A = Users.make("na")
    wa = ws(A[0])
    wa.send({"type": "hello", "since": jcall("GET", "/v1/chats", A[0])[1]["seq"]})
    wa.until(lambda e: e["kind"] == "caught_up")
    B = Users.make("nb")
    ev, _ = wa.until(lambda e: e["kind"] == "user" and e["user"]["id"] == B[1]["id"])
    gate("a new account reaches everybody at once", ev is not None and "seq" in ev, ev)
    wa.close()
    status, a = jcall("PUT", "/v1/me/avatar", A[0], raw=PNG, ctype="image/png")
    status2, data, ctype = call("GET", "/v1/avatar/u/" + A[1]["id"], B[0])
    gate("anybody reads my picture", status == 200 and a["avatar_v"] == 1 and data == PNG, (status, status2))


def phase_files():
    """Files (2026-10-22): a 40 MB zip in three parts, only for the chat's members."""
    A, B, C = Users.make("ia"), Users.make("ib"), Users.make("ic")
    status, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    data = os.urandom(40 * 1024 * 1024)
    meta = {"chat": dm["id"], "name": "Run_Cycle.ma", "kind": "scene", "bytes": 90000000,
            "zip": len(data), "fps": 30, "range": [0, 48]}
    status, doc = jcall("POST", "/v1/files", C[0], dict(meta))
    gate("a stranger cannot start a file in the chat", status == 403 and doc.get("error") == "not_member", doc)
    status, doc = jcall("POST", "/v1/files", A[0], dict(meta, name="virus.exe"))
    gate("only .ma .mb .fbx", status == 400 and doc.get("error") == "bad_name", doc)
    status, doc = jcall("POST", "/v1/files", A[0], dict(meta, zip=2 * 1024 ** 3))
    gate("over 1 GB is refused", status == 413 and doc.get("error") == "too_big", doc)
    status, start = jcall("POST", "/v1/files", A[0], dict(meta))
    gate("an upload begins in 16 MB parts", status == 200 and start.get("parts") == 3
         and start.get("part_size") == 16 * 1024 * 1024, start)
    if status != 200:
        return
    fid, size = start["id"], start["part_size"]
    status, doc = jcall("PUT", "/v1/files/%s/parts/1" % fid, C[0], raw=data[:size], ctype="application/octet-stream")
    gate("a stranger cannot send a part", status == 403, doc)
    status, doc = jcall("PUT", "/v1/files/%s/parts/1" % fid, A[0], raw=data[:100], ctype="application/octet-stream")
    gate("a part of the wrong size is refused", status == 400 and doc.get("error") == "bad_part", doc)
    status, doc = jcall("POST", "/v1/files/%s/complete" % fid, A[0])
    gate("complete before the parts is refused", status == 409 and doc.get("error") == "missing_part", doc)
    t0 = time.time()
    ok = True
    for n in range(1, 4):
        status, doc, _ct = call("PUT", "/v1/files/%s/parts/%d" % (fid, n), A[0], raw=data[(n - 1) * size:n * size],
                           ctype="application/octet-stream", timeout=120)
        ok = ok and status == 200
    status, doc = jcall("POST", "/v1/files/%s/complete" % fid, A[0])
    gate("three parts and complete", ok and status == 200 and doc.get("state") == "ready",
         "%s in %.1f s" % (doc, time.time() - t0))
    status, data_b, _ct = call("GET", "/v1/files/" + fid, B[0])
    gate("not readable until it is in a message", status == 404, status)
    wa, wb = ws(A[0]), ws(B[0])
    for w, t in ((wa, A[0]), (wb, B[0])):
        w.send({"type": "hello", "since": jcall("GET", "/v1/chats", t)[1]["seq"]})
        w.until(lambda e: e["kind"] == "caught_up")
    wa.send({"type": "send", "chat": dm["id"], "cid": "f1", "text": "", "file": fid})
    ack, _ = wa.until(lambda e: e["kind"] in ("ack", "error"))
    got, _ = wb.until(lambda e: e["kind"] == "message")
    f = (got or {}).get("message", {}).get("file") or {}
    gate("a message with the file and no text", ack and ack["kind"] == "ack" and f.get("id") == fid
         and f.get("name") == "Run_Cycle.ma" and f.get("zip") == len(data) and f.get("range") == [0, 48]
         and got["message"]["text"] == "", (ack, f))
    wa.send({"type": "send", "chat": dm["id"], "cid": "f2", "text": "again", "file": fid})
    err, _ = wa.until(lambda e: e["kind"] == "error")
    gate("one file goes in one message", err and err["code"] == "not_ready", err)
    t0 = time.time()
    status, data_b, ctype = call("GET", "/v1/files/" + fid, B[0], timeout=120)
    gate("the other downloads it byte for byte", status == 200 and data_b == data and ctype == "application/zip",
         "%.1f s" % (time.time() - t0))
    status, _d, _c = call("GET", "/v1/files/" + fid, C[0])
    gate("a stranger cannot download it", status == 403, status)
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], B[0])[1]["messages"]
    gate("history carries the file", (msgs[-1].get("file") or {}).get("id") == fid, msgs[-1].get("file"))
    wa.send({"type": "edit", "chat": dm["id"], "id": ack["id"], "text": "a caption later"})
    ed, _ = wb.until(lambda e: e["kind"] == "edited")
    gate("a file's caption can be edited", ed and ed["text"] == "a caption later", ed)
    wa.send({"type": "delete", "chat": dm["id"], "id": ack["id"]})
    wb.until(lambda e: e["kind"] == "deleted")
    time.sleep(1)
    status, _d, _c = call("GET", "/v1/files/" + fid, B[0])
    gate("deleting the message deletes the file", status == 404, status)
    status, start = jcall("POST", "/v1/files", A[0], dict(meta, zip=10))
    status, doc = jcall("DELETE", "/v1/files/" + start["id"], A[0])
    status2, doc2 = jcall("POST", "/v1/files/%s/complete" % start["id"], A[0])
    gate("a cancelled upload is gone", status == 200 and status2 == 404, (doc, doc2))
    for w in (wa, wb):
        w.close()


def phase_previews():
    """Previews and pictures (2026-10-22): a file's thumb with an animation's grid, only its
    sender puts it, only the chat's members read it; a picture is a file."""
    A, B, C = Users.make("wa"), Users.make("wb"), Users.make("wc")
    status, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    data = os.urandom(2000)
    meta = {"chat": dm["id"], "name": "Walk.anim", "kind": "anim", "bytes": 5000, "zip": len(data)}
    status, start = jcall("POST", "/v1/files", A[0], dict(meta))
    fid = start["id"]
    jpeg = bytes([0xff, 0xd8, 0xff, 0xe0]) + os.urandom(3000)
    status, doc = jcall("PUT", "/v1/files/%s/thumb" % fid, B[0], raw=jpeg, ctype="image/jpeg")
    gate("only the sender puts a preview", status == 403, doc)
    status, doc = jcall("PUT", "/v1/files/%s/thumb" % fid, A[0], raw=b"not a picture", ctype="image/jpeg")
    gate("a preview is a JPEG or a PNG", status == 400 and doc.get("error") == "bad_picture", doc)
    status, doc = jcall("PUT", "/v1/files/%s/thumb" % fid, A[0], raw=bytes([0xff, 0xd8, 0xff]) + b"x" * (300 * 1024),
                        ctype="image/jpeg")
    gate("a preview is at most 256 KB", status == 413, doc)
    status, doc = jcall("PUT", "/v1/files/%s/thumb?cells=24&columns=5&step=2&fps=30" % fid, A[0],
                        raw=jpeg, ctype="image/jpeg")
    gate("the sender's preview with its grid", status == 200 and doc.get("thumb_v") == 1, doc)
    call("PUT", "/v1/files/%s/parts/1" % fid, A[0], raw=data, ctype="application/octet-stream")
    jcall("POST", "/v1/files/%s/complete" % fid, A[0])
    status, got, _ct = call("GET", "/v1/files/%s/thumb" % fid, B[0])
    gate("not readable before its message", status == 404, status)
    wa = ws(A[0])
    wa.send({"type": "hello", "since": jcall("GET", "/v1/chats", A[0])[1]["seq"]})
    wa.until(lambda e: e["kind"] == "caught_up")
    wa.send({"type": "send", "chat": dm["id"], "cid": "p1", "text": "", "file": fid})
    ack, _ = wa.until(lambda e: e["kind"] in ("ack", "error"))
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], B[0])[1]["messages"]
    f = msgs[-1].get("file") or {}
    gate("the file says it has a preview and its grid", f.get("thumb_v") == 1 and f.get("sheet") ==
         {"cells": 24, "columns": 5, "step": 2, "fps": 30}, f)
    status, got, ctype = call("GET", "/v1/files/%s/thumb" % fid, B[0])
    gate("the other reads the preview byte for byte", status == 200 and got == jpeg and ctype == "image/jpeg",
         (status, ctype))
    status, _g, _c = call("GET", "/v1/files/%s/thumb" % fid, C[0])
    gate("a stranger cannot", status == 403, status)
    status, doc = jcall("PUT", "/v1/files/%s/thumb" % fid, A[0], raw=jpeg, ctype="image/jpeg")
    gate("no new preview once it is sent", status == 409, doc)
    status, start = jcall("POST", "/v1/files", A[0], {"chat": dm["id"], "name": "ref shot.jpeg", "kind": "image",
                                                      "bytes": 10, "zip": 10})
    gate("a picture is a file", status == 200 and start.get("id"), start)
    if status == 200:
        jcall("DELETE", "/v1/files/" + start["id"], A[0])
    status, doc = jcall("POST", "/v1/files", A[0], {"chat": dm["id"], "name": "a.gif", "kind": "image",
                                                    "bytes": 10, "zip": 10})
    gate("but only a .png or a .jpg", status == 400, doc)
    wa.close()


def phase_person():
    """A person's files (2026-10-22): what they sent in the chats I am in, newest first."""
    A, B, C = Users.make("xa"), Users.make("xb"), Users.make("xc")
    status, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    status, other = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": C[1]["id"]})
    wa = ws(A[0])
    wa.send({"type": "hello", "since": jcall("GET", "/v1/chats", A[0])[1]["seq"]})
    wa.until(lambda e: e["kind"] == "caught_up")
    sent = []
    for chat, name, kind in ((dm["id"], "Walk.anim", "anim"), (dm["id"], "Shot.ma", "scene"),
                             (other["id"], "Secret.ma", "scene")):
        data = os.urandom(50)
        status, start = jcall("POST", "/v1/files", A[0], {"chat": chat, "name": name, "kind": kind,
                                                          "bytes": 50, "zip": len(data)})
        call("PUT", "/v1/files/%s/parts/1" % start["id"], A[0], raw=data, ctype="application/octet-stream")
        jcall("POST", "/v1/files/%s/complete" % start["id"], A[0])
        wa.send({"type": "send", "chat": chat, "cid": "x" + name, "text": "t " + name, "file": start["id"]})
        ack, _ = wa.until(lambda e: e["kind"] in ("ack", "error"))
        sent.append((name, ack))
        time.sleep(0.05)
    wa.send({"type": "send", "chat": dm["id"], "cid": "plain", "text": "no file"})
    wa.until(lambda e: e["kind"] in ("ack", "error"))
    status, doc = jcall("GET", "/v1/users/%s/files" % A[1]["id"], B[0])
    names = [f["file"]["name"] for f in doc.get("files", [])]
    gate("B sees what A sent in their chat, newest first, and no more", status == 200
         and names == ["Shot.ma", "Walk.anim"], names)
    first = (doc.get("files") or [{}])[0]
    gate("each with its chat and message", first.get("chat") == dm["id"] and first.get("msg") == sent[1][1]["id"]
         and first.get("chat_kind") == "dm" and first.get("text") == "t Shot.ma", first)
    gate("and the person", doc.get("user", {}).get("id") == A[1]["id"], doc.get("user"))
    status, doc = jcall("GET", "/v1/users/%s/files" % B[1]["id"], A[0])
    names = [(f["file"]["name"], f.get("from_id")) for f in doc.get("files", [])]
    gate("B's card, read by A, holds what A sent B (not what A sent C)", status == 200
         and names == [("Shot.ma", A[1]["id"]), ("Walk.anim", A[1]["id"])], names)
    status, doc = jcall("GET", "/v1/users/%s/files" % A[1]["id"], A[0])
    gate("A sees all its own", [f["file"]["name"] for f in doc["files"]] == ["Secret.ma", "Shot.ma", "Walk.anim"],
         [f["file"]["name"] for f in doc["files"]])
    status, doc = jcall("GET", "/v1/users/%s/files?before=%d" % (A[1]["id"], doc["files"][1]["at"]), A[0])
    gate("before pages back", [f["file"]["name"] for f in doc["files"]] == ["Walk.anim"], doc)
    wa.send({"type": "delete", "chat": dm["id"], "id": sent[1][1]["id"]})
    wa.until(lambda e: e["kind"] == "deleted")
    status, doc = jcall("GET", "/v1/users/%s/files" % A[1]["id"], B[0])
    gate("a deleted message's file is gone from the list", [f["file"]["name"] for f in doc["files"]] == ["Walk.anim"],
         [f["file"]["name"] for f in doc["files"]])
    status, doc = jcall("GET", "/v1/users/%s/files" % ("0" * 16), B[0])
    gate("no such person", status == 404, doc)
    wa.close()


def phase_forward():
    """Forwarded, pinned, deleted for oneself, a part quoted."""
    A, B, C = Users.make("fwa"), Users.make("fwb"), Users.make("fwc")
    ab = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})[1]["id"]
    bc = jcall("POST", "/v1/chats", B[0], {"kind": "dm", "with": C[1]["id"]})[1]["id"]
    wa, wb, wc = ws(A[0]), ws(B[0]), ws(C[0])
    for w, t in ((wa, A[0]), (wb, B[0]), (wc, C[0])):
        _hello(w, t)

    def history(token, chat):
        return jcall("GET", "/v1/chats/%s/messages" % chat, token)[1]["messages"]

    def view(token, chat):
        return [c for c in jcall("GET", "/v1/chats", token)[1]["chats"] if c["id"] == chat][0]

    def say(w, chat, text, **more):
        cid = os.urandom(6).hex()
        w.send(dict({"type": "send", "chat": chat, "cid": cid, "text": text}, **more))
        return w.until(lambda e: e.get("cid") == cid and e["kind"] in ("ack", "error"))[0].get("id")

    one, two = say(wa, ab, "first thought"), say(wa, ab, "second thought, a longer one")
    data = os.urandom(5000)
    f = jcall("POST", "/v1/files", A[0], {"chat": ab, "name": "take.fbx", "kind": "fbx", "bytes": 5000, "zip": 5000})[1]
    jcall("PUT", "/v1/files/%s/parts/1" % f["id"], A[0], raw=data, ctype="application/octet-stream")
    jcall("POST", "/v1/files/%s/complete" % f["id"], A[0])
    three = say(wa, ab, "the file", file=f["id"])

    # out of order on purpose: they arrive in the order they were written
    wb.send({"type": "forward", "chat": bc, "from": ab, "ids": [three, one], "cid": "fw1"})
    ack, _ = wb.until(lambda e: e["kind"] == "ack" and e["cid"] == "fw1")
    got = [wc.until(lambda e: e["kind"] == "message")[0]["message"] for _ in range(2)]
    gate("two messages forwarded, in their order", [m["text"] for m in got] == ["first thought", "the file"], got)
    gate("sent by B, the author named", all(m["from_id"] == B[1]["id"] and m["fwd"] and m["fwd"]["id"] == A[1]["id"]
                                            and m["fwd"]["name"] for m in got), got)
    wb.send({"type": "forward", "chat": bc, "from": ab, "ids": [three, one], "cid": "fw1"})
    wb.until(lambda e: e["kind"] == "ack" and e["cid"] == "fw1")
    gate("sent twice, forwarded once", len(history(C[0], bc)) == 2, len(history(C[0], bc)))
    copy = got[1]["file"]
    status, body, _ = call("GET", "/v1/files/%s" % copy["id"], C[0])
    gate("a file forwarded is downloaded by one who never saw the first chat", status == 200 and body == data and copy["id"] != f["id"],
         (status, copy))
    status, _, _ = call("GET", "/v1/files/%s" % f["id"], C[0])
    gate("the first chat's own file stays closed to them", status == 403, status)
    wa.send({"type": "delete", "chat": ab, "id": three})
    wa.until(lambda e: e["kind"] == "deleted")
    time.sleep(1)
    status, body, _ = call("GET", "/v1/files/%s" % copy["id"], C[0])
    gate("the copy outlives the message it came from", status == 200 and body == data, status)
    wb.send({"type": "edit", "chat": bc, "id": got[0]["id"], "text": "my words"})
    err = _error(wb)
    gate("a forwarded message is not edited", err and err["code"] == "bad_request", err)
    wc.send({"type": "forward", "chat": bc, "from": ab, "ids": [one], "cid": "fw2"})
    err = _error(wc)
    gate("nothing is forwarded out of a chat one is not in", err and err["code"] == "not_member", err)
    ca = jcall("POST", "/v1/chats", C[0], {"kind": "dm", "with": A[1]["id"]})[1]["id"]
    wc.send({"type": "forward", "chat": ca, "from": bc, "ids": [got[0]["id"]], "cid": "fw3"})
    ev, _ = wa.until(lambda e: e["kind"] == "message" and e["message"]["chat"] == ca)
    gate("forwarded on, the first author stays", ev and ev["message"]["fwd"]["id"] == A[1]["id"], ev)

    # pins
    for w, m in ((wa, two), (wb, one)):
        w.send({"type": "pin", "chat": ab, "id": m, "on": True})
        ev, _ = wa.until(lambda e: e["kind"] == "pinned")
    gate("a pin is heard with its message", ev and ev["on"] and ev["id"] == one and ev["message"]["text"] == "first thought"
         and ev["user_id"] == B[1]["id"], ev)
    gate("the pinned stand in the chat's view, oldest first", [m["id"] for m in view(B[0], ab)["pins"]] == [one, two], view(B[0], ab).get("pins"))
    wa.send({"type": "pin", "chat": ab, "id": one, "on": False})
    ev, _ = wa.until(lambda e: e["kind"] == "pinned")
    gate("unpinned", ev and not ev["on"] and [m["id"] for m in view(B[0], ab)["pins"]] == [two], ev)
    wc.send({"type": "pin", "chat": ab, "id": one, "on": True})
    err = _error(wc)
    gate("a stranger pins nothing", err and err["code"] == "not_member", err)

    # a part quoted
    r = say(wb, ab, "about that", reply_to=two, quote="a longer one")
    say(wb, ab, "made up", reply_to=two, quote="never said")
    last = history(A[0], ab)[-2:]
    gate("a part of a message is quoted", last[0]["id"] == r and last[0]["quote"] == "a longer one" and last[0]["reply_to"] == two, last)
    gate("words that were not said are not", last[1]["quote"] is None and last[1]["reply_to"] == two, last[1])

    # deleted for oneself
    ids = [m["id"] for m in last]
    unread = view(A[0], ab)["unread"]
    wa.send({"type": "hide", "chat": ab, "ids": ids})
    ev, _ = wa.until(lambda e: e["kind"] == "hidden")
    gate("deleted for oneself", ev and sorted(ev["ids"]) == sorted(ids) and unread == 2 and ev["unread"] == 0
         and ev["last"]["id"] not in ids, ev)
    gate("gone from one's own history, not from the other's", not set(ids) & {m["id"] for m in history(A[0], ab)}
         and set(ids) <= {m["id"] for m in history(B[0], ab)}, None)
    gate("the other's list ends where it did", view(B[0], ab)["last"]["id"] == ids[1] and view(A[0], ab)["last"]["id"] not in ids, None)
    heard, _ = wb.until(lambda e: e["kind"] == "hidden", 2)
    gate("the other hears nothing of it", heard is None, heard)
    wa.send({"type": "delete", "chat": ab, "id": two})
    wa.until(lambda e: e["kind"] == "deleted")
    gate("deleted for everybody, a pinned message is unpinned", view(B[0], ab)["pins"] == [], view(B[0], ab)["pins"])
    for w in (wa, wb, wc):
        w.close()


def _hello(w, token):
    """Say hello at the newest seq and wait for caught_up (as phase_react does)."""
    w.send({"type": "hello", "since": jcall("GET", "/v1/chats", token)[1]["seq"]})
    w.until(lambda e: e.get("kind") == "caught_up", 10)


def _call_ev(w, call_id=None, state=None, seconds=8, members=None):
    def test(e):
        if e.get("kind") != "call":
            return False
        c = e["call"]
        return ((call_id is None or c["id"] == call_id) and (state is None or c["state"] == state)
                and (members is None or len(c["members"]) == members))
    ev, _ = w.until(test, seconds)
    return ev["call"] if ev else None


def _error(w, seconds=5):
    ev, _ = w.until(lambda e: e.get("kind") == "error", seconds)
    return ev


def _make_group(token, member_ids):
    status, g = jcall("POST", "/v1/chats", token, {"kind": "group", "name": "zzt calls", "members": member_ids})
    if status != 200:
        raise RuntimeError("group answered %s %s" % (status, g))
    return g


def phase_turn():
    T = Users.make("tu")
    st, body = jcall("GET", "/v1/turn", T[0])
    servers = body.get("ice_servers", []) if isinstance(body, dict) else []
    urls = [u for s in servers for u in s.get("urls", [])]
    gate("turn answers ICE servers", st == 200 and any(u.startswith("stun:") for u in urls), str(body)[:200])
    if body.get("turn"):
        turns = [s for s in servers if any(u.startswith("turn") for u in s["urls"])]
        gate("a TURN server with credentials", bool(turns) and all(s.get("username") and s.get("credential") for s in turns))
        gate("no port 53", not any(":53?" in u or u.endswith(":53") for u in urls))
    else:
        print("  (no TURN key on this server: STUN only)", body.get("text", ""))
        gate("without a TURN key it says turn is false", body.get("turn") is False and not any(u.startswith("turn") for u in urls))
    st, _ = jcall("GET", "/v1/turn", None)
    gate("turn needs signing in", st == 401)


def phase_calls():
    A, B, C = Users.make("cla"), Users.make("clb"), Users.make("clc")
    st, dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})
    wa, wb, wc = ws(A[0]), ws(B[0]), ws(C[0])
    for w, t in ((wa, A[0]), (wb, B[0]), (wc, C[0])):
        _hello(w, t)

    # ring, a second call refused, a stranger refused
    wa.send({"type": "call_start", "chat": dm["id"], "kind": "video", "cid": "c1"})
    c = _call_ev(wb, state="ringing")
    gate("a call rings for the other person", c is not None and c["members"] == [A[1]["id"]]
         and c["by"] == A[1]["id"] and c["kind"] == "video" and c["cid"] == "c1", c)
    cid = c["id"] if c else ""
    wa.send({"type": "call_start", "chat": dm["id"], "kind": "audio", "cid": "c2"})
    err = _error(wa)
    gate("a second call in the chat is refused", bool(err) and err["code"] == "call_exists", err)
    wc.send({"type": "call_join", "call": cid})
    err = _error(wc)
    gate("a stranger cannot join", bool(err) and err["code"] == "not_member", str(err))

    # join -> live, signals between the two only
    wb.send({"type": "call_join", "call": cid})
    c = _call_ev(wa, cid, "live")
    gate("the call goes live with both", c is not None and sorted(c["members"]) ==
         sorted([A[1]["id"], B[1]["id"]]) and c["answered_at"], c)
    wb.send({"type": "call_signal", "call": cid, "to": A[1]["id"], "data": {"sdp": "offer-x"}})
    ev, _ = wa.until(lambda e: e.get("kind") == "call_signal", 5)
    gate("a signal reaches the other member", bool(ev) and ev["from"] == B[1]["id"]
         and ev["data"] == {"sdp": "offer-x"} and "seq" not in ev, ev)
    wb.send({"type": "call_signal", "call": cid, "to": C[1]["id"], "data": {"x": 1}})
    err = _error(wb)
    gate("a signal to someone outside the call is refused", bool(err) and err["code"] == "not_in_call", err)
    wb.send({"type": "call_signal", "call": cid, "to": A[1]["id"], "data": {"x": "y" * 70000}})
    err = _error(wb)
    gate("a signal over 64 KB is refused", bool(err) and err["code"] == "too_big", err)

    # leave -> ended, the call line
    wb.send({"type": "call_leave", "call": cid})
    c = _call_ev(wa, cid, "ended")
    gate("the last but one leaving ends the call", c is not None and c["ended_at"], c)
    ev, _ = wa.until(lambda e: e.get("kind") == "message" and (e["message"].get("call") or {}).get("id") == cid, 5)
    note = ev["message"]["call"] if ev else {}
    gate("the call line lands in the chat", bool(ev) and note.get("answered") is True
         and note.get("kind") == "video" and isinstance(note.get("seconds"), int) and note["seconds"] >= 0
         and ev["message"]["from_id"] == A[1]["id"], ev)
    secs = note.get("seconds", 0)
    words = u"\U0001F4DE Звонок · " + (u"%d с" % secs if secs < 60 else u"%d мин" % (secs // 60))
    gate("the call line's text is the note in words, for older clients",
         bool(ev) and ev["message"]["text"] == words, ev and ev["message"]["text"])

    # decline -> ended, not answered
    wa.send({"type": "call_start", "chat": dm["id"], "kind": "audio", "cid": "c3"})
    c = _call_ev(wb, state="ringing")
    wb.send({"type": "call_decline", "call": c["id"]})
    c2 = _call_ev(wa, c["id"], "ended")
    ev, _ = wa.until(lambda e: e.get("kind") == "message" and (e["message"].get("call") or {}).get("id") == c["id"], 5)
    gate("a declined call ends, not answered", c2 is not None and bool(ev)
         and ev["message"]["call"]["answered"] is False, ev)

    # nobody answers -> ended after 45 s
    wa.send({"type": "call_start", "chat": dm["id"], "kind": "audio", "cid": "c4"})
    c = _call_ev(wb, state="ringing")
    c2 = _call_ev(wa, c["id"], "ended", seconds=70)
    gate("a call nobody answers ends after 45 s", c2 is not None
         and 44000 <= c2["ended_at"] - c2["started_at"] <= 70000,
         str(c2 and c2["ended_at"] - c2["started_at"]))
    ev, _ = wa.until(lambda e: e.get("kind") == "message" and (e["message"].get("call") or {}).get("id") == c["id"], 5)
    gate("an unanswered call's line says not answered", bool(ev) and ev["message"]["call"]["answered"] is False, ev)

    # Maya restarted mid-call: back within 30 s it hears the call it is still in; a second join
    # answers the view again
    wa.send({"type": "call_start", "chat": dm["id"], "kind": "audio", "cid": "c5r"})
    c = _call_ev(wb, state="ringing")
    wb.send({"type": "call_join", "call": c["id"]})
    _call_ev(wa, c["id"], "live")
    _call_ev(wb, c["id"], "live")
    wb.send({"type": "call_join", "call": c["id"]})
    again = _call_ev(wb, c["id"], "live", seconds=5)
    gate("joining a call one is in answers its view again", again is not None
         and B[1]["id"] in again["members"], again)
    seq = jcall("GET", "/v1/chats", B[0])[1]["seq"]
    wb.close()
    time.sleep(2)
    wb = ws(B[0])
    wb.send({"type": "hello", "since": seq})
    back = _call_ev(wb, c["id"], "live", seconds=10)
    gate("back within 30 s, the call one is still in is heard again", back is not None
         and B[1]["id"] in back["members"], back)
    wb.until(lambda e: e.get("kind") == "caught_up", 10)
    wb.send({"type": "call_leave", "call": c["id"]})
    gate("and it can be left", _call_ev(wa, c["id"], "ended") is not None)

    # a member gone for 30 s leaves
    wa.send({"type": "call_start", "chat": dm["id"], "kind": "audio", "cid": "c5"})
    c = _call_ev(wb, state="ringing")
    wb.send({"type": "call_join", "call": c["id"]})
    _call_ev(wa, c["id"], "live")
    wb.close()
    t0 = time.time()
    c2 = _call_ev(wa, c["id"], "ended", seconds=70)
    gate("a member gone for 30 s leaves, and alone the call ends", c2 is not None
         and time.time() - t0 >= 25, "%.1f s" % (time.time() - t0))

    # the 5th person is refused
    more = [Users.make("cld"), Users.make("cle")]
    group = _make_group(A[0], [B[1]["id"], C[1]["id"]] + [m[1]["id"] for m in more])
    socks = [ws(t) for t, _u in [B, C] + more]
    for w, (t, _u) in zip(socks, [B, C] + more):
        _hello(w, t)
    wa.send({"type": "call_start", "chat": group["id"], "kind": "audio", "cid": "c6"})
    c = _call_ev(socks[0], state="ringing")
    for w in socks[:3]:
        w.send({"type": "call_join", "call": c["id"]})
    full = _call_ev(wa, c["id"], "live", seconds=8, members=4)
    gate("four people in a group call", full is not None, full)
    socks[3].send({"type": "call_join", "call": c["id"]})
    err = _error(socks[3])
    gate("a 5th person is refused", bool(err) and err["code"] == "call_full", err)
    # one at a time: leaves sent at once on four sockets may arrive in any order, and one that
    # comes after the call ended leaves a stale no_call error on its socket
    for w in socks[:3]:
        w.send({"type": "call_leave", "call": c["id"]})
        _call_ev(wa, c["id"], None, seconds=5)          # the last of them ends it

    # a member removed from the group mid-call leaves the call
    wa.send({"type": "call_start", "chat": group["id"], "kind": "audio", "cid": "c7"})
    c = _call_ev(socks[0], state="ringing")
    for w in socks[:3]:
        w.send({"type": "call_join", "call": c["id"]})
    _call_ev(wa, c["id"], "live", seconds=8, members=4)
    status, _ = jcall("DELETE", "/v1/chats/%s/members/%s" % (group["id"], C[1]["id"]), A[0])
    gate("the admin removes a member", status == 200, status)
    after = _call_ev(wa, c["id"], None, seconds=8)
    gate("a removed member leaves the running call", after is not None
         and C[1]["id"] not in after["members"] and len(after["members"]) == 3, after)
    socks[1].send({"type": "call_signal", "call": c["id"], "to": A[1]["id"], "data": {"x": 1}})
    err = _error(socks[1])
    gate("a removed member cannot signal", bool(err) and err["code"] == "not_in_call", err)

    # an account deleted mid-call leaves the call
    call("DELETE", "/v1/me", more[0][0])
    after = _call_ev(wa, c["id"], None, seconds=8)
    gate("a deleted account leaves the running call", after is not None
         and more[0][1]["id"] not in after["members"], after)
    for w in [wa, wc] + socks:
        try:
            w.close()
        except OSError as exc:
            print("  (close: %s)" % exc)


def phase_media():
    """Albums, videos and voice messages (2026-12-25)."""
    A, B = Users.make("ma"), Users.make("mb")
    dm = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})[1]
    seq = jcall("GET", "/v1/chats", A[0])[1]["seq"]
    wa, wb = ws(A[0]), ws(B[0])
    for w in (wa, wb):
        w.send({"type": "hello", "since": seq})
        w.until(lambda e: e["kind"] == "caught_up")

    def up(name, kind, media=None):
        data = os.urandom(300)
        status, start = jcall("POST", "/v1/files", A[0], {"chat": dm["id"], "name": name, "kind": kind,
                                                          "bytes": 300, "zip": 300, "media": media})
        if status != 200:
            return start
        call("PUT", "/v1/files/%s/parts/1" % start["id"], A[0], raw=data, ctype="application/octet-stream")
        jcall("POST", "/v1/files/%s/complete" % start["id"], A[0])
        return start

    def put(cid, f, album=None, text=""):
        wa.send({"type": "send", "chat": dm["id"], "cid": cid, "text": text, "file": f["id"], "album": album})
        return (wb.until(lambda e: e["kind"] == "message")[0] or {}).get("message") or {}

    gate("a voice message is a .wav", up("a.mp4", "voice").get("error") == "bad_name")
    gate("a video is no .png", up("a.png", "video").get("error") == "bad_name")
    m = put("v1", up("voice.wav", "voice", {"seconds": 3.25, "wave": [0, 31, 7], "size": "x"}), "ab12cd34ef")
    gate("a voice message: how long, its wave, no album", m.get("album") is None and (m.get("file") or {}).get("media")
         == {"seconds": 3.25, "wave": [0, 31, 7]}, m)
    m = put("v2", up("Ref Идея.mp4", "video", {"seconds": 12, "size": [1920, 1080], "wave": [99]}))
    gate("a video: how long and how large", (m.get("file") or {}).get("media") == {"seconds": 12, "size": [1920, 1080]}, m)
    mark = "0123456789abcdef"
    got = [put("al%d" % i, up("p%d.png" % i, "image", {"size": [640, 360]}), mark, "all of them" if not i else "")
           for i in range(11)]
    gate("ten stand in an album, the eleventh by itself", [g.get("album") for g in got] == [mark] * 10 + [None])
    ids = [g["id"] for g in got[:3]]
    wa.send({"type": "forward", "chat": dm["id"], "from": dm["id"], "ids": ids, "cid": "fw"})
    fwd = [(wb.until(lambda e: e["kind"] == "message")[0] or {}).get("message") or {} for _i in ids]
    marks = set(f.get("album") for f in fwd)
    gate("forwarded together they are an album of their own", len(marks) == 1 and marks != {mark} and None not in marks
         and all((f.get("file") or {}).get("media") == {"size": [640, 360]} for f in fwd), fwd)
    msgs = jcall("GET", "/v1/chats/%s/messages" % dm["id"], B[0])[1]["messages"]
    gate("history carries the album", [x["album"] for x in msgs if x["id"] in ids] == [mark] * 3)


def phase_search():
    """The search, the chat with oneself, mentions counted, a page from a message far back."""
    from urllib.parse import quote
    A, B, C = Users.make("sea"), Users.make("seb"), Users.make("sec")
    ab = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})[1]["id"]
    g = jcall("POST", "/v1/chats", A[0], {"kind": "group", "name": "Shot 10", "members": [B[1]["id"]]})[1]["id"]
    wa, wb = ws(A[0]), ws(B[0])
    _hello(wa, A[0]), _hello(wb, B[0])

    def say(w, chat, text, **more):
        cid = os.urandom(6).hex()
        w.send(dict({"type": "send", "chat": chat, "cid": cid, "text": text}, **more))
        return w.until(lambda e: e["kind"] == "ack" and e["cid"] == cid)[0]["id"]

    def find(token, q, **more):
        path = "/v1/search?q=" + quote(q) + "".join("&%s=%s" % x for x in more.items())
        return jcall("GET", path, token)

    one = say(wa, ab, "Захват поправлю Завтра, ещё не Готов")
    two = say(wb, ab, "**Захваты** из Combo_L_04.ma готовы")
    three = say(wa, g, "захват руки")
    ids = lambda doc: [m["id"] for m in doc["messages"]]  # noqa: E731
    st, doc = find(A[0], "ЗАХВАТ")
    gate("found in every chat, the newest first, any case, a word's beginning", st == 200 and ids(doc) == [three, two, one]
         and doc["total"] == 3 and doc["more"] is False, doc)
    gate("in one chat", ids(find(A[0], "захват", chat=ab)[1]) == [two, one], None)
    gate("of one person", ids(find(A[0], "захват", **{"from": B[1]["id"]})[1]) == [two], None)
    gate("every word is asked for", ids(find(A[0], "захв зав")[1]) == [one], None)
    gate("a part of a file name; е is ё", ids(find(A[0], "combo 04")[1]) == [two] and ids(find(A[0], "еще")[1]) == [one], None)
    gate("nothing for a word's middle, nor for signs", ids(find(A[0], "хват")[1]) == [] and ids(find(A[0], '"* -')[1]) == [], None)
    gate("a stranger finds nothing, and asks no foreign chat", ids(find(C[0], "захват")[1]) == []
         and find(C[0], "захват", chat=ab)[0] == 403, None)
    wb.send({"type": "edit", "chat": ab, "id": two, "text": "Ретаргет"})
    wa.until(lambda e: e["kind"] == "edited")
    wa.send({"type": "delete", "chat": ab, "id": one})
    wa.until(lambda e: e["kind"] == "deleted")
    wb.send({"type": "hide", "chat": g, "ids": [three]})
    wb.until(lambda e: e["kind"] == "hidden")
    gate("an edit, a delete and what I hid are followed", ids(find(A[0], "захват")[1]) == [three]
         and ids(find(B[0], "захват")[1]) == [] and ids(find(A[0], "ретаргет")[1]) == [two], None)

    st, mine = jcall("POST", "/v1/chats", A[0], {"kind": "saved"})
    gate("the chat with myself", st == 200 and mine["id"] == "saved_" + A[1]["id"] and len(mine["members"]) == 1, mine)
    gate("one only", jcall("POST", "/v1/chats", A[0], {"kind": "saved"})[1]["id"] == mine["id"], None)
    kept = say(wa, mine["id"], "на потом")
    cid = os.urandom(6).hex()
    wa.send({"type": "forward", "chat": mine["id"], "from": ab, "ids": [two], "cid": cid})
    got, _ = wa.until(lambda e: e["kind"] == "message" and e["message"]["chat"] == mine["id"] and e["message"]["fwd"])
    gate("written and forwarded into, its writer named", got and got["message"]["fwd"]["id"] == B[1]["id"], got)
    chats = {c["id"]: c for c in jcall("GET", "/v1/chats", A[0])[1]["chats"]}
    gate("nothing there is unread, nobody else has it", chats[mine["id"]]["unread"] == 0 and kept
         and mine["id"] not in [c["id"] for c in jcall("GET", "/v1/chats", B[0])[1]["chats"]], None)
    wa.send({"type": "call_start", "chat": mine["id"], "kind": "audio", "cid": "x"})
    err = _error(wa)
    gate("no call to myself", err and err["code"] == "self", err)

    nick = B[1]["nick"]
    say(wa, g, "@%s глянь" % nick), say(wa, g, "почта a@%s не в счёт, @%sx тоже" % (nick, nick)), say(wa, g, "и всё")
    view = {c["id"]: c for c in jcall("GET", "/v1/chats", B[0])[1]["chats"]}[g]
    gate("unread mentions are counted", view["unread"] == 3 and view["mentions"] == 1, (view["unread"], view.get("mentions")))

    base = say(wa, g, "**жирное** и `код`")
    cid = os.urandom(6).hex()
    wb.send({"type": "send", "chat": g, "cid": cid, "text": "да", "reply_to": base, "quote": "жирное и код"})
    got, _ = wa.until(lambda e: e["kind"] == "message" and e["message"]["cid"] == cid)
    gate("a quoted part is taken as it is shown, without the marks", got and got["message"]["quote"] == "жирное и код", got)
    doc = jcall("GET", "/v1/chats/%s/messages?since=3&before=5&limit=500" % g, A[0])[1]
    gate("history from a message on", [m["seq"] for m in doc["messages"]] == [3, 4], doc)
    for w in (wa, wb):
        w.close()


def phase_list():
    """The list of chats: pinned, muted, archived, marked unread, drafts, folders."""
    A, B = Users.make("lsa"), Users.make("lsb")
    ab = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})[1]["id"]
    g = jcall("POST", "/v1/chats", A[0], {"kind": "group", "name": "Shot 10", "members": [B[1]["id"]]})[1]["id"]
    wa, wa2, wb = ws(A[0]), ws(A[0]), ws(B[0])
    for w, t in ((wa, A[0]), (wa2, A[0]), (wb, B[0])):
        _hello(w, t)

    def whole(token):
        doc = jcall("GET", "/v1/chats", token)[1]
        return {c["id"]: c for c in doc["chats"]}, doc["folders"]

    def prefs(**what):
        wa.send(dict({"type": "prefs", "chat": ab}, **what))
        return wa2.until(lambda e: e["kind"] == "prefs")[0]

    say = lambda w, chat, text: w.send({"type": "send", "chat": chat, "cid": os.urandom(6).hex(), "text": text})  # noqa: E731
    fresh = whole(A[0])
    gate("a chat begins with nothing of one's own", fresh[0][ab]["prefs"] == {"pin": 0, "mute": 0, "archived": False, "unread": False}
         and fresh[0][ab]["draft"]["text"] == "" and fresh[1] == [], fresh[0][ab].get("prefs"))
    ev = prefs(pin=True)
    gate("pinned here, heard on my other machine", ev and ev["chat_id"] == ab and ev["prefs"]["pin"] > 0, ev)
    ev = prefs(unread=True)
    gate("marked unread, still pinned", ev and ev["prefs"]["unread"] and ev["prefs"]["pin"] > 0, ev)
    gate("the other person has none of it", whole(B[0])[0][ab]["prefs"]["pin"] == 0, None)
    heard, _ = wb.until(lambda e: e["kind"] == "prefs", 2)
    gate("nor hears of it", heard is None, heard)
    wa.send({"type": "read", "chat": ab, "upto": 0})
    ev, _ = wa2.until(lambda e: e["kind"] == "prefs")
    gate("reading takes the mark away", ev and not ev["prefs"]["unread"], ev)

    ev = prefs(archived=True)
    gate("archived, and no longer pinned", ev and ev["prefs"]["archived"] and ev["prefs"]["pin"] == 0, ev)
    say(wa, ab, "mine")
    wb.until(lambda e: e["kind"] == "message")
    gate("my own words leave it in the archive", whole(A[0])[0][ab]["prefs"]["archived"], None)
    say(wb, ab, "hello")
    ev, _ = wa2.until(lambda e: e["kind"] == "prefs")
    gate("the other's bring it back", ev and not ev["prefs"]["archived"], ev)
    prefs(mute=-1, archived=True)
    say(wb, ab, "hello again")
    ev, _ = wa2.until(lambda e: e["kind"] == "prefs", 3)
    gate("a muted chat stays in the archive", ev is None and whole(A[0])[0][ab]["prefs"] == {"pin": 0, "mute": -1, "archived": True, "unread": False}, ev)
    wa.send({"type": "prefs", "chat": ab, "mute": "later"})
    err = _error(wa)
    gate("muted until nothing is refused", err and err["code"] == "bad_request", err)

    first = jcall("GET", "/v1/chats", A[0])[1]["seq"]
    for text in ("half a th", "half a thought"):
        wa.send({"type": "draft", "chat": g, "text": text, "tag": "maya"})
        ev, _ = wa2.until(lambda e: e["kind"] == "draft")
    gate("a draft is heard on my other machine", ev and ev["draft"]["text"] == "half a thought" and ev["tag"] == "maya" and ev["chat_id"] == g, ev)
    gate("and stands in the chat's view", whole(A[0])[0][g]["draft"]["text"] == "half a thought" and whole(B[0])[0][g]["draft"]["text"] == "", None)
    late = ws(A[0])
    late.send({"type": "hello", "since": first - 1})
    got = []
    late.until(lambda e: got.append(e) or e["kind"] == "caught_up")
    gate("only the newest draft is caught up with", [e["draft"]["text"] for e in got if e["kind"] == "draft"] == ["half a thought"],
         [e["draft"] for e in got if e["kind"] == "draft"])
    late.close()
    wa.send({"type": "draft", "chat": g, "text": "  ", "tag": "maya"})
    ev, _ = wa2.until(lambda e: e["kind"] == "draft")
    gate("an empty draft is none", ev and ev["draft"]["text"] == "", ev)

    wa.send({"type": "folders", "list": [{"id": "f1", "name": " Shots ", "chats": [g, g, "g_0000000000000000"]}, {"name": "People", "chats": [ab]}]})
    ev, _ = wa2.until(lambda e: e["kind"] == "folders")
    gate("folders are heard, with my own chats only", ev and [f["name"] for f in ev["folders"]] == ["Shots", "People"]
         and ev["folders"][0]["chats"] == [g] and ev["folders"][0]["id"] == "f1" and ev["folders"][1]["id"], ev)
    gate("and kept", whole(A[0])[1] == ev["folders"] and whole(B[0])[1] == [], None)
    wa.send({"type": "folders", "list": [{"name": " ", "chats": []}]})
    err = _error(wa)
    gate("a folder without a name is refused", err and err["code"] == "bad_name", err)
    C = Users.make("lsc")
    wc = ws(C[0])
    _hello(wc, C[0])
    for frame in ({"type": "prefs", "chat": ab, "pin": True}, {"type": "draft", "chat": ab, "text": "x"}):
        wc.send(frame)
        err = _error(wc)
        gate("a stranger's %s is refused" % frame["type"], err and err["code"] == "not_member", err)
    for w in (wa, wa2, wb, wc):
        w.close()


def phase_groups():
    """A status, a group's rights and admins, an invitation, who has read."""
    A, B, C, D = (Users.make(n) for n in ("gra", "grb", "grc", "grd"))
    wa, wb, wd = ws(A[0]), ws(B[0]), ws(D[0])
    for w, u in ((wa, A), (wb, B), (wd, D)):
        _hello(w, u[0])
    until = int(time.time() * 1000) + 3000
    status, me = jcall("PATCH", "/v1/me", A[0], {"status": {"emoji": "\U0001F3AF", "text": "  в   фокусе ", "until": until}})
    want = {"emoji": "\U0001F3AF", "text": "в фокусе", "until": until}
    gate("a status is set, the name stays", status == 200 and me.get("status") == want and me["name"] == A[1]["name"], me)
    ev, _ = wb.until(lambda e: e["kind"] == "user" and e["user"]["id"] == A[1]["id"])
    gate("everybody hears it", ev and ev["user"]["status"] == want, ev)
    gate("a status of words for its emoji is refused", jcall("PATCH", "/v1/me", A[0], {"status": {"emoji": "abc"}})[0] == 400)
    gate("an empty name is still refused", jcall("PATCH", "/v1/me", A[0], {"name": " "})[0] == 400 and jcall("PATCH", "/v1/me", A[0], {})[0] == 400)
    time.sleep(3.2)
    gate("it ends by itself", jcall("GET", "/v1/me", A[0])[1]["status"] is None)
    jcall("PATCH", "/v1/me", A[0], {"status": {"text": "дома", "until": 0}})
    status, me = jcall("PATCH", "/v1/me", A[0], {"status": None})
    gate("and is taken off", status == 200 and me["status"] is None, me)

    g = _make_group(A[0], [B[1]["id"], C[1]["id"]])
    path = "/v1/chats/" + g["id"]
    ids = lambda c: sorted(m["id"] for m in c["members"])
    gate("a new group's rights are as they were before rights", g["rights"] == {"write": True, "add": False, "pin": True, "info": False} and g["about"] == "", g.get("rights"))

    def role(c, u):
        return [m["role"] for m in c["members"] if m["id"] == u[1]["id"]][0]

    def say(w, text):
        cid = uuid.uuid4().hex[:12]
        w.send({"type": "send", "cid": cid, "chat": g["id"], "text": text})
        return w.until(lambda e: e.get("cid") == cid and e["kind"] in ("ack", "error"))[0]
    gate("a member changes nothing", jcall("PATCH", path, B[0], {"name": "Mine"})[0] == 403 and jcall("PATCH", path, B[0], {"rights": {"write": False}})[0] == 403
         and jcall("GET", path + "/invite", B[0])[0] == 403 and jcall("PUT", path + "/admins", B[0], {"user": B[1]["id"]})[0] == 403)
    status, c = jcall("PATCH", path, A[0], {"about": "Бой и анимация", "rights": {"write": False, "pin": False}})
    gate("a description and rights", status == 200 and c["about"] == "Бой и анимация" and c["name"] == g["name"] and c["rights"] == {"write": False, "add": False, "pin": False, "info": False}, c.get("rights"))
    ev, _ = wb.until(lambda e: e["kind"] == "chat" and e["chat"].get("about"))
    gate("everybody in it hears them", ev and ev["chat"]["rights"]["write"] is False, None)
    first = say(wa, "объявление")
    err = say(wb, "и я")
    gate("only the admins write", first["kind"] == "ack" and err["kind"] == "error" and err["code"] == "no_right", err)
    status, doc = jcall("POST", "/v1/files", B[0], {"chat": g["id"], "name": "a.ma", "kind": "scene", "bytes": 5, "zip": 5})
    gate("nor does a file go in", status == 403 and doc["error"] == "no_right", doc)
    wb.send({"type": "pin", "chat": g["id"], "id": first["id"], "on": True})
    err = _error(wb)
    gate("only the admins pin", err and err["code"] == "no_right", err)
    status, c = jcall("PUT", path + "/admins", A[0], {"user": B[1]["id"], "on": True})
    gate("the owner names an admin", status == 200 and role(c, B) == "admin" and role(c, C) == "" and c["admin"] == A[1]["id"], None)
    ack = say(wb, "теперь можно")
    gate("who writes, pins and changes the group", ack["kind"] == "ack" and jcall("PATCH", path, B[0], {"name": "Команда"})[1]["name"] == "Команда"
         and jcall("PUT", path + "/admins", B[0], {"user": C[1]["id"]})[0] == 403, ack)
    gate("an admin does not remove the owner", jcall("DELETE", path + "/members/" + A[1]["id"], B[0])[0] == 403)
    wb.send({"type": "delete", "chat": g["id"], "id": first["id"]})
    ev, _ = wa.until(lambda e: e["kind"] == "deleted" and e["id"] == first["id"])
    gate("an admin deletes another's message", ev is not None, ev)

    status, one = jcall("GET", path + "/invite", B[0])
    again = jcall("GET", path + "/invite", A[0])[1]
    gate("an invitation, the same for each", status == 200 and re.match(r"^[0-9a-f]{24}$", one["code"]) and again == one, one)
    status, card = jcall("GET", "/v1/invites/" + one["code"], D[0])
    gate("it names the group to a stranger", status == 200 and card["name"] == "Команда" and card["people"] == 3 and card["member"] is False and card["about"] == "Бой и анимация", card)
    status, c = jcall("POST", "/v1/invites/%s/join" % one["code"], D[0])
    gate("who is in, with nothing unread", status == 200 and D[1]["id"] in ids(c) and c["unread"] == 0, None)
    ev, _ = wa.until(lambda e: e["kind"] == "member_added" and e["user"]["id"] == D[1]["id"])
    gate("everybody hears who came", ev is not None, ev)
    gate("twice is once", len(jcall("POST", "/v1/invites/%s/join" % one["code"], D[0])[1]["members"]) == 4)
    status, new = jcall("POST", path + "/invite", A[0])
    gate("a new one ends the old", status == 200 and new["code"] != one["code"] and jcall("GET", "/v1/invites/" + one["code"], D[0])[0] == 404)
    status, page, _ = call("GET", "/join/" + new["code"])
    gate("in a browser it says what to do", status == 200 and "Skeldar" in page.decode("utf-8"))

    said = say(wa, "кто прочитал?")
    seq = said["seq"]
    before = jcall("GET", "%s/messages/%s/readers" % (path, said["id"]), A[0])[1]["readers"]
    wd.send({"type": "read", "chat": g["id"], "upto": seq})
    wa.until(lambda e: e["kind"] == "read" and e["user_id"] == D[1]["id"] and e["upto"] >= seq)
    time.sleep(.3)
    wb.send({"type": "read", "chat": g["id"], "upto": seq})
    wa.until(lambda e: e["kind"] == "read" and e["user_id"] == B[1]["id"] and e["upto"] >= seq)
    status, doc = jcall("GET", "%s/messages/%s/readers" % (path, said["id"]), A[0])
    who = doc["readers"]
    gate("who has read, in their order and when", before == [] and [r["user"] for r in who] == [D[1]["id"], B[1]["id"]] and who[0]["at"] < who[1]["at"], doc)
    old = jcall("GET", "%s/messages/%s/readers" % (path, ack["id"]), A[0])[1]["readers"]
    gate("one who came later has not read what was before", D[1]["id"] not in [r["user"] for r in old] and A[1]["id"] in [r["user"] for r in old], old)

    status, c = jcall("PATCH", path, A[0], {"admin": C[1]["id"]})
    gate("the group is given away, its giver stays an admin", status == 200 and c["admin"] == C[1]["id"] and role(c, A) == "admin" and role(c, C) == "", None)
    gate("the owner removes an admin", jcall("DELETE", path + "/members/" + B[1]["id"], C[0])[0] == 200)
    jcall("DELETE", path + "/members/" + C[1]["id"], C[0])
    c = [x for x in jcall("GET", "/v1/chats", D[0])[1]["chats"] if x["id"] == g["id"]][0]
    gate("an owner who leaves leaves it to an admin", c["admin"] == A[1]["id"] and ids(c) == sorted([A[1]["id"], D[1]["id"]]), c["admin"])
    for w in (wa, wb, wd):
        w.close()


def phase_spot():
    """A message that points at a frame: kept, shown to both, forwarded, refused politely, gone with it."""
    A, B = Users.make("spa"), Users.make("spb")
    ab = jcall("POST", "/v1/chats", A[0], {"kind": "dm", "with": B[1]["id"]})[1]["id"]
    wa, wb = ws(A[0]), ws(B[0])
    for w, t in ((wa, A[0]), (wb, B[0])):
        _hello(w, t)

    def say(spot, text="look here"):
        wa.send({"type": "send", "chat": ab, "cid": os.urandom(6).hex(), "text": text, "spot": spot})
        ev, _ = wb.until(lambda e: e["kind"] == "message")
        return ev and ev["message"]

    whole = {"app": "unreal", "name": "Attack_01", "path": "/Game/Shots/Attack_01", "project": "Atone",
             "frame": 48.5, "to": 60, "fps": 30}
    m = say(whole)
    gate("a frame of a sequence, as it was sent", m and m["spot"] == whole, m)
    back = jcall("GET", "/v1/chats/%s/messages?limit=5" % ab, B[0])[1]["messages"]
    gate("and in the history", back[-1]["spot"] == whole, back[-1].get("spot"))
    maya = say({"app": "maya", "name": "walk.ma", "frame": -3, "fps": 24, "secret": 1, "to": -9})
    gate("a Maya scene's: only what is known is kept", maya["spot"] == {"app": "maya", "name": "walk.ma", "path": "",
         "project": "", "frame": -3, "fps": 24}, maya["spot"])
    bad = [say(s)["spot"] for s in ({"app": "word", "name": "x", "frame": 1, "fps": 30}, {"app": "maya", "name": " ", "frame": 1, "fps": 30},
                                    {"app": "maya", "name": "x", "frame": "1", "fps": 30}, {"app": "maya", "name": "x", "frame": 1, "fps": 0}, "x", [])]
    gate("what is no frame is left out, the words go", bad == [None] * 6, bad)
    gate("a plain message has none", say(None)["spot"] is None)
    wa.send({"type": "forward", "chat": ab, "from": ab, "ids": [m["id"]], "cid": "sf"})
    ev, _ = wb.until(lambda e: e["kind"] == "message")
    gate("forwarded with its frame", ev and ev["message"]["spot"] == whole, ev)
    wa.send({"type": "edit", "chat": ab, "id": m["id"], "text": "better"})
    ev, _ = wb.until(lambda e: e["kind"] == "edited")
    back = {x["id"]: x for x in jcall("GET", "/v1/chats/%s/messages?limit=50" % ab, B[0])[1]["messages"]}
    gate("the words edited, the frame stays", back[m["id"]]["text"] == "better" and back[m["id"]]["spot"] == whole, back[m["id"]])


PHASES = {"spot": phase_spot, "groups": phase_groups, "signin": phase_signin, "profile": phase_profile, "friends": phase_friends,
          "chats": phase_chats, "live": phase_live, "presence": phase_presence,
          "people": phase_people, "react": phase_react, "newcomer": phase_newcomer,
          "files": phase_files, "previews": phase_previews,
          "person": phase_person, "forward": phase_forward, "list": phase_list, "search": phase_search, "media": phase_media, "calls": phase_calls, "turn": phase_turn}


def main(argv):
    if not SERVER:
        print("Set CHAT_SERVER to the staging URL first")
        return 2
    names = list(PHASES) if argv[1:] in ([], ["all"]) else argv[1:]
    try:
        for name in names:
            print("--- " + name)
            PHASES[name]()
    finally:
        Users.clean()
    failed = [n for n, ok in GATES if not ok]
    print("%d of %d gates failed" % (len(failed), len(GATES)))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
