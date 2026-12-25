"""The dress of a message's text (maya_chat.markup)."""
import subprocess
import sys
import unittest

from tests import _PLUGIN as PLUGIN
from maya_chat import markup as M


def flat(text):
    return [(p.kind, p.text, "".join(sorted(p.marks)), p.spoiler) for p in M.pieces(text)]


class Pieces(unittest.TestCase):
    def test_each_mark(self):
        self.assertEqual(flat("a **b** __c__ ~~d~~ `e` ||f||"), [
            ("text", "a ", "", None), ("text", "b", "b", None), ("text", " ", "", None),
            ("text", "c", "i", None), ("text", " ", "", None), ("text", "d", "s", None),
            ("text", " ", "", None), ("code", "e", "", None), ("text", " ", "", None),
            ("text", "f", "", 0)])

    def test_one_in_another(self):
        self.assertEqual(flat("**жир __и__** ||a **b**|| ||c||"), [
            ("text", "жир ", "b", None), ("text", "и", "bi", None), ("text", " ", "", None),
            ("text", "a ", "", 0), ("text", "b", "b", 0), ("text", " ", "", None),
            ("text", "c", "", 1)])

    def test_code_keeps_what_is_in_it(self):
        self.assertEqual(flat("`**a**` ```\nx = __b__\n```"), [
            ("code", "**a**", "", None), ("text", " ", "", None),
            ("block", "x = __b__", "", None)])

    def test_what_is_no_mark(self):
        for text in ("a ** b ** c", "x || y || z", "Combo__L__04", "**", "``", "**a", "~~ ~~",
                     "a@bob_1", "@ab", "````"):
            self.assertEqual("".join(p.text for p in M.pieces(text)), text, text)
            self.assertTrue(all(p.kind == "text" and not p.marks and p.spoiler is None
                                for p in M.pieces(text)), text)

    def test_links_and_names(self):
        self.assertEqual(flat("(@Bob, https://a.b/x__y__z)."), [
            ("text", "(", "", None), ("nick", "@Bob", "", None), ("text", ", ", "", None),
            ("link", "https://a.b/x__y__z", "", None), ("text", ").", "", None)])

    def test_names(self):
        self.assertTrue(M.names("глянь, @BOB!", "bob"))
        self.assertFalse(M.names("@bobby a@bob `@bob`", "bob"))
        self.assertFalse(M.names("@bob", ""))


class Texts(unittest.TestCase):
    def test_plain(self):
        self.assertEqual(M.plain("**a** `b` ||c d||"), "a b \u2592 \u2592")
        self.assertEqual(M.plain("**a** ||c d||", True), "a c d")

    def test_wrapped_and_back(self):
        t, a, b = M.wrapped("one two", 4, 7, "**")
        self.assertEqual((t, t[a:b]), ("one **two**", "two"))
        self.assertEqual(M.wrapped(t, a, b, "**"), ("one two", 4, 7))
        self.assertEqual(M.wrapped(t, 4, 11, "**"), ("one two", 4, 7))

    def test_calling(self):
        self.assertEqual(M.calling("hi @bo", 6), (3, "bo"))
        self.assertEqual(M.calling("@", 1), (0, ""))
        self.assertIsNone(M.calling("a@bo", 4))
        self.assertIsNone(M.calling("@bo x", 5))

    def test_snippet(self):
        self.assertEqual(M.snippet("короткое слово", "слово"), "короткое слово")
        s = M.snippet("очень " * 12 + "нужное **Слово** тут", "слово")
        self.assertTrue(s.startswith("…") and "Слово тут" in s and len(s) < 60, s)

    def test_no_maya_no_qt(self):
        code = ("import sys; sys.path.insert(0, %r); import maya_chat.markup;"
                "print([m for m in sys.modules if m.startswith(('maya.', 'PySide6'))])" % PLUGIN)
        self.assertEqual(subprocess.check_output([sys.executable, "-c", code]).decode().strip(), "[]")
