# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""The expected values of the Testing package: the documented definitions, evaluated directly.

Every function here takes the stimuli (as exact signals over rational time) and returns what the
documentation of the check says the output is at an instant t. The definitions are written over
sets of time ("the length of {s in the phase : check(s)}"), not as the state machines of the
library, so the two can only agree by both being right. Exact arithmetic (Fraction): no tolerance.
"""

from fractions import Fraction as F

VIOLATED, UNDECIDED, SATISFIED, UNDEFINED = 1, 2, 3, 4
NAMES = {1: "Violated", 2: "Undecided", 3: "Satisfied", 4: "Undefined"}


def fr(x):
    """The decimal number as written, exactly."""
    return x if isinstance(x, F) else F(str(x))


class Bool:
    """A Boolean signal: its initial value and the instants at which it toggles."""

    def __init__(self, y0, *t):
        self.y0, self.t = bool(y0), [fr(x) for x in t]
        assert self.t == sorted(set(self.t)) and all(x > 0 for x in self.t)

    def at(self, t):
        return self.y0 ^ (sum(x <= t for x in self.t) % 2 == 1)

    def rises(self, a, b):
        """Rising edges strictly inside (a, b]."""
        return [x for x in self.t if a < x <= b and self.at(x)]

    def changes(self, a, b):
        return [x for x in self.t if a < x <= b]

    def intervals(self, a, b):
        """The true phases inside [a, b]."""
        pts = [a] + [x for x in self.t if a < x < b] + [b]
        out = []
        for p, q in zip(pts, pts[1:]):
            if q > p and self.at(p):
                if out and out[-1][1] == p:
                    out[-1] = (out[-1][0], q)
                else:
                    out.append((p, q))
        return out

    def measure(self, a, b):
        return sum((q - p for p, q in self.intervals(a, b)), F(0))

    def longest(self, a, b):
        return max((q - p for p, q in self.intervals(a, b)), default=F(0))


class PWL:
    """A piecewise linear signal: from t[i] on, y[i] + slope[i]*(t - t[i])."""

    def __init__(self, *seg):
        self.seg = [tuple(fr(x) for x in (s if len(s) == 3 else (*s, 0))) for s in seg]
        assert self.seg[0][0] == 0

    def at(self, t):
        t0, y, k = [s for s in self.seg if s[0] <= max(t, 0)][-1]
        return y + k * (max(t, F(0)) - t0)


class Prop(PWL):
    """A Property signal: from t[i] on, the value y[i]."""


def phase(condition, t):
    """The current or last true phase of condition at t: (start, end so far, still open), or None."""
    p = condition.intervals(F(0), t)
    return None if not p else (*p[-1], condition.at(t))


# ---- ChecksInFixedWindow -------------------------------------------------------------------------

def _duration(condition, check, t):
    p = phase(condition, t)
    return F(0) if p is None else check.measure(p[0], p[1])


def _count(condition, check, t):
    """Rising edges of check in the current or last phase [start, end): one at the start counts, one at the end does not."""
    p = phase(condition, t)
    return 0 if p is None else len(_edges(check, p[0], p[1], p[2]))


def _edges(check, start, end, still_open):
    return [x for x in check.t if start <= x <= end and check.at(x) and (still_open or x < end)]


def _verdict(condition, t, running, final):
    p = phase(condition, t)
    return UNDEFINED if p is None else (running if p[2] else final)


def sv(ok):
    return SATISFIED if ok else VIOLATED


def min_duration(condition, check, durationMin):
    lo = fr(durationMin)

    def y(t):
        d = _duration(condition, check, t)
        return _verdict(condition, t, SATISFIED if d >= lo else UNDECIDED, sv(d >= lo))
    return dict(y=y, margin=lambda t: _duration(condition, check, t) - lo,
                duration=lambda t: _duration(condition, check, t))


def max_duration(condition, check, durationMax):
    hi = fr(durationMax)

    def y(t):
        ok = _duration(condition, check, t) <= hi
        return _verdict(condition, t, sv(ok), sv(ok))
    return dict(y=y, margin=lambda t: hi - _duration(condition, check, t),
                duration=lambda t: _duration(condition, check, t))


def band_duration(condition, check, durationMin, durationMax):
    lo, hi = fr(durationMin), fr(durationMax)

    def y(t):
        d = _duration(condition, check, t)
        ok = lo <= d <= hi
        return _verdict(condition, t, UNDECIDED if d < lo else sv(ok), sv(ok))
    return dict(y=y, margin=lambda t: min(_duration(condition, check, t) - lo, hi - _duration(condition, check, t)),
                duration=lambda t: _duration(condition, check, t))


def no_rising(condition, check):
    def y(t):
        n = _count(condition, check, t)
        return _verdict(condition, t, VIOLATED if n else UNDECIDED, sv(n == 0))
    return dict(y=y, margin=lambda t: F(-_count(condition, check, t)), countRising=lambda t: _count(condition, check, t))


def fixed_rising(condition, check, nRising=1):
    def y(t):
        n = _count(condition, check, t)
        return _verdict(condition, t, UNDECIDED if n < nRising else sv(n == nRising), sv(n == nRising))
    return dict(y=y, margin=lambda t: F(-abs(_count(condition, check, t) - nRising)),
                countRising=lambda t: _count(condition, check, t))


def min_rising(condition, check, nRisingMin=1):
    def y(t):
        ok = _count(condition, check, t) >= nRisingMin
        return _verdict(condition, t, SATISFIED if ok else UNDECIDED, sv(ok))
    return dict(y=y, margin=lambda t: F(_count(condition, check, t) - nRisingMin),
                countRising=lambda t: _count(condition, check, t))


def max_rising(condition, check, nRisingMax=1):
    # "If condition is false, output y = Undefined"; countRising keeps the count of the last phase after it.
    def y(t):
        return sv(_count(condition, check, t) <= nRisingMax) if condition.at(t) else UNDEFINED
    return dict(y=y, margin=lambda t: F(nRisingMax - _count(condition, check, t)),
                countRising=lambda t: _count(condition, check, t))


def band_rising(condition, check, nRisingMin=1, nRisingMax=2):
    def y(t):
        n = _count(condition, check, t)
        ok = nRisingMin <= n <= nRisingMax
        return _verdict(condition, t, UNDECIDED if n < nRisingMin else sv(ok), sv(ok))
    return dict(y=y, margin=lambda t: F(min(_count(condition, check, t) - nRisingMin, nRisingMax - _count(condition, check, t))),
                countRising=lambda t: _count(condition, check, t))


def max_rising_frequency(condition, check, freqHzMax):
    fmax = fr(freqHzMax)

    def freq(t):
        if not condition.at(t):
            return F(0)
        r = _edges(check, phase(condition, t)[0], t, True)
        return 1 / (r[-1] - r[-2]) if len(r) > 1 else F(0)
    return dict(y=lambda t: sv(freq(t) <= fmax) if condition.at(t) else UNDEFINED,
                margin=lambda t: fmax - freq(t), freqHz=freq)


def during(condition, check, rho=None, rhoLow=None, rhoHigh=None):
    r = rho.at if rho else (lambda t: F(1 if check.at(t) else -1))
    out = dict(y=lambda t: sv(check.at(t)) if condition.at(t) else UNDEFINED, margin=r)
    if rhoLow:
        out["inBand"] = lambda t: condition.at(t) and rhoLow.at(t) < 0 <= rhoHigh.at(t)
    return out


def when_edge(condition, check, edges, initial, rho=None, rhoLow=None, rhoHigh=None):
    """WhenRising, WhenFalling, WhenChanging: the value at the last deciding instant, held."""
    r = rho.at if rho else (lambda t: F(1 if check.at(t) else -1))

    def last(t):
        e = [x for x in condition.t if x <= t and edges(condition.at(x))]
        return e[-1] if e else (F(0) if initial(condition.y0) else None)
    out = dict(y=lambda t: UNDEFINED if last(t) is None else sv(check.at(last(t))),
               margin=lambda t: F(0) if last(t) is None else r(last(t)))
    if rhoLow:
        out["inBand"] = lambda t: last(t) is not None and rhoLow.at(last(t)) < 0 <= rhoHigh.at(last(t))
    return out


def when_rising(condition, check, **k):
    return when_edge(condition, check, lambda c: c, lambda c0: c0, **k)


def when_falling(condition, check, **k):
    return when_edge(condition, check, lambda c: not c, lambda c0: not c0, **k)


def when_changing(condition, check, **k):
    return when_edge(condition, check, lambda c: True, lambda c0: False, **k)


def applies(condition, delayTime, t):
    return condition.at(t) and t - phase(condition, t)[0] >= fr(delayTime)


def within_band(condition, u, u_min, u_max, delayTime=0):
    lo, hi = fr(u_min), fr(u_max)

    def m(t):
        v = u.at(t) if applies(condition, delayTime, t) else (lo + hi) / 2
        return min(v - lo, hi - v)
    return dict(y=lambda t: sv(m(t) >= 0) if applies(condition, delayTime, t) else UNDEFINED, margin=m)


def greater_equal(condition, u_max, u_min, delayTime=0):
    def m(t):
        return u_max.at(t) - u_min.at(t) if applies(condition, delayTime, t) else F(0)
    return dict(y=lambda t: sv(m(t) >= 0) if applies(condition, delayTime, t) else UNDEFINED, margin=m)


def region_fraction(condition, checks, weight=None, fractionMin=0, fractionMax=1):
    w = [fr(x) for x in weight] if weight else [F(1)] * len(checks)
    lo, hi = fr(fractionMin), fr(fractionMax)

    def fraction(t):
        return sum((wi for wi, c in zip(w, checks) if c.at(t)), F(0)) / sum(w)

    def m(t):
        return min([fraction(t) - lo] * (lo > 0) + [hi - fraction(t)] * (hi < 1) + [F(1)])
    return dict(y=lambda t: sv(lo <= fraction(t) <= hi) if condition.at(t) else UNDEFINED, margin=m, fraction=fraction)


# ---- ChecksInSlidingWindow: every definition is a statement about [t - window, t] ------------------

def _win(t, window):
    return max(F(0), t - fr(window)), t


def _sliding_y(first, lo, hi, v):
    ok = (lo is None or v >= lo) and (hi is None or v <= hi)
    return SATISFIED if ok else (UNDECIDED if first and (hi is None or v <= hi) else VIOLATED)


def _room(v, lo, hi):
    """The distance to the nearer limit that is set."""
    return min(d for d in (None if lo is None else v - lo, None if hi is None else hi - v) if d is not None)


def sliding_duration(check, window, kind, lo=None, hi=None, out="maxDuration", boolean=False):
    """kind: Bool.measure (accumulated) or Bool.longest."""
    lo, hi = (None if x is None else fr(x) for x in (lo, hi))

    def v(t):
        return kind(check, *_win(t, window))

    def y(t):
        r = _sliding_y(t < fr(window), lo, hi, v(t))
        return r == SATISFIED if boolean else r
    return {"y": y, out: v, "margin": lambda t: _room(v(t), lo, hi)}


def sliding_count(check, window, lo=None, hi=None, boolean=False):
    def n(t):
        return len(check.rises(*(t - fr(window), t)))

    def y(t):
        r = _sliding_y(t < fr(window), lo, hi, n(t))
        return r == SATISFIED if boolean else r
    return dict(y=y, nRising=n,
                margin=lambda t: F(_room(n(t), lo, hi)))


def sliding_frequency(check, window, freqHzMeanMax, half_periods):
    """half_periods: count every change (MaxFrequency), else the rising edges (MaxRisingFrequency)."""
    def f(t):
        a = t - fr(window)
        n = len(check.changes(a, t) if half_periods else check.rises(a, t))
        return (F(n - 1) / (2 if half_periods else 1)) / fr(window) if n > 1 else F(0)
    return dict(y=lambda t: f(t) <= fr(freqHzMeanMax), freqHzMean=f, margin=lambda t: fr(freqHzMeanMax) - f(t))


def max_increase(u, window, upperLimit):
    def inc(t):
        return u.at(t) - u.at(t - fr(window))
    return dict(y=lambda t: inc(t) <= fr(upperLimit), increase=inc, margin=lambda t: fr(upperLimit) - inc(t))


def max_percentage_increase(u, window, upperPercentageLimit, u_small="1e-10"):
    def inc(t):
        d = u.at(t - fr(window))
        return 100 * (u.at(t) - d) / max(abs(d), F(u_small))
    return dict(y=lambda t: inc(t) <= fr(upperPercentageLimit), percentageIncrease=inc,
                margin=lambda t: fr(upperPercentageLimit) - inc(t))


# ---- TimeLocators and LogicalBlocks -----------------------------------------------------------------

def after(u):
    return dict(y=lambda t: u.y0 or bool(u.rises(F(0), t)))


def until(u):
    return dict(y=lambda t: not (u.y0 or u.rises(F(0), t)))


def after_for(u, duration):
    return dict(y=lambda t: any(x <= t < x + fr(duration) for x in [F(0)] * u.y0 + u.rises(F(0), t)))


def after_until(u1, u2):
    def y(t):
        on = ([F(0)] if u1.y0 else []) + u1.rises(F(0), t)
        off = u2.rises(F(0), t)
        return bool(on) and (not off or on[-1] > off[-1])
    return dict(y=y)


def every(interval, duration, start=0):
    return dict(y=lambda t: (t + fr(start)) % fr(interval) < fr(duration))


def delayed_rising(u, duration):
    return dict(y=lambda t: applies(u, duration, t))


def and4(a, b):
    """The published four-valued 'and' (CRML/ETL): Undefined is neutral, then the least of V < U < S."""
    d = [x for x in (a, b) if x != UNDEFINED]
    return min(d) if d else UNDEFINED


def or4(a, b):
    d = [x for x in (a, b) if x != UNDEFINED]
    return max(d) if d else UNDEFINED


def not4(a):
    return {VIOLATED: SATISFIED, SATISFIED: VIOLATED}.get(a, a)
