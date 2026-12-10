"""Run Builder's model: a looping run clip, its strides read off its flights, rebuilt from knobs.

Pure numpy, no Maya. A clip is every joint's world (J, F, 4, 4) on every frame of one closed loop (its last
frame is its first moved by nothing - the clip is in place) plus names and parents.

What a stride is: the clip's flights - frames where both feet are off the ground - cut the loop; a stride runs
from one flight's start to the next's. Everything a knob does is laid on those strides:

- Air time / Jump time: the clip's own time slowed over the flight (narrow window) and over the jump (the
  takeoff push, the flight and the landing); a smooth time warp, so no frame jumps.
- Jump height: the whole body lifted by a bump over the jump; a planted foot stays where the clip puts it
  (two-bone IK), a foot in the air rises with the body.
- Jump length: the feet in the air spread further fore and aft of the pelvis.
- Landing dip: the pelvis sinks after the landing and comes back; planted feet stay.
- Left fingers: each left finger joint's motion about its mean scaled, and scaled again per stride at random.
- Strides: the output runs as many strides as asked, going round the clip's own strides in order, so every
  seam is the clip's own; Variation gives every stride its own timing, arm swing, arm and spine turns,
  pelvis height and foot placement - from nothing to broken. Every random value is periodic over the
  output, so the output loops too.

At the defaults (and as many strides as the clip has) the output IS the clip.
"""

import math

import numpy as np

FOOT_FLOOR = 2.5       # cm over a foot's own lowest: down
CONTACT_SOFT = 3.0     # cm over which a foot's contact weight goes from 1 to 0
NARROW_EDGE = 1.5      # frames: the air-time window's soft edges
JUMP_PRE = 4.0         # frames before the flight the jump begins (the push)
JUMP_POST = 4.0        # frames after the landing the jump ends (the absorb)
WARP_STEP = 0.05       # frames: the time warp's integration step
REACH = 0.998          # a leg never straighter than this share of its length

FINGERS = ("thumb", "index", "middle", "ring", "pinky")
ARM_BONES = ("clavicle", "upperarm", "lowerarm", "hand")
SPINE_BONES = ("spine_01", "spine_02", "spine_03", "spine_04", "spine_05", "neck_01", "neck_02", "head")

DEFAULTS = (
    ("air_time", 1.0), ("jump_time", 1.0), ("jump_height", 0.0), ("jump_length", 1.0),
    ("dip", 0.0), ("dip_time", 6.0),
    ("fingers_l", 1.0), ("fingers_random", 0.0),
    ("strides", 0.0), ("variation", 0.0), ("seed", 1.0),
)
RANGES = {
    "air_time": (0.2, 4.0), "jump_time": (0.5, 2.5), "jump_height": (-15.0, 40.0), "jump_length": (0.3, 2.5),
    "dip": (-10.0, 30.0), "dip_time": (2.0, 20.0),
    "fingers_l": (0.0, 3.0), "fingers_random": (0.0, 1.0),
    "strides": (0.0, 60.0), "variation": (0.0, 1.0), "seed": (1.0, 999.0),
}


class Refusal(Exception):
    """A clip this tool cannot read; the message says why."""


def knobs(**given):
    k = dict(DEFAULTS)
    for name, value in given.items():
        if name in k:
            low, high = RANGES[name]
            k[name] = min(max(float(value), low), high)
    return k


# ---- rotations ----

def _log3(r):
    tr = (float(r[0, 0]) + float(r[1, 1]) + float(r[2, 2]) - 1.0) / 2.0
    th = math.acos(min(max(tr, -1.0), 1.0))
    v = np.array([float(r[1, 2]) - float(r[2, 1]), float(r[2, 0]) - float(r[0, 2]),
                  float(r[0, 1]) - float(r[1, 0])])
    s = math.sin(th)
    if s > 1e-7:
        return v * (th / (2.0 * s))
    if th < 1.0:
        return v * 0.5
    m = (np.asarray(r, float).T + np.eye(3)) / 2.0
    axis = m[:, int(np.argmax(np.diag(m)))]
    return axis / max(np.linalg.norm(axis), 1e-12) * th


def _exp3(w):
    x, y, z = float(w[0]), float(w[1]), float(w[2])
    th = math.sqrt(x * x + y * y + z * z)
    if th < 1e-12:
        return np.eye(3)
    x, y, z = x / th, y / th, z / th
    s, c = math.sin(th), math.cos(th)
    t = 1.0 - c
    return np.array([[c + x * x * t, z * s + x * y * t, -y * s + x * z * t],
                     [-z * s + x * y * t, c + y * y * t, x * s + y * z * t],
                     [y * s + x * z * t, -x * s + y * z * t, c + z * z * t]])


def orthonormal(m):
    u, _, vt = np.linalg.svd(np.asarray(m, float)[:3, :3])
    r = u @ vt
    if np.linalg.det(r) < 0.0:
        u = u.copy()
        u[:, -1] *= -1.0
        r = u @ vt
    return r


def slerp(a, b, w):
    if w <= 0.0:
        return a
    if w >= 1.0:
        return b
    return a @ _exp3(w * _log3(a.T @ b))


def mean_rot(rs):
    u, _, vt = np.linalg.svd(np.sum(np.asarray(rs, float), axis=0))
    r = u @ vt
    if np.linalg.det(r) < 0.0:
        u = u.copy()
        u[:, -1] *= -1.0
        r = u @ vt
    return r


def scaled_about(mean, r, gain):
    """r's turn away from `mean` scaled by `gain` (0 the mean, 1 r itself)."""
    if gain == 1.0:
        return r
    return _exp3(gain * _log3(r @ mean.T)) @ mean


def _unit(v):
    n = float(np.linalg.norm(v))
    return v / n if n > 1e-12 else v * 0.0


def _frame3(u, n):
    return np.stack([u, n, np.cross(u, n)])


def align(u_src, n_src, u_new, n_new):
    """The rotation taking the frame (u_src, n_src) onto (u_new, n_new): v . align = v'."""
    return _frame3(u_src, n_src).T @ _frame3(u_new, n_new)


def _side(bend, e):
    p = bend - np.dot(bend, e) * e
    if np.linalg.norm(p) > 1e-9:
        return _unit(p)
    return _unit(np.cross(e, np.eye(3)[int(np.argmin(np.abs(e)))]))


def two_bone(hip, ankle, l1, l2, bend, reach=REACH):
    v = np.asarray(ankle, float) - hip
    d = float(np.linalg.norm(v))
    e = v / d if d > 1e-9 else np.array([0.0, -1.0, 0.0])
    d_eff = max(min(d, reach * (l1 + l2)), abs(l1 - l2) + 1e-6)
    p = _side(bend, e)
    along = (l1 * l1 - l2 * l2 + d_eff * d_eff) / (2.0 * d_eff)
    height = math.sqrt(max(0.0, l1 * l1 - along * along))
    return hip + along * e + height * p, hip + d_eff * e, max(0.0, d - d_eff)


# ---- the clip ----

class Clip(object):
    """names, parents (-1 for the top), worlds (J, F, 4, 4), top: the top joint's parent world (4, 4)."""

    def __init__(self, names, parents, worlds, fps=30.0, top=None):
        self.names = list(names)
        self.parents = list(parents)
        self.worlds = np.asarray(worlds, float)
        self.fps = float(fps)
        self.top = np.eye(4) if top is None else np.asarray(top, float)
        self.index = dict((n, i) for i, n in enumerate(self.names))

    def joint(self, name):
        return self.index.get(name)


def locals_of(clip):
    """(J, F, 4, 4) locals: world = local . parent world."""
    W = clip.worlds
    J, F = W.shape[:2]
    out = np.empty_like(W)
    inv_top = np.linalg.inv(clip.top)
    for j in range(J):
        p = clip.parents[j]
        if p < 0:
            out[j] = W[j] @ inv_top
        else:
            out[j] = W[j] @ np.linalg.inv(W[p])
    return out


def fk(parents, locals_, top):
    J, F = locals_.shape[:2]
    out = np.empty_like(locals_)
    for j in range(J):            # parents come before children (the order a hierarchy walk gives)
        p = parents[j]
        out[j] = locals_[j] @ (top if p < 0 else out[p])
    return out


def _runs(mask):
    out, start = [], None
    for i, v in enumerate(mask):
        if v and start is None:
            start = i
        elif not v and start is not None:
            out.append((start, i))
            start = None
    if start is not None:
        out.append((start, len(mask)))
    return out


def _smooth(u):
    u = np.clip(u, 0.0, 1.0)
    return u * u * (3.0 - 2.0 * u)


def _cyc(u, period):
    return u - period * np.floor(u / period)


def _cyc_dist(a, b, period):
    d = _cyc(a - b, period)
    return np.minimum(d, period - d)


class Analysis(object):
    """The loop's strides, its contacts and the legs."""

    def __init__(self, clip):
        self.clip = clip
        W = clip.worlds
        J, F = W.shape[:2]
        seam = float(np.abs(W[:, 0] - W[:, -1]).max())
        if seam > 0.05:
            raise Refusal("the clip does not loop: its last frame stands %.2f off its first - pick a looping "
                          "run (in place)" % seam)
        self.period = F - 1
        self.legs = {}
        for side in ("l", "r"):
            names = ["thigh_" + side, "calf_" + side, "foot_" + side, "ball_" + side]
            idx = [clip.joint(n) for n in names]
            if any(i is None for i in idx[:3]):
                raise Refusal("no %s leg (thigh_%s, calf_%s, foot_%s) - a UE-named skeleton is needed"
                              % ("left" if side == "l" else "right", side, side, side))
            self.legs[side] = idx
        self.pelvis = clip.joint("pelvis")
        if self.pelvis is None:
            raise Refusal("no pelvis")
        P = self.period
        heights = {}
        for side, (th, ca, fo, ba) in self.legs.items():
            h = W[fo, :P, 3, 1] - W[fo, :P, 3, 1].min()
            if ba is not None:
                hb = W[ba, :P, 3, 1] - W[ba, :P, 3, 1].min()
                h = np.minimum(h, hb)
            heights[side] = h
        self.heights = heights
        air = (heights["l"] > FOOT_FLOOR) & (heights["r"] > FOOT_FLOOR)
        self.contact = dict((s, np.clip(1.0 - (heights[s] - 1.0) / CONTACT_SOFT, 0.0, 1.0)) for s in heights)
        runs = _runs(air)
        if runs and runs[0][0] == 0 and runs[-1][1] == P:         # a flight across the seam
            first, last = runs[0], runs[-1]
            runs = runs[1:-1] + [(last[0], first[1] + P)]
        runs = [r for r in runs if r[1] - r[0] >= 1]
        if not runs:
            raise Refusal("the clip has no flight - no frame with both feet off the ground (%.1f cm). Run "
                          "Builder needs a run" % FOOT_FLOOR)
        runs.sort()
        self.flights = runs                       # [(takeoff, landing)) in source frames, landing may pass P
        starts = [r[0] for r in runs]
        self.strides = []
        for i, (b, land) in enumerate(runs):
            nxt = starts[(i + 1) % len(starts)] + (P if i + 1 == len(starts) else 0)
            self.strides.append((float(b), float(land), float(nxt)))
        self.length = dict((s, (float(np.linalg.norm(W[self.legs[s][1], 0, 3, :3] - W[self.legs[s][0], 0, 3, :3])),
                                float(np.linalg.norm(W[self.legs[s][2], 0, 3, :3] - W[self.legs[s][1], 0, 3, :3]))))
                           for s in self.legs)
        fwd = np.zeros(3)
        for side, (th, ca, fo, ba) in self.legs.items():
            if ba is not None:
                d = W[ba, :P, 3, :3] - W[fo, :P, 3, :3]
                fwd += d.sum(axis=0)
        fwd[1] = 0.0
        self.forward = _unit(fwd) if np.linalg.norm(fwd) > 1e-6 else np.array([0.0, 0.0, 1.0])
        self.locals = locals_of(clip)
        self.fingers_l = [j for j, n in enumerate(clip.names)
                          if n.endswith("_l") and any(n.startswith(f) for f in FINGERS)]
        self.arms = dict((s, [j for j, n in enumerate(clip.names)
                              if n.endswith("_" + s) and any(n.startswith(b) for b in ARM_BONES)
                              and "twist" not in n])
                         for s in ("l", "r"))
        self.spine = [clip.joint(n) for n in SPINE_BONES if clip.joint(n) is not None]
        L = self.locals
        self.mean = [mean_rot(L[j, :P, :3, :3]) for j in range(J)]


# ---- the output's time ----

def _window(u, a, b, edge, period):
    """1 over [a, b] (cyclic), soft over `edge` frames either side."""
    mid = (a + b) / 2.0
    half = (b - a) / 2.0
    d = _cyc_dist(u, mid, period) - half
    if edge <= 0:
        return (d <= 0).astype(float)
    return 1.0 - _smooth(d / edge)


def _bump(u, a, b, period):
    """(1 - cos)/2 over [a, b] (cyclic), 0 outside."""
    mid = (a + b) / 2.0
    half = max((b - a) / 2.0, 1e-6)
    d = _cyc_dist(u, mid, period)
    return np.where(d < half, 0.5 * (1.0 + np.cos(np.pi * d / half)), 0.0)


def _dip_shape(u, land, length, period):
    """0 before the landing, down to 1 a third of `length` after it, back to 0 at its end."""
    t = _cyc(u - land + 1.0, period)
    rise = length / 3.0 + 1.0
    up = _smooth(t / rise)
    down = 1.0 - _smooth((t - rise) / max(length - rise + 1.0, 1e-6))
    return np.where(t < rise, up, np.where(t < length + 1.0, down, 0.0)) * (t < period / 2.0)


def _periodic_values(n, rng, size=()):
    return rng.uniform(-1.0, 1.0, (n,) + tuple(size))


def _interp_strides(values, t, centres, total):
    """Each stride's value at its centre, smoothstep between centres, cyclic over the output (n values)."""
    n = len(values)
    if n == 1:
        return np.broadcast_to(values[0], np.shape(t) + np.shape(values[0])).copy()
    t = np.asarray(t, float)
    out = np.empty(t.shape + np.shape(values[0]))
    c = np.asarray(centres, float)
    for i, x in np.ndenumerate(t):
        k = int(np.searchsorted(c, x, side="right")) - 1
        if k < 0:
            a, b = n - 1, 0
            ca, cb = c[-1] - total, c[0]
        elif k >= n - 1:
            a, b = n - 1, 0
            ca, cb = c[-1], c[0] + total
        else:
            a, b = k, k + 1
            ca, cb = c[k], c[k + 1]
        w = _smooth((x - ca) / max(cb - ca, 1e-9))
        out[i] = values[a] * (1.0 - w) + values[b] * w
    return out


class Plan(object):
    """The output timeline: every output frame's source time, and which output stride it is in."""

    def __init__(self, analysis, k):
        a = analysis
        P = a.period
        S = len(a.strides)
        n = int(round(k["strides"])) or S
        self.count = n
        v = k["variation"]
        rng = np.random.RandomState(int(k["seed"]) * 7919 + 17)
        self.rng_values = {
            "timing": _periodic_values(n, rng),
            "arms": _periodic_values(n, rng, (2,)),
            "arm_turn": _periodic_values(n, rng, (2, 3)),
            "spine_turn": _periodic_values(n, rng, (3,)),
            "height": _periodic_values(n, rng),
            "fingers": _periodic_values(n, rng),
        }
        fr = np.random.RandomState(int(k["seed"]) * 104729 + 3)
        self.foot_rand = fr.uniform(-1.0, 1.0, (4 * n + 8, 2))
        self.source = []                   # per output frame: cyclic source time
        stride_of, ends, cursor = [], [0.0], 0.0
        tables = []
        shift_t = None
        for i in range(n):
            b, land, nxt = a.strides[i % S]
            u = np.arange(b, nxt + 1e-9, WARP_STEP)
            uc = _cyc(u, P)
            narrow = np.zeros_like(u)
            wide = np.zeros_like(u)
            for (fb, fl) in a.flights:
                narrow = np.maximum(narrow, _window(uc, fb, fl, NARROW_EDGE, P))
                wide = np.maximum(wide, _window(uc, fb - JUMP_PRE, fl + JUMP_POST, 3.0, P))
            scale = (1.0 + (k["air_time"] - 1.0) * narrow) * (1.0 + (k["jump_time"] - 1.0) * wide)
            scale *= max(0.2, 1.0 + 0.45 * v * self.rng_values["timing"][i])
            out_t = cursor + np.concatenate([[0.0], np.cumsum(scale[:-1] * WARP_STEP)])
            tables.append((out_t, u))
            if shift_t is None and b < P <= nxt + 1e-9:
                shift_t = float(np.interp(P, u, out_t))
            cursor = out_t[-1] + scale[-1] * 0.0
            ends.append(cursor)
        total = cursor
        frames = max(int(round(total)), 4)
        squash = total / frames
        self.frames = frames                   # the output loop's length: frame `frames` is frame 0
        self.centres = [(ends[i] + ends[i + 1]) / 2.0 / squash for i in range(n)]
        self.ends = [e / squash for e in ends]
        src, which = [], []
        for f in range(frames + 1):
            t = f * squash
            if f == frames:
                t = 0.0
            i = min(max(int(np.searchsorted(ends, t, side="right")) - 1, 0), n - 1)
            out_t, u = tables[i]
            src.append(float(np.interp(t, out_t, u)))
            which.append(i)
        self.source = np.array(src)
        self.stride = np.array(which)
        self.shift = int(round(shift_t / squash)) % frames if shift_t is not None else 0


def _sample_locals(L, P, u):
    """Locals at fractional cyclic source time u: translation lerped, rotation slerped."""
    J = L.shape[0]
    u = u % P
    f0 = int(math.floor(u))
    w = u - f0
    f1 = (f0 + 1) % (P + 1)
    out = np.empty((J, 4, 4))
    for j in range(J):
        a, b = L[j, f0], L[j, f1]
        if w < 1e-9:
            out[j] = a
            continue
        m = np.eye(4)
        ra, rb = a[:3, :3], b[:3, :3]
        sa = np.linalg.norm(ra, axis=1)
        sb = np.linalg.norm(rb, axis=1)
        r = slerp(ra / sa[:, None], rb / sb[:, None], w)
        m[:3, :3] = r * ((1 - w) * sa + w * sb)[:, None]
        m[3, :3] = (1 - w) * a[3, :3] + w * b[3, :3]
        out[j] = m
    return out


def _cyc_interp(values, P, u):
    u = u % P
    f0 = int(math.floor(u))
    w = u - f0
    return values[f0] * (1 - w) + values[(f0 + 1) % P] * w


class Result(object):
    def __init__(self, worlds, locals_, frames, info):
        self.worlds = worlds
        self.locals = locals_
        self.frames = frames
        self.info = info


def evaluate(analysis, k=None):
    """The output: (J, frames + 1, 4, 4) worlds of the rebuilt loop."""
    a = analysis
    k = knobs(**(k or {}))
    clip = a.clip
    P = a.period
    plan = Plan(a, k)
    F = plan.frames + 1
    J = len(clip.names)
    v = k["variation"]
    L = np.empty((J, F, 4, 4))
    for f in range(F):
        L[:, f] = _sample_locals(a.locals, P, plan.source[f])
    t_out = np.arange(F, dtype=float)
    total = float(plan.frames)
    rv = plan.rng_values

    # ---- locals: the left fingers, the arms, the spine ----
    fin_gain = k["fingers_l"] * np.clip(
        1.0 + 1.6 * k["fingers_random"] * _interp_strides(rv["fingers"], t_out, plan.centres, total), 0.0, 4.0)
    for j in a.fingers_l:
        for f in range(F):
            r = orthonormal(L[j, f])
            L[j, f, :3, :3] = scaled_about(a.mean[j], r, float(fin_gain[f])) * np.linalg.norm(L[j, f, :3, :3], axis=1)[:, None]
    if v > 0.0:
        arm_gain = np.clip(1.0 + 1.3 * v * _interp_strides(rv["arms"], t_out, plan.centres, total), 0.0, 4.0)
        arm_turn = _interp_strides(rv["arm_turn"], t_out, plan.centres, total) * math.radians(40.0) * v
        spine_turn = _interp_strides(rv["spine_turn"], t_out, plan.centres, total) * math.radians(18.0) * v
        for si, side in enumerate(("l", "r")):
            for j in a.arms[side]:
                n = clip.names[j]
                turn_here = n.startswith("clavicle") or n.startswith("upperarm")
                for f in range(F):
                    r = orthonormal(L[j, f])
                    r = scaled_about(a.mean[j], r, float(arm_gain[f, si]))
                    if turn_here:
                        r = r @ _exp3(arm_turn[f, si] * (0.5 if n.startswith("clavicle") else 1.0))
                    L[j, f, :3, :3] = r
        share = 1.0 / max(len(a.spine), 1)
        for j in a.spine:
            for f in range(F):
                L[j, f, :3, :3] = orthonormal(L[j, f]) @ _exp3(spine_turn[f] * share)

    W = fk(clip.parents, L, clip.top)

    # ---- the body's vertical offset: the jump's lift, the landing dip, the stride's own height ----
    src = plan.source
    lift = np.zeros(F)
    dip = np.zeros(F)
    for (fb, fl) in a.flights:
        lift = np.maximum(lift, _bump(src, fb - JUMP_PRE, fl + JUMP_POST, P))
        dip = np.maximum(dip, _dip_shape(src, fl % P, k["dip_time"], P))
    height_var = _interp_strides(rv["height"], t_out, plan.centres, total) * 9.0 * v
    offset_y = k["jump_height"] * lift - k["dip"] * dip + height_var
    contact = dict((s, np.array([_cyc_interp(a.contact[s], P, u) for u in src])) for s in a.legs)
    narrow = np.zeros(F)
    for (fb, fl) in a.flights:
        narrow = np.maximum(narrow, _window(src, fb - JUMP_PRE, fl + JUMP_POST, 3.0, P))

    # foot placement per contact
    foot_off = dict((s, np.zeros((F, 3))) for s in a.legs)
    if v > 0.0:
        side_axis = _unit(np.cross(np.array([0.0, 1.0, 0.0]), a.forward))
        for si, side in enumerate(("l", "r")):
            down = contact[side] > 0.5
            runs = _runs(down)
            if runs and runs[0][0] == 0 and runs[-1][1] == F and len(runs) > 1:
                pass
            if not runs:
                continue
            vals = []
            for ri, (s0, s1) in enumerate(runs):
                rr = plan.foot_rand[(ri * 2 + si) % len(plan.foot_rand)]
                vals.append(rr)
            if runs[0][0] == 0 and runs[-1][1] == F and len(runs) > 1:
                vals[-1] = vals[0]          # the run across the seam is one contact: one offset
            centres = [(s0 + s1 - 1) / 2.0 for s0, s1 in runs]
            starts = [s0 for s0, _ in runs]
            ends_ = [s1 - 1 for _, s1 in runs]
            for f in range(F):
                inside = [i for i, (s0, s1) in enumerate(runs) if s0 <= f < s1]
                if inside:
                    val = vals[inside[0]]
                else:
                    prev = max([i for i, e in enumerate(ends_) if e < f], default=len(runs) - 1)
                    nxt = min([i for i, s0 in enumerate(starts) if s0 > f], default=0)
                    e0 = ends_[prev] - (F - 1 if ends_[prev] > f else 0)
                    s1_ = starts[nxt] + (F - 1 if starts[nxt] < f else 0)
                    w = _smooth((f - e0) / max(s1_ - e0, 1e-9))
                    val = vals[prev] * (1 - w) + vals[nxt] * w
                foot_off[side][f] = (a.forward * val[0] * 22.0 + side_axis * val[1] * 14.0) * v

    # ---- apply: the body moved, the legs solved ----
    out = W.copy()
    up = np.array([0.0, 1.0, 0.0])
    pelvis = a.pelvis
    pel_parent = clip.parents[pelvis]
    leg_joints = set()
    for side, idx in a.legs.items():
        leg_joints.update(_subtree(clip.parents, idx[0]))
    body = [j for j in _subtree(clip.parents, pelvis)]
    short = dict((s, 0.0) for s in a.legs)
    for f in range(F):
        dy = offset_y[f]
        if abs(dy) > 1e-9:
            for j in body:
                out[j, f, 3, :3] += up * dy
        pel_world = out[pelvis, f]
        for side, (th, ca, fo, ba) in a.legs.items():
            c = float(contact[side][f])
            orig_ankle = W[fo, f, 3, :3]
            moved_ankle = orig_ankle + up * dy
            target = orig_ankle * c + moved_ankle * (1.0 - c)
            if k["jump_length"] != 1.0:
                rel = target - pel_world[3, :3]
                along = float(np.dot(rel, a.forward))
                target = target + a.forward * along * (k["jump_length"] - 1.0) * (1.0 - c) * narrow[f]
            target = target + foot_off[side][f]
            hip = out[th, f, 3, :3]
            if np.linalg.norm(target - orig_ankle) < 1e-7 and np.linalg.norm(hip - W[th, f, 3, :3]) < 1e-7:
                continue
            l1, l2 = a.length[side]
            knee0 = W[ca, f, 3, :3]
            hip0 = W[th, f, 3, :3]
            e0 = _unit(orig_ankle - hip0)
            n0 = _side(knee0 - hip0, e0)
            e_t = _unit(target - hip)
            n1 = _rot_plane(n0, e0, e_t)
            ratio = float(np.linalg.norm(orig_ankle - hip0)) / (l1 + l2)
            knee, reached, miss = two_bone(hip, target, l1, l2, n1, max(REACH, min(ratio, 1.0)))
            short[side] = max(short[side], miss)
            R_th = align(_unit(knee0 - hip0), _side(n0, _unit(knee0 - hip0)),
                         _unit(knee - hip), _side(n1, _unit(knee - hip)))
            R_ca = align(_unit(orig_ankle - knee0), _side(n0, _unit(orig_ankle - knee0)),
                         _unit(reached - knee), _side(n1, _unit(reached - knee)))
            new_th = W[th, f].copy()
            new_th[:3, :3] = W[th, f, :3, :3] @ R_th
            new_th[3, :3] = hip
            new_ca = W[ca, f].copy()
            new_ca[:3, :3] = W[ca, f, :3, :3] @ R_ca
            new_ca[3, :3] = knee
            foot_world = W[fo, f].copy()
            foot_world[3, :3] = reached
            # the rest of the thigh's and calf's subtrees ride them
            _carry(out, clip.parents, th, f, new_th, stop=ca)
            _carry(out, clip.parents, ca, f, new_ca, stop=fo)
            _carry(out, clip.parents, fo, f, foot_world)
    info = {"strides": plan.count, "source_strides": len(a.strides), "frames": plan.frames,
            "flights": [(float(b), float(l)) for b, l in a.flights], "short": short,
            "fingers": (float(fin_gain.min()), float(fin_gain.max()))}
    core = np.roll(out[:, :plan.frames], -plan.shift, axis=1)
    out = np.concatenate([core, core[:, :1]], axis=1)
    return Result(out, None, plan.frames, info)


def _rot_plane(n0, e0, e1):
    """n0 (perpendicular to e0) carried by the least turn taking e0 onto e1."""
    c = float(np.dot(e0, e1))
    axis = np.cross(e0, e1)
    s = float(np.linalg.norm(axis))
    if s < 1e-9:
        return n0
    axis = axis / s
    ang = math.atan2(s, c)
    return n0 * math.cos(ang) + np.cross(axis, n0) * math.sin(ang) + axis * float(np.dot(axis, n0)) * (1 - math.cos(ang))


def _subtree(parents, root):
    out = [root]
    kids = {}
    for j, p in enumerate(parents):
        kids.setdefault(p, []).append(j)
    i = 0
    while i < len(out):
        out.extend(kids.get(out[i], []))
        i += 1
    return out


def _carry(out, parents, joint, f, new_world, stop=None):
    """`joint` set to new_world on frame f, its subtree (stopping at `stop`, set by the caller) carried rigidly."""
    old = out[joint, f].copy()
    delta = np.linalg.inv(old) @ new_world
    for j in _subtree(parents, joint):
        if stop is not None and j in _subtree(parents, stop):
            continue
        if j == joint:
            out[j, f] = new_world
        else:
            out[j, f] = out[j, f] @ delta


def line(result):
    info = result.info
    parts = ["%d strides, %d frames a loop (the clip: %d strides)" % (info["strides"], info["frames"],
                                                                      info["source_strides"])]
    lo, hi = info["fingers"]
    if abs(lo - 1.0) > 1e-6 or abs(hi - 1.0) > 1e-6:
        parts.append("left fingers x%.2f..%.2f" % (lo, hi))
    worst = max(info["short"].values())
    if worst > 0.5:
        parts.append("a foot fell %.1f cm short of its place (the leg at full stretch)" % worst)
    return " | ".join(parts)
