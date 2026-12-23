"""The hub in Maya's own look (2026-12-23, variant B): the tokens, the sheet, the switch.

Spec: docs/superpowers/specs/2026-12-23-hub-maya-look-design.md
"""

import json
import os
import re
import sys
import types
import unittest
from unittest import mock

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")

import maya_hubstyle as style


class LookCase(unittest.TestCase):

    def setUp(self):
        self.addCleanup(style.set_look, style.SKELDAR_LOOK)


class Tokens(LookCase):

    def test_the_look_changes_the_one_dict_every_panel_holds(self):
        held = style.TOKENS
        before = dict(held)
        self.assertEqual(style.set_look("maya"), "maya")
        self.assertIs(style.TOKENS, held)
        self.assertEqual(held["panel"], "#444444")
        style.set_look("skeldar")
        self.assertEqual(held, before)

    def test_maya_answers_every_token_and_only_those(self):
        self.assertEqual(set(style.MAYA_TOKENS), set(style.TOKENS))
        for value in list(style.MAYA_TOKENS.values()) + list(style.MAYA_FACES.values()):
            self.assertRegex(value, r"^#[0-9a-f]{6}$")

    def test_no_orange_is_left_in_it(self):
        for key, value in style.MAYA_TOKENS.items():
            if key.startswith(("accent", "on_accent", "card_edge", "thumb")):
                r, b = int(value[1:3], 16), int(value[5:7], 16)
                self.assertGreaterEqual(b, r, key)

    def test_an_unknown_look_is_skeldars(self):
        self.assertEqual(style.set_look("nonsense"), "skeldar")

    def test_corners(self):
        self.assertEqual(style.corner(8), 8)
        style.set_look("maya")
        self.assertEqual((style.corner(8), style.corner(1)), (2, 1))

    def test_the_remembered_look_comes_from_a_loaded_cmds_only(self):
        fake = types.SimpleNamespace(
            optionVar=lambda **k: True if "exists" in k else "maya")
        with mock.patch.dict(sys.modules, {"maya.cmds": fake}):
            self.assertEqual(style.remembered_look(), "maya")
        broken = types.SimpleNamespace()
        with mock.patch.dict(sys.modules, {"maya.cmds": broken}):
            self.assertEqual(style.remembered_look(), "skeldar")


class Sheet(LookCase):

    def test_skeldars_sheet_is_untouched_by_the_tick(self):
        self.assertEqual(style.stylesheet(1.5), style.stylesheet(1.5, tick="C:/t.svg"))

    def test_mayas_shapes_come_after_the_rules_they_replace(self):
        style.set_look("maya")
        sheet = style.stylesheet(1.0, tick="C:\\t\\check.svg")
        self.assertIn("url(C:/t/check.svg)", sheet)
        self.assertGreater(sheet.rindex('[skRole="primary"] { background: #5d5d5d'),
                           sheet.index('[skRole="primary"] {'))
        radii = [int(n) for n in re.findall(r"border-radius: (\d+)px", sheet)]
        self.assertLessEqual(max(radii), style.MAYA_CORNER)
        self.assertNotIn("#e07a36", sheet)


class Switch(LookCase):
    """maya_hub._switch_look: what is called, in which look."""

    def setUp(self):
        super(Switch, self).setUp()
        import maya_hub
        self.hub = maya_hub
        self.vars, self.calls = {}, []

        def option_var(**k):
            if "exists" in k:
                return k["exists"] in self.vars
            if "query" in k:
                return self.vars[k["query"]]
            if "remove" in k:
                return self.vars.pop(k["remove"], None)
            name, value = k["stringValue"]
            self.vars[name] = value

        note = lambda what: self.calls.append((what, style.look()))     # noqa: E731
        interface = types.SimpleNamespace(
            MAYA="maya", snapshot=lambda: '{"timebar": "edge"}',
            use=lambda c: note("use " + c), current=lambda: "maya",
            restore=lambda text: note("restore " + text),
            reload_live=lambda: note("reload"))
        for patch in (
                mock.patch.object(maya_hub, "cmds", types.SimpleNamespace(
                    optionVar=option_var, evalDeferred=lambda fn, **k: fn())),
                mock.patch.dict(sys.modules, {
                    "maya_interface": interface,
                    "maya_poselib.window": types.SimpleNamespace(is_open=lambda: False)}),
                mock.patch.object(maya_hub, "rebuild", lambda: note("rebuild")),
                mock.patch.object(maya_hub, "_adopt_popups", lambda: note("windows")),
                mock.patch.object(maya_hub, "say", lambda *a, **k: None)):
            patch.start()
            self.addCleanup(patch.stop)

    def test_to_maya_and_back(self):
        self.hub.set_look("maya")
        self.assertEqual(self.calls, [("use maya", "skeldar"), ("rebuild", "maya"),
                                      ("windows", "maya")])
        self.assertEqual(self.vars[style.LOOK_VAR], "maya")
        del self.calls[:]
        self.hub.set_look("skeldar")
        self.assertEqual(self.calls, [('restore {"timebar": "edge"}', "skeldar"),
                                      ("rebuild", "skeldar"), ("windows", "skeldar")])
        self.assertNotIn(self.hub.LOOK_INTERFACE_VAR, self.vars)

    def test_the_standing_look_again_does_nothing(self):
        self.hub.set_look("skeldar")
        self.assertEqual(self.calls, [])

    def test_the_menu_calls_it(self):
        self.assertIs(self.hub._callbacks()["look"], self.hub.set_look)


class Snapshot(unittest.TestCase):

    def test_what_was_off_stays_off(self):
        import maya_interface
        turned = []
        mods = {}
        for name in ("timebar", "sidepanel", "viewportbar", "mainbar"):
            mods["maya_" + name] = types.SimpleNamespace(
                mode=lambda n=name: "edge" if n == "timebar" else "maya",
                enabled=lambda n=name: n == "mainbar",
                set_mode=lambda v, n=name: turned.append((n, v)),
                set_enabled=lambda v, n=name: turned.append((n, v)))
        with mock.patch.dict(sys.modules, mods):
            text = maya_interface.snapshot()
            self.assertEqual(json.loads(text)["sidepanel"], "maya")
            self.assertEqual(maya_interface.restore(text), ["timebar", "mainbar"])
            self.assertEqual(maya_interface.restore("not json"), [])
        self.assertEqual(turned, [("timebar", "edge"), ("mainbar", True)])


class Drawn(LookCase):
    """The real skin and window frame, offscreen."""

    def setUp(self):
        super(Drawn, self).setUp()
        try:
            from PySide6 import QtWidgets
        except ImportError:
            self.skipTest("no Qt")
        self.app = QtWidgets.QApplication.instance() or QtWidgets.QApplication([])
        style.set_look("maya")

    def test_the_menu_shows_the_look_and_a_row_calls_back(self):
        import maya_hubqt
        got = []
        skin = maya_hubqt.Skin(None, callbacks={"look": got.append}, layout="rail")
        self.addCleanup(skin.destroy)
        self.assertTrue(skin.look_actions["maya"].isChecked())
        skin.look_actions["skeldar"].trigger()
        self.assertEqual(got, ["skeldar"])

    def test_a_window_is_flat_with_a_title_strip(self):
        import maya_hubwindow
        frame = maya_hubwindow.frame_class()(1.0)
        frame.resize(200, 120)
        image = frame.grab().toImage()
        self.assertEqual(image.pixelColor(100, 10).name(), style.MAYA_FACES["header"])
        self.assertEqual(image.pixelColor(100, 80).name(), "#444444")
        self.assertEqual(image.pixelColor(0, 0).name(), "#2b2b2b")   # a square corner


if __name__ == "__main__":
    unittest.main()
