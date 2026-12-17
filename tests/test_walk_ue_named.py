"""A cycle read off a skeleton of another convention takes the model's UE names (2026-12-17, the Lugal)."""
import unittest

import tests  # noqa: F401  (puts SkeldarAnim on sys.path)
from maya_walk import scene


class Clip(object):
    def __init__(self, names):
        self.names = list(names)


LUGAL = {"Root": ("root", None), "Hip": ("pelvis", "Root"), "Left_Thigh": ("thigh_l", "Hip"),
         "Right_Thigh": ("thigh_r", "Hip"), "Spine3": ("spine_04", "Hip"), "Jaw": (None, "Spine3"),
         "weapon_r": (None, "Spine3")}


def statics(table):
    return dict((leaf, {"parent": parent, "canonical": canon, "rest": [0.0] * 16})
                for leaf, (canon, parent) in table.items())


class UeNamed(unittest.TestCase):

    def test_his_bones_take_their_canonical_names_and_the_parents_follow(self):
        clip, st = scene.ue_named(Clip(LUGAL), statics(LUGAL))
        self.assertEqual(clip.names, ["root", "pelvis", "thigh_l", "thigh_r", "spine_04", "Jaw", "weapon_r"])
        self.assertEqual(sorted(st), sorted(clip.names))
        self.assertEqual(st["thigh_l"]["parent"], "pelvis")
        self.assertEqual(st["Jaw"]["parent"], "spine_04")
        self.assertEqual(st["pelvis"]["parent"], "root")

    def test_a_ue_named_clip_is_left_as_it_is(self):
        table = {"root": ("root", None), "pelvis": ("pelvis", "root"), "thigh_l": ("thigh_l", "pelvis"),
                 "thigh_r": ("thigh_r", "pelvis"), "spine_01": ("spine_01", "pelvis")}
        clip = Clip(table)
        got, st = scene.ue_named(clip, statics(table))
        self.assertEqual(got.names, list(table))
        self.assertEqual(sorted(st), sorted(table))

    def test_his_names_lead_back_to_his_bones(self):
        bones = dict((leaf, {"canonical": canon}) for leaf, (canon, _p) in LUGAL.items())
        back = scene.his_names(bones)
        self.assertEqual(back["pelvis"], "Hip")
        self.assertEqual(back["thigh_l"], "Left_Thigh")
        self.assertNotIn("Jaw", back)


if __name__ == "__main__":
    unittest.main()
