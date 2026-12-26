"""Albums, videos and voice messages: the parts that need no window."""
import math
import os
import shutil
import tempfile
import time
import unittest

import tests                                                 # noqa: F401
from maya_chat import look, media, records


def tone(hz, seconds, rate=media.RATE):
    import numpy as np
    return 0.3 * np.sin(2 * np.pi * hz * np.arange(int(seconds * rate)) / rate)


def pitch(x, rate=media.RATE):
    import numpy as np
    s = np.abs(np.fft.rfft(x * np.hanning(len(x))))
    return float(np.argmax(s)) * rate / len(x)


class Grid(unittest.TestCase):

    def test_every_count_fills_the_width_without_overlap(self):
        import random
        rnd = random.Random(4)
        for n in range(2, 11):
            for _try in range(8):
                ratios = [rnd.choice((16 / 9.0, 1.0, 0.56, 1.33, 2.4)) for _i in range(n)]
                rects, w, h = media.grid(ratios, 360, 420)
                self.assertEqual(n, len(rects))
                self.assertLessEqual(h, 420.01)
                rows = {}
                for x, y, rw, rh in rects:
                    self.assertGreater(rw, 25)
                    self.assertGreater(rh, 25)
                    rows.setdefault(round(y, 3), []).append((x, rw, rh))
                for row in rows.values():
                    self.assertAlmostEqual(360, row[-1][0] + row[-1][1], places=4)
                    for a, b in zip(row, row[1:]):
                        self.assertAlmostEqual(a[0] + a[1] + media.GAP, b[0], places=4)
                        self.assertAlmostEqual(a[2], b[2])

    def test_one_keeps_its_shape_and_a_tall_one_its_height(self):
        rects, w, h = media.grid([16 / 9.0], 360, 420)
        self.assertAlmostEqual(16 / 9.0, w / h)
        rects, w, h = media.grid([0.5], 360, 420)
        self.assertEqual(420, h)
        self.assertAlmostEqual(210, w)

    def test_the_cover_is_the_middle_of_the_box_s_shape(self):
        self.assertEqual((25.0, 0.0, 50.0, 50.0), media.cover(100, 50, 10, 10))

    def test_how_long(self):
        self.assertEqual(["0:00", "0:07", "2:05", "1:00:01"],
                         [media.seconds_text(s) for s in (0, 7.2, 125, 3601)])


class Sound(unittest.TestCase):

    def test_a_microphone_of_any_kind_is_16k_mono(self):
        import numpy as np
        x = tone(440, 1.0, 48000)
        both = np.repeat((x * 32767).astype("<i2"), 2).tobytes()
        got = media.mono(both, "i16", 2, 48000)
        self.assertEqual(media.RATE, len(got))
        self.assertAlmostEqual(440, pitch(got), delta=2)
        self.assertAlmostEqual(0.3, float(np.abs(got[1000:-1000]).max()), delta=0.01)
        got = media.mono(tone(440, 1.0, 44100).astype("<f4").tobytes(), "f32", 1, 44100)
        self.assertAlmostEqual(440, pitch(got), delta=2)

    def test_faster_is_shorter_and_no_higher(self):
        x = tone(220, 2.0)
        for speed in (1.5, 2.0):
            y = media.stretch(x, speed)
            self.assertAlmostEqual(len(x) / speed, len(y), delta=media.RATE * 0.06)
            self.assertAlmostEqual(220, pitch(y), delta=3)
            self.assertGreater(float((y[4000:-4000] ** 2).mean()), 0.7 * float((x ** 2).mean()))

    def test_the_wave_has_the_silence_where_it_is(self):
        import numpy as np
        b = media.bars(np.concatenate([np.zeros(8000), tone(300, 0.5)]), 16)
        self.assertEqual([0] * 8, b[:8])
        self.assertEqual(31, max(b))
        self.assertTrue(all(v >= 28 for v in b[8:]))

    def test_a_file_there_and_back_and_its_faster_copy(self):
        folder = tempfile.mkdtemp()
        try:
            path = os.path.join(folder, "voice.wav")
            media.write_wav(path, tone(300, 1.0))
            x, rate = media.read_wav(path)
            self.assertEqual((media.RATE, media.RATE), (len(x), rate))
            fast = media.at_speed(path, 2.0)
            self.assertAlmostEqual(0.5, len(media.read_wav(fast)[0]) / float(rate), delta=0.06)
            self.assertEqual(path, media.at_speed(path, 1.0))
        finally:
            shutil.rmtree(folder)


def app():
    from PySide6 import QtWidgets
    os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
    return QtWidgets.QApplication.instance() or QtWidgets.QApplication([])


class Playing(unittest.TestCase):

    def test_a_voice_plays_pauses_seeks_and_ends(self):
        a = app()
        folder = tempfile.mkdtemp()
        path = os.path.join(folder, "voice.wav")
        media.write_wav(path, 0 * tone(300, 1.2))
        p = media.player_class()()

        def until(cond, most=5.0):
            t = time.time()
            while time.time() - t < most and not cond():
                a.processEvents()
                time.sleep(0.005)
            return cond()
        try:
            p.toggle("k", path, "voice")
            if not until(lambda: p.playing("k") and p.seconds() > 0.05):
                self.skipTest("no sound device here: %s" % p.error)
            self.assertAlmostEqual(1.2, p.length(), delta=0.1)
            p.toggle("k", path, "voice")
            self.assertFalse(p.playing())
            self.assertTrue(p.holds("k"))
            p.seek(0.5)
            self.assertTrue(until(lambda: abs(p.share() - 0.5) < 0.05))
            p.set_speed(2.0)
            self.assertTrue(until(lambda: abs(p.length() - 1.2) < 0.15 and p._to is None))
            self.assertAlmostEqual(0.6, p.seconds(), delta=0.1)
            p.toggle("k", path, "voice")
            self.assertTrue(until(lambda: p.key is None))
        finally:
            p.stop()
            a.processEvents()
            shutil.rmtree(folder, ignore_errors=True)


def shot(name, w, h, colour):
    from PySide6 import QtGui
    image = QtGui.QImage(w, h, QtGui.QImage.Format_RGB32)
    image.fill(QtGui.QColor(colour))
    image.save(name)
    return name


class Data(unittest.TestCase):

    def test_media_keeps_what_is_whole(self):
        self.assertEqual({"seconds": 2.0, "size": [4, 3], "wave": [0, 31]},
                         records.media({"seconds": 2, "size": [4, 3], "wave": [0, 31]}))
        self.assertIsNone(records.media({"seconds": -1, "size": [0, 3], "wave": [40]}))
        self.assertIsNone(records.media("x"))

    def feed(self, messages, pending=()):
        return [i for i in look.feed(messages, list(pending), "me", {}, 0, 10 ** 12) if i.kind == "msg"]

    def one(self, mid, seq, album=None, text="", kind="image", who="me"):
        return {"id": mid, "seq": seq, "chat": "dm", "from_id": who, "at": seq * 1000, "text": text,
                "album": album, "file": {"id": "f" + mid, "name": "a.png", "kind": kind}}

    def test_an_album_is_one_line_and_its_ids_are_all(self):
        items = self.feed([self.one("a", 1, "m1", u"слова"), self.one("b", 2, "m1"),
                           self.one("c", 3), self.one("d", 4, "m2")])
        self.assertEqual([["a", "b"], ["c"], ["d"]], [look.ids_of(i) for i in items])
        self.assertEqual(u"слова", items[0].message["text"])
        self.assertEqual(["a", "b"], [m["id"] for m in look.media_of(items[0])])

    def test_what_is_still_going_joins_what_went(self):
        p = dict(self.one("x", 0, "m1"), cid="x", state="sending")
        del p["seq"], p["id"]
        items = self.feed([self.one("a", 1, "m1")], [p])
        self.assertEqual(1, len(items))
        self.assertEqual("clock", items[0].tick)
        self.assertEqual(["a"], look.ids_of(items[0]))

    def test_a_voice_message_in_words(self):
        text = look.message_text({"text": "", "file": {"kind": "voice", "name": "v.wav",
                                                       "media": {"seconds": 7.0}}})
        self.assertIn(u"Голосовое сообщение, 0:07", text)


class Sending(unittest.TestCase):

    def setUp(self):
        app()
        from maya_chat import files
        from tests import test_chat_previews as V
        self.V, self.files = V, files
        self.t = V.Uploads("setUp")
        self.t.setUp()
        self.addCleanup(self.t.doCleanups)
        self.addCleanup(self.t.tearDown)
        self.ses = self.t.ready()
        self.src = self.t.src

    def test_an_album_goes_in_order_under_one_mark(self):
        paths = [shot(os.path.join(self.src, "p%d.png" % i), 30 + i, 20, "#3a7bd5") for i in range(3)]
        cids = self.files.send_album(self.ses, "dm", paths, u"привет")
        self.assertEqual(["p0.png", "p1.png", "p2.png"], [s[1] for s in self.ses.api.started])
        sent = [f for f in self.ses.protocol.outbox if f.get("cid") in cids]
        self.assertEqual(3, len(sent))
        self.assertEqual(1, len(set(f["album"] for f in sent)))
        self.assertEqual([u"привет", "", ""], [f["text"] for f in sent])
        self.assertEqual([30, 20], sent[0]["file_meta"]["media"]["size"])

    def test_eleven_are_two_albums(self):
        paths = [shot(os.path.join(self.src, "q%d.png" % i), 8, 8, "#fff") for i in range(12)]
        self.files.send_album(self.ses, "dm", paths)
        marks = [f["album"] for f in self.ses.protocol.outbox if f.get("file")]
        self.assertEqual([10, 2], [marks.count(m) for m in dict.fromkeys(marks)])

    def test_a_voice_message_carries_its_length_and_wave(self):
        self.files.send_voice(self.ses, "dm", tone(300, 1.5))
        name, kind = self.ses.api.started[0][1:3]
        self.assertTrue(name.startswith("voice_") and name.endswith(".wav"))
        self.assertEqual("voice", kind)
        m = self.ses.protocol.outbox[-1]["file_meta"]["media"]
        self.assertAlmostEqual(1.5, m["seconds"])
        self.assertEqual(media.BARS, len(m["wave"]))

    def test_a_video_is_looked_at_first(self):
        from PySide6 import QtGui
        old = self.files.PROBE
        self.addCleanup(setattr, self.files, "PROBE", old)
        image = QtGui.QImage(64, 36, QtGui.QImage.Format_RGB32)
        image.fill(0)
        self.files.PROBE = lambda path, then: then(image, 3.25, (640, 360))
        path = os.path.join(self.src, "run.mp4")
        with open(path, "wb") as out:
            out.write(b"x" * 100)
        self.files.send_path(self.ses, "dm", path)
        self.assertEqual("video", self.ses.api.started[0][2])
        self.assertEqual({"seconds": 3.25, "size": [640, 360]},
                         self.ses.protocol.outbox[-1]["file_meta"]["media"])
        self.assertTrue(self.ses.api.thumbs)


class Fake(object):
    """A microphone."""

    def __init__(self, label="", why=""):
        self.levels, self.why, self.said, self.dropped = [0.5], why, 2.0, False

    def start(self):
        return self.why

    def seconds(self):
        return self.said

    def cancel(self):
        self.dropped = True

    def stop(self):
        return tone(300, self.said)


class Window(unittest.TestCase):

    def setUp(self):
        app()
        from maya_chat import files, voicebar
        from tests import test_chat_previews as V
        self.files, self.voicebar = files, voicebar
        self.t = V.Window("setUp")
        self.t.setUp()
        self.addCleanup(self.t.doCleanups)
        self.addCleanup(self.t.tearDown)
        self.win, self.ses, T = self.t.win, self.t.ses, self.t.T
        ratio = {"b1": [160, 90], "b2": [90, 160], "b3": [100, 100]}
        rows = [dict(T.msg(k, 10 + i, text=u"три кадра" if k == "b1" else ""), album="mark",
                     file=dict(V.FILE, id=k * 8, name=k + ".png", kind="image", media={"size": ratio[k]}))
                for i, k in enumerate(("b1", "b2", "b3"))]
        rows.append(dict(T.msg("vv", 14, text=""), file=dict(
            V.FILE, id="v" * 16, name="v.wav", kind="voice", media={"seconds": 4.0, "wave": [3, 31] * 32})))
        rows.append(dict(T.msg("mv", 15, text=""), file=dict(
            V.FILE, id="w" * 16, name="run.mp4", kind="video", media={"seconds": 65.0, "size": [640, 360]})))
        self.ses.state.messages["dm"] += rows
        self.win.refresh()

    def box(self, mid):
        return [b for b in self.win.feed.boxes if mid in look.ids_of(b.item)][-1]

    def press(self, point):
        from PySide6 import QtCore, QtGui
        gp = self.win.feed.mapToGlobal(point.toPoint())
        self.win.feed.mousePressEvent(QtGui.QMouseEvent(
            QtCore.QEvent.MouseButtonPress, point, QtCore.QPointF(gp), QtCore.Qt.LeftButton,
            QtCore.Qt.LeftButton, QtCore.Qt.NoModifier))

    def test_the_album_s_pictures_stand_inside_its_bubble(self):
        box = self.box("b2")
        self.assertEqual(["b1", "b2", "b3"], [m["id"] for _r, m in box.tiles])
        for r, _m in box.tiles:
            self.assertTrue(box.bubble.adjusted(-0.5, -0.5, 0.5, 0.5).contains(r), (r, box.bubble))
        self.assertIsNotNone(box.doc)
        self.assertGreaterEqual(box.doc_at.y(), max(r.bottom() for r, _m in box.tiles))
        self.t.render()

    def test_picking_and_forwarding_take_the_whole_album(self):
        self.win.feed.pick("b2")
        self.assertEqual({"b1", "b2", "b3"}, self.win.feed.picks)
        self.assertEqual(3, len(self.win.feed.picked()))
        self.win.feed.pick("b1")
        self.assertEqual(set(), self.win.feed.picks)
        got = []
        self.win.forward = lambda ms: got.append([m["id"] for m in ms])
        self.win.start_reply = lambda m: got.append(m["id"])
        box = self.box("b2")
        rows = dict(self.win.menu_rows(box.item, box.tiles[1][1]))
        rows[u"Переслать…"]()
        rows[u"Ответить"]()
        self.assertEqual([["b1", "b2", "b3"], "b2"], got)

    def test_a_press_opens_that_picture_and_plays_that_video(self):
        got = []
        self.win.view_picture = lambda m: got.append(m["id"])
        self.win.play = lambda m: got.append(m["id"])
        self.press(self.box("b3").tiles[2][0].center())
        self.press(self.box("mv").tiles[0][0].center())
        self.press(self.box("vv").voice["play"].center())
        self.assertEqual(["b3", "mv", "vv"], got)

    def test_the_microphone_stands_for_an_empty_field_and_sends(self):
        v, sent = self.win.voice, []
        v.MAKE = Fake
        old = self.files.send_voice
        self.addCleanup(setattr, self.files, "send_voice", old)
        self.files.send_voice = lambda ses, chat, x, reply: sent.append((chat, len(x), reply)) or "cid"
        self.assertEqual("microphone", self.win.send_button.property("skFace"))
        v.pressed()                         # held, let go off the button: thrown away
        self.assertTrue(v.on())
        self.assertFalse(self.win.field.isVisibleTo(self.win.root))
        v._down -= 1
        v.released(False)
        self.assertFalse(v.on())
        self.assertTrue(self.win.field.isVisibleTo(self.win.root))
        v.pressed()                         # held and let go on it: sent
        v._down -= 1
        v.released(True)
        v.pressed()                         # a short press goes on
        v.released(True)
        self.assertTrue(v.on())
        v.pressed()
        self.assertEqual([("dm", 2 * media.RATE, None)] * 2, sent)
        self.win.composer.setPlainText("x")
        self.assertEqual("send", self.win.send_button.property("skFace"))
        v.pressed()
        self.assertFalse(v.on())
        self.assertFalse(v.clicked())

    def test_no_microphone_is_said(self):
        self.win.voice.MAKE = lambda label: Fake(why=u"Микрофон не найден")
        self.win.voice.pressed()
        self.assertFalse(self.win.voice.on())
        self.assertEqual(u"Микрофон не найден", self.win.line.text())

    def test_files_together_are_an_album_and_the_rest_apart(self):
        got = []
        self.addCleanup(setattr, self.files, "send_album", self.files.send_album)
        self.files.send_album = lambda ses, chat, paths, cap="": got.append(list(paths)) or ["c"] * len(paths)
        self.win.send_path = lambda p: got.append(p) or "c"
        self.assertEqual(3, self.win.send_paths(["a.png", "b.fbx", "c.mp4"]))
        self.assertEqual([["a.png", "c.mp4"], "b.fbx"], got)
