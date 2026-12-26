"""A message that points at a frame (the messenger's step 8, 2026-12-26)."""
import types
import unittest
from unittest import mock

from tests import test_chat_media as M
from tests.test_chat_media import app
from maya_chat import look, records, spots

SPOT = {"app": "maya", "name": "Combo_L_04.ma", "path": "", "project": "", "frame": 48, "to": None, "fps": 30}
UE = {"app": "unreal", "name": "Attack_01", "path": "/Game/A/Attack_01", "project": "Atone", "frame": 12.5, "to": 60, "fps": 30}


class Words(unittest.TestCase):

    def test_a_frame_and_a_range(self):
        self.assertEqual(u"Combo_L_04, кадр 48", spots.words(SPOT))
        self.assertEqual(u"Attack_01, кадры 12.5-60", spots.words(UE))
        self.assertEqual(u"walk.v2, кадр -3", spots.words(dict(SPOT, name="walk.v2.ma", frame=-3)))

    def test_a_broken_one_is_no_spot(self):
        self.assertEqual(SPOT, spots.read(dict(SPOT)))
        for bad in (None, "x", {}, dict(SPOT, app="word"), dict(SPOT, name=""), dict(SPOT, fps=0),
                    dict(SPOT, frame=True), dict(SPOT, frame="1")):
            self.assertIsNone(spots.read(bad))
        self.assertIsNone(spots.read(dict(SPOT, to=48))["to"])

    def test_the_message_carries_it(self):
        from tests import test_chat_window as T
        got = records.message(dict(T.msg("m1", 1), spot=UE))
        self.assertEqual(UE, got["spot"])
        self.assertIsNone(records.message(dict(T.msg("m1", 1), spot={"app": 3}))["spot"])
        self.assertEqual(u"тут", look.message_text(dict(got, text=u"тут")))
        self.assertEqual(spots.words(UE), look.message_text(dict(got, text="")))
        self.assertTrue(spots.alone(dict(got, text=spots.words(UE))))
        self.assertFalse(spots.alone(dict(got, text=u"тут")))


class InMaya(unittest.TestCase):
    """take / go over a make-believe Maya at 24 frames a second."""

    def setUp(self):
        from maya_scenetabs import scope, session, switching
        from maya_overrig import overrig
        from maya_timebar import scene
        self.now, self.marks, self.open = [48.0], [], [None]
        self.path = "C:/work/Combo_L_04.ma"
        self.tabs = [{"ns": "tab_x", "path": "C:/work/Walk.ma"}]
        cmds = types.SimpleNamespace(currentTime=self.time, about=lambda **_k: False)
        mel = types.SimpleNamespace(eval=lambda _t: 24.0)
        maya = types.ModuleType("maya")
        maya.cmds, maya.mel = cmds, mel
        self.range = None
        for p in (mock.patch.dict("sys.modules", {"maya": maya, "maya.cmds": cmds, "maya.mel": mel}),
                  mock.patch.object(scope, "scene_name", lambda *_a: self.path),
                  mock.patch.object(session, "state", lambda: {"tabs": self.tabs}),
                  mock.patch.object(switching, "switch", lambda ns: self.open.append(ns)),
                  mock.patch.object(overrig, "slider_selection", lambda: self.range),
                  mock.patch.object(scene, "set_highlight", self.marks.append)):
            p.start()
            self.addCleanup(p.stop)

    def time(self, frame=None, **k):
        if frame is not None:
            self.now.append(frame)
        return self.now[-1]

    def test_the_frame_with_the_scene_s_name_alone(self):
        self.assertEqual((dict(SPOT, fps=24.0), ""), spots.take())
        self.range = (10, 21)
        spot, _why = spots.take()
        self.assertEqual((10, 20), (spot["frame"], spot["to"]))
        self.assertNotIn("work", str(spot))

    def test_a_scene_without_a_name_has_no_address(self):
        self.path = ""
        spot, why = spots.take()
        self.assertIsNone(spot)
        self.assertIn(u"сохраните", why)

    def test_the_open_scene_is_put_on_it_in_its_own_time(self):
        self.assertEqual(u"Combo_L_04, кадр 60", spots.go(dict(SPOT, frame=60, fps=30)))
        self.assertEqual(48, self.now[-1])
        self.assertEqual([None], self.marks)
        spots.go(dict(SPOT, frame=30, to=60, fps=30))
        self.assertEqual((24, (24, 48)), (self.now[-1], self.marks[-1]))

    def test_a_tab_of_that_name_is_switched_to(self):
        spots.go(dict(UE, name="walk", to=None, frame=5, fps=24))
        self.assertEqual(["tab_x", 5], [self.open[-1], self.now[-1]])

    def test_one_that_is_not_open_is_named_and_nothing_moves(self):
        self.assertIn("Run.ma", spots.go(dict(SPOT, name="Run.ma")))
        self.assertIn("Unreal", spots.go(UE))
        self.assertEqual(([48.0], [None], []), (self.now, self.open, self.marks))


class Sending(M.Sending):
    """Over the media tests' own server that takes files."""

    def test_words_alone_go_with_their_place_and_outlive_a_restart(self):
        cid = self.ses.send("dm", "", spot=dict(SPOT))
        frame = [f for f in self.ses.protocol.outbox if f["cid"] == cid][0]
        self.assertEqual((spots.words(SPOT), SPOT), (frame["text"], frame["spot"]))
        self.assertEqual(SPOT, self.ses._pending_of(frame)["spot"])

    def test_a_picture_carries_it_and_what_it_answers(self):
        from PySide6 import QtGui
        im = QtGui.QImage(64, 36, QtGui.QImage.Format_RGB32)
        im.fill(QtGui.QColor("#446688"))
        self.files.send_image(self.ses, "dm", im, u"тут", spot=dict(SPOT, name="a/b?.ma"), reply_to="m1")
        frame = self.ses.protocol.outbox[-1]
        self.assertEqual(("a/b?.ma", u"тут", "m1"), (frame["spot"]["name"], frame["text"], frame["reply_to"]))
        self.assertEqual("a_b__48.png", self.ses.api.started[-1][1])


for _n in dir(M.Sending):                    # the borrowed tests run once, in their own file
    if _n.startswith("test_") and _n not in vars(Sending):
        setattr(Sending, _n, None)


class Window(unittest.TestCase):

    def setUp(self):
        app()
        from tests import test_chat_previews as V
        self.t = V.Window("setUp")
        self.t.setUp()
        self.addCleanup(self.t.doCleanups)
        self.addCleanup(self.t.tearDown)
        self.win, self.ses, T = self.t.win, self.t.ses, self.t.T
        self.ses.state.messages["dm"] += [
            dict(T.msg("s1", 20, text=u"здесь кисть проваливается"), spot=UE, file=dict(
                V.FILE, id="s" * 16, name="shot.png", kind="image", media={"size": [160, 90]})),
            dict(T.msg("s2", 21, text=spots.words(SPOT)), spot=SPOT)]
        self.win.refresh()

    def box(self, mid):
        return [b for b in self.win.feed.boxes if mid in look.ids_of(b.item)][-1]

    def press(self, point):
        from PySide6 import QtCore, QtGui
        gp = self.win.feed.mapToGlobal(point.toPoint())
        self.win.feed.mousePressEvent(QtGui.QMouseEvent(
            QtCore.QEvent.MouseButtonPress, point, QtCore.QPointF(gp), QtCore.Qt.LeftButton,
            QtCore.Qt.LeftButton, QtCore.Qt.NoModifier))

    def test_the_chip_stands_under_the_picture_and_over_the_words(self):
        box = self.box("s1")
        self.assertTrue(box.bubble.contains(box.spot))
        self.assertGreaterEqual(box.spot.top(), box.tiles[0][0].bottom())
        self.assertGreaterEqual(box.doc_at.y(), box.spot.bottom())
        self.assertIsNone(self.box("s2").doc)            # its words are the chip's
        two = self.box("s2")
        self.assertTrue(two.bubble.contains(two.spot))
        self.assertGreater(two.meta_at.x(), two.spot.right())       # the time beside it
        self.assertLess(two.meta_at.y(), two.spot.bottom() + 1)
        self.t.render()

    def test_a_press_goes_there_and_says_the_line(self):
        with mock.patch.object(spots, "go", return_value=u"готово") as go:
            self.press(self.box("s1").spot.center())
        go.assert_called_once_with(UE)
        self.assertEqual(u"готово", self.win.line.text())

    def take(self, image=None):
        from maya_chat import thumbs
        with mock.patch.object(spots, "take", return_value=(dict(SPOT), "")), \
                mock.patch.object(thumbs, "viewport_image", return_value=image):
            self.assertTrue(dict(self.win.clip_rows())[u"Этот кадр"]())

    def test_taken_shown_dropped(self):
        self.take()
        self.assertFalse(self.win.spot_bar.isHidden())
        self.assertEqual(spots.words(SPOT), self.win.spot_text.text())
        self.assertFalse(self.win.voice.ready())
        self.assertTrue(self.win.drop_spot())
        self.assertTrue(self.win.spot_bar.isHidden())
        with mock.patch.object(spots, "take", return_value=(None, u"нет имени")):
            self.assertFalse(self.win.take_spot())
        self.assertEqual(u"нет имени", self.win.line.text())

    def test_with_a_picture_it_is_a_file_and_the_words_its_caption(self):
        from PySide6 import QtGui
        from maya_chat import files
        im = QtGui.QImage(64, 36, QtGui.QImage.Format_RGB32)
        im.fill(QtGui.QColor("#446688"))
        self.take(im)
        self.win.composer.setPlainText(u"вот тут")
        with mock.patch.object(files, "send_image", return_value="cid") as sent:
            self.win.send_now()
        self.assertEqual((im, u"вот тут"), sent.call_args[0][2:])
        self.assertEqual(SPOT, sent.call_args[1]["spot"])
        self.assertIsNone(self.win.spot)
        self.assertEqual("", self.win.composer.toPlainText())

    def test_a_refused_one_stays_to_be_sent_again(self):
        self.take()
        self.win.composer.setPlainText(u"вот тут")
        with mock.patch.object(self.ses, "send", side_effect=RuntimeError(u"нет связи")):
            self.win.send_now()
        self.assertTrue(self.win.spot)
        self.assertEqual(u"вот тут", self.win.composer.toPlainText())

    def test_without_a_picture_the_words_go_with_the_place(self):
        self.take()
        with mock.patch.object(self.ses, "send", return_value="cid") as sent:
            self.win.send_now()
        self.assertEqual(SPOT, sent.call_args[1]["spot"])
        self.assertIsNone(self.win.spot)


if __name__ == "__main__":
    unittest.main()
