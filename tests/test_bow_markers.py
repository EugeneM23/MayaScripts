"""The rigged bow's root marker is spelled in three packages that must not import each other."""
import ast
import os
import unittest

from tests import _PLUGIN as PLUGIN


def _constant(relative, name):
    tree = ast.parse(open(os.path.join(PLUGIN, relative), encoding="utf-8").read())
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(getattr(t, "id", "") == name for t in node.targets):
            return node.value.value
    raise AssertionError("{0} has no {1}".format(relative, name))


class Markers(unittest.TestCase):

    def test_the_three_spellings_agree(self):
        rig = _constant("maya_scenesetup/bowrig.py", "ROOT_MARKER")
        self.assertEqual(rig, "mayaRiggedWeapon")
        self.assertEqual(_constant("maya_uebridge/animimport.py", "RIGGED_WEAPON_MARKER"), rig)
        self.assertEqual(_constant("maya_overrig/active.py", "RIGGED_WEAPON_MARKER"), rig)


if __name__ == "__main__":
    unittest.main()
