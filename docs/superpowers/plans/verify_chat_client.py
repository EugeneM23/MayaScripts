"""The chat client core against a live server, headless: two sessions, two caches, real sockets.

    mayapy docs/superpowers/plans/verify_chat_client.py [server]

Makes two throwaway accounts, deletes them at the end. Nothing of Maya is used but its Python and
PySide6 (a QCoreApplication loop drives QWebSocket).
"""
import os
import shutil
import sys
import tempfile
import time
import uuid

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..", "..", "SkeldarAnim")))

from PySide6 import QtCore, QtGui  # noqa: E402

import maya_chat  # noqa: E402
from maya_chat import spots                              # noqa: E402
from maya_chat import api as A  # noqa: E402
from maya_chat import chatlist as L  # noqa: E402
from maya_chat import files as F  # noqa: E402
from maya_chat import people as P  # noqa: E402
from maya_chat import session as S  # noqa: E402
from maya_chat import store as ST  # noqa: E402

SERVER = sys.argv[1] if len(sys.argv) > 1 else maya_chat.SERVER
APP = QtCore.QCoreApplication.instance() or QtGui.QGuiApplication([])
RESULTS = []
DEFERRED = []          # what the file threads hand back to "the main thread"
F.DEFER = DEFERRED.append


def gate(name, ok, detail=""):
    RESULTS.append(ok)
    print("%s  %s  %s" % ("PASS" if ok else "FAIL", name, detail))


def wait(cond, timeout=8.0):
    start = time.monotonic()
    while time.monotonic() - start < timeout:
        APP.processEvents(QtCore.QEventLoop.AllEvents, 50)
        while DEFERRED:
            DEFERRED.pop(0)()
        if cond():
            return time.monotonic() - start
    return None


def has(ses, chat, pred):
    return any(pred(m) for m in ses.state.messages.get(chat, []))


def main():
    root = tempfile.mkdtemp(prefix="chatverify_")
    tag = uuid.uuid4().hex[:6]
    a = S.Session(SERVER, ST.Store(os.path.join(root, "a")))
    b = S.Session(SERVER, ST.Store(os.path.join(root, "b")))
    seen_b = []
    b.listen(lambda kind, data: seen_b.append((kind, data)))
    seen_a = []
    a.listen(lambda kind, data: seen_a.append((kind, data)))
    try:
        ma = a.sign_in("vca_" + tag)
        mb = b.sign_in("vcb_" + tag)
        gate("both signed in", bool(ma and mb), "%s %s" % (ma["nick"], mb["nick"]))
        gate("both online", wait(lambda: a.state.status == "online" and b.state.status == "online") is not None)

        # everybody sees everybody (2026-10-20): B's newcomer event put B in A's people
        gate("A sees B with no friend request", wait(lambda: any(u["id"] == mb["id"] for u in a.state.people))
             is not None)
        dm = a.open_dm(mb["id"])
        gate("the dm reaches B", wait(lambda: dm in b.state.chats) is not None, dm)

        # 1. a send, live
        cid = a.send(dm, "hello from A")
        took = wait(lambda: has(b, dm, lambda m: m["cid"] == cid))
        gate("B gets it live within 1 s", took is not None and took < 1.0, "%.3f s" % (took or -1))
        gate("A's pending became the message", wait(lambda: dm not in a.state.pending) is not None
             and has(a, dm, lambda m: m["cid"] == cid) and a.store.outbox() == [])
        gate("B counts it unread", b.state.chats[dm].get("unread") == 1, str(b.state.chats[dm].get("unread")))

        # 2. B away; it catches up by hello{since}, no resync
        b_token = b.store.token()
        b.stop()
        since_b = b.store.since()
        cid2 = a.send(dm, "while B was away")
        wait(lambda: dm not in a.state.pending)
        resyncs = sum(1 for k, _ in seen_b if k == "resync")
        b._connect(b_token)
        got = wait(lambda: has(b, dm, lambda m: m["cid"] == cid2))
        gate("B back gets it by since", got is not None and sum(1 for k, _ in seen_b if k == "resync") == resyncs,
             "since %d -> %d" % (since_b, b.store.since()))

        # 3. A offline: the outbox goes on reconnect
        a.link.stop()
        wait(lambda: a.protocol.state == "closed")
        cid3 = a.send(dm, "queued offline")
        gate("offline send waits in the outbox", [m["cid"] for m in a.store.outbox()] == [cid3])
        a.link.start()
        got = wait(lambda: has(b, dm, lambda m: m["cid"] == cid3) and a.store.outbox() == [])
        gate("the outbox went on reconnect", got is not None)

        # 4. the same cid twice is one message
        twice = uuid.uuid4().hex
        frame = {"type": "send", "chat": dm, "cid": twice, "text": "twice"}
        a.protocol.push(frame)
        a.protocol.push(frame)
        wait(lambda: has(b, dm, lambda m: m["cid"] == twice))
        wait(lambda: False, 1.0)
        gate("one message for one cid", sum(1 for m in b.state.messages[dm] if m["cid"] == twice) == 1)

        # 5. read marks, typing, edit, delete
        b.read(dm)
        upto = b.state.messages[dm][-1]["seq"]
        gate("A sees B's read mark", wait(lambda: a.state.reads.get(dm, {}).get(mb["id"]) == upto) is not None,
             "upto %d" % upto)
        gate("B's unread is 0", b.state.chats[dm]["unread"] == 0)
        b.typing(dm)
        gate("A sees B typing", wait(lambda: mb["id"] in a.state.typing.get(dm, {})) is not None)
        mid = [m for m in a.state.messages[dm] if m["cid"] == cid][0]["id"]
        a.edit(dm, mid, "hello, edited")
        gate("B sees the edit", wait(lambda: has(b, dm, lambda m: m["id"] == mid and m["text"] == "hello, edited")
                                    ) is not None)
        a.delete(dm, mid)
        gate("B sees the delete", wait(lambda: has(b, dm, lambda m: m["id"] == mid and m["deleted"])) is not None)

        # 5b. a reaction, both ways; my picture
        rid = [m for m in a.state.messages[dm] if m["cid"] == cid2][0]["id"]
        b.react(dm, rid, "\U0001F525")
        gate("A sees B's reaction", wait(lambda: has(a, dm, lambda m: m["id"] == rid and
                                                     m["reactions"].get("\U0001F525") == [mb["id"]]))
             is not None)
        b.react(dm, rid, "\U0001F525")
        gate("A sees it taken off", wait(lambda: has(a, dm, lambda m: m["id"] == rid and not m["reactions"]))
             is not None)
        png = bytes.fromhex("89504e470d0a1a0a0000000d4948445200000001000000010806000000"
                            "1f15c4890000000d49444154789c6360000002000154a24f5d0000000049454e44ae426082")
        me = a.set_avatar(png, "image/png")
        gate("B hears A's new picture", wait(lambda: any(m.get("avatar_v") == me["avatar_v"]
                                                         for m in b.state.chats[dm]["members"]
                                                         if m["id"] == ma["id"])) is not None)
        gate("B reads it", b.api.avatar(ma["id"]) == png)

        # 5c. a scene sent as a file (2026-10-22): up in parts, down byte for byte
        if os.environ.get("CHAT_FILES", "1") != "0":
            scene = os.path.join(root, "Run_Cycle.ma")
            with open(scene, "wb") as out:
                out.write(b"//Maya ASCII 2027 scene\n" + os.urandom(20 * 1024 * 1024))
            fcid = F.send_path(a, dm, scene, "the run")
            got = wait(lambda: has(b, dm, lambda m: m["cid"] == fcid), 180)
            gate("B gets the file message", got is not None, "%.1f s" % (got or -1))
            msg = [m for m in b.state.messages.get(dm, []) if m["cid"] == fcid]
            f = (msg[0] if msg else {}).get("file") or {}
            gate("its card: name, caption, size", f.get("name") == "Run_Cycle.ma" and msg[0]["text"] == "the run"
                 and f.get("bytes") == os.path.getsize(scene), f)
            gate("A's own copy is kept as the sent file", bool(F.local_path(a, f)))
            landed = []
            F.fetch(b, f, landed.append) if f else None
            took = wait(lambda: bool(landed), 180)
            with open(scene, "rb") as one:
                same = bool(landed) and open(landed[0], "rb").read() == one.read()
            gate("B downloads it byte for byte", same, "%.1f s" % (took or -1))
            again_path = []
            gate("a second press uses the copy on disk", F.fetch(b, f, again_path.append) and again_path == landed)

        # 5c2. an album, a video and a voice message (2026-12-26)
        from maya_chat import media as MD
        clip = os.environ.get("CHAT_CLIP", "")
        shots = []
        for i, size in enumerate(((160, 90), (90, 160))):
            im = QtGui.QImage(size[0], size[1], QtGui.QImage.Format_RGB32)
            im.fill(QtGui.QColor("#e07a36"))
            shots.append(os.path.join(root, "shot%d.png" % i))
            im.save(shots[-1])
        cids = F.send_album(a, dm, shots + ([clip] if clip else []), "two shots")
        took = wait(lambda: all(has(b, dm, lambda m, c=c: m["cid"] == c) for c in cids), 120)
        album = [m for m in b.state.messages[dm] if m["cid"] in cids]
        gate("an album comes in its order under one mark", [m["cid"] for m in album] == cids
             and len(set(m["album"] for m in album)) == 1 and album[0]["album"], "%.1f s" % (took or -1))
        gate("its pictures' sizes", [m["file"]["media"]["size"] for m in album][:2] == [[160, 90], [90, 160]])
        if clip:
            f = album[-1]["file"]
            gate("its video: kind, length, size, picture", f["kind"] == "video" and f["thumb_v"] == 1
                 and f["media"].get("seconds", 0) > 0 and len(f["media"]["size"]) == 2, f["media"])
        import numpy as np
        voice = F.send_voice(a, dm, 0.3 * np.sin(np.arange(MD.RATE * 2) * 0.1), None)
        wait(lambda: has(b, dm, lambda m: m["cid"] == voice), 60)
        f = [m for m in b.state.messages[dm] if m["cid"] == voice][0]["file"]
        landed = []
        F.fetch(b, f, landed.append)
        wait(lambda: bool(landed), 60)
        gate("a voice message with its wave, heard whole", f["kind"] == "voice" and len(f["media"]["wave"]) == MD.BARS
             and len(MD.read_wav(landed[0])[0]) == MD.RATE * 2, f["media"]["seconds"])

        # 5d. several at once (2026-12-25): pinned, a part quoted, forwarded, deleted for one
        body = [x for x in a.state.messages[dm] if x["cid"] == cid2][0]
        a.pin(dm, body["id"], True)
        gate("B sees it pinned", wait(lambda: b.pinned(dm, body["id"])) is not None)
        a.pin(dm, body["id"], False)
        gate("B sees it taken off", wait(lambda: not b.pinned(dm, body["id"])) is not None)
        qcid = b.send(dm, "about this", reply_to=body["id"], quote=body["text"][:3])
        gate("A sees the part quoted", wait(lambda: has(a, dm, lambda m: m["cid"] == qcid
                                                        and m["quote"] == body["text"][:3])) is not None)
        spot = {"app": "maya", "name": "Combo_L_04.ma", "path": "", "project": "", "frame": 48, "to": 60, "fps": 30}
        scid = a.send(dm, "", spot=spot)                    # a frame (2026-12-26)
        got = wait(lambda: [m for m in b.state.messages[dm] if m["cid"] == scid])
        gate("B gets a frame's address, in words too", got is not None and [
            (m["spot"], m["text"]) for m in b.state.messages[dm] if m["cid"] == scid] == [(spot, spots.words(spot))],
            [m["text"] for m in b.state.messages[dm] if m["cid"] == scid])
        group = a.api.group("verify", [mb["id"]])["id"]
        wait(lambda: group in b.state.chats and group in a.state.chats)
        ids = [body["id"]] + ([msg[0]["id"]] if os.environ.get("CHAT_FILES", "1") != "0" and msg else [])
        b.forward(group, dm, ids)
        got = wait(lambda: len([m for m in a.state.messages.get(group, []) if m.get("fwd")]) == len(ids))
        gate("A gets them forwarded, their writer named", got is not None
             and all(m["fwd"]["id"] == ma["id"] and m["from_id"] == mb["id"]
                     for m in a.state.messages[group]), "%.2f s" % (got or -1))
        gate("the forward left the outbox", b.store.outbox() == [] and not b.state.pending.get(group))
        b.hide(dm, [body["id"]])
        gone = wait(lambda: not has(b, dm, lambda m: m["id"] == body["id"]))
        gate("B deletes one for itself, A keeps it", gone is not None
             and has(a, dm, lambda m: m["id"] == body["id"]))
        b.resync()
        gate("a fresh read does not bring it back", not has(b, dm, lambda m: m["id"] == body["id"]))

        # 5e. the list, one's own of it: A's other program hears it, B does not
        a2 = S.Session(SERVER, ST.Store(os.path.join(root, "a2")))
        a2.sign_in_code(a.code())
        try:
            wait(lambda: a2.state.status == "online" and dm in a2.state.chats)
            own = lambda ses: ses.state.chats[dm].get("prefs") or {}  # noqa: E731
            a.set_prefs(dm, pin=True, mute=-1)
            gate("pinned and muted in my other program", wait(lambda: own(a2).get("pin") and own(a2)["mute"] == -1)
                 is not None and not own(b).get("pin"))
            a.set_draft(dm, "half a thought")
            gate("a draft too", wait(lambda: L.draft(a2.state.chats[dm]) == "half a thought") is not None
                 and L.draft(b.state.chats[dm]) == "")
            a2.set_folders([{"id": "", "name": "Shots", "chats": [dm]}])
            gate("a folder too", wait(lambda: [f["name"] for f in a.state.folders] == ["Shots"]) is not None
                 and a.state.folders[0]["chats"] == [dm])
            a.set_prefs(dm, archived=True, mute=0)
            wait(lambda: own(a2).get("archived"))
            b.send(dm, "come back")
            gate("another's message brings it out of the archive", wait(lambda: own(a2).get("archived") is False) is not None)
            a.set_prefs(dm, unread=True)
            wait(lambda: own(a).get("unread"))
            a.read(dm)
            gate("read: the mark is gone everywhere", wait(lambda: own(a2).get("unread") is False) is not None)
            a2.stop()
            a.set_draft(dm, "")
            third = S.Session(SERVER, ST.Store(os.path.join(root, "a2")))
            third.start()
            gate("what changed meanwhile is caught up with", wait(lambda: L.draft(third.state.chats[dm]) == "") is not None
                 and third.state.folders and own(third).get("archived") is False)
            third.stop()
        finally:
            a2.stop()

        # 5e. found, kept for oneself, called by name (2026-12-25)
        a.read(dm)
        ccid = b.send(dm, "Поправь **плечо** у Крипа, @" + ma["nick"])
        gate("A is called by name", wait(lambda: has(a, dm, lambda m: m["cid"] == ccid)
                                         and a.state.chats[dm].get("mentions") == 1) is not None)
        gate("found in every chat and in this one", [
            [m["cid"] for m in a.search("плеч крип", where)[0]] for where in (None, dm)] == [[ccid], [ccid]])
        a.read(dm)
        gate("read, nobody calls", a.state.chats[dm].get("mentions") == 0)
        first = a.state.messages[dm][0]
        a.state.messages[dm] = a.state.messages[dm][-1:]
        a.load_to(dm, first["seq"])
        gate("fetched down to an old one", a.state.messages[dm][0]["seq"] <= first["seq"])
        mine = a.open_saved()
        a.forward(mine, dm, [m["id"] for m in a.state.messages[dm] if m["cid"] == ccid])
        gate("kept in one's own chat", wait(lambda: len(a.state.messages.get(mine, [])) == 1) is not None
             and mine not in b.state.chats)

        # 5f. a status, a group's rights and picture, an invitation, who has read (2026-12-26)
        a.set_status({"emoji": "🎯", "text": "busy", "until": 0})
        gate("A's status beside the name at B", wait(lambda: P.status_text(
            b.state.chats[dm]["members"][0] if b.state.chats[dm]["members"][0]["id"] == ma["id"]
            else b.state.chats[dm]["members"][1]) == "🎯 busy") is not None)
        a.set_status(None)
        g = a.api.group("Fights", [])["id"]
        wait(lambda: g in a.state.chats)
        code = a.api.invite(g)["code"]
        link = P.invite_link(SERVER, code)
        gate("an invitation's address is read back", P.invite_code("come " + link) == code)
        gate("it says where it leads", b.api.invited(code)["name"] == "Fights")
        b.take_chat(b.api.join(code))
        gate("B is in", g in b.state.chats and wait(lambda: P.member(a.state.chats[g], mb["id"])) is not None)
        a.take_chat(a.api.patch_chat(g, rights={"write": False}, about="Swords"))
        gate("only admins write", wait(lambda: not P.can(b.state.chats[g], mb["id"], "write")) is not None
             and P.can(b.state.chats[g], ma["id"], "write") and b.state.chats[g]["about"] == "Swords")
        a.take_chat(a.api.set_admin(g, mb["id"], True))
        gate("B is an admin and writes", wait(lambda: P.leads(b.state.chats[g], mb["id"])) is not None)
        gcid = b.send(g, "hello all")
        wait(lambda: has(a, g, lambda m: m["cid"] == gcid) and has(b, g, lambda m: m["cid"] == gcid))
        a.read(g)
        mid = next(m["id"] for m in b.state.messages[g] if m["cid"] == gcid)
        gate("B sees that A has read", wait(lambda: [r["user"] for r in b.api.readers(g, mid)["readers"]]
                                            == [ma["id"]]) is not None)
        pic = b"\xff\xd8\xff\xe0" + b"0" * 200
        raw = a.api.put_chat_avatar(g, pic)
        gate("the group's picture", raw.get("avatar_v") and b.api.avatar(g)[-200:] == pic[-200:])
        a.api.remove_member(g, mb["id"])
        a.api.remove_member(g, ma["id"])

        # 6. a refusal: too long
        cid4 = a.send(dm, "x" * 5000)
        gate("a refused send is failed", wait(lambda: any(p["cid"] == cid4 and p["state"] == "failed"
                                                         for p in a.state.pending.get(dm, []))) is not None)
        a.discard(cid4)

        # 7. presence, cache, restart
        b.stop()
        gate("A sees B go offline", wait(lambda: a.state.online.get(mb["id"], {}).get("online") is False) is not None)
        again = S.Session(SERVER, ST.Store(os.path.join(root, "b")))
        again.start()
        gate("a restart reads the cache and signs in", again.state.me and again.state.me["id"] == mb["id"]
             and dm in again.state.chats and len(again.state.messages[dm]) >= 4)
        again.stop()
    finally:
        for ses in (a, b):
            token = ses.store.token()
            ses.stop()
            if token:
                try:
                    A.Api(SERVER, token).delete_me()
                except A.ChatError as exc:
                    print("could not delete an account: %s" % exc.text)
        shutil.rmtree(root, ignore_errors=True)
    failed = RESULTS.count(False)
    print("%d of %d gates failed" % (failed, len(RESULTS)))
    return failed


if __name__ == "__main__":
    sys.exit(1 if main() else 0)
