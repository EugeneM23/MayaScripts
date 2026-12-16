"""Read-only Walk Builder stress test. Pass a folder of .walk.gz files to mayapy.

Each saved cycle runs at its own settings, then with repeatable combinations of
controls from the ranges shown for that particular cycle. No Maya scene required.
"""
from pathlib import Path
import random
import sys
import traceback

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[4] / "SkeldarAnim"))
from maya_walk import clean, files, gait, model


def check(walk, own, asked, pins, physics):
    knobs = gait.engine_knobs(walk, own, asked, pins=pins, physics=physics)
    result = walk.evaluate(knobs)
    worlds = result.worlds
    assert worlds.shape == (len(walk.names), result.frames + 1, 4, 4)
    assert result.frames >= 2 and np.isfinite(worlds).all()
    assert np.isfinite(result.info["stride_cm"]) and np.isfinite(result.info["speed"])
    assert np.allclose(worlds[..., 3], [0, 0, 0, 1], atol=1e-6)
    if not pins and not physics:
        baseline = walk.evaluate(walk.own_knobs()).worlds
        np.testing.assert_allclose(worlds, baseline, atol=1e-5, rtol=0)
    return result.frames


def run(folder):
    paths = sorted(folder.glob("*" + files.SUFFIX))
    if not paths:
        raise ValueError("No saved walk cycles in %s" % folder)
    passed, failed = 0, []
    for path in paths:
        rng = random.Random(path.name)
        data = files.load(str(path))
        clip, _ = clean.clean(files.clip_of(data, model), data["statics"], given={})
        walk = model.analyse(clip)
        own = gait.own(walk)
        ranges = gait.ranges(own, walk.leg_length, walk)
        names = ("tempo", "step", "height", "bounce", "knee_bend", "toe_out",
                 "arm_swing", "arm_lag", "foot_flat", "heel_strike", "low_point")
        controls = [p for p in gait.PARAMS if p.name in names and p.name in own and p.name in ranges]
        assert len(controls) >= 6
        lengths = []
        for case in range(10):
            asked, pins = dict(own), set()
            if case >= 2:
                for param in rng.sample(controls, 4):
                    name = param.name
                    low, high = ranges[name]
                    delta = (rng.choice([low, high]) - own[name]) * rng.uniform(0.15, 0.75)
                    pins.add(name)
                    asked[name] += delta
                    if param.sided:
                        for side in gait.SIDES:
                            asked[name + "_" + side] += delta
            try:
                lengths.append(check(walk, own, asked, pins, physics=bool(case % 2)))
                passed += 1
            except Exception:
                failed.append((path.name, case, sorted(pins)))
                traceback.print_exc()
        print(path.name, len(lengths), "passed", lengths, flush=True)
    print(passed, "passed", len(failed), "failed", failed)
    return bool(failed)


if __name__ == "__main__":
    sys.exit(run(Path(sys.argv[1])))
