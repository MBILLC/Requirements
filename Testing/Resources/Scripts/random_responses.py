# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Random responses: the blocks of ControlResponse against a second computation of their metrics.

    python3 random_responses.py om|dymola [step disturbance tracking path] [--n N] [--seed N] [--jobs N] [--json FILE]

The reference is written from the documentation of the blocks. It works on the corner points of the whole signal after the run, without
samples, so it shares no step with the blocks. The signals are piecewise linear: offsets, first movements the wrong way, growing and
decaying swings, rests, jumps, swings that end exactly on the target. Their corners lie between the samples.
A sampled block reads a value off by at most slope * samplePeriod and an instant by one samplePeriod. The reference therefore gives an
interval for each metric: its value for all limits within that distance. A metric outside of its interval is printed with the signal.
Where the interval holds two different answers (two swings of the same height, for example) the metric is left out and counted.
One limitation is known, and differences by it are counted separately: a reference that turns back between two samples has a low mean
speed there, and TrackingResponse begins a new movement if it is below speedMin.
This is a search for defects, no part of the evidence: a difference is a defect of the block, an error here, or a gap in the documentation.
The settings of run_tests.py apply (OMC, DYMOLA, WORK).
"""

import argparse
import concurrent.futures as cf
import json
import math
import os
import pathlib
import random
import shutil
import tempfile
import time

import run_tests as rt

DT = {"step": 0.01, "disturbance": 0.01, "tracking": 0.01, "path": 0.02}        # sample periods
BLOCK = {"step": "StepResponse.StepResponse", "disturbance": "DisturbanceRejection.DisturbanceResponse", "tracking": "ReferenceTracking.TrackingResponse", "path": "ReferenceTracking.TrackingResponse"}
T0 = 1.0                                                                        # the instant of the step or of the start of the movement
INF = math.inf


class Line:
    """A piecewise linear signal with jumps: pieces (start, end, value at the start, slope); it rests before the first point."""

    def __init__(self, points, last):
        """points: (t, v) in order; two points with the same t are a jump."""
        self.points, self.pieces = points, []
        for (a, v), (b, w) in zip(points, points[1:]):
            if b > a:
                self.pieces.append((a, b, v, (w - v)/(b - a)))
        self.pieces.append((points[-1][0], last, points[-1][1], 0.0))

    def part(self, a, b):
        """The pieces between two instants."""
        return [(max(a, p), min(b, q), v + k*(max(a, p) - p), k) for p, q, v, k in self.pieces if min(b, q) > max(a, p)]

    def at(self, t):
        """The value just after t."""
        for p, q, v, k in self.pieces:
            if p <= t < q:
                return v + k*(t - p)
        return self.pieces[-1][2]

    def steepest(self):
        return max(abs(k) for *_, k in self.pieces)

    def text(self, name):
        p = self.pieces
        return f"  Testing.Utilities.RealSignal {name}(t={{{', '.join(repr(x[0]) for x in p)}}}, y0={{{', '.join(repr(x[2]) for x in p)}}}, slope={{{', '.join(repr(x[3]) for x in p)}}});\n"


def largest(pieces, f):
    """The largest f(value); f is linear or an absolute value, so the ends of the pieces are enough."""
    return max((f(x) for a, b, v, k in pieces for x in (v, v + k*(b - a))), default=0)


def first(pieces, sign, level):
    """The first instant with sign*value >= sign*level, or None."""
    for a, b, v, k in pieces:
        if sign*(v - level) >= 0:
            return a
        if sign*k > 0 and sign*(v + k*(b - a) - level) >= 0:
            return a + (level - v)/k
    return None


def last_outside(pieces, band):
    """The last instant with |value| > band, or None."""
    for a, b, v, k in reversed(pieces):
        w = v + k*(b - a)
        if abs(w) > band:
            return b
        if abs(v) > band:
            return a + ((band if v > 0 else -band) - v)/k
    return None


def swings(pieces, small):
    """The largest |value| of each swing: a swing ends when the value passes to the other side by more than small."""
    out = []
    for a, b, v, k in pieces:
        for x in (v, v + k*(b - a)):
            if abs(x) > small:
                side = 1 if x > 0 else -1
                if out and out[-1][0] == side:
                    out[-1][1] = max(out[-1][1], abs(x))
                else:
                    out.append([side, abs(x)])
    return [x for _, x in out]


def around(values, more):
    """An interval around values; None is an instant that does not exist."""
    v = [x for x in values if x is not None]
    return (min(v) - more, max(v) + more)


def damping(a1, a2):
    d = 2*math.log(a1/a2)
    return d/math.sqrt(4*math.pi**2 + d**2)


# ---- the references: a dict metric -> (smallest, largest) allowed value; a metric that is not defined clearly is missing ---------------

def step_reference(c):
    """StepResponse, from its documentation."""
    u, dt, end = c["u"], DT["step"], T0 + c["T"]
    w = u.part(T0, end)
    tol = u.steepest()*dt + 1e-9
    y0, goal = c["y0"], c["goal"]
    dy = goal - y0
    e = [(a, b, v - goal, k) for a, b, v, k in w]                 # the deviation from the target
    up, down = largest(e, lambda x: x), largest(e, lambda x: -x)
    dev = max(up, down)
    out = dict(y0=(y0 - 1e-9, y0 + 1e-9), yInf=(goal - 1e-9, goal + 1e-9), deltaY=(dy - 1e-9, dy + 1e-9), disturbance=(c["disturbance"],)*2)
    out["error"] = around([abs(u.at(end - 1e-6) - goal)], tol)
    # the settling band is absolute here
    ts = [last_outside(e, b) for b in (c["band"] - tol, c["band"] + tol)]
    out["settlingTime"] = (0 if None in ts else min(ts) - T0 - dt, max([t - T0 for t in ts if t is not None], default=0) + dt)
    # the base and the side
    if abs(abs(dy) - 0.25*dev) <= tol:
        return out
    base = abs(dy) > 0.25*dev
    out["noBase"] = (not base,)*2
    if base:
        s = 1 if dy > 0 else -1
    elif abs(up - down) > 2*tol:
        s = 1 if up > down else -1
    else:
        return out
    over = dev if c["disturbance"] else max(0, largest(e, lambda x: s*x))
    out["overshoot"] = around([over], tol)
    near = [t for a, b, v, k in e for t, x in ((a, v), (b, v + k*(b - a))) if (abs(x) if c["disturbance"] else s*x) >= over - 2*tol]
    if over > 3*tol and max(near) - min(near) < 1e-9:
        out["tPeak"] = around(near, dt + 2*tol/max(1e-9, min((abs(k) for *_, k in e if k), default=1)))
    out["undershoot"] = around([max(0, largest([(a, b, v - y0, k) for a, b, v, k in w], lambda x: -s*x))], tol)
    # the levels: the first instant at which they are reached, coming from y0; without a change they are y0 itself, reached at the step.
    # A disturbance that takes the response four times as far from the target as it was: levels and target count as reached there
    go = 1 if dy > 0 else -1 if dy < 0 else 0
    far = [None, None] if base or not go else [min((t for t in (first(e, x, x*(4*abs(dy) + y)) for x in (1, -1)) if t is not None), default=None) for y in (-tol, tol)]
    sooner = lambda t, x: x if t is None else t if x is None else min(t, x)
    lev = {}
    for name, part in (("tLevel1", 0.1), ("tHalf", 0.5), ("tLevel2", 0.9)):
        t = [first(w, go, y0 + part*dy + x) for x in (-tol, tol)] if go else [T0, T0]
        t = [sooner(x, y) for x in t for y in far]
        # a level that is touched, or reached at the step itself, can be seen either way
        lev[name] = (-1 if None in t else min(t) - dt, max([x for x in t if x is not None], default=-1) + dt) if any(t) else (-1, -1)
        if None not in t or not any(t):
            out[name] = lev[name]
    if all(k in out for k in ("tLevel1", "tLevel2")):
        a, b = out["tLevel1"], out["tLevel2"]
        out["riseTime"] = (0, 0) if a[1] < 0 else (max(0, (b[0] if b[1] >= 0 else end - dt) - a[1]), max(0, (b[1] if b[1] >= 0 else end + 2*dt) - a[0]))
    if "tHalf" in out:
        out["delayTime"] = (c["T"] - dt, c["T"] + 2*dt) if out["tHalf"][1] < 0 else (out["tHalf"][0] - T0 - dt, out["tHalf"][1] - T0 + dt)
    # the extrema beyond the target, from the first time that the target is reached
    t, late = (sooner(first(e, go, 0), x) if go else T0 for x in far)
    if t != late and (t is None or late is None or late - t > dt):
        return out                                                 # four times as far or not: too close to tell
    a = swings([x for p in e for x in Line.cut(p, t)], 0.001*max(abs(dy), dev)) if t is not None else []
    if any(x < 3*tol for x in a[:3]):
        return out
    out["nExtrema"] = (len(a),)*2
    for i in range(3):
        out[f"a{i + 1}"] = around([a[i]], tol) if i < len(a) else (0, 0)
    if len(a) >= 2:
        out["zeta"] = (damping(a[0] - tol, a[1] + tol), damping(a[0] + tol, a[1] - tol))
    elif len(a) == 1 and base:
        z = [0 if x/abs(dy) >= 1 else -math.log(x/abs(dy))/math.sqrt(math.pi**2 + math.log(x/abs(dy))**2) for x in (a[0] - tol, a[0] + tol)]
        out["zeta"] = (min(z) - 1e-9, max(z) + 1e-9)
    else:
        out["zeta"] = (1, 1)
    out["decayRatio"] = ((a[2] - tol)/(a[0] + tol), (a[2] + tol)/(a[0] - tol)) if len(a) >= 3 else (0, 0)
    return out


def cut(piece, t):
    """The part of a piece from t on."""
    a, b, v, k = piece
    return [] if b <= t else [(max(a, t), b, v + k*(max(a, t) - a), k)]


Line.cut = staticmethod(cut)


def disturbance_reference(c):
    """DisturbanceResponse, from its documentation."""
    u, dt, end, band = c["u"], DT["disturbance"], T0 + c["T"], c["band"]
    tol = u.steepest()*dt + 1e-9
    e = [(a, b, v - c["goal"], k) for a, b, v, k in u.part(T0, end)]
    dev = largest(e, abs)
    before = c["y0"] - c["goal"]
    out = dict(peakDeviation=around([dev], tol), peakPerUnit=around([dev/abs(c["size"])], tol/abs(c["size"])), residualDeviation=around([abs(u.at(end - 1e-6) - c["goal"])], tol), stepSize=around([c["size"]], 1e-9),
               outsideAtStart=(abs(before) > band,)*2)
    ts = [last_outside(e, b) for b in (band - tol, band + tol)]
    out["recoveryTime"] = (0 if None in ts else min(ts) - T0 - dt, max([t - T0 for t in ts if t is not None], default=0) + dt)
    # the side of the first excursion out of the band; the same for a band that is a little narrower or wider, or it is not clear
    sides = set()
    for b in (band - tol, band, band + tol):
        t = {s: first(e, s, s*b) for s in (1, -1)}
        t = {s: x for s, x in t.items() if x is not None}
        sides.add((1 if before > 0 else -1) if abs(before) > band else min(t, key=t.get) if t else 0)
    if len(sides) == 1:
        s = sides.pop()
        # OPEN: the documentation does not say whether a deviation to the other side before the first excursion counts; it is within the band
        v = max(0, largest(e, lambda x: -s*x)) if s else 0
        out["returnOvershoot"] = (0 if v <= band + tol else v - tol, v + tol) if s else (0, 0)
    return out


def segments(path, a, b):
    """The pieces of a path in the plane between two instants: (start, end, x, y, dx/dt, dy/dt)."""
    cuts = sorted({a, b, *(t for line in path for p in line.pieces for t in p[:2] if a < t < b)})
    return [(p, q, *(line.at((p + q)/2) - (q - p)/2*slope(line, (p + q)/2) for line in path), *(slope(line, (p + q)/2) for line in path)) for p, q in zip(cuts, cuts[1:])]


def slope(line, t):
    return next((k for p, q, v, k in line.pieces if p <= t < q), 0.0)


def distance(x, y, piece):
    p, q, a, b, da, db = piece
    n = da*da + db*db
    z = 0 if n == 0 else min(q - p, max(0, ((x - a)*da + (y - b)*db)/n))
    return math.hypot(x - a - z*da, y - b - z*db)


def tracking_reference(c):
    """TrackingResponse with one component, from its documentation."""
    u, r, dt, a, b = c["u"], c["r"], DT["tracking"], T0 + c["settle"], c["end"]
    ku, kr = u.steepest(), r.steepest()
    tol = (ku + kr)*dt + 1e-9
    cuts = sorted({a, b, *(t for line in (u, r) for p in line.pieces for t in p[:2] if a < t < b)})
    parts = [(p, q, u.at(p) - r.at(p), slope(u, (p + q)/2), slope(r, (p + q)/2)) for p, q in zip(cuts, cuts[1:])]
    ends = [(max(abs(e), abs(e + (su - sr)*(q - p))), abs(sr), su, sr, q - p, abs(e), abs(e + (su - sr)*(q - p))) for p, q, e, su, sr in parts]
    out = dict(trackingError=around([max(x[0] for x in ends)], tol))
    square = sum((q - p)*(e*e + e*(su - sr)*(q - p) + ((su - sr)*(q - p))**2/3) for p, q, e, su, sr in parts)/(b - a)
    out["rmsTrackingError"] = around([math.sqrt(square)], tol)
    # the lag: the error over the speed of r in the same piece; in the sample of a corner the higher speed counts
    out["timeLag"] = around([max(x[0]/x[1] for x in ends)], 2*tol/min(x[1] for x in ends))
    # the speeds: a corner of u within a sample gives a mean speed between 0 and the higher one; only without a turn of u is the value sharp
    turns = any(x[2]*y[2] < 0 for x, y in zip(ends, ends[1:])) or u.jumps(T0, b)
    if not turns:
        v = max(abs(abs(x[2]) - x[1]) for x in ends)
        # the first sample that counts reaches back across the start, where u can still have another speed
        out["speedError"] = (v - 1e-6, max(v, abs(abs(slope(u, a - dt/2)) - ends[0][1])) + 1e-6)
    after = [(p, q, v - r.at(b), k) for p, q, v, k in u.part(b, b + c["T"])]
    way = 1 if slope(r, b - 1e-6) > 0 else -1
    out["endOvershoot"] = around([max(0, largest(after, lambda x: way*x))], tol)
    ts = [last_outside(after, x) for x in (c["band"] - tol, c["band"] + tol)]
    out["endSettlingTime"] = (0 if None in ts else min(ts) - b - 2*dt, max([t - b for t in ts if t is not None], default=0) + 2*dt)
    return out


def path_reference(c):
    """TrackingResponse with two components: the path error from the documentation."""
    dt, a, b = DT["path"], T0 + c["settle"], c["end"] + c["T_path"]
    speed = sum(x.steepest() for x in (*c["u"], *c["r"]))
    near = {}
    for back, ahead in ((c["look"] - dt, c["look"] - dt), (c["look"] + dt, c["look"] + dt)):
        t, far = a, 0
        while t <= b:
            x, y = (line.at(t) for line in c["u"])
            far = max(far, min(distance(x, y, p) for p in segments(c["r"], max(0, t - back), t + ahead)))
            t += dt/8
        near[back] = far
    return dict(pathError=around(near.values(), speed*dt + 1e-9))


def jumps(line, a, b):
    return any(a < s <= b and abs(w + k*(s - p) - v) > 1e-12 for (p, q, w, k), (s, _, v, _) in zip(line.pieces, line.pieces[1:]))


Line.jumps = jumps
def turns_back(c):
    """True if r turns by more than 90 degrees between two samples and its mean speed in this sample is below speedMin (0.3 here)."""
    path = c["r"] if isinstance(c["r"], tuple) else (c["r"],)
    k = [x[2 + len(path):] for x in segments(path, T0, c["end"])] if len(path) == 2 else [(x[3],) for x in path[0].part(T0, c["end"])]
    return any(sum(p*q for p, q in zip(x, y)) < 0 and math.hypot(*(p + q for p, q in zip(x, y)))/2 < 0.3 for x, y in zip(k, k[1:]))


# The known limitations: (block, condition on the case and its reference, metrics)
OPEN = {"tracking": (lambda c, ref: turns_back(c), "trackingError rmsTrackingError timeLag speedError".split()),
        "path": (lambda c, ref: turns_back(c), ["pathError"])}
REFERENCE = dict(step=step_reference, disturbance=disturbance_reference, tracking=tracking_reference, path=path_reference)


# ---- the signals -----------------------------------------------------------------------------------------------------------------------

def swinging(rng, y0, goal, T, big):
    """A response from y0 at the step: an optional jump, then swings about the target, then rest."""
    grid = lambda a, b: round(rng.uniform(a, b)*20)/20 + 0.0
    p, t, d = [(0.0, y0), (T0, y0)], T0, y0 - goal
    kind = rng.choice(["decay", "grow", "any", "wrong way", "monotone"])
    side, size = rng.choice([1, -1]), big*rng.uniform(0.15, 1)
    if kind == "grow" or kind == "wrong way":
        size *= 0.3
    if rng.random() < 0.3:
        p.append((t, goal + side*round(size, 3)))                     # a jump at the step itself
        side = -side
        size *= rng.uniform(0.3, 2)
    for i in range(0 if kind == "monotone" else rng.randint(1, 6)):
        t = round(t + max(0.1, grid(0.15, 0.8)), 4)
        if t > T0 + T - 1:
            break
        d = side*round(max(0.04*big, size), 3)
        p.append((t, round(goal + d, 6)))
        what = rng.random()
        if what < 0.15:                                               # rest at the peak
            t = round(t + 0.2, 4)
            p.append((t, p[-1][1]))
        elif what < 0.3:                                              # the swing ends exactly on the target and rests there
            t = round(t + 0.25, 4)
            p += [(t, goal), (round(t + 0.15, 4), goal)]
            t = round(t + 0.15, 4)
        elif what < 0.4:                                              # a jump to the other side
            p.append((t, round(goal - side*round(size*rng.uniform(0.3, 2), 3), 6)))
        if rng.random() < 0.85:
            side = -side
        size *= {"decay": rng.uniform(0.3, 0.8), "grow": rng.uniform(1.2, 2.2), "wrong way": 3 if i == 0 else 0.5}.get(kind, rng.uniform(0.3, 2.5))
    rest = goal if rng.random() < 0.6 else round(goal + big*rng.uniform(-0.3, 0.3), 3)
    p.append((round(t + 0.4, 4), rest))
    return Line(p, 99.0)


def step_case(rng):
    kind = rng.choice(["stepping", "reference", "disturbance", "disturbance", "disturbance with offset"])
    goal = round(rng.choice([1, -1])*rng.uniform(0.5, 2), 2)
    y0 = {"disturbance": goal, "disturbance with offset": round(goal + rng.choice([1, -1])*rng.uniform(0.05, 0.6), 2)}.get(kind, 0.0 if rng.random() < 0.6 else round(rng.uniform(-0.5, 0.5), 2))
    if kind in ("stepping", "reference") and abs(goal - y0) < 0.2:
        y0 = 0.0
    c = dict(kind=kind, goal=goal, y0=y0, T=6.0, band=0.05, disturbance=kind.startswith("dist"), T_end=8.0)
    c["u"] = swinging(rng, y0, goal, 6.0, abs(goal - y0) if kind in ("stepping", "reference") else 1.0)
    return c


def disturbance_case(rng):
    goal = round(rng.uniform(-1, 1), 2)
    y0 = goal if rng.random() < 0.6 else round(goal + rng.uniform(-0.4, 0.4), 2)
    return dict(kind="step", goal=goal, y0=y0, T=6.0, band=0.1, size=rng.choice([1, -1])*round(rng.uniform(0.6, 3), 2), u=swinging(rng, y0, goal, 6.0, 1.0), T_end=8.0)


def movement(rng, x, n, low, high, turn):
    """A reference that moves from T0 on, n pieces with a speed between low and high."""
    p, t, way = [(0.0, x), (T0, x)], T0, rng.choice([1, -1])
    for _ in range(n):
        d = round(rng.uniform(0.4, 1.2)*20)/20
        t = round(t + d, 4)
        x = round(x + way*d*round(rng.uniform(low, high), 2), 6)
        p.append((t, x))
        if turn and rng.random() < 0.3:
            way = -way
    return p


def follows(rng, r, size, last):
    """A response: the corners of r, later or earlier and displaced, then swings about the end point."""
    lag, out = round(rng.uniform(-0.1, 0.35)*20)/20, [(0.0, r[0][1])]
    for t, x in r[1:]:
        out.append((round(max(out[-1][0] + 0.1, t + lag), 4), round(x + size*rng.uniform(-0.3, 0.3)*(rng.random() < 0.7), 3)))
    t, d = out[-1][0], size*rng.uniform(-0.5, 0.5)
    for _ in range(rng.randint(0, 3)):
        t = round(t + 0.25, 4)
        out.append((t, round(r[-1][1] + d, 3)))
        d *= rng.uniform(-0.9, 0.2)
    out.append((round(t + 0.3, 4), r[-1][1] if rng.random() < 0.7 else round(r[-1][1] + 0.3*size, 3)))
    return Line(out, last)


def tracking_case(rng):
    r = movement(rng, round(rng.uniform(-1, 1), 2), rng.randint(1, 4), 0.6, 2.5, True)
    return dict(kind="ramp", r=Line(r, 99.0), u=follows(rng, r, 1.0, 99.0), settle=rng.choice([0, 0.2]), end=r[-1][0], T=2.0, band=0.1, T_end=r[-1][0] + 2.5)


def path_case(rng):
    n, first_ = rng.randint(1, 4), movement(rng, 0.0, 4, 0.5, 2, True)
    times = [t for t, _ in first_][:n + 2]
    x = [(t, v) for t, v in first_[:n + 2]]
    y = [(0.0, 0.0), (T0, 0.0)]
    for t, s in zip(times[2:], times[1:]):
        y.append((t, round(y[-1][1] + (t - s)*rng.uniform(-2, 2), 3)))
    rest = rng.choice([0, 0.6])
    return dict(kind="path", r=(Line(x, 99.0), Line(y, 99.0)), u=(follows(rng, x, 0.4, 99.0), follows(rng, y, 0.4, 99.0)), settle=rng.choice([0, 0.2]), end=times[-1], T=2.0, T_path=rest, look=0.6, band=0.1, T_end=times[-1] + 2.5)


CASE = dict(step=step_case, disturbance=disturbance_case, tracking=tracking_case, path=path_case)


# ---- the models ------------------------------------------------------------------------------------------------------------------------

def components(block, i, c, names):
    cls, dt = "Requirements.ControlResponse." + BLOCK[block], DT[block]
    if block == "step":
        out = c["u"].text(f"u{i}")
        ref = f"(if time < {T0} then 0 else {c['goal']})" if c["kind"] == "reference" else c["goal"]
        target = "" if c["kind"] == "stepping" else f", target=Requirements.Types.StepTarget.Reference, yRef={ref}"
        out += f"  {cls} b{i}(u=u{i}.y, r=(if time < {T0} then 0 else {c['goal']}), samplePeriod={dt}, T_window={c['T']}, band={c['band']}, bandIsFraction=false{target});\n"
    elif block == "disturbance":
        out = c["u"].text(f"u{i}") + f"  {cls} b{i}(u=u{i}.y, yRef={c['goal']}, d=(if time < {T0} then 0 else {c['size']}), threshold=0.5, samplePeriod={dt}, T_window={c['T']}, band={c['band']});\n"
    elif block == "tracking":
        out = c["u"].text(f"u{i}") + c["r"].text(f"r{i}") + f"  {cls} b{i}(u={{u{i}.y}}, r={{r{i}.y}}, speedMin=0.3, settleTime={c['settle']}, samplePeriod={dt}, T_end={c['T']}, band={c['band']});\n"
    else:
        out = "".join(x.text(f"{n}{k}_{i}") for n in "ur" for k, x in enumerate(c[n]))
        out += (f"  {cls} b{i}(n=2, u={{u0_{i}.y, u1_{i}.y}}, r={{r0_{i}.y, r1_{i}.y}}, speedMin=0.3, settleTime={c['settle']}, samplePeriod={dt}, T_end={c['T']}, band={c['band']}, computePathError=true, "
                f"lookBack={c['look']}, lookAhead={c['look']}, T_path={c['T_path']});\n")
    for n in names:
        x = f"b{i}.{n}"
        out += f"  Value v{i}_{n}(x={f'if {x} then 1 else 0' if n in ('noBase', 'disturbance', 'outsideAtStart') else x});\n"
    return out


NAMES = dict(step="y0 yInf deltaY disturbance noBase overshoot undershoot tPeak tLevel1 tHalf tLevel2 riseTime delayTime settlingTime error nExtrema a1 a2 a3 zeta decayRatio",
             disturbance="peakDeviation peakPerUnit residualDeviation stepSize outsideAtStart recoveryTime returnOvershoot",
             tracking="trackingError rmsTrackingError timeLag speedError endOvershoot endSettlingTime", path="pathError")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("tool", choices=("om", "dymola"))
    ap.add_argument("blocks", nargs="*", default=list(BLOCK))
    ap.add_argument("--n", type=int, default=300, help="responses per block")
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--per-model", type=int, default=25, help="responses in one model")
    ap.add_argument("--jobs", type=int, default=5)
    ap.add_argument("--requirements", default=str(rt.ROOT / "Requirements"), help="the library under test (default: beside the Testing package)")
    ap.add_argument("--json", help="write signals, references and values to this file")
    a = ap.parse_args()
    t0, run, models, every = time.time(), rt.openmodelica if a.tool == "om" else rt.dymola, [], []
    text = 'package RandomResponses\n  block Value "A value under a name that run_tests.py reads"\n    input Real x;\n    output Real maxErr = x;\n  end Value;\n'
    for block in a.blocks:
        rng, names = random.Random(f"{block} {a.seed}"), NAMES[block].split()
        cases = [CASE[block](rng) for _ in range(a.n)]
        for j in range(0, a.n, a.per_model):
            name, some = f"{block}{j}", cases[j:j + a.per_model]
            stop = max(c["T_end"] for c in some)
            text += f"  model {name}\n    output Boolean passed = time >= 0;\n" + "".join(components(block, j + i, c, names) for i, c in enumerate(some)) + f"  end {name};\n"
            models.append(dict(name=name, cls="RandomResponses." + name, start=0, stop=stop, tol=1e-6, pattern=None))
            every += [(block, name, j + i, c) for i, c in enumerate(some)]
    work = pathlib.Path(tempfile.mkdtemp(prefix=f"requirements_random_{a.tool}_", dir=os.environ.get("WORK")))
    try:
        libs = []
        for n, src in (("Requirements", a.requirements), ("Testing", rt.ROOT / "Testing")):
            shutil.copytree(src, work / "lib" / n, ignore=shutil.ignore_patterns("ModCheck", "HtmlReports", "__pycache__", "Images", "*.npz"))
            libs.append(work / "lib" / n / "package.mo")
        libs.append(work / "lib" / "RandomResponses.mo")
        libs[-1].write_text(text + "end RandomResponses;\n")
        parts = [(models[i::a.jobs], work / f"w{i}") for i in range(min(a.jobs, len(models)))]
        for _, d in parts:
            d.mkdir()
        with cf.ThreadPoolExecutor(a.jobs) as ex:
            res = sum(ex.map(lambda p: run(*p, libs), parts), [])
    finally:
        shutil.rmtree(work, ignore_errors=True)
    for n, v, why in res:
        if v != "PASS":
            print(v, n, why)
    store, bad, compared, skipped, asked = [], 0, 0, 0, 0
    for block, name, i, c in every:
        got = rt.DETAILS.get(name, {})
        ref = REFERENCE[block](c)
        off = []
        for n in NAMES[block].split():
            v = got.get(f"v{i}_{n}.maxErr")
            if v is None or n not in ref:
                skipped += 1
                continue
            compared += 1
            lo, hi = (float(x) for x in ref[n])
            slack = 1e-6*max(1, abs(v))                                # Dymola stores results with single precision
            if not lo - slack <= v <= hi + slack:
                off.append((n, v, lo, hi))
        show = lambda s: [x.points for x in s] if isinstance(s, tuple) else s.points
        line = {k: show(v) if k in "ur" else v for k, v in c.items()}
        store.append(dict(block=block, case=i, signal=line, differences=off, values={k: v for k, v in got.items() if k.startswith(f"v{i}_")}))
        if off and block in OPEN and OPEN[block][0](c, ref) and all(x[0] in OPEN[block][1] for x in off):
            asked += 1
        elif off:
            bad += 1
            print(f"{block} {i}: " + "; ".join(f"{n} = {v:.4g}, expected {lo:.4g} .. {hi:.4g}" for n, v, lo, hi in off) + f"\n    {line}")
    print(f"{a.tool} seed {a.seed}: {len(every)} responses, {compared} metrics compared, {skipped} left out, {bad} responses with a difference, {asked} that differ by the known limitation only, {time.time() - t0:.0f} s")
    if a.json:
        pathlib.Path(a.json).write_text(json.dumps(store, indent=1) + "\n")
    raise SystemExit(bool(bad) or any(v != "PASS" for _, v, _ in res))


if __name__ == "__main__":
    main()
