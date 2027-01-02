# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Tests of the remaining checks (domain, stability, step response, FFT), of SignalAnalysis, Sources,
LinearAnalysis, Units, Utilities and Verify."""

import math
from fractions import Fraction as F

from gen import U, Comp, Raw, Suite, check_mods, lit, stim
from oracle import PWL, Bool, Prop, fr
from spec_fixed import FLAG, TAP, TAP_EQ, C

R = Raw
CB, CR, CI, CP = U + "CheckBoolean", U + "CheckReal", U + "CheckInteger", U + "CheckProperty"


def tl(kind, *seg):
    """The expected time line of a piecewise constant output, written out: (from, value), ..."""
    P = {1: "P.Violated", 2: "P.Undecided", 3: "P.Satisfied", 4: "P.Undefined"}
    v = [R(P[x]) if kind == "P" else x for _, x in seg]
    return {"t": R(lit([fr(t) for t, _ in seg])), "expected": R(lit(v))}


def const(name, actual, value, tol="1e-6", active=None, doc=None, **more):
    m = {"actual": R(actual), "y0": R("{" + str(value) + "}"), "tol": R(tol), **more}
    if active:
        m["active"] = R(active)
    return Comp(CR, name, m, doc or f"Closed form of {actual.replace('dut.', '')}", 2)


# ---- WithinDomain ---------------------------------------------------------------------------------------------------
FW = "ChecksInFixedWindow"
SQ = "[-2, -1; 2, -1; 2, 1; -2, 1]"
s = Suite(FW, "WithinDomain", "Requirements.ChecksInFixedWindow.WithinDomain",
          "Referent: the distance of a point to a rectangle, worked out by hand; the sign by the side.")
X = PWL((0, 0, 1), (4, 4, -1), (12, -4, 1))


def dom(cond, scale, sig):
    d = lambda t: (min(F(1), 2 - abs(sig.at(t))) if abs(sig.at(t)) <= 2 else 2 - abs(sig.at(t)))
    y = lambda t: 4 if not cond.at(t) else (3 if d(t) >= 0 else 1)
    return [stim("condition_", cond, "Stimulus of condition"), stim("x_", sig, "x of the point; y is 0"),
            Comp("Requirements.ChecksInFixedWindow.WithinDomain", "dut", dict(condition=R("condition_.y"), point=R("{x_.y, 0}"),
                 polygon=R(SQ), scale=scale, computeMargin=R("computeMargin")), "Block under test", 1),
            Comp(CP, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Property", 14)}, "The verdict against its definition", 2),
            Comp(CR, "distanceCheck", {"actual": R("dut.distance"), **check_mods(d, "Real", 14)}, "The signed distance", 2),
            Comp(CR, "marginCheck", {"enable": R("computeMargin"), "actual": R("margin"),
                 **check_mods(lambda t: d(t) / fr(scale), "Real", 14)}, "The margin", 2)]


cnd = Bool(0, 1, 7, 9, 13)
s.model("Base", "The point moves through a rectangle of 4 by 2 along its axis", "inside and outside, with the condition true and false",
        dom(cnd, 1, X), 14, [FLAG], TAP, TAP_EQ)
s.variant("Scale", "Margin in units of a scale of 0.5", "pairs with <code>Base</code>: the margin doubles", dom(cnd, fr("0.5"), X), 14)
s.variant("NoMargin", "No margin output", "pairs with <code>Base</code> for <code>computeMargin</code>", dom(cnd, 1, X), 14, {"computeMargin": False})
s.decide("Conditional output margin", "computeMargin", C("Base"), C("NoMargin"))
s.decide("y", "condition", C("Base") + ", t = 3", C("Base") + ", t = 8")
s.decide("y", "distance >= 0", C("Base") + ", t = 1.5", C("Base") + ", t = 3")

# ---- StableSignal ---------------------------------------------------------------------------------------------------
s = Suite(FW, "StableSignal", "Requirements.ChecksInFixedWindow.StableSignal",
          "Referent: the total variation of a piecewise linear u over the last window, divided by the window. The block approximates du/dt "
          "with a filter of time constant Td = 1 ms; its error is at most 2*Td/window = 0.001 for slopes up to 1, the stated tolerance is 0.002.")
UU = PWL((0, 0), (2, 0, 1), (4, 2), (8, 2, -1), (9, 1))


def stable(cond, limit, h, delay, sig=UU, stop=16):
    w = 2

    def start(t):
        r = [x for x in cond.t if x <= t and cond.at(x + F(1, 1000))]
        return (max(r) if r else F(0)) + fr(delay)

    def var(a, b):
        cuts = sorted({a, b, *[x[0] for x in sig.seg if a < x[0] < b]})
        slope = lambda x: [g[2] for g in sig.seg if g[0] <= x][-1]
        return sum(abs(slope((p + q) / 2)) * (q - p) for p, q in zip(cuts, cuts[1:]))

    def act(t):
        return cond.at(t) and t >= start(t)

    def filled(t):
        return act(t) and t >= start(t) + w

    def rate(t):
        return var(t - w, t) / w if filled(t) else F(0)
    states = {}
    un = False
    n = int(fr(stop) * 10)
    for i in range(n):
        t = F(i, 10) + F(1, 20)
        x = rate(t)
        un = x > fr(limit) or (un and x > fr(limit) - fr(h))
        states[i] = un
    y = lambda t: 4 if not act(t) else 2 if not filled(t) else (1 if states[int(t * 10)] else 3)
    return [stim("condition_", cond, "Stimulus of condition"), stim("u_", sig, "Stimulus of u"),
            Comp("Requirements.ChecksInFixedWindow.StableSignal", "dut", dict(condition=R("condition_.y"), u=R("u_.y"), window=w, upperLimit=limit,
                 h=h, delayTime=delay, Td=R("1e-3")), "Block under test", 1),
            Comp(CP, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Property", stop)}, "The verdict against its definition", 2),
            Comp(CR, "rateCheck", {"actual": R("dut.rateAverage"), **check_mods(rate, "Real", stop), "tol": R("2e-3")}, "The average rate", 2),
            Comp(CR, "marginCheck", {"actual": R("dut.margin"), **check_mods(lambda t: fr(limit) - rate(t), "Real", stop), "tol": R("2e-3")}, "The margin", 2)]


cs = Bool(0, 1, 11, 12)
s.model("Base", "A ramp makes the signal unstable for a while; a second phase stays quiet", "not active, window not filled, stable, unstable, stable again",
        stable(cs, fr("0.7"), 0, 0), 16)
s.variant("Hysteresis", "Once unstable, stable again only at 0.3", "pairs with <code>Base</code> for <code>pre(unstable) and rateAverage &gt; upperLimit - h</code>",
          stable(cs, fr("0.7"), fr("0.4"), 0), 16)
s.variant("Delay", "The averaging starts 2 s after the condition", "pairs with <code>Base</code> for the delayed condition: Undefined during the delay",
          stable(cs, fr("0.7"), 0, 2), 16)
s.variant("UnstableAtOnce", "Above the limit as soon as the window is full", "pairs with <code>Base</code>: the first decided verdict is Violated",
          stable(cs, fr("0.4"), 0, 0), 16)
s.variant("ShortPhase", "The second phase ends before the window is full", "pairs with <code>Base</code> for <code>windowFilled</code>: Undecided to the end of the phase",
          stable(Bool(0, 1, 11, 12, "13.5"), fr("0.7"), 0, 0), 16)
s.variant("AtLimit", "A constant signal under a limit of zero: the average rate is exactly the limit", "pairs with <code>UnstableAtOnce</code> for <code>rateAverage &gt; upperLimit</code>: the limit itself is allowed; "
          "the hysteresis would keep a wrong verdict",
          stable(cs, 0, fr("0.4"), 0, PWL((0, 1))), 16)
s.decide("unstable", "pre(unstable)", C("Hysteresis") + ", t = 5", C("Base") + ", t = 3.2")
s.decide("unstable", "rateAverage > upperLimit", C("Base") + ", t = 4", C("Base") + ", t = 3.2; at the limit itself: " + C("AtLimit"))
s.decide("unstable", "rateAverage > upperLimit - h", C("Hysteresis") + ", t = 5", C("Hysteresis") + ", t = 5.5")
s.decide("y", "active", C("Base") + ", t = 2", C("Delay") + ", t = 2")
s.decide("y", "windowFilled", C("Base") + ", t = 14.5", C("ShortPhase") + ", t = 13.4")
s.decide("y", "check", C("Base") + ", t = 3.2", C("Base") + ", t = 4")

# ---- Step response --------------------------------------------------------------------------------------------------
SM = "Requirements.Types.StepMetric."
ST = "Requirements.Types.StepTarget."


def poly(*p):
    """A polygon through the points (t, value), constant after the last one."""
    seg = []
    if fr(p[0][0]) > 0:
        seg.append((0, p[0][1]))
    for (a, x), (b, y) in zip(p, p[1:]):
        a, x, b, y = map(fr, (a, x, b, y))
        seg.append((a, x, (y - x) / (b - a)))
    return PWL(*seg, p[-1])


# undershoot 0.2, the target 1 reached at 2, extrema 0.4, 0.2, 0.1, settled at 4
RESP = poly((1, 0), ("1.2", "-0.2"), (2, 1), ("2.4", "1.4"), ("3.2", "0.8"), ("3.6", "1.1"), (4, 1))
RESP4 = poly((1, 0), ("1.2", "-0.2"), (2, 1), ("2.4", "1.4"), ("3.2", "0.8"), ("3.6", "1.1"), (4, "0.95"), ("4.2", 1))
ONE = PWL((0, 0), (1, 1))
STEP2 = PWL((0, 0), (1, 1), (6, 2))
z = lambda q: 2 * math.log(q) / math.sqrt(4 * math.pi**2 + (2 * math.log(q))**2)
ZETA = repr(z(2.0))
GEO = ("Referent: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and "
       "has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: "
       "the stated tolerance is 0.02 in the metric's unit (2 in percent).")
CO = "ControlResponse"
# A disturbance with direct feedthrough: the response falls by 0.6 at the very step, then swings about its reference 1 by 0.3 and 0.05. In the second
# one it first rests at its largest deviation. Each is also used mirrored: a metric does not depend on the side.
SWING = ((2, 1, "0.6"), ("2.5", "1.3", "-0.6"), (3, 1, "-0.2"), ("3.25", "0.95", "0.2"), ("3.5", 1))
FALLS = PWL((0, 1), (1, "0.4", "0.6"), *SWING)
FALLS_RESTS = PWL((0, 1), (1, "0.4"), ("1.5", "0.4", "1.2"), *SWING)
# the largest deviation comes second: 0.3 down, then 0.6 up; in WRONG_WAY 0.2 down, 0.6 up, 0.3 down; in KICKED the second one comes at once
GROWS = PWL((0, 1), (1, 1, "-0.6"), ("1.5", "0.7", "0.6"), (3, "1.6", "-0.6"), (4, 1))
WRONG_WAY = PWL((0, 1), (1, 1, "-0.4"), ("1.5", "0.8", "0.4"), (2, 1, "0.6"), (3, "1.6", "-0.6"), ("4.5", "0.7", "1.2"), ("4.75", 1))
KICKED = PWL((0, 1), (1, 1, "-0.6"), ("1.5", "0.7"), (2, "1.6", "-0.6"), (3, 1))
flip = lambda x: PWL(*[(a, 2 - b, -c) for a, b, c in x.seg])       # mirrored about 1
s = Suite(CO, "StepResponseCheck", "Requirements.ControlResponse.StepResponse.StepResponseCheck", GEO + " The second step of r gets no response.")


def step(metric, bound, ycheck, v1, v2, percent=True, u=RESP, r=STEP2, sign=-1, stop=11, tol="0.02", m2=None, **par):
    """v1, v2: the metric after the first and second window; sign -1: value at most the bound."""
    d = dict(u=R("u_.y"), r=R("r_.y"), metric=R(SM + metric), bound=bound, boundIsPercent=percent, samplePeriod=R("0.01"),
             T_window=4, band=fr("0.05"), threshold=0, scale=1, level1=fr("0.1"), level2=fr("0.9"), bandIsFraction=True)
    d.update(par)
    b = float(bound)
    m = lambda v: repr((b - float(v) if sign < 0 else float(v) - b) / float(d["scale"]))
    A1, A2 = "time > 5.02 and time < 6", "time > 10.02"
    c = [stim("u_", u, "The response"), stim("r_", r, "The stepping signal"),
         Comp("Requirements.ControlResponse.StepResponse.StepResponseCheck", "dut", d, "Block under test", 1),
         Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", *ycheck)}, "The verdict against its definition", 2),
         const("value1", "dut.value", repr(float(v1)), tol, A1), const("value2", "dut.value", repr(float(v2)), tol, A2),
         const("margin1", "dut.margin", m(v1), tol, A1), const("margin2", "dut.margin", m2 or m(v2), tol, A2)]
    return c


def Y(*first, second=None):
    """Undefined, Undecided from the first step, the early decision or the close at 5; the same after the second step."""
    out = [(0, 4), (1, 2), first, (6, 2)]
    out.append(second)
    return out


s.model("Base", "The overshoot of 40 % keeps its bound of 50 %", "decided when the window closes",
        step("Overshoot", 50, Y(5, 3, second=(10, 3)), 40, 0, tol="2.1"), 11)


def sv(name, desc, role, comps, stop=11):
    s.variant(name, desc, role, comps, stop)


P1 = "pairs with "
sv("OvershootExceeded", "The overshoot of 40 % exceeds its bound of 30 %", P1 + "<code>Base</code>: Violated as soon as 30 % is passed",
   step("Overshoot", 30, Y("2.3", 1, second=(10, 3)), 40, 0, tol="2.1"))
sv("OvershootAbsolute", "The overshoot of 0.4 against an absolute bound of 0.3", P1 + "<code>OvershootExceeded</code> for <code>boundIsPercent</code>",
   step("Overshoot", fr("0.3"), Y("2.3", 1, second=(10, 3)), "0.4", 0, percent=False))
sv("Undershoot", "The undershoot of 20 % keeps its bound of 25 %", P1 + "<code>UndershootExceeded</code>",
   step("Undershoot", 25, Y(5, 3, second=(10, 3)), 20, 0, tol="2.1"))
sv("UndershootExceeded", "The undershoot of 20 % exceeds its bound of 10 %", P1 + "<code>Undershoot</code>: Violated as soon as 10 % is passed",
   step("Undershoot", 10, Y("1.1", 1, second=(10, 3)), 20, 0, tol="2.1"))
# the second response passes the lower level at 6.1 s and stops half way
HALF = PWL(*RESP.seg, (6, 1, 1), ("6.5", "1.5"))
sv("RiseTime", "The rise time of 0.533 s keeps its bound of 1 s; the second response stops half way",
   P1 + "<code>RiseTimeExceeded</code>: Satisfied when the upper level is reached; Violated when the bound has passed since the lower level",
   step("RiseTime", 1, Y("1.9", 3, second=("7.1", 1)), "0.533333", "3.905", u=HALF))
sv("RiseTimeExceeded", "The rise time of 0.533 s exceeds its bound of 0.3 s", P1 + "<code>RiseTime</code>",
   step("RiseTime", fr("0.3"), Y("1.7", 1, second=("6.4", 1)), "0.533333", "3.905", u=HALF))
sv("RiseTimeAfterDeadTime", "The response starts 2 s after the step and rises within 0.4 s, bound 1 s",
   P1 + "<code>RiseTime</code> for <code>tLevel1 &gt;= 0</code>: the time before the lower level is reached is not part of the rise time",
   step("RiseTime", 1, Y("3.5", 3, second=("7.1", 1)), "0.4", "3.905", u=PWL((0, 0), (3, 0, 2), ("3.5", 1), (6, 1, 1), ("6.5", "1.5"))))
sv("RiseTimeNeverRises", "The second step gets no response: the lower level is never reached",
   P1 + "<code>RiseTime</code> for <code>tl2 &lt; 0</code> when the window closes: Violated with margin -bound, although the running value is 0",
   step("RiseTime", 1, Y("1.9", 3, second=(10, 1)), "0.533333", 0, m2="-1.0"))
sv("RiseTimeUpperLevelMissed", "The second response stops half way, and the window closes before the bound of 5 s has passed",
   P1 + "<code>RiseTime</code> for <code>rho &lt; 0</code>: Violated only when the window closes",
   step("RiseTime", 5, Y("1.9", 3, second=(10, 1)), "0.533333", "3.905", u=HALF, m2="-5.0"))
sv("DelayTime", "The delay time of 0.667 s keeps its bound of 1 s", P1 + "<code>DelayTimeExceeded</code>",
   step("DelayTime", 1, Y("1.7", 3, second=(7, 1)), "0.666667", 4))
sv("DelayTimeExceeded", "The delay time of 0.667 s exceeds its bound of 0.5 s", P1 + "<code>DelayTime</code>",
   step("DelayTime", fr("0.5"), Y("1.5", 1, second=("6.5", 1)), "0.666667", 4))
sv("DelayTimeNeverReached", "The second step gets no response, and the window closes before the bound of 5 s has passed",
   P1 + "<code>DelayTime</code> for <code>th &lt; 0</code> when the window closes: Violated with margin -bound, although the running value is below the bound",
   step("DelayTime", 5, Y("1.7", 3, second=(10, 1)), "0.666667", 4, m2="-5.0"))
sv("SettlingTime", "Settled within 5 % after 2.8 s, bound 3 s", P1 + "<code>SettlingTimeExceeded</code>",
   step("SettlingTime", 3, Y(5, 3, second=(9, 1)), "2.8", 4))
sv("SettlingTimeExceeded", "Settled within 5 % after 2.8 s, bound 2.5 s", P1 + "<code>SettlingTime</code>: Violated when the band is left after the bound",
   step("SettlingTime", fr("2.5"), Y("3.5", 1, second=("8.5", 1)), "2.8", 4))
sv("SettlingTimeNeverSettled", "The second response stays outside of the band, and the window closes before the bound of 5 s has passed",
   P1 + "<code>SettlingTime</code> for <code>not ib</code> when the window closes: Violated with margin -bound, although the running value is below the bound",
   step("SettlingTime", 5, Y(5, 3, second=(10, 1)), "2.8", 4, m2="-5.0"))
sv("SettlingBandAbsolute", "An absolute band of 0.15 is left for the last time before 3.4 s", P1 + "<code>SettlingTime</code> for <code>bandIsFraction</code>",
   step("SettlingTime", fr("2.5"), Y(5, 3, second=("8.5", 1)), "2.266667", 4, band=fr("0.15"), bandIsFraction=False))
sv("SteadyStateError", "No error at the end of the first window, 100 % at the end of the second", "both outcomes of the bound at the close",
   step("SteadyStateError", 5, Y(5, 3, second=(10, 1)), 0, 100, tol="2.1"))
sv("SteadyStateErrorAbsolute", "As SteadyStateError, bound 0.05 in the unit of u", P1 + "<code>SteadyStateError</code> for <code>boundIsPercent</code>",
   step("SteadyStateError", fr("0.05"), Y(5, 3, second=(10, 1)), 0, 1, percent=False))
sv("DampingRatio", "The damping ratio of 0.215 reaches its bound of 0.1; without an extremum it is 1", P1 + "<code>DampingRatioMissed</code>",
   step("DampingRatio", fr("0.1"), Y(5, 3, second=(10, 3)), ZETA, 1, sign=1))
sv("DampingRatioMissed", "The damping ratio of 0.215 misses its bound of 0.5", P1 + "<code>DampingRatio</code>: Violated when the second extremum has closed",
   step("DampingRatio", fr("0.5"), Y("3.5", 1, second=(10, 3)), ZETA, 1, sign=1))
sv("DecayRatio", "The decay ratio of 0.25 keeps its bound of 0.5", P1 + "<code>DecayRatioExceeded</code>",
   step("DecayRatio", fr("0.5"), Y(5, 3, second=(10, 3)), "0.25", 0, tol="0.03"))
sv("DecayRatioExceeded", "The decay ratio of 0.25 exceeds its bound of 0.1", P1 + "<code>DecayRatio</code>: the third extremum is open until the close",
   step("DecayRatio", fr("0.1"), Y(5, 1, second=(10, 3)), "0.25", 0, tol="0.03"))
sv("DecayRatioEarly", "A fourth extremum closes the third one", P1 + "<code>DecayRatioExceeded</code> for <code>neClosed &gt;= 3</code>: Violated before the close",
   step("DecayRatio", fr("0.1"), Y("3.9", 1, second=(10, 3)), "0.25", 0, u=RESP4, tol="0.03"))
sv("Scale", "Margin in units of a scale of 10", P1 + "<code>Base</code>: the margin is a tenth", step("Overshoot", 50, Y(5, 3, second=(10, 3)), 40, 0, tol="2.1", scale=10))


def extra(name, desc, role, d, ystim, checks, more=(), decl="", eq="", stop=11, passed=None):
    base = dict(u=R("u_.y"), r=R("r_.y"), samplePeriod=R("0.01"))
    base.update(d)
    s.model(name, desc, role, [*ystim, Comp("Requirements.ControlResponse.StepResponse.StepResponseCheck", "dut", base, "Block under test", 1),
            Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", *checks)}, "The verdict against its definition", 2), *more], stop, decl=decl, eq=eq, passed=passed)


DIST = [stim("u_", poly((1, 1), (2, 2), (3, 1)), "The response to a disturbance: away from 1 and back"),
        stim("r_", PWL((0, 0), (1, 1)), "The disturbance")]
extra("Disturbance", "A disturbance step against a constant reference has no base for a percent",
      P1 + "<code>DisturbanceAbsolute</code>: Undefined", dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + "Overshoot"), bound=50, T_window=4), DIST,
      [(0, 4)], decl="", stop=6)
for metric, what in (("Undershoot", "undershoot"), ("SteadyStateError", "steady-state error")):
    extra("Disturbance" + metric, f"The same disturbance with a bound in percent on the {what}", P1 + "<code>Disturbance</code> for the metric: Undefined as well",
          dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + metric), bound=50, T_window=4), DIST, [(0, 4)], stop=6)
extra("AlmostAtRestDampingRatio", "The response rests 0.001 below its reference; a disturbance takes it 0.6 down at the very step, then it swings back by 0.3 and 0.05", P1 + "<code>DampingRatioMissed</code> for a start that is not exactly at rest: the first swing counts, "
      "and the damping ratio of 0.215 misses its bound of 0.3; without that swing it would be 0.495", dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + "DampingRatio"), bound=fr("0.3"), T_window=4),
      [stim("u_", PWL((0, "0.999"), *FALLS.seg[1:]), "The response"), stim("r_", PWL((0, 0), (1, 1)), "The disturbance")], [(0, 4), (1, 2), (3, 1)], stop=6)
AWAY = PWL((0, "0.8"), (1, "0.8", -1), (2, "-0.2"))
AWAY_BACK = PWL((0, "0.8"), (1, "0.8", -1), (2, "-0.2", 1), ("3.2", 1))
for name, u, metric, other, what in (("PushedAwayRiseTime", AWAY, "RiseTime", "PushedAwayReturnsRiseTime", "and it stays there"), ("PushedAwayDelayTime", AWAY, "DelayTime", "PushedAwayReturnsDelayTime", "and it stays there"),
                                     ("PushedAwayReturnsRiseTime", AWAY_BACK, "RiseTime", "PushedAwayRiseTime", "and it returns"), ("PushedAwayReturnsDelayTime", AWAY_BACK, "DelayTime", "PushedAwayDelayTime", "and it returns")):
    extra(name, f"The response rests at 0.8 for the reference 1, a disturbance takes it to -0.2, {what}: a {'rise' if metric == 'RiseTime' else 'delay'} time does not apply to a disturbance", P1 + f"<code>{other}</code>: whether the response returns does not matter, Undefined",
          dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + metric), bound=1, T_window=4), [stim("u_", u, "The response"), stim("r_", PWL((0, 0), (1, 1)), "The disturbance")], [(0, 4)], stop=6)


def times(name, desc, role, u, rise, delay, r=ONE, stop=6, **par):
    """A bound on the rise time and one on the delay time of the same response: (bound, verdicts) for each."""
    def dut(metric, bound):
        m = dict(u=R("u_.y"), r=R("r_.y"), samplePeriod=R("0.01"), T_window=4, metric=R(SM + metric), bound=bound)
        m.update(par)
        return m
    c = "Requirements.ControlResponse.StepResponse.StepResponseCheck"
    s.model(name, desc, role, [stim("u_", u, "The response"), stim("r_", r, "The stepping signal"), Comp(c, "dut", dut("RiseTime", rise[0]), "Block under test", 1), Comp(c, "delay", dut("DelayTime", delay[0]), "The same with the delay time", 1),
                               Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", *rise[1])}, "The verdict on the rise time against its definition", 2), Comp(CP, "delayCheck", {"actual": R("delay.y"), **tl("P", *delay[1])}, "The verdict on the delay time against its definition", 2)], stop)


# A disturbance has no change from which a rise or a delay could count. From exact rest both times are 0 and would keep any bound
LOADED = dict(target=R(ST + "Reference"), yRef=1)
NONE = (1, [(0, 4)])
for side, mirror in (("Falls", lambda x: x), ("Rises", flip)):
    other, way = "Rises" if side == "Falls" else "Falls", "down" if side == "Falls" else "up"
    times(f"AtRest{side}Stays", f"A disturbance takes the response from its reference 0.6 {way} at the very step, and it stays there", P1 + f"<code>AtRest{other}Stays</code>, its mirror image, and with <code>AtRest{side}Returns</code>: Undefined, although both times are 0",
          mirror(PWL((0, 1), (1, "0.4"))), NONE, NONE, **LOADED)
    times(f"AtRest{side}Returns", f"A disturbance takes the response from its reference 0.6 {way} within 0.5 s, and it returns", P1 + f"<code>AtRest{other}Returns</code>, its mirror image, and with <code>AtRest{side}Stays</code>: Undefined",
          mirror(PWL((0, 1), (1, 1, "-1.2"), ("1.5", "0.4", "1.2"), (2, 1))), NONE, NONE, **LOADED)
    for y0 in ("0.999", "1.001"):
        at, opposite = ("Below", "Above") if (y0 == "0.999") == (side == "Falls") else ("Above", "Below")
        for how, u in (("Jump", PWL((0, y0), *FALLS.seg[1:])), ("", PWL((0, y0), (1, y0, "-1.2"), ("1.5", fr(y0) - fr("0.6"), "1.2"), (2, y0)))):
            times(f"{side}{how}From{at}", f"The response rests 0.001 {at.lower()} its reference; a disturbance takes it 0.6 {way} {'at the very step' if how else 'within 0.5 s'}, and it returns", P1 + f"<code>{other}{how}From{opposite}</code>, its mirror image, and with <code>{side}{how}From{opposite}</code>: "
                  "Undefined, whichever side of its reference the response starts on", mirror(u), NONE, NONE, **LOADED)
times("PushedAwayLittle", "The response rests at 0.8 for the reference 1, a disturbance takes it to 0.3", P1 + "<code>SetpointStepTimes</code> for the disturbance alone: the change of 0.2 is more than a quarter of the largest deviation, but the reference did not step, so Undefined",
      PWL((0, "0.8"), (1, "0.8", -1), ("1.5", "0.3")), NONE, NONE, **LOADED)
times("SetpointStepTimes", "The setpoint steps and is the reference too: the rise time of 0.533 s and the delay time of 0.667 s keep their bounds of 1 s", P1 + "<code>PushedAwayLittle</code> for the step of the reference: judged as with <code>target = Stepping</code>",
      RESP, (1, [(0, 4), (1, 2), ("1.933", 3)]), (1, [(0, 4), (1, 2), ("1.667", 3)]), target=R(ST + "Reference"), yRef=R("r_.y"))
times("BaseLostFirst", "After a step of 1 the response goes the wrong way to -3.5: from a deviation of 4 on the step has no base", P1 + "<code>BaseLostLater</code> for a step of the target without a base: Undecided until the base is lost, then Undefined",
      PWL((0, 0), (1, 0, "-3.5"), (2, "-3.5")), (3, [(0, 4), (1, 2), ("1.857", 4)]), (3, [(0, 4), (1, 2), ("1.857", 4)]))
times("BaseLostLater", "The response rises to 1 within 1 s and runs on to 6: the base is lost at 2.8 s, after both times are known", P1 + "<code>BaseLostFirst</code>: what was decided before stays",
      PWL((0, 0), (1, 0, 1), (2, 1, 5), (3, 6)), (1, [(0, 4), (1, 2), ("1.9", 3)]), (1, [(0, 4), (1, 2), ("1.5", 3)]))
times("OneSampleWindow", "One sample per second and a window of 1 s: it closes at the sample after the disturbance", P1 + "<code>AtRestFallsStays</code> for a window that closes before the sample at which the disturbance is reported: Undefined at the close",
      PWL((0, 1), (1, "0.5")), (1, [(0, 4), ("1.5", 2), ("2.5", 4)]), (1, [(0, 4), ("1.5", 2), ("2.5", 4)]), **{**LOADED, "samplePeriod": 1, "T_window": 1})
extra("DisturbanceAbsolute", "The peak deviation of 1 against an absolute bound of 0.5", P1 + "<code>Disturbance</code> for <code>boundIsPercent</code>",
      dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + "Overshoot"), bound=fr("0.5"), boundIsPercent=False, T_window=4), DIST,
      [(0, 4), (1, 2), ("1.5", 1)], stop=6)
# a P loop (gain 4, plant gain 1) rests at 0.8 for the setpoint 1; a load of 2 takes it to (4 - 2)/5 = 0.4
REFT = dict(target=R(ST + "Reference"), metric=R(SM + "Overshoot"), T_window=4)
LOAD = [stim("u_", poly((1, "0.8"), ("1.8", "0.4")), "A P loop with a standing offset of 0.2, pushed further away by a load"), stim("r_", PWL((0, 0), (1, 2)), "The load")]
peak = lambda v, a=5: [const("valueCheck", "dut.value", repr(float(v)), "0.02", f"time > {a} + 0.02")]
extra("DisturbanceWithOffset", "A load step on a loop that rests 0.2 from its setpoint: the peak deviation of 0.6 exceeds the bound of 0.25", P1 + "<code>SetpointStepWithReference</code> for the change of <code>yRef</code>: "
      "the setpoint did not step, so the deviation counts although it is opposite to the change that the target asks for",
      dict(REFT, yRef=1, bound=fr("0.25"), boundIsPercent=False), LOAD, [(0, 4), (1, 2), ("1.1", 1)], peak("0.6"), stop=6)
extra("DisturbanceWithOffsetPercent", "The same load step with a bound in percent: a disturbance has no base for a percent", P1 + "<code>DisturbanceWithOffset</code> for <code>boundIsPercent</code>: Undefined",
      dict(REFT, yRef=1, bound=50), LOAD, [(0, 4)], stop=6)
extra("DisturbanceMovingReference", "The same load step while the setpoint rises by 0.01 per second: a slow change of the setpoint is no step",
      P1 + "<code>SetpointStepWithReference</code> for the size of the change of <code>yRef</code>", dict(REFT, yRef=R("1 + 0.01*(time - 1)"), bound=fr("0.25"), boundIsPercent=False), LOAD, [(0, 4), (1, 2), ("1.1", 1)], stop=6)
extra("DisturbanceTowardsTarget", "A load that moves the response from 0.8 to 0.9: the largest deviation is the one before the load, 0.2", P1 + "<code>DisturbanceWithOffset</code> for the side of the largest deviation: it counts from the step on",
      dict(REFT, yRef=1, bound=fr("0.15"), boundIsPercent=False), [stim("u_", poly((1, "0.8"), ("1.8", "0.9")), "The response moves towards the target"), stim("r_", PWL((0, 0), (1, 2)), "The load")],
      [(0, 4), (1, 1)], peak("0.2"), stop=6)
extra("SetpointStepWithReference", "The setpoint steps and is the reference too: the overshoot of 40 % keeps its bound of 50 %", P1 + "<code>DisturbanceWithOffset</code>: the same metrics as in <code>Base</code>",
      dict(REFT, yRef=R("r_.y"), bound=50), [stim("u_", RESP, "The response"), stim("r_", PWL((0, 0), (1, 1)), "The setpoint")], [(0, 4), (1, 2), (5, 3)],
      [const("valueCheck", "dut.value", "40.0", "2.1", "time > 5.02")], stop=6)
for side, sig, other in (("Falls", FALLS, "Rises"), ("Rises", flip(FALLS), "Falls")):
    for metric, bound, seq, v, what in (("DampingRatio", "0.3", ("3.05", 1), z(2.0), "the damping ratio of 0.215 misses its bound of 0.3"), ("DecayRatio", "0.05", (5, 1), 1/12, "the decay ratio of 0.083 exceeds its bound of 0.05"),
                                        ("Undershoot", "0.4", (5, 3), 0.3, "the undershoot of 0.3 keeps its bound of 0.4"), ("DelayTime", "0.5", None, 0, "a delay time does not apply to a disturbance, so it is Undefined with a value of 0")):
        extra(f"{side}AtOnce{metric}", f"The response {side.lower()} by 0.6 at the very step of a disturbance: {what}", P1 + f"<code>{other}AtOnce{metric}</code>, its mirror image: the same verdict and value",
              dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + metric), bound=fr(bound), boundIsPercent=False, T_window=4), [stim("u_", sig, "The response"), stim("r_", PWL((0, 0), (1, 1)), "The disturbance")],
              [(0, 4), (1, 2), seq] if seq else [(0, 4)], peak(v), stop=6)
for side, sig, other in (("FirstDown", GROWS, "FirstUp"), ("FirstUp", flip(GROWS), "FirstDown")):
    for metric, bound, seq, v, what in (("DampingRatio", 0, (5, 1), z(0.5), "the damping ratio of -0.215 misses its bound of 0"), ("DecayRatio", fr("0.5"), (5, 3), 0, "there are only two extrema, so there is no decay ratio to exceed the bound of 0.5")):
        extra(f"Growing{side}{metric}", f"After a disturbance the response swings by 0.3 {side[5:].lower()} and then by 0.6 to the other side: {what}", P1 + f"<code>Growing{other}{metric}</code>, its mirror image: the same verdict and value",
              dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + metric), bound=bound, boundIsPercent=False, T_window=4), [stim("u_", sig, "The response"), stim("r_", PWL((0, 0), (1, 1)), "The disturbance")],
              [(0, 4), (1, 2), seq], peak(v), stop=6)
for side, sig, other in (("FirstDown", KICKED, "FirstUp"), ("FirstUp", flip(KICKED), "FirstDown")):
    extra(f"Kicked{side}DampingRatio", f"After a disturbance the response swings by 0.3 {side[5:].lower()} and jumps to 0.6 on the other side between two samples: the damping ratio of -0.215 misses its bound of 0.5", P1 + f"<code>Kicked{other}DampingRatio</code>, its mirror "
          "image, and with <code>GrowingFirstDownDampingRatio</code>: a swing that passes the last peak within one sample is an extremum of its own",
          dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + "DampingRatio"), bound=fr("0.5"), boundIsPercent=False, T_window=4), [stim("u_", sig, "The response"), stim("r_", PWL((0, 0), (1, 1)), "The disturbance")],
          [(0, 4), (1, 2), (5, 1)], peak(z(0.5)), stop=6)
extra("DampingRatioAtBound", "After a disturbance two swings of exactly 0.5 and a small third one: the damping ratio is exactly its bound of 0", P1 + "<code>DampingRatioMissed</code> for the bound itself: nothing is broken when the second swing has closed, so the verdict waits for the close, and the bound is allowed",
      dict(target=R(ST + "Reference"), yRef=1, metric=R(SM + "DampingRatio"), bound=0, T_window=4), [stim("u_", PWL((0, 1), (1, "1.5"), ("1.5", "0.5"), (2, "1.25"), ("2.5", 1)), "The response"), stim("r_", PWL((0, 0), (1, 1)), "The disturbance")],
      [(0, 4), (1, 2), (5, 3)], peak(0), stop=6)
two = [stim("u_", RESP, "The response"), stim("r_", STEP2, "The stepping signal")]
seen = ("  discrete Integer nSatisfied(start=0, fixed=true) \"Number of times the verdict became Satisfied\";\n"
        "  discrete Integer nViolated(start=0, fixed=true) \"Number of times the verdict became Violated\";\n")
SEQ = ("  when dut.y == P.Satisfied then\n    nSatisfied = pre(nSatisfied) + 1;\n  end when;\n"
       "  when dut.y == P.Violated then\n    nViolated = pre(nViolated) + 1;\n  end when;\n")
extra("ClosedByNextStep", "Without a window length the next step closes the window: the verdict lasts one sample, then the new window is Undecided",
      P1 + "<code>Base</code> for the end of the window; the decision is counted, because it lasts one sample only",
      dict(metric=R(SM + "Overshoot"), bound=50), two, [(0, 4), (1, 2)], decl=seen, eq=SEQ,
      passed="yCheck.passed and nSatisfied == 1 and nViolated == 0")
extra("NextStepBeforeWindowEnds", "A window of 8 s is closed by the next step after 5 s", P1 + "<code>ClosedByNextStep</code> for <code>T_window &gt; 0</code>",
      dict(metric=R(SM + "SteadyStateError"), bound=5, T_window=8), two, [(0, 4), (1, 2), (14, 1)], decl=seen, eq=SEQ, stop=15,
      passed="yCheck.passed and nSatisfied == 1 and nViolated == 1")
extra("BelowThreshold", "Steps of 1 are ignored with a threshold of 1.5", P1 + "<code>Base</code> for <code>threshold</code>: no step, so Undefined",
      dict(metric=R(SM + "Overshoot"), bound=50, threshold=fr("1.5")), two, [(0, 4)])
extra("AtThreshold", "Steps of 1 with a threshold of 1: a step of exactly the threshold counts", P1 + "<code>BelowThreshold</code> for the threshold itself",
      dict(metric=R(SM + "Overshoot"), bound=50, T_window=4, threshold=1), two, [(0, 4), (1, 2), (5, 3), (6, 2), (10, 3)])
extra("NoMargin", "No margin output", P1 + "<code>Base</code> for <code>computeMargin</code>", dict(metric=R(SM + "Overshoot"), bound=50, T_window=4, computeMargin=False),
      two, [(0, 4), (1, 2), (5, 3), (6, 2), (10, 3)], decl="  Requirements.Interfaces.MarginOutput margin \"Must have no other equation\";", eq="  connect(dut.margin, margin);\n  margin = 0;\n")
# one sample per second, so that a value lies exactly on its bound at one sample; the first step is seen at 1.5 s
SLOW = dict(samplePeriod=1, T_window=8)
S1 = stim("r_", PWL((0, 0), (1, 1)), "The stepping signal")
AT = P1 + "<code>%s</code> for <code>rho &lt; 0</code>: a value exactly on the bound decides nothing yet, the next sample exceeds it"
extra("RiseTimeAtBound", "The response rests on the lower level: its rise time is exactly the bound at 4.5 s and beyond it at 5.5 s", AT % "RiseTimeExceeded",
      dict(SLOW, metric=R(SM + "RiseTime"), bound=2, level1=fr("0.25")), [stim("u_", PWL((0, 0), ("1.5", 0, "0.25"), ("2.5", "0.25")), "The response"), S1], [(0, 4), ("1.5", 2), ("5.5", 1)])
extra("DelayTimeAtBound", "No response: the delay time is exactly the bound at 3.5 s and beyond it at 4.5 s", AT % "DelayTimeExceeded",
      dict(SLOW, metric=R(SM + "DelayTime"), bound=2), [stim("u_", PWL((0, 0)), "The response"), S1], [(0, 4), ("1.5", 2), ("4.5", 1)])
extra("OvershootAtBound", "The overshoot is exactly the bound at 2.5 s and beyond it at 3.5 s", AT % "OvershootAbsolute",
      dict(SLOW, metric=R(SM + "Overshoot"), bound=fr("0.5"), boundIsPercent=False), [stim("u_", PWL((0, 0), (2, "1.5"), (3, 2)), "The response"), S1], [(0, 4), ("1.5", 2), ("3.5", 1)])
extra("OvershootEqualsBound", "The overshoot is exactly the bound to the end of the window", P1 + "<code>OvershootAtBound</code> for <code>rho &gt;= 0</code> at the close: the bound itself is allowed",
      dict(SLOW, metric=R(SM + "Overshoot"), bound=fr("0.5"), boundIsPercent=False), [stim("u_", PWL((0, 0), (2, "1.5")), "The response"), S1], [(0, 4), ("1.5", 2), ("9.5", 3)])
extra("DecidedAfterNextStep", "The second step closes the first window; the overshoot is exceeded at the first sample of the new one",
      P1 + "<code>ClosedByNextStep</code> for <code>decided</code>: the decision of the old window must not delay the one of the new window",
      dict(samplePeriod=1, metric=R(SM + "Overshoot"), bound=fr("0.5"), boundIsPercent=False),
      [stim("u_", PWL((0, 0), (2, 1), (5, 3)), "The response"), stim("r_", PWL((0, 0), (1, 1), (4, 2)), "The stepping signal")], [(0, 4), ("1.5", 2), ("4.5", 3), ("5.5", 1)])
for d, a, b in (("metric Overshoot: rho < 0", "OvershootExceeded", "Base"), ("metric Undershoot: rho < 0", "UndershootExceeded", "Undershoot"),
                ("metric RiseTime: tl2 >= 0", "RiseTime", "RiseTimeExceeded"), ("metric RiseTime: rho < 0", "RiseTimeExceeded", "RiseTime"),
                ("rise time: tLevel1 >= 0", "RiseTime", "RiseTimeAfterDeadTime"),
                ("metric DelayTime: th >= 0", "DelayTime", "DelayTimeExceeded"), ("metric DelayTime: rho < 0", "DelayTimeExceeded", "DelayTime"),
                ("metric SettlingTime: time > ts + bound and not inBand", "SettlingTimeExceeded", "SettlingTime"),
                ("metric DampingRatio: neClosed >= 2 and zeta < bound", "DampingRatioMissed", "DampingRatio"),
                ("metric DecayRatio: neClosed >= 3", "DecayRatioEarly", "DecayRatioExceeded"), ("metric DecayRatio: decay > bound", "DecayRatioEarly", "DecayRatio"),
                ("boundIsPercent", "SteadyStateError", "SteadyStateErrorAbsolute"), ("no base", "Disturbance", "Base"), ("time metric: no base", "BaseLostFirst", "SetpointStepTimes"), ("time metric: disturbance", "PushedAwayLittle", "SetpointStepTimes"), ("decided before the base is lost", "BaseLostLater", "BaseLostFirst"),
                ("T_window > 0", "Base", "ClosedByNextStep"), ("closed by a step", "NextStepBeforeWindowEnds", "Base"),
                ("|change of r| >= threshold", "AtThreshold", "BelowThreshold"), ("bandIsFraction", "SettlingTime", "SettlingBandAbsolute"),
                ("target == Reference", "DisturbanceAbsolute", "Base"), ("yRef stepped with r", "SetpointStepWithReference", "DisturbanceWithOffset"), ("computeMargin", "Base", "NoMargin")):
    s.decide("early decision" if d.startswith("metric") else "window and base", d, C(a), C(b))

s = Suite(CO, "StepResponse", "Requirements.ControlResponse.StepResponse.StepResponse", GEO)


def resp(u, r, vals, ints, d=None, on=(1, 5), dist=((0, False),)):
    A = "time > 5.02" if on[1] == 5 else f"time > {on[1]} + 0.02"
    m = dict(u=R("u_.y"), r=R("r_.y"), samplePeriod=R("0.01"), T_window=4, band=fr("0.05"))
    m.update(d or {})
    return [stim("u_", u, "The response"), stim("r_", r, "The stepping signal"),
            Comp("Requirements.ControlResponse.StepResponse.StepResponse", "dut", m, "Block under test", 1),
            *[const(k + "Check", "dut." + k, v, "0.02", A) for k, v in vals.items()],
            *[Comp(CI, k + "Check", {"actual": R("dut." + k), **tl("I", *v)}, f"Output {k}", 2) for k, v in ints.items()],
            Comp(CB, "activeCheck", {"actual": R("dut.active"), **tl("B", (0, False), (on[0], True), (on[1], False))}, "The window", 2),
            Comp(CB, "disturbanceCheck", {"actual": R("dut.disturbance"), **tl("B", *dist)}, "Only r stepped", 2)]


V = dict(y0=0, yInf=1, deltaY=1, overshoot="0.4", undershoot="0.2", tPeak="2.4", tLevel1="1.4", tHalf="1.666667", tLevel2="1.933333", riseTime="0.533333",
         delayTime="0.666667", settlingTime="2.8", error=0, a1="0.4", a2="0.2", a3="0.1", zeta=ZETA, decayRatio="0.25")
N = dict(nSteps=[(0, 0), (1, 1)], nExtrema=[(0, 0), ("2.9", 1), ("3.5", 2), (5, 3)])      # segments end at 2.933 and 3.467
s.model("Base", "Every metric of an oscillating response", "all metrics in one window", resp(RESP, ONE, V, N), 6)
neg = PWL(*[(a, -b, -c) for a, b, c in RESP.seg])
s.variant("Negative", "The mirrored response to a step of -1", P1 + "<code>Base</code> for the sign of the change: the same metrics, the levels mirrored",
          resp(neg, PWL((0, 0), (1, -1)), {**V, "yInf": -1, "deltaY": -1}, N), 6)
s.variant("OneExtremum", "One extremum of 0.4 only: the damping ratio follows from the overshoot", P1 + "<code>Base</code> for <code>nExtrema &gt;= 2</code>",
          resp(poly((1, 0), (2, 1), ("2.4", "1.4"), ("2.8", 1)), ONE, {**V, "undershoot": 0, "tLevel1": "1.1", "tHalf": "1.5", "tLevel2": "1.9", "riseTime": "0.8",
               "delayTime": "0.5", "settlingTime": "1.75", "a2": 0, "a3": 0, "zeta": repr(-math.log(.4) / math.sqrt(math.pi**2 + math.log(.4)**2)), "decayRatio": 0},
               dict(N, nExtrema=[(0, 0), (5, 1)])), 6)
s.variant("Monotone", "No extremum: the damping ratio is 1", P1 + "<code>OneExtremum</code> for <code>nExtrema == 1</code>",
          resp(poly((1, 0), (2, 1)), ONE, {**V, "overshoot": 0, "undershoot": 0, "tPeak": 1, "tLevel1": "1.1", "tHalf": "1.5", "tLevel2": "1.9", "riseTime": "0.8",
               "delayTime": "0.5", "settlingTime": "0.95", "a1": 0, "a2": 0, "a3": 0, "zeta": 1, "decayRatio": 0}, dict(N, nExtrema=[(0, 0)])), 6)
s.variant("Levels", "Levels of 25 % and 75 %, absolute band of 0.15", P1 + "<code>Base</code> for the levels and <code>bandIsFraction</code>",
          resp(RESP, ONE, {**V, "tLevel1": "1.5", "tLevel2": "1.833333", "riseTime": "0.333333", "settlingTime": "2.266667"}, N,
               dict(level1=fr("0.25"), level2=fr("0.75"), band=fr("0.15"), bandIsFraction=False)), 6)
FLAT = {**V, "overshoot": 0, "undershoot": 0, "a1": 0, "a2": 0, "a3": 0, "zeta": 1, "decayRatio": 0}
s.variant("RestsOnLevel", "The response rests exactly on the lower level, 25 %, before it goes on", P1 + "<code>Levels</code> for <code>u &gt;= level1</code>: the level counts as reached at the start of the rest",
          resp(PWL((0, 0), ("1.5", "0.25"), (2, "0.25", "0.75"), (3, 1)), ONE, {**FLAT, "tPeak": 1, "tLevel1": "1.5", "tHalf": "2.333333", "tLevel2": "2.666667", "riseTime": "1.166667",
               "delayTime": "1.333333", "settlingTime": "1.933333"}, dict(N, nExtrema=[(0, 0)]), dict(level1=fr("0.25"), level2=fr("0.75"))), 6)
s.variant("CoarseSamples", "A ramp sampled every 0.4 s: every instant lies between two samples and is interpolated", P1 + "<code>Monotone</code>: without the interpolation an instant would be 0.1 s to 0.3 s late",
          resp(PWL((0, 0), ("1.4", 0, "0.2"), ("6.4", 1)), PWL((0, 0), ("1.3", 1)), {**FLAT, "tPeak": "1.4", "tLevel1": "1.9", "tHalf": "3.9", "tLevel2": "5.9", "riseTime": "4",
               "delayTime": "2.5", "settlingTime": "4.75"}, dict(nSteps=[(0, 0), ("1.4", 1)], nExtrema=[(0, 0)]), dict(samplePeriod=fr("0.4"), T_window=fr("5.5")), on=("1.4", "7")), 8)
s.variant("StronglyDamped", "The second extremum is a quarter of the first: damping ratio 0.40", P1 + "<code>Base</code>: at 0.22 a wrong term in the formula stays within the tolerance",
          resp(poly((1, 0), ("1.2", "-0.2"), (2, 1), ("2.4", "1.4"), ("3.2", "0.9"), ("3.6", "1.1"), (4, 1)), ONE, {**V, "a2": "0.1", "zeta": repr(z(4.0))},
               dict(N, nExtrema=[(0, 0), (3, 1), ("3.4", 2), (5, 3)])), 6)
s.variant("DisturbanceWithRipple", "A disturbance of 1 against a constant reference, then a ripple of half the smallest peak that counts", P1 + "<code>OneExtremum</code> for <code>e &lt; -peakFraction*base</code>: "
          "the peak stays the only extremum, counted when the window closes; the base is the largest deviation, because the target does not change",
          resp(poly((1, 1), (2, 2), (3, 1), ("3.1", "0.9995"), ("3.2", "1.0005"), ("3.3", 1)), ONE, {**FLAT, "y0": 1, "deltaY": 0, "overshoot": 1, "tPeak": 2, "tLevel1": 1, "tHalf": 1, "tLevel2": 1,
               "riseTime": 0, "delayTime": 0, "settlingTime": "1.85", "a1": 1}, dict(N, nExtrema=[(0, 0), (5, 1)]), dict(target=R(ST + "Reference"), yRef=1, band=fr("0.15"), bandIsFraction=False), dist=((0, False), (1, True))), 6)
s.variant("DisturbanceWithOffset", "A load moves the response of a P loop from 0.8 to 0.4 while its reference stays at 1", P1 + "<code>DisturbanceWithRipple</code> for the change <code>deltaY</code> of 0.2: the overshoot is the peak deviation of 0.6",
          resp(poly((1, "0.8"), ("1.8", "0.4")), ONE, {**FLAT, "y0": "0.8", "deltaY": "0.2", "overshoot": "0.6", "undershoot": "0.4", "tPeak": "1.8", "tLevel1": -1, "tHalf": -1, "tLevel2": -1,
               "riseTime": 0, "delayTime": 4, "settlingTime": 4, "error": "0.6"}, dict(N, nExtrema=[(0, 0)]), dict(target=R(ST + "Reference"), yRef=1), dist=((0, False), (1, True))), 6)
for name, u, d in (("FallsAtOnce", FALLS, "falls by 0.6 at the very step and turns"), ("RisesAtOnce", flip(FALLS), "rises by 0.6 at the very step and turns"),
                   ("FallsAtOnceAndRests", FALLS_RESTS, "falls by 0.6 at the very step and rests"), ("RisesAtOnceAndRests", flip(FALLS_RESTS), "rises by 0.6 at the very step and rests")):
    s.variant(name, f"The response to a disturbance {d}, then it swings about its reference", P1 + f"<code>{name.replace('Falls', 'X').replace('Rises', 'Falls').replace('X', 'Rises')}</code>, its mirror image: the same metrics, and the first extremum is the one at the step",
              resp(u, ONE, dict(y0=1, yInf=1, deltaY=0, overshoot="0.6", undershoot="0.3", tPeak=1, tLevel1=1, tHalf=1, tLevel2=1, riseTime=0, delayTime=0, settlingTime="1.833333", error=0, a1="0.6", a2="0.3", a3="0.05", zeta=repr(z(2.0)),
                                decayRatio=repr(1/12)), dict(N, nExtrema=[(0, 0), (2, 1), (3, 2), (5, 3)]), dict(target=R(ST + "Reference"), yRef=1, band=fr("0.1"), bandIsFraction=False), dist=((0, False), (1, True))), 6)
# instants at the very sample of a step, and a reference that moves later
s.variant("CoarseJump", "A response that jumps to its target with the step, sampled every 0.4 s", P1 + "<code>CoarseSamples</code> for the sample of the step: a level passed there counts from that sample on, it is not interpolated",
          resp(PWL((0, 0), ("1.3", 1)), PWL((0, 0), ("1.3", 1)), {**FLAT, "tPeak": "1.4", "tLevel1": "1.4", "tHalf": "1.4", "tLevel2": "1.4", "riseTime": 0, "delayTime": 0, "settlingTime": 0},
               dict(nSteps=[(0, 0), ("1.4", 1)], nExtrema=[(0, 0)]), dict(samplePeriod=fr("0.4"), T_window=fr("5.5")), on=("1.4", "7")), 8)
for lvl, name, t1, th, t2, ts in (("0.25", "ReferenceMeetsLevel1", "2", "3.333333", "3.666667", "2.933333"), ("0.5", "ReferenceMeetsHalf", "2", "2", "3.5", "2.9"), ("0.75", "ReferenceMeetsLevel2", "2", "2", "2", "2.8")):
    s.variant(name, f"The reference moves from 3.5 to 1 at 2 s, while the response rests at {lvl}", P1 + "<code>Levels</code>: levels that the reference brings to the response, one of them exactly, count from that sample on",
              resp(PWL((0, 0), (1, 0, 2 * fr(lvl)), ("1.5", lvl), (3, lvl, 1 - fr(lvl)), (4, 1)), ONE, {**FLAT, "tPeak": 1, "tLevel1": t1, "tHalf": th, "tLevel2": t2, "riseTime": repr(float(t2) - 2), "delayTime": repr(float(th) - 1),
                   "settlingTime": ts}, dict(N, nExtrema=[(0, 0)]), dict(level1=fr("0.25"), level2=fr("0.75"), target=R(ST + "Reference"), yRef=R("if time < 1 then 0 elseif time < 2 then 3.5 else 1"))), 6)
TURN = dict(y0=1, yInf=1, deltaY=0, overshoot="0.6", tLevel1=1, tHalf=1, tLevel2=1, riseTime=0, delayTime=0, error=0)
for name, u, d, n, v in (("Growing", GROWS, "by 0.3 and then by 0.6 to the other side", [(0, 0), (2, 1), (5, 2)], dict(undershoot="0.3", tPeak=3, settlingTime="2.833333", a1="0.3", a2="0.6", a3=0, zeta=repr(z(0.5)), decayRatio=0)),
                         ("WrongWayFirst", WRONG_WAY, "by 0.2 the wrong way, then by 0.6 and by 0.3", [(0, 0), (2, 1), (4, 2), (5, 3)], dict(undershoot="0.3", tPeak=3, settlingTime="3.666667", a1="0.2", a2="0.6", a3="0.3", zeta=repr(z(1/3)), decayRatio="1.5")),
                         ("Kicked", KICKED, "by 0.3, rests there and jumps to 0.6 on the other side between two samples", [(0, 0), (2, 1), (5, 2)], dict(undershoot="0.3", tPeak=2, settlingTime="1.833333", a1="0.3", a2="0.6", a3=0, zeta=repr(z(0.5)), decayRatio=0))):
    for side, w in (("Down", u), ("Up", flip(u))):
        s.variant(name + side, f"After a disturbance the response swings {d}; the first swing is {side.lower()}wards", P1 + f"<code>{name}{'Up' if side == 'Down' else 'Down'}</code>, its mirror image, and with <code>FallsAtOnce</code> for the side of the "
                  "largest deviation: it changes during the run, and a swing stays one extremum",
                  resp(w, ONE, {**TURN, **v}, dict(N, nExtrema=n), dict(target=R(ST + "Reference"), yRef=1, band=fr("0.1"), bandIsFraction=False), dist=((0, False), (1, True))), 6)
for side, w, v, goal in (("Down", PWL((0, "0.8"), (1, "0.8", -1), (2, "-0.2", 1), ("3.5", "1.3", "-0.6"), (4, 1)), dict(y0="0.8", yInf=1, deltaY="0.2"), 1),
                         ("Up", PWL((0, "1.2"), (1, "1.2", 1), (2, "2.2", -1), ("3.5", "0.7", "0.6"), (4, 1)), dict(y0="1.2", yInf=1, deltaY="-0.2"), 1)):
    s.variant("PushedAway" + side, f"The response rests 0.2 from its reference; a disturbance pushes it {side.lower()} to 1.2 from it, and it returns past it by 0.3", P1 + f"<code>PushedAway{'Up' if side == 'Down' else 'Down'}</code>, its mirror image, and with "
              "<code>DisturbanceWithOffset</code> for a deviation of four times the one before: the swing away is the first extremum, and the levels are reached only on the way back",
              resp(w, ONE, {**v, "overshoot": "1.2", "undershoot": "0.5", "tPeak": 2, "tLevel1": "3.02", "tHalf": "3.1", "tLevel2": "3.18", "riseTime": "0.16", "delayTime": "2.1", "settlingTime": "2.833333", "error": 0, "a1": "1.2", "a2": "0.3", "a3": 0,
                            "zeta": repr(z(4.0)), "decayRatio": 0}, dict(N, nExtrema=[(0, 0), ("3.2", 1), (5, 2)]), dict(target=R(ST + "Reference"), yRef=goal, band=fr("0.1"), bandIsFraction=False), dist=((0, False), (1, True))), 6)
EQUAL = PWL((0, "0.75"), (1, 0), (2, 2), (3, 1))
for side, w, y0 in (("Down", EQUAL, "0.75"), ("Up", flip(EQUAL), "1.25")):
    s.variant("EqualDeviations" + side, f"The response rests 0.25 from its reference; a disturbance takes it first {side.lower()} to exactly 1 from it, then to exactly 1 on the other side", P1 + f"<code>EqualDeviations{'Up' if side == 'Down' else 'Down'}</code>, its mirror "
              "image, and with <code>GrowingDown</code> for two deviations of the same size: the later one gives the side, so the undershoot is 0.75 and not 1.25; the levels are reached with the second one",
              resp(w, ONE, {**TURN, "y0": y0, "deltaY": repr(1 - float(y0)), "overshoot": 1, "undershoot": "0.75", "tPeak": 1, "tLevel1": 2, "tHalf": 2, "tLevel2": 2, "delayTime": 1, "settlingTime": 2, "a1": 1, "a2": 1, "a3": 0, "zeta": 0, "decayRatio": 0}, dict(N, nExtrema=[(0, 0), (2, 1), (5, 2)]),
                   dict(target=R(ST + "Reference"), yRef=1, band=fr("0.1"), bandIsFraction=False), dist=((0, False), (1, True))), 6)
for side, u, y0, at in (("FallsFromBelow", FALLS, "0.999", 2), ("FallsFromAbove", FALLS, "1.001", 1), ("RisesFromAbove", flip(FALLS), "1.001", 2), ("RisesFromBelow", flip(FALLS), "0.999", 1)):
    mirror = side.replace("Falls", "X").replace("Rises", "Falls").replace("X", "Rises").replace("Below", "Y").replace("Above", "Below").replace("Y", "Above")
    s.variant("AlmostAtRest" + side, f"The response rests 0.001 {side[9:].lower()} its reference, and a disturbance takes it 0.6 {'down' if side[0] == 'F' else 'up'} at the very step: {'away from' if at == 2 else 'across'} the reference, so the levels are reached "
              + ("on the way back" if at == 2 else "there"), P1 + f"<code>AlmostAtRest{mirror}</code>, its mirror image, and with <code>{side[:5]}AtOnce</code>, which starts at rest: a small offset does not change the extrema, and it makes the delay time longer or leaves it",
              resp(PWL((0, y0), *u.seg[1:]), ONE, dict(y0=y0, yInf=1, deltaY=repr(round(1 - float(y0), 3)), overshoot="0.6", undershoot="0.3", tPeak=1, tLevel1=at, tHalf=at, tLevel2=at, riseTime=0, delayTime=at - 1, settlingTime="1.833333",
                   error=0, a1="0.6", a2="0.3", a3="0.05", zeta=repr(z(2.0)), decayRatio=repr(1/12)), dict(N, nExtrema=[(0, 0), (2, 1), (3, 2), (5, 3)]),
                   dict(target=R(ST + "Reference"), yRef=1, band=fr("0.1"), bandIsFraction=False), dist=((0, False), (1, True))), 6)
s.decide("disturbance", "the reference did not step", C("DisturbanceWithOffset"), C("SetpointStep"))
s.variant("SetpointStep", "The setpoint is the reference and steps with r", P1 + "<code>DisturbanceWithOffset</code> for the change of the reference: the same metrics as in <code>Base</code>",
          resp(RESP, ONE, V, N, dict(target=R(ST + "Reference"), yRef=R("r_.y"))), 6)
s.decide("damping ratio", "nExtrema >= 2", C("Base"), C("OneExtremum"))
s.decide("damping ratio", "nExtrema == 1", C("OneExtremum"), C("Monotone"))
s.decide("orientation", "deltaY > 0", C("Base"), C("Negative"))
s.decide("band", "bandIsFraction", C("Base"), C("Levels"))

# ---- Disturbance rejection ------------------------------------------------------------------------------------------
DR = "Requirements.ControlResponse.DisturbanceRejection."
DM = "Requirements.Types.DisturbanceMetric."
# reference 1: falls to 0.2 at 1.4 s, passes 1 at 2.2 s, returns past it to 1.3 at 2.5 s, rests at 0.98 from 3.2 s on.
# |e| <= 0.1 holds from 2.1 s to 2.3 s and from 2.9 s on
DIP = poly((1, 1), ("1.4", "0.2"), ("2.2", 1), ("2.5", "1.3"), ("3.1", 1), ("3.2", "0.98"))
LOADS = PWL((0, 0), (1, 2), (6, 3))
GEOD = ("Referent: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests "
        "0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025.")
s = Suite(CO, "DisturbanceResponseCheck", DR + "DisturbanceResponseCheck", GEOD + " The second disturbance at 6 s gets no response.")


def rej(metric, bound, u=DIP, d=LOADS, yref=1, **par):
    m = dict(u=R("u_.y"), yRef=yref if isinstance(yref, R) else R(lit(fr(yref))), d=R("d_.y"), metric=R(DM + metric), bound=bound, T_window=4, band=fr("0.1"), threshold=fr("0.5"), samplePeriod=R("0.01"))
    m.update(par)
    return [stim("u_", u, "The response"), stim("d_", d, "The disturbance"), Comp(DR + "DisturbanceResponseCheck", "dut", m, "Block under test", 1)]


def rejection(name, desc, role, comps, ycheck, vals=(), stop=11, more=(), scale=1, **kw):
    """vals: (from, to, value, margin) of the metric after a window."""
    c = [*comps, Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", *ycheck)}, "The verdict against its definition", 2)]
    for i, (a, b, v, m) in enumerate(vals, 1):
        on = f"time > {a} + 0.02 and time < {b}"
        c += [const(f"value{i}", "dut.value", repr(float(v)), "0.025", on), const(f"margin{i}", "dut.margin", repr(float(m)), repr(0.025 / scale), on)]
    s.model(name, desc, role, [*c, *more], stop, **kw)


def W2(*first, second=(10, 3)):
    """Undefined, Undecided from the first disturbance, the decision; the same after the second disturbance."""
    return [(0, 4), (1, 2), first, (6, 2), second]


rejection("Base", "The peak deviation of 0.8 keeps its bound of 1", "decided when the window closes", rej("PeakDeviation", 1), W2(5, 3), [(5, 6, "0.8", "0.2"), (10, 12, "0.02", "0.98")])
rejection("PeakExceeded", "The peak deviation of 0.8 exceeds its bound of 0.6", P1 + "<code>Base</code>: Violated as soon as 0.6 is passed; the margin follows the peak after that",
          rej("PeakDeviation", fr("0.6")), W2("1.3", 1), [(5, 6, "0.8", "-0.2"), (10, 12, "0.02", "0.58")])
rejection("RecoveryTime", "Recovered to within 0.1 after 1.9 s, bound 2.5 s", P1 + "<code>RecoveryTimeExceeded</code>: decided only at the close, because the response must stay in the band",
          rej("RecoveryTime", fr("2.5")), W2(5, 3), [(5, 6, "1.9", "0.6"), (10, 12, 0, "2.5")])
rejection("RecoveryTimeExceeded", "Recovered to within 0.1 after 1.9 s, bound 1.5 s", P1 + "<code>RecoveryTime</code>: Violated when the response is outside of the band after the bound",
          rej("RecoveryTime", fr("1.5")), W2("2.5", 1), [(5, 6, "1.9", "-0.4"), (10, 12, 0, "1.5")])
rejection("RecoveryLeavesAgain", "In the band at the bound of 1.2 s, but outside again from 1.3 s on", P1 + "<code>RecoveryTimeExceeded</code> for the state at the bound: a response that passes through the band has not recovered",
          rej("RecoveryTime", fr("1.2")), W2("2.3", 1), [(5, 6, "1.9", "-0.7")])
rejection("RecoveryNever", "The response stays 0.5 away, and the window closes before the bound of 5 s has passed", P1 + "<code>RecoveryTime</code> for the band at the close: Violated with margin -bound, although the running value is below the bound",
          rej("RecoveryTime", 5, poly((1, 1), ("1.5", "0.5")), PWL((0, 0), (1, 2))), [(0, 4), (1, 2), (5, 1)], [(5, 12, 4, -5)], 7)
rejection("ResidualDeviation", "The residual deviation of 0.02 keeps its bound of 0.05", P1 + "<code>ResidualDeviationExceeded</code>: a larger deviation before the close decides nothing",
          rej("ResidualDeviation", fr("0.05")), W2(5, 3), [(5, 6, "0.02", "0.03"), (10, 12, "0.02", "0.03")])
rejection("ResidualDeviationExceeded", "The response rests 0.2 away, bound 0.05", P1 + "<code>ResidualDeviation</code>: Violated at the close",
          rej("ResidualDeviation", fr("0.05"), poly((1, 1), ("1.4", "0.2"), (2, "0.8")), PWL((0, 0), (1, 2))), [(0, 4), (1, 2), (5, 1)], [(5, 12, "0.2", "-0.15")], 7)
rejection("ReturnOvershoot", "The response returns past the reference by 0.3, bound 0.4", P1 + "<code>ReturnOvershootExceeded</code>: the first excursion of 0.8 does not count",
          rej("ReturnOvershoot", fr("0.4")), W2(5, 3), [(5, 6, "0.3", "0.1"), (10, 12, 0, "0.4")])
rejection("ReturnOvershootExceeded", "The response returns past the reference by 0.3, bound 0.2", P1 + "<code>ReturnOvershoot</code>: Violated as soon as 0.2 is passed",
          rej("ReturnOvershoot", fr("0.2")), W2("2.4", 1), [(5, 6, "0.3", "-0.1"), (10, 12, 0, "0.2")])
rejection("Scale", "Margin in units of a scale of 10", P1 + "<code>Base</code>: the margin is a tenth", rej("PeakDeviation", 1, scale=10), W2(5, 3), [(5, 6, "0.8", "0.02")], scale=10)
rejection("NoMargin", "No margin output", P1 + "<code>Base</code> for <code>computeMargin</code>", rej("PeakDeviation", 1, computeMargin=False), W2(5, 3),
          decl="  Requirements.Interfaces.MarginOutput margin \"Must have no other equation\";", eq="  connect(dut.margin, margin);\n  margin = 0;\n")
rejection("BelowThreshold", "Steps of 2 and 1 with a threshold of 1.5: the second is no disturbance", P1 + "<code>Base</code> for <code>threshold</code>: the decision of the first window stays",
          rej("PeakDeviation", 1, threshold=fr("1.5")), [(0, 4), (1, 2), (5, 3)], [(5, 11, "0.8", "0.2")])
rejection("AtThreshold", "Steps of 2 and 1 with a threshold of 1: a step of exactly the threshold counts", P1 + "<code>BelowThreshold</code> for the threshold itself", rej("PeakDeviation", 1, threshold=1), W2(5, 3))
rejection("MovingReference", "The reference rises by 0.1 per second and the response with it", P1 + "<code>Base</code>: the deviation counts from the current reference, so nothing changes",
          rej("PeakDeviation", 1, u=PWL(*[(a, b + fr("0.1") * a, c + fr("0.1")) for a, b, c in DIP.seg]), yref=R("1 + 0.1*time")), W2(5, 3), [(5, 6, "0.8", "0.2"), (10, 12, "0.02", "0.98")])
rejection("OutsideAtStart", "A P loop (gain 4) rests at 0.8 for the reference 1; a load of 2 takes it to 0.4", P1 + "<code>Base</code> for the band at the start: judged, and flagged",
          rej("PeakDeviation", fr("0.25"), poly((1, "0.8"), ("1.8", "0.4")), PWL((0, 0), (1, 2))), [(0, 4), (1, 2), ("1.1", 1)], [(5, 12, "0.6", "-0.35")], 7,
          [Comp(CB, "startCheck", {"actual": R("dut.outsideAtStart"), **tl("B", (0, False), (1, True))}, "The flag", 2)])
rejection("RunEndsEarly", "The run ends inside the window", P1 + "<code>Base</code> for the end of the window: Undecided, so the requirement is untested", rej("PeakDeviation", 1), [(0, 4), (1, 2)], stop=4)
rejection("ViolatedBeforeEnd", "The run ends inside the window after the bound was exceeded", P1 + "<code>RunEndsEarly</code>: a violation already proven stands", rej("PeakDeviation", fr("0.6")), [(0, 4), (1, 2), ("1.3", 1)], stop=4)
NOD = PWL((0, 0))


def rejev(name, desc, role, ev, ycheck, vals=(), **kw):
    c = rej("PeakDeviation", 1, d=NOD, useEvent=True, event=R("event_.y"))
    del c[2].mods["d"], c[2].mods["threshold"]
    rejection(name, desc, role, [c[0], stim("event_", ev, "The event"), c[2]], ycheck, vals, **kw)


rejev("Event", "The rising edge of a Boolean starts the window; its falling edge at 2 s does not", P1 + "<code>Base</code> for <code>useEvent</code>: the same verdict without a step, and no threshold is asked for", Bool(0, 1, 2, 6), W2(5, 3), [(5, 6, "0.8", "0.2"), (10, 12, "0.02", "0.98")])
rejev("ShortEvent", "The Boolean is true for 1 ms, between two samples", P1 + "<code>Event</code>: an event shorter than the sampling period is not missed", Bool(0, "1.001", "1.002"), [(0, 4), (1, 2), (5, 3)], [(5, 11, "0.8", "0.2")])
rejev("EventFromStart", "The Boolean is true from the start and becomes true again at 6 s", P1 + "<code>Event</code> for the edge: a Boolean that is true at the start is no event", Bool(1, 3, 6), [(0, 4), (6, 2), (10, 3)], [(10, 12, "0.02", "0.98")])
# the next disturbance closes the window: its decision lasts one sample and is counted
CUT = "yCheck.passed and nSatisfied == %d and nViolated == %d"
cutd = lambda a, *more: PWL((0, 0), (1, 1), *[(x, i + 2) for i, x in enumerate((a, *more))])
rejection("CutShort", "The next disturbance comes at 2 s, before the response is back in the band", P1 + "<code>CutShortRecovered</code> for the band at the next disturbance: Violated, although the bound of 3 s has not passed",
          rej("RecoveryTime", 3, d=cutd(2)), [(0, 4), (1, 2), (6, 3)], stop=7, decl=seen, eq=SEQ, passed=CUT % (1, 1))
rejection("CutShortRecovered", "The next disturbance comes at 2.2 s, with the response in the band", P1 + "<code>CutShort</code>: Satisfied with what was seen until then", rej("RecoveryTime", 3, d=cutd("2.2")),
          [(0, 4), (1, 2), ("6.2", 3)], stop=7, decl=seen, eq=SEQ, passed=CUT % (2, 0))
rejection("CutShortPeak", "As CutShort, with the peak deviation bounded", P1 + "<code>CutShort</code> for the metric: the band matters for the recovery time only", rej("PeakDeviation", 1, d=cutd(2)), [(0, 4), (1, 2), (6, 3)], stop=7,
          decl=seen, eq=SEQ, passed=CUT % (2, 0))
# one sample per second, values exactly on the bound; the disturbance is seen at 1.5 s
SLOWD = dict(samplePeriod=1, T_window=8)
D1 = PWL((0, 0), (1, 1))
rejection("PeakAtBound", "The deviation is exactly the bound at 2.5 s and beyond it at 3.5 s", P1 + "<code>PeakExceeded</code> for <code>value &gt; bound</code>: a value on the bound decides nothing yet",
          rej("PeakDeviation", fr("0.5"), PWL((0, 1), (2, "0.5"), (3, 0)), D1, **SLOWD), [(0, 4), ("1.5", 2), ("3.5", 1)])
rejection("PeakEqualsBound", "The deviation is exactly the bound to the end of the window", P1 + "<code>PeakAtBound</code> at the close: the bound itself is allowed", rej("PeakDeviation", fr("0.5"), PWL((0, 1), (2, "0.5")), D1, **SLOWD),
          [(0, 4), ("1.5", 2), ("9.5", 3)])
rejection("PeakAtClose", "The bound is passed only at the sample that closes the window", P1 + "<code>PeakEqualsBound</code>: the last sample of the window counts", rej("PeakDeviation", fr("0.5"), PWL((0, 1), (2, "0.5"), (9, "0.25")), D1, **SLOWD),
          [(0, 4), ("1.5", 2), ("9.5", 1)], [("9.5", 12, "0.75", "-0.25")], stop=12)
rejection("ResidualAtClose", "The deviation grows beyond the bound only at the sample that closes the window", P1 + "<code>PeakAtClose</code> for the metric: the residual deviation is the one at that sample",
          rej("ResidualDeviation", fr("0.5"), PWL((0, 1), (2, "0.5"), (9, "0.25")), D1, **SLOWD), [(0, 4), ("1.5", 2), ("9.5", 1)], [("9.5", 12, "0.75", "-0.25")], stop=12)
rejection("ReturnAtClose", "The response passes the reference only at the sample that closes the window", P1 + "<code>PeakAtClose</code> for the metric", rej("ReturnOvershoot", fr("0.125"), PWL((0, 1), (2, "0.5"), (9, "1.25")), D1, **SLOWD),
          [(0, 4), ("1.5", 2), ("9.5", 1)], [("9.5", 12, "0.25", "-0.125")], stop=12)
rejection("LeavesBandAtClose", "The response leaves the band only at the sample that closes the window", P1 + "<code>OnBandEdge</code> for the band at the close: Violated, although the bound is longer than the window",
          rej("RecoveryTime", 9, PWL((0, 1), (9, "0.5")), D1, **SLOWD), [(0, 4), ("1.5", 2), ("9.5", 1)], [("9.5", 12, 8, -9)], stop=12)
rejection("OnBandEdge", "The response rests exactly on the edge of its band", P1 + "<code>RecoveryNever</code> for <code>|e| &lt;= band</code>: the edge belongs to the band", rej("RecoveryTime", 3, PWL((0, 1), (2, "0.5"), (3, "0.75")), D1, band=fr("0.25"), **SLOWD),
          [(0, 4), ("1.5", 2), ("9.5", 3)])
rejection("RecoveryAtBound", "Outside at the sample exactly 2 s after the disturbance, on the reference one sample later", P1 + "<code>OnBandEdge</code>: the crossing lies between the samples, 2.8 s after the disturbance and beyond the bound of 2 s",
          rej("RecoveryTime", 2, PWL((0, 1), (2, "0.5"), (4, 1)), D1, **SLOWD), [(0, 4), ("1.5", 2), ("4.5", 1)])
rejection("BoundIsWindow", "The bound is the window itself, and the response is outside of the band to the end", P1 + "<code>RecoveryNever</code> for a running value on the bound: Violated all the same",
          rej("RecoveryTime", 8, PWL((0, 1), (2, "0.5")), D1, **SLOWD), [(0, 4), ("1.5", 2), ("9.5", 1)], [("9.5", 12, 8, -8)], stop=12)
rejection("DisturbanceEverySample", "Two disturbances at two samples in a row", P1 + "<code>CutShort</code>: each window gets its own decision, the second at the sample after the one that closed the first", rej("PeakDeviation", fr("0.5"), PWL((0, 1), (2, 0)), PWL((0, 0), (1, 1), (2, 2)), **SLOWD),
          [(0, 4), ("1.5", 2), ("2.5", 3), ("3.5", 1)], stop=12)
for d, a, b in (("value > bound, peak", "PeakExceeded", "Base"), ("value > bound, recovery", "RecoveryTimeExceeded", "RecoveryTime"), ("value > bound, return", "ReturnOvershootExceeded", "ReturnOvershoot"),
                ("decided before the close", "PeakExceeded", "ResidualDeviationExceeded"), ("outside of the band at the close", "RecoveryNever", "RecoveryTime"), ("closed by the next disturbance", "CutShort", "RecoveryTime"),
                ("metric == RecoveryTime", "CutShort", "CutShortPeak"), ("|change of d| >= threshold", "AtThreshold", "BelowThreshold"), ("useEvent", "Event", "Base"), ("outside at the start", "OutsideAtStart", "Base"),
                ("computeMargin", "Base", "NoMargin")):
    s.decide("window and decision", d, C(a), C(b))

s = Suite(CO, "DisturbanceResponse", DR + "DisturbanceResponse", GEOD)


def dresp(vals, flags=None, u=DIP, d=PWL((0, 0), (1, 2)), on=(1, 5), run=(), **par):
    m = dict(u=R("u_.y"), yRef=R("1"), d=R("d_.y"), T_window=4, band=fr("0.1"), threshold=fr("0.5"), samplePeriod=R("0.01"))
    m.update(par)
    f = dict(nEvents=[(0, 0), (1, 1)], active=[(0, False), (on[0], True), (on[1], False)], outsideAtStart=[(0, False)], cutShort=[(0, False)])
    f.update(flags or {})
    return [stim("u_", u, "The response"), stim("d_", d, "The disturbance"), Comp(DR + "DisturbanceResponse", "dut", m, "Block under test", 1),
            *[const(k + "Check", "dut." + k, v, "0.025", f"time > {on[1]} + 0.02") for k, v in vals.items()],
            *[const("during" + k[0].upper() + k[1:], "dut." + k, v, "0.025", f"time > {a} and time < {b}", f"Running value of {k}") for k, a, b, v in run],
            *[Comp(CI if k == "nEvents" else CB, k + "Check", {"actual": R("dut." + k), **tl("I" if k == "nEvents" else "B", *v)}, f"Output {k}", 2) for k, v in f.items()]]


VD = dict(peakDeviation="0.8", recoveryTime="1.9", residualDeviation="0.02", returnOvershoot="0.3", peakPerUnit="0.4", stepSize=2, deviation="-0.02", tEvent=1)
RUN = [("peakDeviation", "1.42", "5", "0.8"), ("recoveryTime", "2.0", "2.1", "1.05"), ("residualDeviation", "2.62", "2.68", "0.225"), ("returnOvershoot", "2.42", "2.48", "0.25")]
s.model("Base", "Every metric of a response that dips, returns past its reference and settles", "all metrics in one window; each also at one instant while the window is open", dresp(VD, run=RUN), 6)
s.variant("Negative", "The mirrored response to a step of -2", P1 + "<code>Base</code> for the side of the first excursion: the same metrics",
          dresp({**VD, "stepSize": -2, "deviation": "0.02"}, u=PWL(*[(a, 2 - b, -c) for a, b, c in DIP.seg]), d=PWL((0, 0), (1, -2)), run=RUN), 6)
s.variant("InBand", "The response stays within the band", P1 + "<code>Base</code> for the first excursion: no side is known, so there is no return overshoot, and the recovery time is 0",
          dresp({**VD, "peakDeviation": "0.05", "recoveryTime": 0, "residualDeviation": 0, "returnOvershoot": 0, "peakPerUnit": "0.025", "deviation": 0}, u=poly((1, 1), ("1.4", "0.95"), ("1.8", 1), ("2.2", "1.05"), ("2.6", 1)),
                run=[("peakDeviation", "1.42", "5", "0.05"), ("recoveryTime", "2.0", "2.1", 0), ("residualDeviation", "2.22", "2.28", "0.044"), ("returnOvershoot", "2.42", "2.48", 0)]), 6)
s.variant("OutsideAtStart", "The response rests 0.2 below its reference, falls to 0.4 and passes the reference on its return", P1 + "<code>Base</code> for the band before the disturbance: the side of the first excursion is the one at the start",
          dresp({**VD, "peakDeviation": "0.6", "recoveryTime": "2.5", "residualDeviation": 0, "returnOvershoot": "0.2", "peakPerUnit": "0.3", "deviation": 0}, dict(outsideAtStart=[(0, False), (1, True)]),
                u=poly((1, "0.8"), ("1.4", "0.4"), (2, 1), (3, "1.2"), (4, 1)),
                run=[("peakDeviation", "1.42", "5", "0.6"), ("recoveryTime", "1.8", "1.9", "0.85"), ("residualDeviation", "3.02", "3.08", "0.19"), ("returnOvershoot", "2.42", "2.48", "0.09")]), 6)
for name, side, u in (("FallsAtOnce", "falls", FALLS), ("RisesAtOnce", "rises", flip(FALLS))):
    s.variant(name, f"The response {side} by 0.6 at the very step of the disturbance, then it swings about its reference", P1 + f"<code>{'RisesAtOnce' if side == 'falls' else 'FallsAtOnce'}</code>, its mirror image: the first excursion is the one at the step",
              dresp({**VD, "peakDeviation": "0.6", "recoveryTime": "1.833333", "residualDeviation": 0, "returnOvershoot": "0.3", "peakPerUnit": "0.3", "deviation": 0}, u=u,
                    run=[("peakDeviation", "1.05", "5", "0.6"), ("recoveryTime", "1.9", "2.1", "0.833333"), ("residualDeviation", "2.62", "2.68", "0.21"), ("returnOvershoot", "2.42", "2.48", "0.27")]), 6)
s.variant("CoarseSamples", "A return along a straight line, sampled every 0.4 s: the edge of the band lies between two samples", P1 + "<code>Base</code>: without the interpolation the recovery time would be 0.2 s short",
          dresp({**VD, "peakDeviation": "0.78", "recoveryTime": "3.4", "residualDeviation": 0, "returnOvershoot": 0, "peakPerUnit": "0.39", "deviation": 0, "tEvent": "1.4"}, dict(nEvents=[(0, 0), ("1.4", 1)]),
                u=PWL((0, 1), ("1.3", "0.2", "0.2"), ("5.3", 1)), d=PWL((0, 0), ("1.3", 2)), on=("1.4", "5.8"),
                run=[("peakDeviation", "1.42", "5", "0.78"), ("recoveryTime", "2.7", "2.9", "1.2"), ("residualDeviation", "2.7", "2.9", "0.54"), ("returnOvershoot", "2.42", "2.48", 0)], samplePeriod=fr("0.4"), T_window=fr("4.4")), 8)
s.model("CutShort", "The next disturbance at 2 s starts a new window: every metric starts again", P1 + "<code>Base</code> for the end of the window",
        [stim("u_", DIP, "The response"), stim("d_", PWL((0, 0), (1, 2), (2, 1)), "The disturbance"),
         Comp(DR + "DisturbanceResponse", "dut", dict(u=R("u_.y"), yRef=R("1"), d=R("d_.y"), T_window=4, band=fr("0.1"), threshold=fr("0.5"), samplePeriod=R("0.01")), "Block under test", 1),
         *[const(k + "Check", "dut." + k, v, "0.025", "time > 6.02") for k, v in dict(peakDeviation="0.3", recoveryTime="0.9", residualDeviation="0.02", returnOvershoot="0.3", stepSize=-1, peakPerUnit="0.3", tEvent=2).items()],
         Comp(CI, "nEventsCheck", {"actual": R("dut.nEvents"), **tl("I", (0, 0), (1, 1), (2, 2))}, "Output nEvents", 2),
         Comp(CB, "activeCheck", {"actual": R("dut.active"), **tl("B", (0, False), (1, True), (6, False))}, "Output active", 2),
         Comp(CB, "cutShortCheck", {"actual": R("dut.cutShort"), **tl("B", (0, False), (2, True), (6, False))}, "Output cutShort: how the last window closed", 2),
         Comp(CB, "outsideAtStartCheck", {"actual": R("dut.outsideAtStart"), **tl("B", (0, False), (2, True))}, "Output outsideAtStart", 2)], 7)
s.model("Event", "The rising edge of a Boolean starts the window", P1 + "<code>Base</code> for <code>useEvent</code>: an event has no size, so step size and deviation per unit are 0",
        [stim("u_", DIP, "The response"), stim("event_", Bool(0, 1, 2), "The event"),
         Comp(DR + "DisturbanceResponse", "dut", dict(u=R("u_.y"), yRef=R("1"), useEvent=True, event=R("event_.y"), T_window=4, band=fr("0.1"), samplePeriod=R("0.01")), "Block under test", 1),
         *[const(k + "Check", "dut." + k, v, "0.025", "time > 5.02") for k, v in {**VD, "stepSize": 0, "peakPerUnit": 0}.items()],
         Comp(CI, "nEventsCheck", {"actual": R("dut.nEvents"), **tl("I", (0, 0), (1, 1))}, "Output nEvents", 2)], 6)
s.decide("side of the return", "first excursion below the reference", C("Base"), C("Negative"))
s.decide("side of the return", "an excursion was seen", C("Base"), C("InBand"))
s.decide("start", "outside of the band before the disturbance", C("OutsideAtStart"), C("Base"))
s.decide("window", "closed by the next disturbance", C("CutShort"), C("Base"))
s.decide("trigger", "useEvent", C("Event"), C("Base"))

# ---- Reference tracking ---------------------------------------------------------------------------------------------
RT = "Requirements.ControlResponse.ReferenceTracking."
TM = "Requirements.Types.TrackingMetric."
# the reference rises at 2 per second from 1 s to 4 s and returns from 7 s to 10 s
TREF = poly((1, 0), (4, 6), (7, 6), (10, 0))
# 0.5 s late from 2 s on, past the end point by 0.4, within 0.2 of it from 4.9 s on; 0.2 s late on the way back
TRESP = poly((1, 0), (2, 1), ("4.7", "6.4"), ("5.2", "5.9"), ("5.3", 6), ("7.2", 6), ("10.2", 0))
GEOT = ("Referent: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end "
        "point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03.")
s = Suite(CO, "TrackingResponseCheck", RT + "TrackingResponseCheck", GEOT + " On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point.")
ENDS = ("EndOvershoot", "EndSettlingTime")


def trk(metric, bound, u=TRESP, r=TREF, moving=None, **par):
    """u and r: one signal, or a list of n signals."""
    us, rs = (x if isinstance(x, list) else [x] for x in (u, r))
    nm = lambda p, i: p + (str(i + 1) if len(us) > 1 else "") + "_"
    vec = lambda p: R("{" + ", ".join(nm(p, i) + ".y" for i in range(len(us))) + "}")
    m = dict(u=vec("u"), r=vec("r"), metric=R(TM + metric), bound=bound, speedMin=fr("0.5"), samplePeriod=R("0.01"))
    if len(us) > 1:
        m = dict(n=len(us), **m)
    if metric in ENDS:
        m.update(T_end=2, band=fr("0.2"))
    if moving is not None:
        m.update(useMoving=True, moving=R("moving_.y"))
        del m["speedMin"]
    m.update(par)
    return [*[stim(nm("u", i), x, "The response") for i, x in enumerate(us)], *[stim(nm("r", i), x, "The reference") for i, x in enumerate(rs)],
            *([stim("moving_", moving, "The phase in which the reference moves")] if moving is not None else []), Comp(RT + "TrackingResponseCheck", "dut", m, "Block under test", 1)]


def tracking(name, desc, role, comps, ycheck, vals=(), stop=13, more=(), scale=1, tol="0.03", **kw):
    """vals: (from, to, value, margin) of the metric after a decision."""
    c = [*comps, Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", *ycheck)}, "The verdict against its definition", 2)]
    for i, (a, b, v, m) in enumerate(vals, 1):
        on = f"time > {a} + 0.03 and time < {b}"
        c += [const(f"value{i}", "dut.value", repr(float(v)), tol, on), const(f"margin{i}", "dut.margin", repr(float(m)), repr(float(tol) / scale), on)]
    s.model(name, desc, role, [*c, *more], stop, **kw)


def M2(*first, second=(10, 3)):
    """Undefined, Undecided during the first movement, its decision; the same for the second movement."""
    return [(0, 4), (1, 2), first, (7, 2), second]


def E2(*first, second=(12, 3)):
    """The same for the two end points, with a window of 2 s."""
    return [(0, 4), (4, 2), first, (10, 2), second]


PK = PWL((0, 0), ("1.5", 0, 4), (2, 2, 2), (4, 6))        # 0.5 s late at the start, on the reference from 2 s on
UP1 = poly((1, 0), (4, 6))
tracking("Base", "The tracking error of 1 keeps its bound of 1.2", "decided when the movement ends, each movement by itself", trk("TrackingError", fr("1.2")), M2(4, 3), [(4, 7, 1, "0.2"), (10, 13, "0.4", "0.8")])
tracking("ErrorExceeded", "The tracking error of 1 exceeds its bound of 0.8", P1 + "<code>Base</code>: Violated as soon as 0.8 is passed; the next movement is judged by itself",
         trk("TrackingError", fr("0.8")), M2("1.8", 1), [(4, 7, 1, "-0.2"), (10, 13, "0.4", "0.4")])
tracking("SecondExceeds", "Only the second movement exceeds the bound", P1 + "<code>ErrorExceeded</code> for the movement: one violation is enough, whatever came before",
         trk("TrackingError", fr("0.3"), poly((1, 0), (4, 6), ("7.2", 6), ("10.2", 0))), M2(4, 3, second=("7.2", 1)), [(4, 7, 0, "0.3"), (10, 13, "0.4", "-0.1")])
tracking("SettleTime", "An error of 1 at the start of the movement, and none after 1 s; the first 1.5 s do not count", P1 + "<code>SettleTimeNone</code> for <code>settleTime</code>: Undefined until 1.5 s of the movement have passed",
         trk("TrackingError", fr("0.5"), PK, UP1, settleTime=fr("1.5")), [(0, 4), ("2.5", 2), (4, 3)], [(4, 7, 0, "0.5")], 7)
tracking("SettleTimeNone", "An error of 1 at the start of the movement, and none after 1 s", P1 + "<code>SettleTime</code>: Violated at the start", trk("TrackingError", fr("0.5"), PK, UP1), [(0, 4), (1, 2), ("1.3", 1)],
         [(4, 7, 1, "-0.5")], 7)
tracking("ShortMovement", "The movement lasts 3 s, and the first 3.5 s of it do not count", P1 + "<code>SettleTime</code> for the length of the movement: Undefined to the end, never Satisfied",
         trk("TrackingError", fr("0.5"), PK, UP1, settleTime=fr("3.5")), [(0, 4)], stop=7)
tracking("ShortAfterLong", "A movement of 3 s, then one of 1 s; the first 1.5 s do not count", P1 + "<code>ShortMovement</code>: the decision of the first movement stays", trk("TrackingError", fr("0.5"), PK, poly((1, 0), (4, 6), (7, 6), (8, 4)), settleTime=fr("1.5")),
         [(0, 4), ("2.5", 2), (4, 3)], stop=10)
tracking("RMS", "Root mean square of the error 0.882, bound 1", P1 + "<code>RMSExceeded</code>", trk("RMSTrackingError", 1), M2(4, 3), [(4, 7, math.sqrt(7 / 9), 1 - math.sqrt(7 / 9)), (10, 13, math.sqrt(F(458667, 3000000)), 1 - math.sqrt(F(458667, 3000000)))])
tracking("RMSExceeded", "Root mean square of the error 0.882, bound 0.8", P1 + "<code>RMS</code>: Violated at the end of the movement", trk("RMSTrackingError", fr("0.8")), M2(4, 1), [(4, 7, math.sqrt(7 / 9), 0.8 - math.sqrt(7 / 9))])
tracking("RMSRecovers", "The root mean square is above its bound after 0.5 s and below it at the end", P1 + "<code>SettleTimeNone</code> for a metric that can fall: no early decision", trk("RMSTrackingError", fr("0.4"), PK, UP1),
         [(0, 4), (1, 2), (4, 3)], [(4, 7, 1 / 3, 0.4 - 1 / 3)], 7)
tracking("TimeLag", "0.5 s late, bound 0.6 s", P1 + "<code>TimeLagExceeded</code>: the error of 1 divided by the speed of 2", trk("TimeLag", fr("0.6")), M2(4, 3), [(4, 7, "0.5", "0.1"), (10, 13, "0.2", "0.4")])
tracking("TimeLagExceeded", "0.5 s late, bound 0.4 s", P1 + "<code>TimeLag</code>: Violated as soon as the lag passes 0.4 s", trk("TimeLag", fr("0.4")), M2("1.8", 1), [(4, 7, "0.5", "-0.1"), (10, 13, "0.2", "0.2")])
tracking("TimeLagAhead", "The response is 0.5 s ahead of the reference, bound 0.4 s", P1 + "<code>TimeLagExceeded</code> for the sign: too early counts like too late",
         trk("TimeLag", fr("0.4"), poly(("0.5", 0), ("3.5", 6)), UP1), [(0, 4), (1, 1)], [(4, 7, "0.5", "-0.1")], 7)
tracking("TimeLagSlowPart", "A movement with a slow part below speedMin, signalled by a Boolean", P1 + "<code>TimeLagSlowPartCounts</code> for <code>speedMin</code>: the slow part has no time lag",
         trk("TimeLag", fr("0.6"), poly((1, 0), ("1.5", 0), ("3.5", 4), (5, 4)), poly((1, 0), (3, 4), (5, "4.1")), Bool(0, 1, 5), speedMin=fr("0.5")), [(0, 4), (1, 2), (5, 3)], [(5, 7, "0.5", "0.1")], 7)
tracking("TimeLagSlowPartCounts", "The same movement with a speedMin below its slow part", P1 + "<code>TimeLagSlowPart</code>: the error of 0.1 is 2 s at the speed of 0.05",
         trk("TimeLag", fr("0.6"), poly((1, 0), ("1.5", 0), ("3.5", 4), (5, 4)), poly((1, 0), (3, 4), (5, "4.1")), Bool(0, 1, 5), speedMin=fr("0.01")), [(0, 4), (1, 2), (3, 1)], stop=7)
tracking("EndOvershoot", "Past the end point by 0.4, bound 0.5", P1 + "<code>EndOvershootExceeded</code>: Undecided from the end of the movement to the close of the window", trk("EndOvershoot", fr("0.5")), E2(6, 3), [(6, 10, "0.4", "0.1"), (12, 13, 0, "0.5")])
tracking("EndOvershootExceeded", "Past the end point by 0.4, bound 0.3", P1 + "<code>EndOvershoot</code>: Violated as soon as 0.3 is passed", trk("EndOvershoot", fr("0.3")), E2("4.7", 1), [(6, 10, "0.4", "-0.1"), (12, 13, 0, "0.3")])
tracking("EndOvershootDownwards", "On the way back the response passes the end point 0 by 0.4", P1 + "<code>EndOvershoot</code> for the direction of arrival: below the end point counts",
         trk("EndOvershoot", fr("0.3"), poly((1, 6), (4, 0), ("4.2", "-0.4"), ("4.4", 0)), poly((1, 6), (4, 0))), [(0, 4), (4, 2), ("4.2", 1)], [(6, 8, "0.4", "-0.1")], 8)
tracking("EndSettling", "Within 0.2 of the end point after 0.9 s, bound 1.5 s", P1 + "<code>EndSettlingExceeded</code>: in the band at 4.4 s and outside again at 4.6 s, so only the last entry counts", trk("EndSettlingTime", fr("1.5")), E2(6, 3),
         [(6, 10, "0.9", "0.6"), (12, 13, "0.1", "1.4")])
tracking("EndSettlingExceeded", "Within 0.2 of the end point after 0.9 s, bound 0.8 s", P1 + "<code>EndSettling</code>: Violated when the response is outside of the band after the bound", trk("EndSettlingTime", fr("0.8")), E2("4.8", 1),
         [(6, 10, "0.9", "-0.1"), (12, 13, "0.1", "0.7")])
tracking("EndSettlingNever", "The response rests 1 short of the end point; the window closes before the bound of 3 s", P1 + "<code>EndSettling</code> for the band at the close: Violated with margin -bound, although the running value is below the bound",
         trk("EndSettlingTime", 3, poly((1, 0), (4, 5)), UP1), [(0, 4), (4, 2), (6, 1)], [(6, 8, 2, -3)], 8)
tracking("Scale", "Margin in units of a scale of 10", P1 + "<code>Base</code>: the margin is a tenth", trk("TrackingError", fr("1.2"), scale=10), M2(4, 3), [(4, 7, 1, "0.02")], scale=10)
tracking("NoMargin", "No margin output", P1 + "<code>Base</code> for <code>computeMargin</code>", trk("TrackingError", fr("1.2"), computeMargin=False), M2(4, 3),
         decl="  Requirements.Interfaces.MarginOutput margin \"Must have no other equation\";", eq="  connect(dut.margin, margin);\n  margin = 0;\n")
tracking("RunEndsEarly", "The run ends during the movement", P1 + "<code>Base</code> for the end of the movement: Undecided, so the requirement is untested", trk("TrackingError", fr("1.2")), [(0, 4), (1, 2)], stop=3)
tracking("ViolatedBeforeEnd", "The run ends during the movement after the bound was exceeded", P1 + "<code>RunEndsEarly</code>: a violation already proven stands", trk("TrackingError", fr("0.8")), [(0, 4), (1, 2), ("1.8", 1)], stop=3)
tracking("RunEndsInEndWindow", "The run ends before the window after the end point closes", P1 + "<code>EndOvershoot</code> for the window: untested", trk("EndOvershoot", fr("0.5")), [(0, 4), (4, 2)], stop=5)
tracking("NoMovement", "The reference creeps at 0.4 per second, below speedMin", P1 + "<code>Base</code> for <code>speedMin</code>: no movement, Undefined to the end", trk("TrackingError", fr("0.1"), PWL((0, 0)), PWL((0, 0, "0.4"))), [(0, 4)], stop=4)
MV = Bool(0, 1, 4, 7, 10)
tracking("Moving", "The phase is a Boolean", P1 + "<code>Base</code> for <code>useMoving</code>: the same verdict without detection", trk("TrackingError", fr("1.2"), moving=MV), M2(4, 3), [(4, 7, 1, "0.2"), (10, 13, "0.4", "0.8")])
tracking("MovingFromStart", "The Boolean is true from the start", P1 + "<code>Moving</code> for the edge: a movement that runs at the start counts", trk("TrackingError", fr("1.2"), moving=Bool(1, 4)), [(0, 2), (4, 3)], [(4, 7, 1, "0.2")], 7)
tracking("MovingEnd", "The end point with a Boolean phase", P1 + "<code>EndSettling</code> for <code>useMoving</code>", trk("EndSettlingTime", fr("1.5"), moving=MV), E2(6, 3), [(6, 10, "0.9", "0.6"), (12, 13, "0.1", "1.4")])
# a staircase of ten steps of 0.2 every 0.1 s; the response is the line through its corners, 0.3 s later
STAIR = PWL((0, 0), *[(1 + F(i, 10), F(i + 1, 5)) for i in range(10)])
SRESP = poly((1, 0), ("1.3", 0), ("2.3", 2))
ST_ = dict(detectionWindow=fr("0.1"))
tracking("Staircase", "A setpoint in steps every 0.1 s, bridged by a detection window of 0.1 s", P1 + "<code>StaircaseNoWindow</code> for <code>detectionWindow</code>: one movement, decided when no step has come for 0.1 s",
         trk("TrackingError", fr("0.9"), SRESP, STAIR, **ST_), [(0, 4), (1, 2), (2, 3)], [("2.0", 4, "0.8", "0.1")], 4)
tracking("StaircaseNoWindow", "The same setpoint without a detection window", P1 + "<code>Staircase</code>: every step is a movement of its own, decided at the next sample; the last step has the error 0.8", trk("TrackingError", fr("0.9"), SRESP, STAIR), [(0, 4), (1, 3)], stop=4)
tracking("StaircaseLeavesAfterEnd", "The response leaves the reference 0.05 s after the last step, before the end is noticed", P1 + "<code>Staircase</code> for the samples after a step: they only count when another step follows, so the error of 2 is not in the movement",
         trk("TrackingError", fr("0.5"), PWL(*[x[:2] for x in STAIR.seg], ("1.95", 0)), STAIR, **ST_), [(0, 4), (1, 2), (2, 3)], [("2.0", 4, 0, "0.5")], 4)
tracking("StaircaseLeavesBetween", "The response leaves the reference for 0.03 s between two steps", P1 + "<code>StaircaseLeavesAfterEnd</code>: the next step comes, so these samples count",
         trk("TrackingError", fr("0.5"), PWL(*[x[:2] for x in STAIR.seg[:7]], ("1.55", 0), ("1.58", "1.2"), *[x[:2] for x in STAIR.seg[7:]]), STAIR, **ST_), [(0, 4), (1, 2), ("1.6", 1)], [("2.0", 4, "1.2", "-0.7")], 4)
tracking("StaircaseLag", "The time lag behind a staircase", P1 + "<code>TimeLag</code>: the speed is the slope over the detection window, 2, not that of a step", trk("TimeLag", fr("0.5"), SRESP, STAIR, **ST_), [(0, 4), ("1.1", 2), (2, 3)], [("2.0", 4, "0.4", "0.1")], 4)
tracking("StaircaseSettling", "The end point of a staircase is its last step, at 1.9 s", P1 + "<code>EndSettling</code>: the time counts from the last step, not from the instant at which the end is noticed, 0.1 s later",
         trk("EndSettlingTime", fr("0.5"), SRESP, STAIR, **ST_), [(0, 4), (2, 2), ("3.9", 3)], [("3.9", 5, "0.3", "0.2")], 5)
tracking("StaircaseTight", "The same with a bound of 0.25 s", P1 + "<code>StaircaseSettling</code>: 0.3 s from the last step is too long", trk("EndSettlingTime", fr("0.25"), SRESP, STAIR, **ST_), [(0, 4), (2, 2), ("2.2", 1)], [("3.9", 5, "0.3", "-0.05")], 5)
# one sample per second: the reference rises by 1 per second from 1 s to 5 s, samples 1.5 to 5.5 s see it move, 6.5 s sees it at rest
CREF = PWL((0, 0), (1, 0, 1), (5, 4))
CLATE = (("1.5", 0, 1),)
SL = dict(samplePeriod=1, speedMin=fr("0.25"))
SLE = dict(**SL, T_end=4, band=fr("0.25"))
CY = lambda *d: [(0, 4), ("1.5", 2), *d]
CE = lambda *d: [(0, 4), ("6.5", 2), *d]
tracking("ErrorAtBound", "The error is exactly the bound to the end", P1 + "<code>ErrorExceeded</code> for <code>value &gt; bound</code>: the bound itself is allowed", trk("TrackingError", fr("0.5"), PWL((0, 0), *CLATE, ("5.5", 4)), CREF, **SL), CY(("6.5", 3)))
tracking("ErrorAtLastSample", "The bound is passed only at the last sample that sees the reference move", P1 + "<code>ErrorAtBound</code>: that sample counts", trk("TrackingError", fr("0.5"), PWL((0, 0), *CLATE, ("4.5", 3)), CREF, **SL), CY(("5.5", 1)))
tracking("ErrorAfterEnd", "The bound is passed only after the movement", P1 + "<code>ErrorAtLastSample</code>: the sample that sees the reference at rest does not count", trk("TrackingError", fr("0.5"), PWL((0, 0), *CLATE, ("5.5", 4), ("5.9", 3)), CREF, **SL), CY(("6.5", 3)))
tracking("SettleTimeReached", "The bound is passed only at the sample exactly settleTime after the start", P1 + "<code>SettleTimeNotReached</code> for <code>time &gt;= tStart + settleTime</code>: that sample counts",
         trk("TrackingError", fr("0.5"), PWL((0, 0), (1, 0, 1), (3, "1.5"), (4, 3, 1), (5, 4)), CREF, settleTime=2, **SL), [(0, 4), ("3.5", 2), ("4.5", 1)])
tracking("SettleTimeNotReached", "The bound is passed only at the sample before", P1 + "<code>SettleTimeReached</code>", trk("TrackingError", fr("0.5"), PWL((0, 0), (1, 0, 1), (2, "0.5"), (3, 2, 1), (5, 4)), CREF, settleTime=2, **SL), [(0, 4), ("3.5", 2), ("6.5", 3)])
tracking("SpeedAtMinimum", "The reference moves at exactly speedMin", P1 + "<code>NoMovement</code> for <code>speed &gt;= speedMin</code>", trk("TrackingError", fr("0.5"), PWL((0, 0)), PWL((0, 0, 1)), samplePeriod=1, speedMin=1), [(0, 4), ("1.5", 2), ("2.5", 1)], stop=6)
tracking("TimeLagAtMinimum", "The reference moves at exactly speedMin, and the lag is exactly the bound", P1 + "<code>TimeLagSlowPart</code> for <code>speed &gt;= speedMin</code> and <code>TimeLagExceeded</code> for the bound: the lag counts, and the bound itself is allowed",
         trk("TimeLag", fr("0.5"), PWL((0, 0), *CLATE, ("5.5", 4)), CREF, samplePeriod=1, speedMin=1), [(0, 4), ("2.5", 2), ("5.5", 3)], [("5.5", 13, "0.5", 0)])
COV = lambda *p: PWL((0, 0), (1, 0, 1), (5, 4), *p)
tracking("EndSettlingAtBound", "Back in the band after exactly the bound, 1.5 s", P1 + "<code>EndSettlingExceeded</code>: the bound itself is allowed", trk("EndSettlingTime", fr("1.5"), PWL((0, 0), (1, 0, 1), (4, 3), (6, "3.5"), (7, 4)), CREF, **SLE), CE(("9.5", 3)), [("9.5", 13, "1.5", 0)])
tracking("EndOvershootAtBound", "The excursion is exactly the bound", P1 + "<code>EndOvershootExceeded</code>: the bound itself is allowed", trk("EndOvershoot", fr("0.5"), COV((7, "4.5")), CREF, **SLE), CE(("9.5", 3)))
tracking("EndOvershootAtClose", "The bound is passed only at the sample that closes the window", P1 + "<code>EndOvershootAtBound</code>: that sample counts", trk("EndOvershoot", fr("0.5"), COV((7, "4.5"), (9, "4.75")), CREF, **SLE), CE(("9.5", 1)), [("9.5", 13, "0.75", "-0.25")])
tracking("EndOvershootAfterClose", "The bound is passed only after the window", P1 + "<code>EndOvershootAtClose</code>", trk("EndOvershoot", fr("0.5"), COV((7, "4.5"), (10, "4.75")), CREF, **SLE), CE(("9.5", 3)), [("9.5", 13, "0.5", 0)])
tracking("EndOnBandEdge", "The response rests exactly on the edge of its band", P1 + "<code>EndSettlingNever</code> for <code>|u - r| &lt;= band</code>: the edge belongs to the band", trk("EndSettlingTime", 2, COV((7, "4.25")), CREF, **SLE), CE(("9.5", 3)), [("9.5", 13, 0, 2)])
tracking("EndLeavesAtClose", "The response leaves the band only at the sample that closes the window", P1 + "<code>EndOnBandEdge</code> for the band at the close: Violated, although the bound is longer than the window",
         trk("EndSettlingTime", 5, COV((9, 5)), CREF, **SLE), CE(("9.5", 1)), [("9.5", 13, 4, -5)])
NEXT = PWL((0, 0), (1, 0, 1), (5, 4), (8, 4, 1))
tracking("EndCutShort", "The next movement starts before the response is in the band", P1 + "<code>EndCutShortSettled</code> for the band at the next movement: Violated, although the bound of 4 s has not passed",
         trk("EndSettlingTime", 4, PWL((0, 0), (1, 0, 1), (4, 3), ("8.2", 4)), NEXT, **SLE), CE(("8.5", 1)), stop=11)
tracking("EndCutShortSettled", "The next movement starts after the response is in the band", P1 + "<code>EndCutShort</code>: Satisfied with what was seen until the sample before", trk("EndSettlingTime", 4, PWL((0, 0), (1, 0, 1), (4, 3), (7, 4), ("8.2", 3)), NEXT, **SLE),
         CE(("8.5", 3)), stop=11)
tracking("MovingPause", "The Boolean is false for one sample between two movements", P1 + "<code>Moving</code>: two movements, the window after the first is cut short after one sample", trk("EndOvershoot", fr("0.5"), COV(), CREF, Bool(0, 1, 3, 4, 6), samplePeriod=1, T_end=4),
         [(0, 4), ("3.5", 2), ("4.5", 3), ("6.5", 2), ("10.5", 3)])
# paths in two and three dimensions: along x from 0 to 6 at 2 per second, from 1 s to 4 s
ON, LATE, EARLY, FLAT = UP1, poly(("1.5", 0), ("4.5", 6)), poly(("0.5", 0), ("3.5", 6)), PWL((0, 0))
AT = lambda v: PWL((0, v))
PW = dict(lookBack=1, lookAhead=fr("0.2"))
PE = lambda *d: [(0, 4), ("1.2", 2), *d]
tracking("PathError", "0.5 s late and 0.3 beside the path, bound 0.5", P1 + "<code>PathErrorExceeded</code>: the lag does not count; every verdict comes lookAhead = 0.2 s later", trk("PathError", fr("0.5"), [LATE, AT("0.3")], [ON, FLAT], **PW), PE(("4.2", 3)),
         [("4.2", 7, "0.3", "0.2")], 7)
tracking("PathErrorExceeded", "0.5 s late and 0.3 beside the path, bound 0.2", P1 + "<code>PathError</code>: Violated at the first sample that counts", trk("PathError", fr("0.2"), [LATE, AT("0.3")], [ON, FLAT], **PW), [(0, 4), ("1.2", 1)], [("4.2", 7, "0.3", "-0.1")], 7)
tracking("PathLate", "0.5 s late but on the path", P1 + "<code>PathLateTooShort</code> for <code>lookBack</code>: no path error", trk("PathError", fr("0.2"), [LATE, FLAT], [ON, FLAT], **PW), PE(("4.2", 3)), [("4.2", 7, 0, "0.2")], 7)
tracking("PathLateTooShort", "0.5 s late, and the path is searched only 0.3 s back", P1 + "<code>PathLate</code>: a window that is too short makes the error larger, never smaller", trk("PathError", fr("0.2"), [LATE, FLAT], [ON, FLAT], lookBack=fr("0.3"), lookAhead=fr("0.2")),
         PE(("1.6", 1)), [("4.2", 7, "0.4", "-0.2")], 7)
tracking("PathEarly", "0.5 s ahead of the reference but on the path", P1 + "<code>PathEarlyTooShort</code> for <code>lookAhead</code>: no path error", trk("PathError", fr("0.5"), [EARLY, FLAT], [ON, FLAT], lookBack=fr("0.2"), lookAhead=fr("0.6")),
         [(0, 4), ("1.6", 2), ("4.6", 3)], [("4.6", 7, 0, "0.5")], 7)
tracking("PathEarlyTooShort", "0.5 s ahead of the reference, and the path is searched only 0.2 s ahead", P1 + "<code>PathEarly</code>: the error becomes larger", trk("PathError", fr("0.5"), [EARLY, FLAT], [ON, FLAT], lookBack=fr("0.2"), lookAhead=fr("0.2")),
         [(0, 4), ("1.2", 1)], [("4.2", 7, "0.6", "-0.1")], 7)
tracking("PathRepeatedPoints", "The reference waits on its path for 1 s", P1 + "<code>PathError</code> for a piece of the path of length 0", trk("PathError", fr("0.5"), [poly(("1.5", 0), ("2.5", 2), ("3.5", 2), ("4.5", 4)), AT("0.3")], [poly((1, 0), (2, 2), (3, 2), (4, 4)), FLAT], Bool(0, 1, 4), **PW),
         PE(("4.2", 3)), [("4.2", 7, "0.3", "0.2")], 7)
tracking("PathBeyondEnd", "The response passes the end of the path by 0.4 while the phase lasts", P1 + "<code>PathLate</code> for the end of the path: the distance to its last point counts", trk("PathError", fr("0.3"), [poly((1, 0), (4, 6), ("4.2", "6.4")), FLAT], [ON, FLAT], Bool(0, 1, 6), **PW),
         PE(("4.4", 1)), [("6.2", 7, "0.4", "-0.1")], 7)
CROSS = [poly((1, 0), (3, 4), (4, 4), (5, 2), (7, 2)), poly((3, 0), (4, 2), (5, 2), (7, -2))]
WRONG = [poly((1, 0), (2, 2)), poly((2, 0), (3, 2))]
tracking("PathCrossing", "Where the path crosses itself the response takes the branch that belongs to a later time", P1 + "<code>PathCrossingLongWindow</code> for the window: a short one sees it", trk("PathError", fr("0.5"), WRONG, CROSS, lookBack=fr("0.5"), lookAhead=fr("0.5")),
         [(0, 4), ("1.5", 2), ("2.8", 1)], stop=8)
tracking("PathCrossingLongWindow", "The same with a window that holds both branches", P1 + "<code>PathCrossing</code>: the response is on the path of another time; documented limit of a long window", trk("PathError", fr("0.5"), WRONG, CROSS, lookBack=4, lookAhead=4),
         [(0, 4), (5, 2), (11, 3)], [(11, 12, 0, "0.5")], 12)
tracking("PathThreeD", "Beside the path by 0.3 and above it by 0.4", P1 + "<code>PathError</code> for <code>n = 3</code>: the distance is 0.5", trk("PathError", fr("0.6"), [LATE, AT("0.3"), AT("0.4")], [ON, FLAT, FLAT], **PW), PE(("4.2", 3)), [("4.2", 7, "0.5", "0.1")], 7)
tracking("PathNextMovement", "The next movement starts 0.2 s after the first, before lookAhead = 0.5 s has passed", P1 + "<code>PathErrorExceeded</code>: each movement keeps its own verdict",
         trk("PathError", fr("0.2"), [poly((1, 0), (2, 2), ("2.2", 2), ("3.2", 4)), poly((2, "0.3"), ("2.1", 0))], [poly((1, 0), (2, 2), ("2.2", 2), ("3.2", 4)), FLAT], lookBack=fr("0.5"), lookAhead=fr("0.5")),
         [(0, 4), ("1.5", 1), ("2.7", 2), ("3.7", 3)], stop=6)
tracking("PathSettleTime", "Beside the path in the first 0.6 s of the movement only; the first 1.5 s do not count", P1 + "<code>PathErrorExceeded</code> for <code>settleTime</code>", trk("PathError", fr("0.2"), [ON, poly(("1.5", "0.3"), ("1.6", 0))], [ON, FLAT], settleTime=fr("1.5"), **PW),
         [(0, 4), ("2.7", 2), ("4.2", 3)], [("4.2", 7, 0, "0.2")], 7)
tracking("PathLateByWindow", "One sample per second: late by exactly lookBack", P1 + "<code>PathLateBeyondWindow</code>: the sample lookBack ago belongs to the path", trk("PathError", fr("0.5"), [PWL((0, 0), (2, 0, 1), (6, 4)), FLAT], [CREF, FLAT], lookBack=1, lookAhead=0, **SL), CY(("6.5", 3)),
         [("6.5", 13, 0, "0.5")])
tracking("PathLateBeyondWindow", "One sample per second: late by one sample more than lookBack", P1 + "<code>PathLateByWindow</code>", trk("PathError", fr("0.5"), [PWL((0, 0), (3, 0, 1), (7, 4)), FLAT], [CREF, FLAT], lookBack=1, lookAhead=0, **SL), CY(("3.5", 1)), [("6.5", 13, 1, "-0.5")])
tracking("PathEarlyByWindow", "One sample per second: early by exactly lookAhead", P1 + "<code>PathEarlyBeyondWindow</code>: the sample lookAhead later belongs to the path", trk("PathError", fr("0.5"), [PWL((0, 0, 1), (4, 4)), FLAT], [CREF, FLAT], lookBack=0, lookAhead=1, **SL),
         [(0, 4), ("2.5", 2), ("7.5", 3)], [("7.5", 13, 0, "0.5")])
tracking("PathEarlyBeyondWindow", "One sample per second: early by one sample more than lookAhead", P1 + "<code>PathEarlyByWindow</code>", trk("PathError", fr("0.5"), [PWL((0, 1, 1), (3, 4)), FLAT], [CREF, FLAT], lookBack=0, lookAhead=1, **SL),
         [(0, 4), ("2.5", 2), ("3.5", 1)], [("7.5", 13, 1, "-0.5")])
tracking("PathAtLastSample", "Beside the path only from the last sample that sees the reference move", P1 + "<code>PathAfterEnd</code>: that sample counts", trk("PathError", fr("0.5"), [CREF, PWL((0, 0), (5, 1))], [CREF, FLAT], lookBack=0, lookAhead=1, **SL), [(0, 4), ("2.5", 2), ("6.5", 1)])
tracking("PathAfterEnd", "Beside the path only after the movement", P1 + "<code>PathAtLastSample</code>", trk("PathError", fr("0.5"), [CREF, PWL((0, 0), (6, 1))], [CREF, FLAT], lookBack=0, lookAhead=1, **SL), [(0, 4), ("2.5", 2), ("7.5", 3)])
tracking("PathAtBound", "Beside the path by exactly the bound", P1 + "<code>PathErrorExceeded</code>: the bound itself is allowed", trk("PathError", fr("0.5"), [CREF, AT("0.5")], [CREF, FLAT], lookBack=1, lookAhead=1, **SL), [(0, 4), ("2.5", 2), ("7.5", 3)])
# T_path: the path error goes on after the end of the movement
BUMP = lambda a, b, v="0.3": poly((a, 0), (fr(a) + fr("0.01"), v), (b, v), (fr(b) + fr("0.01"), 0))
TP = lambda b, u, r=(ON, FLAT), moving=None, **par: trk("PathError", fr(b), list(u), list(r), moving, **{**PW, "T_path": 1, **par})
tracking("PathExtraNone", "0.5 s late; beside the path by 0.3 in the last piece only, after the reference has stopped", P1 + "<code>PathExtra</code>: without T_path this piece is not judged", TP("0.2", [LATE, BUMP("4.1", "4.4")], T_path=0), PE(("4.2", 3)), [("4.2", 7, 0, "0.2")], 7)
tracking("PathExtra", "The same with T_path = 1 s", P1 + "<code>PathExtraNone</code>: the last piece counts", TP("0.2", [LATE, BUMP("4.1", "4.4")]), PE(("4.3", 1)), [("4.4", 7, "0.3", "-0.1")], 7)
tracking("PathExtraOnPath", "0.5 s late and on the path to its end", P1 + "<code>PathExtra</code>: Satisfied, T_path + lookAhead after the end", TP("0.2", [LATE, FLAT]), PE(("5.2", 3)), [("5.2", 7, 0, "0.2")], 7)
WAITS = poly((1, 0), ("3.7", "5.4"), ("4.2", "5.4"), ("4.5", 6))
tracking("PathExtraShortWindow", "The response stops on its path at 5.4 from 3.7 s to 4.2 s; the path is searched only 0.3 s back", P1 + "<code>PathExtraLongWindow</code> for <code>lookBack</code>: the part on which the late response still is has left the window, the error becomes larger",
         TP("0.2", [WAITS, FLAT], lookBack=fr("0.3")), PE(("4.3", 1)), [("4.5", 7, "0.4", "-0.2")], 7)
tracking("PathExtraLongWindow", "The same with a path of 1 s", P1 + "<code>PathExtraShortWindow</code>", TP("0.2", [WAITS, FLAT]), PE(("5.2", 3)), [("5.2", 7, 0, "0.2")], 7)
ON2 = poly((1, 0), (4, 6), ("4.5", 6), ("7.5", 12))
tracking("PathExtraNextMovement", "Beside the path by 0.3 at 4.2 s; the next movement starts at 4.5 s, inside T_path", P1 + "<code>PathExtra</code>: the piece up to the next movement belongs to the first one, and the second one starts anew",
         TP("0.2", [ON2, BUMP("4.2", "4.3")], [ON2, FLAT]), PE(("4.4", 1), ("4.7", 2), ("8.7", 3)), [("8.7", 10, 0, "0.2")], 10)
tracking("PathExtraNextSettles", "Beside the path by 0.3 in the first second of the next movement, which does not count", P1 + "<code>PathExtraNextMovement</code>: the first movement is judged up to the start of the next one and no further",
         TP("0.2", [ON2, BUMP("4.6", "4.9")], [ON2, FLAT], settleTime=1), [(0, 4), ("2.2", 2), ("4.7", 3), ("5.7", 2), ("8.7", 3)], [("4.7", "5.7", 0, "0.2"), ("8.7", 10, 0, "0.2")], 10)
tracking("PathExtraRunEnds", "The run ends 0.8 s after the movement, inside T_path", P1 + "<code>PathExtraOnPath</code> for the end of the run: Undecided, so the requirement is untested", TP("0.2", [LATE, FLAT]), PE(), stop=fr("4.8"))
tracking("PathExtraMoving", "The phase is a Boolean, and the last piece is beside the path", P1 + "<code>PathExtra</code> for <code>useMoving</code>: the same verdict", TP("0.2", [LATE, BUMP("4.1", "4.4")], moving=Bool(0, 1, 4)), PE(("4.3", 1)), [("4.4", 7, "0.3", "-0.1")], 7)
tracking("PathExtraShortMovement", "Beside the path all the time; the first 3.5 s of a movement of 3 s do not count", P1 + "<code>PathExtra</code> for <code>settleTime</code>: T_path does not make a movement longer, it is not judged", TP("0.2", [ON, AT("0.3")], settleTime=fr("3.5")), [(0, 4)], stop=7)
tracking("PathExtraOtherMetric", "The tracking error with T_path = 1 s; the response leaves the end point by 3 after the movement", P1 + "<code>PathExtra</code> for the metric: the window of the tracking error stays", trk("TrackingError", fr("1.2"), [LATE, BUMP("4.1", "4.6", 3)], [ON, FLAT], T_path=1),
         [(0, 4), (1, 2), (4, 3)], [(4, 7, 1, "0.2")], 7)
tracking("PathExtraStaircase", "A reference in steps with its last one at 1.9 s; beside the path 0.03 s later, T_path = 0.05 s", P1 + "<code>PathExtraStaircaseAfter</code>: this counts, although the end is only seen after the detection window of 0.1 s",
         TP("0.2", [STAIR, BUMP("1.93", "1.96")], [STAIR, FLAT], T_path=fr("0.05"), **ST_), PE(("2.13", 1)), [("2.2", 4, "0.3", "-0.1")], 4)
tracking("PathExtraStaircaseAfter", "The same, beside the path 0.07 s after the last step", P1 + "<code>PathExtraStaircase</code>: outside of T_path, and no step follows", TP("0.2", [STAIR, BUMP("1.97", "1.99")], [STAIR, FLAT], T_path=fr("0.05"), **ST_), PE(("2.2", 3)), [("2.2", 4, 0, "0.2")], 4)
tracking("PathExtraStaircaseSettle", "The same, beside the path all the time; the first 0.93 s do not count, and the last step comes 0.9 s after the first", P1 + "<code>PathExtraStaircase</code> for <code>settleTime</code>: samples after the last step alone do not make a judged movement",
         TP("0.2", [STAIR, AT("0.3")], [STAIR, FLAT], T_path=fr("0.05"), settleTime=fr("0.93"), **ST_), [(0, 4)], stop=4)
# one sample per second at 0.5, 1.5, ...: the reference moves up to the sample 5.5, with the Boolean up to 4.5
TS = lambda u, r=CREF, moving=None, **par: trk("PathError", fr("0.5"), [r, u], [r, FLAT], moving, **{**dict(lookBack=1, lookAhead=1, T_path=2), **SL, **par})
CP_ = lambda *d: [(0, 4), ("2.5", 2), *d]
tracking("PathExtraAtBound", "One sample per second: beside the path by exactly the bound after the movement", P1 + "<code>PathExtra</code>: the bound itself is allowed", TS(PWL((0, 0), (6, "0.5"))), CP_(("8.5", 3)), [("8.5", 13, "0.5", 0)])
tracking("PathExtraAtLastSample", "Beside the path only from the last sample within T_path", P1 + "<code>PathExtraAfterLast</code>: that sample counts", TS(PWL((0, 0), (7, 1))), CP_(("8.5", 1)), [("8.5", 13, 1, "-0.5")])
tracking("PathExtraAfterLast", "Beside the path only from the sample after it", P1 + "<code>PathExtraAtLastSample</code>", TS(PWL((0, 0), (8, 1))), CP_(("8.5", 3)), [("8.5", 13, 0, "0.5")])
MV5 = dict(moving=Bool(0, 1, 5), speedMin=0)
tracking("PathExtraMovingAtLast", "Boolean phase, beside the path only from the last sample within T_path", P1 + "<code>PathExtraMovingAfterLast</code>: T_path counts from the last sample of the phase", TS(PWL((0, 0), (6, 1)), **MV5), CP_(("7.5", 1)), [("7.5", 13, 1, "-0.5")])
tracking("PathExtraMovingAfterLast", "Boolean phase, beside the path only from the sample after it", P1 + "<code>PathExtraMovingAtLast</code>", TS(PWL((0, 0), (7, 1)), **MV5), CP_(("7.5", 3)), [("7.5", 13, 0, "0.5")])
tracking("PathExtraFirstOfNext", "Beside the path from the first sample of the next movement on", P1 + "<code>PathExtraLastBeforeNext</code>: this sample counts for the next movement only", TS(PWL((0, 0), (7, 1)), PWL((0, 0), (1, 0, 1), (5, 4), (7, 4, 1), (11, 8)), T_path=5),
         CP_(("8.5", 3), ("9.5", 1)), [("8.5", "9.5", 0, "0.5"), ("9.5", 13, 1, "-0.5")])
tracking("PathExtraLastBeforeNext", "Beside the path only at the sample before the next movement", P1 + "<code>PathExtraFirstOfNext</code>: this sample counts for the first movement only", TS(PWL((0, 0), (6, 1), (7, 0)), PWL((0, 0), (1, 0, 1), (5, 4), (7, 4, 1), (11, 8)), T_path=5),
         CP_(("7.5", 1), ("9.5", 2), ("17.5", 3)), [("7.5", "9.5", 1, "-0.5"), ("17.5", 19, 0, "0.5")], 19)
tracking("TrackingErrorTwoD", "1 behind the reference and 0.75 beside the path", P1 + "<code>Base</code> for <code>n = 2</code>: the error is the distance to the reference, 1.25", trk("TrackingError", fr("1.3"), [LATE, AT("0.75")], [ON, FLAT]), [(0, 4), (1, 2), (4, 3)], [(4, 7, "1.25", "0.05")], 7)
tracking("TimeLagTwoD", "1 behind the reference and 0.75 beside the path", P1 + "<code>TrackingErrorTwoD</code>: only the part along the path counts for the lag of 0.5 s", trk("TimeLag", fr("0.55"), [LATE, AT("0.75")], [ON, FLAT]), [(0, 4), (1, 2), (4, 3)], [(4, 7, "0.5", "0.05")], 7)
TO = [poly((1, 0), (4, "3.6")), poly((1, 0), (4, "4.8"))]
tracking("EndOvershootTwoD", "Past the end point by 0.4 and sideways by 0.4", P1 + "<code>EndOvershoot</code> for <code>n = 2</code>: only the part in the direction of arrival counts",
         trk("EndOvershoot", fr("0.5"), [poly((1, 0), (4, "3.6"), ("4.2", "3.52")), poly((1, 0), (4, "4.8"), ("4.2", "5.36"))], TO), [(0, 4), (4, 2), (6, 3)], [(6, 8, "0.4", "0.1")], 8)
tracking("EndSettlingTwoD", "The response rests 0.15 away from the end point in both components", P1 + "<code>EndSettling</code> for <code>n = 2</code>: the distance of 0.212 is outside of the band of 0.2",
         trk("EndSettlingTime", 1, [poly((1, 0), (4, "3.75")), poly((1, 0), (4, "4.95"))], TO), [(0, 4), (4, 2), (5, 1)], [(6, 8, 2, -1)], 8)
VEL = lambda f: [PWL((0, 0), (1, 0, fr("1.2") * f), (4, fr("3.6") * f)), PWL((0, 0), (1, 0, fr("1.6") * f), (4, fr("4.8") * f))]
tracking("SpeedError", "The response moves at 1.5 along the path, the reference at 2; bound 0.6", P1 + "<code>SpeedErrorExceeded</code>", trk("SpeedError", fr("0.6"), VEL(fr("0.75")), TO), [(0, 4), (1, 2), (4, 3)], [(4, 7, "0.5", "0.1")], 7, tol="1e-6")
tracking("SpeedErrorExceeded", "The same with a bound of 0.4", P1 + "<code>SpeedError</code>", trk("SpeedError", fr("0.4"), VEL(fr("0.75")), TO), [(0, 4), (1, 1)], [(4, 7, "0.5", "-0.1")], 7, tol="1e-6")
tracking("SpeedErrorFaster", "The response moves at 2.5", P1 + "<code>SpeedErrorExceeded</code> for the sign: too fast counts like too slow", trk("SpeedError", fr("0.4"), VEL(fr("1.25")), TO), [(0, 4), (1, 1)], [(4, 7, "0.5", "-0.1")], 7, tol="1e-6")
tracking("SpeedErrorAcross", "The response moves at the same speed in another direction", P1 + "<code>SpeedErrorExceeded</code>: only the speeds are compared, not the directions", trk("SpeedError", fr("0.4"), [FLAT, ON], [ON, FLAT]), [(0, 4), (1, 2), (4, 3)], [(4, 7, 0, "0.4")], 7, tol="1e-6")
# rotation by the angle a about the axis {1, 2, 2}/3: the matrix written out with Rodrigues' formula
ROT = lambda a: R("outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(%s) - skew({1, 2, 2}/3)*sin(%s)" % (a, a))
ori = lambda bound, a, b: trk("OrientationError", bound, [ON, FLAT, FLAT], [ON, FLAT, FLAT], T=ROT(a), TRef=ROT(b))
tracking("OrientationError", "The tool is turned by 0.1 rad against its reference, bound 0.15", P1 + "<code>OrientationErrorExceeded</code>", ori(fr("0.15"), "0.3*time + 0.1", "0.3*time"), [(0, 4), (1, 2), (4, 3)], [(4, 7, "0.1", "0.05")], 7, tol="1e-6")
tracking("OrientationErrorExceeded", "The tool is turned by 0.1 rad against its reference, bound 0.05", P1 + "<code>OrientationError</code>", ori(fr("0.05"), "0.3*time + 0.1", "0.3*time"), [(0, 4), (1, 1)], [(4, 7, "0.1", "-0.05")], 7, tol="1e-6")
for metric in ("RMSTrackingError", "TimeLag"):
    tracking("ShortMovement" + metric, "The response is 0.5 s late, and the first 3.5 s of a movement of 3 s do not count", P1 + "<code>ShortMovement</code> for the metric: it is not judged, so Undefined to the end",
             trk(metric, fr("0.05"), poly((1, 0), ("1.5", 0), ("4.5", 6)), poly((1, 0), (4, 6)), settleTime=fr("3.5")), [(0, 4)], stop=7)
tracking("ShortMovementSpeedError", "The feed rate is half of that of the reference, and the first 3.5 s of a movement of 3 s do not count", P1 + "<code>ShortMovement</code> for the metric: it is not judged, so Undefined to the end",
         trk("SpeedError", fr("0.05"), [poly((1, 0), (4, 3)), FLAT], [poly((1, 0), (4, 6)), FLAT], settleTime=fr("3.5")), [(0, 4)], stop=7)
tracking("OrientationShortMovement", "The tool is turned by 0.1 rad, and the first 3.5 s of a movement of 3 s do not count", P1 + "<code>OrientationError</code> for the length of the movement: it is not judged, so Undefined to the end",
         trk("OrientationError", fr("0.05"), [ON, FLAT, FLAT], [ON, FLAT, FLAT], T=ROT("0.3*time + 0.1"), TRef=ROT("0.3*time"), settleTime=fr("3.5")), [(0, 4)], stop=7)
for d, a, b in (("value > bound, path error", "PathErrorExceeded", "PathError"), ("value > bound, speed error", "SpeedErrorExceeded", "SpeedError"), ("value > bound, orientation error", "OrientationErrorExceeded", "OrientationError"),
                ("late by more than lookBack", "PathLateBeyondWindow", "PathLateByWindow"), ("early by more than lookAhead", "PathEarlyBeyondWindow", "PathEarlyByWindow"), ("the reference moved at the judged sample", "PathAtLastSample", "PathAfterEnd"), ("T_path > 0", "PathExtra", "PathExtraNone"),
                ("within T_path after a detected end", "PathExtraAtLastSample", "PathExtraAfterLast"), ("within T_path after the Boolean phase", "PathExtraMovingAtLast", "PathExtraMovingAfterLast"),
                ("before the next movement", "PathExtraLastBeforeNext", "PathExtraFirstOfNext"), ("within T_path after the last step", "PathExtraStaircase", "PathExtraStaircaseAfter")):
    s.decide("path and orientation", d, C(a), C(b))
for d, a, b in (("value > bound, tracking error", "ErrorExceeded", "ErrorAtBound"), ("value > bound, RMS", "RMSExceeded", "RMS"), ("value > bound, time lag", "TimeLagExceeded", "TimeLag"), ("value > bound, end overshoot", "EndOvershootExceeded", "EndOvershoot"),
                ("value > bound, end settling", "EndSettlingExceeded", "EndSettling"), ("decided before the close", "SettleTimeNone", "RMSRecovers"), ("settleTime has passed", "SettleTimeReached", "SettleTimeNotReached"),
                ("a judged sample in the movement", "SettleTime", "ShortMovement"), ("speed >= speedMin, movement", "SpeedAtMinimum", "NoMovement"), ("speed >= speedMin, time lag", "TimeLagSlowPartCounts", "TimeLagSlowPart"),
                ("outside of the band at the close", "EndSettlingNever", "EndSettling"), ("closed by the next movement", "EndCutShort", "EndSettlingNever"), ("within the detection window", "Staircase", "StaircaseNoWindow"),
                ("another step follows", "StaircaseLeavesBetween", "StaircaseLeavesAfterEnd"), ("useMoving", "Moving", "Base"), ("computeMargin", "Base", "NoMargin")):
    s.decide("window and decision", d, C(a), C(b))

# a reference that turns back at 2 s, in the middle of a sample, at a quarter of one and at a sample; the response follows 0.3 s later
for where, x in (("MidSample", "0"), ("QuarterSample", "0.0025"), ("AtSample", "0.005")):
    c = 2 + fr(x)
    e = 2*c - 1
    there, late = PWL((0, 0), (1, 0, 1), (c, c - 1, -1), (e, 0)), PWL((0, 0), ("1.3", 0, 1), (c + fr("0.3"), c - 1, -1), (e + fr("0.3"), 0))
    for metric, bound, seq, v, what in (("EndSettlingTime", fr("0.5"), [(0, 4), (e, 2), (e + 2, 3)], "0.2", "only the end of the phase is judged"), ("TimeLag", 1, [(0, 4), (1, 2), (e, 3)], "0.3", "the corner does not disturb the time lag of 0.3 s")):
        end = metric == "EndSettlingTime"
        tracking(f"Corner{where}{metric}", f"The reference turns back between two samples ({'in the middle' if x == '0' else 'at a quarter' if where == 'QuarterSample' else 'at the second one'}), and moving is true all the time: {what}",
                 P1 + ("<code>CornerAtSample" if where != "AtSample" else "<code>CornerMidSample") + f"{metric}</code>: the result does not depend on where the corner lies", trk(metric, bound, late, there, Bool(0, 1, e), **(dict(band=fr("0.1")) if end else dict(speedMin=fr("0.2")))),
                 seq, [(e + (2 if end else 0), 6, v, float(bound) - float(v))], stop=6)
s = Suite(CO, "TrackingResponse", RT + "TrackingResponse", GEOT)


def tresp(vals, flags=None, u=TRESP, r=UP1, moving=None, run=(), after=6, tol="0.03", **par):
    c = trk("TrackingError", 1, u, r, moving, T_end=2, band=fr("0.2"), **par)
    c[-1].cls = RT + "TrackingResponse"
    for k in ("metric", "bound"):
        del c[-1].mods[k]
    f = dict(nMovements=[(0, 0), (1, 1)], isMoving=[(0, False), (1, True), (4, False)], endActive=[(0, False), (4, True), (6, False)])
    f.update(flags or {})
    return [*c, *[const(k + "Check", "dut." + k, v, tol, f"time > {after} + 0.03") for k, v in vals.items()],
            *[const("during" + k[0].upper() + k[1:], "dut." + k, v, tol, f"time > {a} and time < {b}", f"Running value of {k}") for k, a, b, v in run],
            *[Comp(CI if k == "nMovements" else CB, k + "Check", {"actual": R("dut." + k), **tl("I" if k == "nMovements" else "B", *v)}, f"Output {k}", 2) for k, v in f.items()]]


VT = dict(trackingError=1, rmsTrackingError=math.sqrt(7 / 9), timeLag="0.5", endOvershoot="0.4", endSettlingTime="0.9", tStart=1, tEnd=4)
TRUN = [("trackingError", "1.52", "1.58", "0.55"), ("error", "4.42", "4.48", "0.1"), ("lag", "2.1", "3.9", "0.5"), ("endOvershoot", "4.62", "4.68", "0.3"), ("endSettlingTime", "4.5", "4.6", "0.4")]
s.model("Base", "Every metric of a ramp that is followed late and passed at its end", "all metrics for one movement; each also at one instant before its final value", tresp(VT, run=TRUN), 8)
neg = lambda x: PWL(*[(a, -b, -c) for a, b, c in x.seg])
s.variant("Negative", "The mirrored ramp and response", P1 + "<code>Base</code> for the direction: the same metrics", tresp(VT, u=neg(TRESP), r=neg(UP1), run=TRUN), 8)
s.model("CoarseSamples", "The response jumps back by 1 at the end of the movement and returns along a straight line, sampled every 0.4 s: the edge of the band lies between two samples", P1 + "<code>Base</code>: without the interpolation the settling time would be 0.2 s off",
        tresp(dict(trackingError=0, rmsTrackingError=0, endOvershoot=0, endSettlingTime=3, tStart="1.4", tEnd=3), dict(nMovements=[(0, 0), ("1.4", 1)], isMoving=[(0, False), ("1.4", True), (3, False)], endActive=[(0, False), (3, True), (7, False)]),
              u=PWL((0, 0), ("1.1", 0, 1), ("2.9", "0.775", "0.25"), (7, "1.8")), r=poly(("1.1", 0), ("2.9", "1.8")), moving=Bool(0, "1.1", "2.9"), after="7.3", samplePeriod=fr("0.4")), 9)
next(x for x in s.models[-1]["comps"] if x.name == "dut").mods.update(T_end=4, band=fr("0.25"))
s.model("CreepsBack", "At its end point the reference creeps back by 0.002 in 2 s, a 2000th of its speed before, while moving stays true; the response passes the end point by 0.3", P1 + "<code>Base</code> for the direction of arrival: it is that of the ramp, not of the creep",
        tresp(dict(trackingError=0, rmsTrackingError=0, endOvershoot="0.3", endSettlingTime="0.666667", tStart=1, tEnd=5), dict(isMoving=[(0, False), (1, True), (5, False)], endActive=[(0, False), (5, True), (7, False)]),
              u=poly((1, 0), (3, 4), (5, "3.998"), ("5.5", "4.298"), (6, "3.998")), r=poly((1, 0), (3, 4), (5, "3.998")), moving=Bool(0, 1, 5), after=7), 8)
s.variant("Ahead", "The response is 0.5 s ahead of the reference", P1 + "<code>Base</code> for the sign of the lag: the running lag is negative, the metric is its absolute value",
          tresp({**VT, "rmsTrackingError": math.sqrt(8 / 9), "endOvershoot": 0, "endSettlingTime": 0}, u=poly(("0.5", 0), ("3.5", 6)),
                run=[("trackingError", "1.52", "1.58", 1), ("error", "4.42", "4.48", 0), ("lag", "2.1", "3.4", "-0.5"), ("endOvershoot", "4.62", "4.68", 0), ("endSettlingTime", "4.5", "4.6", 0)]), 8)
s.model("Moving", "The phase is a Boolean that stays true for 0.5 s after the reference has stopped", P1 + "<code>Base</code> for <code>useMoving</code>: the end is the falling edge, and the direction of arrival is the last one in which the reference moved",
        tresp(dict(trackingError=1, timeLag="0.5", endOvershoot="0.4", endSettlingTime="0.4", tEnd="4.5"), dict(isMoving=[(0, False), (1, True), ("4.5", False)], endActive=[(0, False), ("4.5", True), ("6.5", False)]), moving=Bool(0, 1, "4.5"), after="6.5"), 8)
s.model("NoDirection", "The Boolean is true for a second without a movement of the reference, and the response leaves it downwards", P1 + "<code>Moving</code> for the direction of arrival: there is none, so the excursion counts to every side",
        tresp(dict(trackingError=0, timeLag=0, endOvershoot="0.5", endSettlingTime=2), dict(isMoving=[(0, False), (1, True), (2, False)], endActive=[(0, False), (2, True), (4, False)]), u=poly(("2.5", 0), (3, "-0.5")), r=PWL((0, 0)), moving=Bool(0, 1, 2), after=4), 6)
s.model("Staircase", "Ten steps of 0.2 every 0.1 s with a detection window of 0.1 s", P1 + "<code>StaircaseNoWindow</code>: one movement, from the first to the last step",
        tresp(dict(trackingError="0.8", timeLag="0.4", endOvershoot=0, endSettlingTime="0.3", tStart=1, tEnd="1.9"), dict(isMoving=[(0, False), (1, True), (2, False)], endActive=[(0, False), (2, True), ("3.9", False)]), u=SRESP, r=STAIR, after="3.9", **ST_), 6)
s.model("StaircaseNoWindow", "The same steps without a detection window", P1 + "<code>Staircase</code>: ten movements", tresp(dict(tStart="1.9", tEnd="1.9"), dict(nMovements=[(0, 0), *[(1 + F(i, 10), i + 1) for i in range(10)]], isMoving=[(0, False)],
        endActive=[(0, False), (1, True), ("3.9", False)]), u=SRESP, r=STAIR, after="3.9"), 6)
s.model("CutShort", "The next movement starts 1 s after the first has ended", P1 + "<code>Base</code> for the end of the window: the metrics of the movement start again, those of the end point hold until the next end",
        tresp(dict(trackingError=0, timeLag=0, endOvershoot="0.4", endSettlingTime="0.9"), dict(nMovements=[(0, 0), (1, 1), (5, 2)], isMoving=[(0, False), (1, True), (4, False), (5, True)], endActive=[(0, False), (4, True), (5, False)],
              cutShort=[(0, False), (5, True)]), u=poly((1, 0), (2, 1), ("4.7", "6.4"), ("4.9", "6.2"), (5, 6), (8, 12)), r=poly((1, 0), (4, 6), (5, 6), (8, 12)), after="5.1"), 7)
s.decide("direction", "the reference rises", C("Base"), C("Negative"))
s.decide("direction", "the reference has moved", C("Moving"), C("NoDirection"))
s.decide("phase", "useMoving", C("Moving"), C("Base"))
s.decide("phase", "within the detection window", C("Staircase"), C("StaircaseNoWindow"))
s.model("Paths", "All metrics at once: a path in space with its orientation, 0.5 s late, 0.3 and 0.4 beside it", P1 + "<code>Base</code> for <code>n = 3</code> and both options",
        tresp(dict(pathError="0.5", trackingError=math.sqrt(1.25), timeLag="0.5", speedError=2, orientationError="0.1", endOvershoot=0, endSettlingTime=2), dict(endActive=[(0, False), (4, True), (6, False)]), u=[LATE, AT("0.3"), AT("0.4")], r=[ON, FLAT, FLAT],
              run=[("pathDistance", "1.3", 6, "0.5")], computeOrientationError=True, T=ROT("0.3*time + 0.1"), TRef=ROT("0.3*time"), **PW), 8)
s.model("PathsExtra", "Beside the path by 0.3 after the movement only, with T_path = 1 s", P1 + "<code>Paths</code>: only the path error sees it, the other metrics and both windows stay",
          tresp(dict(pathError="0.3", trackingError=1, timeLag="0.5", speedError=2, tStart=1, tEnd=4), dict(endActive=[(0, False), (4, True), (6, False)]), u=[LATE, BUMP("4.1", "4.4")], r=[ON, FLAT], run=[("pathError", "1.3", "4.2", 0)], T_path=1, **PW), 8)
s.model("Corner", "A corner of 90 degrees at the speed 2, both axes with a lag of 0.5 s", P1 + "<code>Paths</code>: a dynamic response; it cuts the corner by 2*0.5/e, its speed falls to 2/sqrt(2) there, and the lag does not show in the path error",
        [*[stim(n, x, "The reference") for n, x in (("r1_", UP1), ("r2_", poly((4, 0), (7, 6))))],
         *[Comp("Modelica.Blocks.Continuous.FirstOrder", f"u{i}_", dict(T=fr("0.5"), initType=R("Modelica.Blocks.Types.Init.InitialState"), u=R(f"r{i}_.y")), "An axis with a lag of 0.5 s", 0) for i in (1, 2)],
         Comp(RT + "TrackingResponse", "dut", dict(n=2, u=R("{u1_.y, u2_.y}"), r=R("{r1_.y, r2_.y}"), speedMin=fr("0.5"), settleTime=fr("2.5"), T_end=2, band=fr("0.2"), samplePeriod=R("0.01"), **PW), "Block under test", 1),
         *[const(k + "Check", "dut." + k, v, "0.01", "time > 9.1") for k, v in dict(pathError="exp(-1)", trackingError="1", speedError="2 - sqrt(2)", endOvershoot="0").items()], const("settleCheck", "dut.endSettlingTime", "0.5*log(5)", "0.02", "time > 9.1")], 10)
s.decide("window", "closed by the next movement", C("CutShort"), C("Base"))

s = Suite(CO, "PathDistance", RT + "PathDistance", "Referent: closed forms of the distance of a point to a circle, a line and a corner. The distance belongs to the instant <code>lookAhead</code> before the output.")


def pdist(name, desc, role, u, r, want, on, stop, extra=(), tol="1e-4", **par):
    m = dict(n=len(u), u=R("{" + ", ".join(u) + "}"), r=R("{" + ", ".join(r) + "}"), lookBack=fr("0.5"), lookAhead=fr("0.5"), samplePeriod=R("0.01"))
    m.update(par)
    s.model(name, desc, role, [*extra, Comp(RT + "PathDistance", "dut", m, "Block under test", 1), *[const(f"distance{i or ''}", "dut.distance", w, tol, a) for i, (w, a) in enumerate(zip(want, on))],
                               Comp(CB, "validCheck", {"actual": R("dut.valid"), **tl("B", *([(0, False), (m["lookAhead"], True)] if m["lookAhead"] else [(0, True)]))}, "Output valid", 2)], stop)


LAGS = "0.1*{k}*{f}(time - {p})"
cir = lambda k, p, f: LAGS.format(k=k, p=p, f=f)
pdist("Base", "A point on a circle of 101 mm, 8.07 degrees behind a reference on a circle of 100 mm", "the distance is 1 mm, although the error has no component across the path: 101 mm * cos(8.07 degrees) = 100 mm",
      [cir("1.01", "acos(1/1.01)", "cos"), cir("1.01", "acos(1/1.01)", "sin")], [cir(1, 0, "cos"), cir(1, 0, "sin")], ["0.001"], ["time > 1.1"], 4, tol="2e-6")
pdist("CircleWithLag", "Both axes follow a unit circle at 1 rad/s with a lag of 0.5 s", P1 + "<code>Base</code> for a smaller circle: the distance is 1 - 1/sqrt(1 + 0.25)", ["lx_.y", "ly_.y"], ["cos(time)", "sin(time)"], ["1 - 1/sqrt(1.25)"], ["time > 9"], 12,
      [Comp("Modelica.Blocks.Continuous.FirstOrder", "lx_", dict(T=fr("0.5"), initType=R("Modelica.Blocks.Types.Init.InitialState"), u=R("cos(time)")), "The x axis", 0),
       Comp("Modelica.Blocks.Continuous.FirstOrder", "ly_", dict(T=fr("0.5"), initType=R("Modelica.Blocks.Types.Init.InitialState"), u=R("sin(time)")), "The y axis", 0)], lookBack=1, tol="2e-5")
pdist("LineUnequalLags", "A line at 45 degrees at the speed 2, the axes late by 0.5 s and 0.2 s", P1 + "<code>Base</code> for a straight path: the distance is 2*(0.5 - 0.2)/2", ["sqrt(2)*(time - 0.5)", "sqrt(2)*(time - 0.2)"], ["sqrt(2)*time", "sqrt(2)*time"], ["0.3"], ["time > 1.2"], 4, lookBack=1,
      tol="1e-6")
pdist("ThreeD", "A line in space, the point 0.3 and 0.4 beside it", P1 + "<code>LineUnequalLags</code> for <code>n = 3</code>", ["time - 0.2", "0.3", "-0.4"], ["time", "0", "0"], ["0.5"], ["time > 1.1"], 3, tol="1e-9")
pdist("NoWindow", "A window of 0 before and after", P1 + "<code>LineUnequalLags</code> for the window: the distance to the reference itself", ["time - 0.3", "0.4"], ["time", "0"], ["0.5"], ["time > 0.1"], 3, lookBack=0, lookAhead=0, tol="1e-9")
pdist("AtRest", "The reference rests", P1 + "<code>ThreeD</code> for pieces of length 0", ["0.3", "0.4"], ["0", "0"], ["0.5"], ["time > 0.6"], 2, tol="1e-9")
pdist("FirstSamples", "The reference rests at 1, the point 0.6 before it; looked at before the window of 1.5 s has filled", P1 + "<code>AtRest</code> for the samples before the start: the path begins at the first value of the reference, not at 0", ["0.4", "0"], ["1", "0"], ["0.6"], ["time > 0.55"], 3, lookBack=1,
      tol="1e-9")
pdist("Delay", "The reference rests and the point moves away: the output is the distance 0.5 s ago", P1 + "<code>AtRest</code> for the delay, rounded up to whole samples", ["time", "0"], ["0", "0"], [0], ["time > 0.6"], 3, tol="0.011")
s.models[-1]["comps"][-2].mods.update(y0=R("{-0.5}"), slope=R("{1}"))

s = Suite(CO, "OrientationError", RT + "OrientationError", "Referent: a rotation matrix written out with Rodrigues' formula for the axis {1, 2, 2}/3; the error is the angle that was put in.")


def orient(name, desc, role, T, Tr, want, tol, stop=2):
    s.model(name, desc, role, [Comp(RT + "OrientationError", "dut", dict(T=T, TRef=Tr), "Block under test", 1), const("angleCheck", "dut.angle", 0, tol, expected=R(want))], stop)


orient("Base", "The angle grows from 0 to pi", "every angle, against a reference that turns as well", ROT("0.7*time + Modelica.Constants.pi*time/2"), ROT("0.7*time"), "Modelica.Constants.pi*time/2", "1e-7")
orient("SmallAngle", "Angles of 1e-7 rad", P1 + "<code>Base</code> for the accuracy: the arc cosine of the trace would give 0 or 1.5e-8 steps", ROT("0.7*time + 1e-7"), ROT("0.7*time"), "1e-7", "1e-14")
orient("Transposed", "Both matrices take vectors from the frame to the world", P1 + "<code>Base</code> for the convention: the same angle", R("transpose(" + ROT("1.2*time") + ")"), R("transpose(" + ROT("0.7*time") + ")"), "0.5*time", "1e-7")
orient("TwoAxes", "Turned about x by 90 degrees and about y by 90 degrees", P1 + "<code>Base</code> for two different axes: one rotation by 120 degrees takes one to the other", R("[1, 0, 0; 0, 0, 1; 0, -1, 0]"), R("[0, 0, -1; 0, 1, 0; 1, 0, 0]"), "2*Modelica.Constants.pi/3", "1e-12")
orient("AtTolerance", "The rows of T deviate from a right angle by exactly the 1e-4 that are allowed", P1 + "the refusal case <code>OrientationError_NotARotation</code> for the limit itself: the matrix is accepted", R("[1, if time < 1 then 0 else 1e-4, 0; 0, 1, 0; 0, 0, 1]"), R("[1, 0, 0; 0, 1, 0; 0, 0, 1]"),
       "if time < 1 then 0 else 2*asin(1e-4/(2*sqrt(2)))", "1e-12")

SA = "SignalAnalysis"
# ---- the blocks of SignalAnalysis ------------------------------------------------------------------------------
W = PWL((0, 1), (2, 3), (4, -1), (7, 2))


def sig(name, doc, mk, base, variants=(), rows=(), stop=12):
    s = Suite(SA, name, "Requirements.SignalAnalysis." + name, doc)
    s.model("Base", base[0], base[1], mk(**base[2]), stop)
    for n, d, r, kw in variants:
        s.variant(n, d, r, mk(**{**base[2], **kw}), stop)
    for r in rows:
        s.decide(*r)


def m_timer(u):
    y = lambda t: (t - max([x for x in u.t if x <= t], default=F(0))) if u.at(t) else F(0)
    return [stim("u_", u, "Stimulus of u"), Comp("Requirements.SignalAnalysis.TimeMonitoring", "dut", dict(u=R("u_.y")), "Block under test", 1),
            Comp(CR, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Real", 12)}, "The output against its definition", 2)]


sig("TimeMonitoring", "Referent: the time since the last rising edge of u while u is true, else 0.", m_timer,
    ("Two true phases", "u true and false", dict(u=Bool(0, 2, 5, 7, 8))), [("InitiallyTrue", "The input is true from the start", P1 + "<code>Base</code> for u at initialization", dict(u=Bool(1, 3, 6)))],
    [("y", "u", C("Base") + ", t = 3", C("Base") + ", t = 6")])


def area(u, a, b):
    cuts = sorted({a, b, *[x[0] for x in u.seg if a < x[0] < b]})
    return sum((q - p) * u.at((p + q) / 2) for p, q in zip(cuts, cuts[1:]))


def m_int(u, active):
    def y(t):
        r = [x for i, x in enumerate(active.t) if x <= t and active.at(x + F(1, 1000))]
        a = max(r) if r else F(0)
        e = min([x for x in active.t if x > a and not active.at(x + F(1, 1000))], default=t)
        return area(u, a, min(e, t)) if (r or active.at(F(0))) else F(0)
    return [stim("u_", u, "Stimulus of u"), stim("active_", active, "Stimulus of active"),
            Comp("Requirements.SignalAnalysis.TriggeredIntegrator", "dut", dict(u=R("u_.y"), active=R("active_.y")), "Block under test", 1),
            Comp(CR, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Real", 12)}, "The output against its definition", 2)]


sig("TriggeredIntegrator", "Referent: the exact integral of a piecewise constant u since the last rising edge of active; the value is held while active is false.", m_int,
    ("Two active phases", "active true and false, reset at the second rising edge", dict(u=W, active=Bool(0, 1, 5, 8, 10))),
    [("InitiallyActive", "Active from the start", P1 + "<code>Base</code> for active at initialization", dict(active=Bool(1, 5, 8, 10)))],
    [("der(y)", "active", C("Base") + ", t = 3", C("Base") + ", t = 6"), ("reset", "active rises", C("Base") + ", t = 8", C("Base") + ", t = 9")])


def m_avg(u, active):
    T = 2
    y = lambda t: area(u, t - T, t) / T if active.at(t) else F(0)
    return [stim("u_", u, "Stimulus of u"), stim("active_", active, "Stimulus of active"),
            Comp("Requirements.SignalAnalysis.MovingAverage", "dut", dict(u=R("u_.y"), active=R("active_.y"), T=T), "Block under test", 1),
            Comp(CR, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Real", 12), "tol": R("1e-3")}, "The output against its definition", 2)]


sig("MovingAverage", "Referent: the exact average of a piecewise constant u over the last 2 s, with u = u(0) before the start.", m_avg,
    ("The average is shown in two phases", "active true and false", dict(u=W, active=Bool(0, 1, 5, 6))),
    [("AlwaysActive", "Active from the start", P1 + "<code>Base</code> for active", dict(active=Bool(1)))],
    [("y", "active", C("AlwaysActive") + ", t = 5.5", C("Base") + ", t = 5.5")])


def m_cross(u, threshold):
    # The direction of the last crossing; before the first one false, or true for a start exactly at the threshold.
    th = fr(threshold)

    def first_below():
        for (t0, y0, k), t1 in zip(u.seg, [x[0] for x in u.seg[1:]] + [math.inf]):
            if y0 < th or (k < 0 and t0 + (y0 - th) / -k < t1):
                return t0 if y0 < th else t0 + (y0 - th) / -k
        return math.inf
    y = lambda t: u.at(t) >= th and (u.at(F(0)) <= th or t > first_below())
    return [stim("u_", u, "Stimulus of u"), Comp("Requirements.SignalAnalysis.CrossingMonitoring", "dut", dict(u=R("u_.y"), threshold=threshold), "Block under test", 1),
            Comp(CB, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Boolean", 12)}, "The output against its definition", 2)]


sig("CrossingMonitoring", "Referent: the direction of the last crossing during the run. Before the first one the output is false, also for a start above the threshold; "
    "a start exactly at the threshold counts as a crossing.", m_cross,
    ("The input crosses 0 upwards and downwards", "both crossings", dict(u=PWL((0, -1), (2, -1, 1), (4, 1, -1), (8, -3, 1)), threshold=0)),
    [("Threshold", "A threshold of -2", P1 + "<code>Base</code> for the threshold", dict(threshold=-2, u=PWL((0, -3), (2, -3, 1), (4, -1, -1), (8, -5, 1)))),
     ("StartAbove", "The input starts above the threshold, falls below it and rises again", "pairs with <code>Base</code> for the initial value: above the threshold is no crossing",
      dict(threshold=0, u=PWL((0, 1), (2, 1, -1), (4, -1, 1), (8, 3, 1)))),
     ("StartAtThreshold", "The input starts exactly at the threshold", "pairs with <code>StartAbove</code> for the band of the initial equation",
      dict(threshold=0, u=PWL((0, 0), (2, 2, -1), (6, -2, 1))))],
    [("initial y", "u at the threshold", C("StartAtThreshold"), C("StartAbove")), ("y", "crossing upwards", C("Base") + ", t = 3", C("Base") + ", t = 1"), ("y", "crossing downwards", C("Base") + ", t = 5", C("Base") + ", t = 3.5")])


def m_diff(u, dt):
    y = lambda t: (u.at(t) - u.at(t - fr(dt))) / fr(dt)
    return [stim("u_", u, "Stimulus of u"), Comp("Requirements.SignalAnalysis.ApproximateDerivativeWithWindow", "dut", dict(u=R("u_.y"), dt=dt), "Block under test", 1),
            Comp(CR, "yCheck", {"actual": R("dut.y"), **check_mods(y, "Real", 12), "tol": R("1e-4")}, "The output against its definition", 2),
            Comp("Modelica.Blocks.Continuous.FirstOrder", "anyState", dict(u=0, T=1, initType=R("Modelica.Blocks.Types.Init.InitialState"), y_start=1),
                 "Not part of the check: a continuous state, needed for delay() on Modelon Impact", 0)]


STATE = ("; <code>anyState</code> takes no part in the check: without a continuous state in the model, Modelon Impact's <code>delay()</code> "
         "returns its value up to one output interval late")
ZIG = PWL((0, 0), (1, 0, 1), (4, 3, -2), (6, -1))
sig("ApproximateDerivativeWithWindow", "Referent: <code>(u(t) - u(t - dt))/dt</code> of a piecewise linear u. The block <code>anyState</code> gives the "
    "tests a continuous state. Without one, Modelon Impact (seen on 2026-12-29) returns the value of <code>delay()</code> late, by up to one output "
    "interval, and the tests fail; Dymola and OpenModelica are exact either way. A plant model has states and does not need this.", m_diff,
    ("A zigzag, window 0.5 s", "the derivative is exact where the slope is constant over the window" + STATE, dict(u=ZIG, dt=fr("0.5"))),
    [("LongWindow", "The same with a window of 2 s", P1 + "<code>Base</code> for dt" + STATE, dict(dt=2))])


def m_filt(order, f):
    w = f"(2*Modelica.Constants.pi*{lit(fr(f))}/sqrt(10^(0.3/{order}) - 1))"
    e = f"exp(-{w}*(time - 1))" if order == 1 else f"(1 + {w}*(time - 1))*exp(-{w}*(time - 1))"
    return [stim("u_", PWL((0, 0), (1, 0, 3)), "A ramp of slope 3 from 1 s on"),
            Comp("Requirements.SignalAnalysis.ApproximateDerivativeWithFilter", "dut", dict(u=R("u_.y"), f_cut=fr(f), order=order), "Block under test", 1),
            Comp(CR, "yCheck", {"actual": R("dut.y"), "expected": R(f"if time < 1 then 0 else 3*(1 - {e})"), "tol": R("1e-5")}, "The output against the closed form", 2)]


sig("ApproximateDerivativeWithFilter", "Referent: the closed form of the filtered derivative of a ramp for critical damping, with the -3 dB frequency at f_cut.", m_filt,
    ("A ramp through the second-order filter", "transient and steady part", dict(order=2, f=fr("0.5"))),
    [("FirstOrder", "Order 1", P1 + "<code>Base</code> for the order", dict(order=1))], stop=5)
s = Suite(SA, "ExactDerivative", "Requirements.SignalAnalysis.ExactDerivative", "Referent: the derivative of sin(2 t) is 2 cos(2 t).")
s.model("Base", "The derivative of a sine", "the only equation", [
    Comp("Requirements.SignalAnalysis.ExactDerivative", "dut", dict(u=R("sin(2*time)")), "Block under test", 1),
    Comp(CR, "yCheck", {"actual": R("dut.y"), "expected": R("2*cos(2*time)")}, "The output against the closed form", 2)], 5)

# ---- FFT ---------------------------------------------------------------------------------------------------------------
FT = "ChecksInFixedWindow_withFFT"
SPEC = "0.3 + (if time < 2.5 then 1 else 2)*sin(4*Modelica.Constants.pi*time) + 0.2*sin(12*Modelica.Constants.pi*time)"
FDOC = ("Referent: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and "
        "0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, "
        "hence the stated tolerance of 0.002 on the margin.")


def fft(cls, par, yexp, marg, cond, tol="2e-3", scale=1, extra=()):
    d = dict(condition=R("condition_.y"), u=R(SPEC), f_resolution=1, storeFFTonFile=False, scale=scale)
    d.update(par)
    return [stim("condition_", cond, "Stimulus of condition"), Comp(f"Requirements.ChecksInFixedWindow_withFFT.{cls}", "dut", d, "Block under test", 1),
            Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", *yexp)}, "The verdict against its definition", 2),
            const("marginCheck", "dut.margin", marg, tol, "time > 2 and time < 3"), *extra]


CC = Bool(0, 1, "1.5", 3, "3.5")
PARTIAL = ("The run ends while the second buffer is being filled", "the last event: a limit that no spectrum can reach, but the last buffer is not full, so the verdict falls from Satisfied to Undecided")


def partial(cls, par, marg):
    return fft(cls, par, [(0, 4), (1, 2), (2, 3)], marg, CC, extra=(Comp(U + "CheckPropertyAtEnd", "endCheck", {"actual": R("dut.y"), "expected": R("P.Undecided")}, "The verdict in the last event", 2),))


def at_time(s, cls, par, marg):
    """The evaluation at a fixed instant: with a buffer open, and with none."""
    def comps(at, yexp, cond):
        return [Comp("inner Requirements.Verify.PrintViolations", "printViolations", dict(useEvaluationTime=True, evaluationTime=fr(at)), "The evaluation instant of the model", 0),
                *fft(cls, par, yexp, marg, cond)]
    s.model("EvaluationTime", "The evaluation instant of <code>printViolations</code> comes while the second buffer is being filled, and the run goes on",
            "<code>evaluationTime</code> takes the place of the last event: the verdict falls from Satisfied to Undecided at 3.53 s, as in <code>EndsWhileFilling</code>, "
            "and stays there: the documented verdict after an FFT of a partly filled buffer", comps("3.53", [(0, 4), (1, 2), (2, 3), ("3.53", 2)], CC), 5)
    s.model("EvaluationTimeNoBuffer", "No buffer is being filled at the evaluation instant", "pairs with <code>EvaluationTime</code> for <code>time &lt; nextTime</code>: nothing is computed at 2.5 s, "
            "and the buffer that starts at 3 s is not evaluated before it is full", comps("2.5", [(0, 4), (1, 2), (2, 3)], CC), 5)
    s.decide("computation of the FFT", "evaluation instant reached (useEvaluationTime = true)", C("EvaluationTime") + ", t = 3.53", C("EvaluationTime") + ", t = 3.5")
    s.decide("computation of the FFT", "time < nextTime (useEvaluationTime = true)", C("EvaluationTime") + ", t = 3.53", C("EvaluationTimeNoBuffer") + ", t = 2.5")


s = Suite(FT, "WithinAbsoluteDomain", "Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain", FDOC)
AB = "WithinAbsoluteDomain"
s.model("Base", "The lines stay below 1.5 in the first phase and exceed it in the second", "both outcomes of the check",
        fft(AB, dict(f_max=10, maxAmplitude=R("[0, 1.5; 10, 1.5]")), [(0, 4), (1, 2), (2, 3), (4, 1)], "1/3", CC), 5)
s.variant("InitiallyTrue", "The condition is true from the start", P1 + "<code>Base</code> for the first edge",
          fft(AB, dict(f_max=10, maxAmplitude=R("[0, 1.5; 10, 1.5]")), [(0, 2), (1, 3), (4, 1)], "1/3", Bool(1, "0.5", 3, "3.5")), 5)
s.variant("SlopedLimit", "A limit that falls from 2 at 2 Hz to 0.1 at 6 Hz is exceeded there", P1 + "<code>Base</code> for the interpolation between the points",
          fft(AB, dict(f_max=10, maxAmplitude=R("[0, 2; 2, 2; 6, 0.1; 10, 0.1]")), [(0, 4), (1, 2), (2, 1)], "-0.05", CC), 5)
s.variant("LimitEndsBelow", "The limit ends at 5 Hz: the line at 6 Hz is not checked", P1 + "<code>SlopedLimit</code> for <code>min(f_max, maxAmplitude[end, 1])</code>",
          fft(AB, dict(f_max=10, maxAmplitude=R("[0, 1.5; 5, 0.1]")), [(0, 4), (1, 2), (2, 1)], "(0.94 - 1)/1.5", CC), 5)
s.variant("LimitStartsAbove", "The limit starts at 1 Hz: the mean value at 0 Hz is not checked", P1 + "<code>Base</code> for <code>max(0, maxAmplitude[1, 1])</code>",
          fft(AB, dict(f_max=10, maxAmplitude=R("[1, 1.5; 10, 1.5]")), [(0, 4), (1, 2), (2, 3), (4, 1)], "1/3", CC), 5)
s.variant("Scale", "Margin in units of a scale of 0.5", P1 + "<code>Base</code>: the margin doubles",
          fft(AB, dict(f_max=10, maxAmplitude=R("[0, 1.5; 10, 1.5]")), [(0, 4), (1, 2), (2, 3), (4, 1)], "2/3", CC, "4e-3", fr("0.5")), 5)
s.model("EndsWhileFilling", *PARTIAL, partial(AB, dict(f_max=10, maxAmplitude=R("[0, 100; 10, 100]")), "0.99"), fr("3.53"))
at_time(s, AB, dict(f_max=10, maxAmplitude=R("[0, 100; 10, 100]")), "0.99")
s.decide("property", "scaledDistance >= 0", C("Base") + ", t = 2.5", C("Base") + ", t = 4.5")
s.decide("computation of the FFT", "terminal() and time < nextTime", C("EndsWhileFilling"), C("Base") + ": the run ends with no buffer open")
s.decide("y", "condition has risen", C("InitiallyTrue") + ", t = 0.5", C("Base") + ", t = 0.5")
s = Suite(FT, "WithinRelativeDomain", "Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain", FDOC + " The limit is in percent of the line at the base frequency.")
RL = "WithinRelativeDomain"
s.model("Base", "The other lines stay below 40 %: 30 % at 0 Hz, 20 % at 6 Hz", "Satisfied in both phases: the limit follows the base amplitude",
        fft(RL, dict(f_max=10, f_base=2, maxAmplitude=R("[0, 40; 1, 40; 2, 110; 3, 40; 10, 40]")), [(0, 4), (1, 2), (2, 3)], "0.1/1.1", CC), 5)
s.variant("Exceeded", "The lines may have 25 %: exceeded at 0 Hz, kept after the base amplitude has doubled", P1 + "<code>Base</code> for the limit",
          fft(RL, dict(f_max=10, f_base=2, maxAmplitude=R("[0, 25; 1, 25; 2, 110; 3, 25; 10, 25]")), [(0, 4), (1, 2), (2, 1), (4, 3)], "-0.05/1.1", CC), 5)
s.model("EndsWhileFilling", *PARTIAL, partial(RL, dict(f_max=10, f_base=2, maxAmplitude=R("[0, 1000; 10, 1000]")), "0.9"), fr("3.53"))
at_time(s, RL, dict(f_max=10, f_base=2, maxAmplitude=R("[0, 1000; 10, 1000]")), "0.9")
s.decide("property", "scaledDistance >= 0", C("Base"), C("Exceeded"))
s.decide("computation of the FFT", "terminal() and time < nextTime", C("EndsWhileFilling"), C("Base") + ": the run ends with no buffer open")
s = Suite(FT, "MaxTotalHarmonicDistortion", "Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion",
          FDOC + " With the base frequency 2 Hz the only harmonic is the third: THD = 0.2/1 = 20 %, 10 % after t = 2.5 s.")
s.model("Base", "A distortion of 20 % against a limit of 30 %", "Satisfied",
        fft("MaxTotalHarmonicDistortion", dict(f_base=2, n_harmonics=4, THDmax=fr("0.3")), [(0, 4), (1, 2), (2, 3)], "0.1", CC, "1e-6"), 5)
s.variant("Exceeded", "A distortion of 20 %, then 10 %, against a limit of 15 %", P1 + "<code>Base</code> for the limit",
          fft("MaxTotalHarmonicDistortion", dict(f_base=2, n_harmonics=4, THDmax=fr("0.15")), [(0, 4), (1, 2), (2, 1), (4, 3)], "-0.05", CC, "1e-6"), 5)
s.variant("FewHarmonics", "Only the second harmonic is taken into account: no distortion", P1 + "<code>Base</code> for <code>n_harmonics</code>",
          fft("MaxTotalHarmonicDistortion", dict(f_base=2, n_harmonics=2, THDmax=fr("0.3")), [(0, 4), (1, 2), (2, 3)], "0.3", CC, "1e-6"), 5)
s.model("EndsWhileFilling", *PARTIAL, partial("MaxTotalHarmonicDistortion", dict(f_base=2, n_harmonics=4, THDmax=100), "99.8"), fr("3.53"))
at_time(s, "MaxTotalHarmonicDistortion", dict(f_base=2, n_harmonics=4, THDmax=100), "99.8")
s.decide("property", "THD <= THDmax", C("Base"), C("Exceeded"))
s.decide("computation of the FFT", "terminal() and time < nextTime", C("EndsWhileFilling"), C("Base") + ": the run ends with no buffer open")


# ---- tests of functions and constants ------------------------------------------------------------------------------------
def values(suite, name, desc, role, checks, decl="", stop=1, tol="1e-9"):
    """checks: (Modelica expression, expected expression) for Reals; a string alone is a Boolean expression that must hold."""
    e = []
    for c in checks:
        cond = c if isinstance(c, str) else f"abs({c[0]} - ({c[1]})) <= {tol}*max(1, abs({c[1]}))"
        e.append(f"(if {cond} then 0 else 1)")
    d = decl + "  Integer nFail = " + "\n    + ".join(e) + " \"Number of deviations\";\n  Boolean passed = nFail == 0 \"= true, if every value agreed\";"
    suite.model(name, desc, role, [], stop, decl=d)
    suite.models[-1]["passed"] = None


LA = "LinearAnalysis"
LN = "Requirements.LinearAnalysis."
EM = "Requirements.Types.EigenMetric."
A3 = "[-1, 0, 0; 0, -0.5, 2; 0, -2, -0.5]"
ZP = "0.5/sqrt(4.25)"
F1, F2 = "1/(2*Modelica.Constants.pi)", "sqrt(4.25)/(2*Modelica.Constants.pi)"
EDOC = ("Referent: the state matrix is block diagonal with the eigenvalues -1 and -0.5 &plusmn; 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants "
        "follow by hand.")


def eig(suite, block, rows, common, prefix=""):
    """rows: (name, desc, role, modifiers, property, margin)."""
    for name, desc, role, mods, y, m in rows:
        d = {**common, **mods}
        suite.model(name, desc, role, [
            Comp(LN + block, "dut", d, "Block under test", 1),
            Comp(CP, "yCheck", {"actual": R("dut.y"), **tl("P", (0, y))}, "The verdict against its definition", 2),
            *([const("marginCheck", "dut.margin", m, "1e-9")] if m is not None else [])], 1,
            **(dict(decl="  Boolean infinite = dut.margin < -1e50 \"= true, if there is no finite margin\";", passed="yCheck.passed and infinite") if m is None else {}))


BOTH = [("RealPart", "Every real part is below -0.4", "RealPartMissed", "RealPart", "-0.4", 3, "0.1"),
        ("RealPartMissed", "Not every real part is below -0.7", "RealPart", "RealPart", "-0.7", 1, "-0.2"),
        ("Damping", "Every damping ratio reaches 0.2", "DampingMissed", "Damping", "0.2", 3, ZP + " - 0.2"),
        ("DampingMissed", "Not every damping ratio reaches 0.3", "Damping", "Damping", "0.3", 1, ZP + " - 0.3"),
        ("FrequencyMin", "Every frequency reaches 0.1 Hz", "FrequencyMinMissed", "FrequencyMin", "0.1", 3, F1 + " - 0.1"),
        ("FrequencyMinMissed", "Not every frequency reaches 0.2 Hz", "FrequencyMin", "FrequencyMin", "0.2", 1, F1 + " - 0.2"),
        ("FrequencyMax", "Every frequency is at most 0.4 Hz", "FrequencyMaxExceeded", "FrequencyMax", "0.4", 3, "0.4 - " + F2),
        ("FrequencyMaxExceeded", "Not every frequency is at most 0.3 Hz", "FrequencyMax", "FrequencyMax", "0.3", 1, "0.3 - " + F2),
        ("TimeConstant", "Every time constant is at most 3 s", "TimeConstantExceeded", "TimeConstant", "3", 3, "1"),
        ("TimeConstantExceeded", "Not every time constant is at most 1.5 s", "TimeConstant", "TimeConstant", "1.5", 1, "-0.5")]
rows = [(n, d, f"pairs with <code>{p}</code> for the bound", dict(metric=R(EM + m), bound=R(b)), y, mg) for n, d, p, m, b, y, mg in BOTH]
s = Suite(LA, "EigenvalueCheck", LN + "EigenvalueCheck", EDOC)
rows[0] = ("Base", *rows[0][1:])
rows = [(n, d, ro.replace("<code>RealPart</code>", "<code>Base</code>"), m, y, mg) for n, d, ro, m, y, mg in rows]
rows += [("BandLow", "Only the mode above 0.2 Hz is checked: its time constant is 2 s", "pairs with <code>FrequencyMin</code> for <code>f &gt; fBandLo</code>",
          dict(metric=R(EM + "FrequencyMin"), bound=R("0.2"), fBandLo=R("0.2")), 3, F2 + " - 0.2"),
         ("BandHigh", "Only the mode below 0.2 Hz is checked", "pairs with <code>FrequencyMaxExceeded</code> for <code>f &lt; fBandHi</code>",
          dict(metric=R(EM + "FrequencyMax"), bound=R("0.3"), fBandHi=R("0.2")), 3, "0.3 - " + F1),
         ("EmptyBand", "No mode lies in the band", "pairs with <code>BandLow</code>: Undefined, margin 0",
          dict(metric=R(EM + "FrequencyMin"), bound=R("0.2"), fBandLo=R("1")), 4, "0"),
         ("NonDecaying", "An eigenvalue of +0.3 has no time constant", "pairs with <code>TimeConstant</code> for <code>re &lt; 0</code>: Violated without a finite margin",
          dict(metric=R(EM + "TimeConstant"), bound=R("3"), A=R("[0.3, 0, 0; 0, -0.5, 2; 0, -2, -0.5]")), 1, None),
         ("Integrator", "With tauSlow = 1.5 s the pair counts as undamped", "pairs with <code>Damping</code> for the integrator rule: its real part is 0",
          dict(metric=R(EM + "Damping"), bound=R("0.2"), tauSlow=R("1.5")), 1, "-0.2"),
         ("Parasitic", "With tauFast = 0.8 s the pair is left out", "pairs with <code>DampingMissed</code> for the parasitic cut: only the damping ratio 1 is left",
          dict(metric=R(EM + "Damping"), bound=R("0.3"), tauFast=R("0.8")), 3, "0.7"),
         ("Scale", "Margin in units of a scale of 0.5", "pairs with <code>Base</code>: the margin doubles", dict(metric=R(EM + "RealPart"), bound=R("-0.4"), scale=R("0.5")), 3, "0.2")]
eig(s, "EigenvalueCheck", rows, dict(nx=3, A=R(A3)))
DEC = [("RealPart: re < bound", "Base", "RealPartMissed"), ("Damping: zeta >= bound", "Damping", "DampingMissed"), ("FrequencyMin: f >= bound", "FrequencyMin", "FrequencyMinMissed"),
       ("FrequencyMax: f <= bound", "FrequencyMax", "FrequencyMaxExceeded"), ("TimeConstant: -1/re <= bound", "TimeConstant", "TimeConstantExceeded")]
for a, b, c in [*DEC, ("TimeConstant: re < 0", "TimeConstant", "NonDecaying"), ("mode checked: f > fBandLo", "BandLow", "EmptyBand"),
                ("mode checked: f < fBandHi", "FrequencyMaxExceeded", "BandHigh"), ("|re| <= 1/tauSlow", "Integrator", "Damping"), ("|lambda| > 1/tauFast", "Parasitic", "DampingMissed")]:
    s.decide("property of a mode", a, C(b), C(c))

BOX = "[-2, -3; 0, -3; 0, 3; -2, 3]"
s = Suite(LA, "EigenvaluesWithinRegion", LN + "EigenvaluesWithinRegion", EDOC + " The region is a rectangle, so the distance to its nearest side is read off.")
eig(s, "EigenvaluesWithinRegion", [
    ("Base", "All modes inside: the pair is 0.5 away from the imaginary axis", "pairs with <code>Outside</code>", dict(polygon=R(BOX)), 3, "0.5"),
    ("Outside", "The region ends at a real part of -0.7: the pair is 0.2 outside", "pairs with <code>Base</code> for <code>m &gt;= 0</code>", dict(polygon=R("[-2, -3; -0.7, -3; -0.7, 3; -2, 3]")), 1, "-0.2"),
    ("ConjugateOutside", "The region has no part below the real axis: the conjugate is 2 outside", "pairs with <code>Base</code> for the least of the mode and its conjugate",
     dict(polygon=R("[-2, 0; 0, 0; 0, 3; -2, 3]")), 1, "-2"),
    ("Parasitic", "The pair is outside but faster than tauFast = 0.8 s", "pairs with <code>Outside</code> for the modes kept", dict(polygon=R("[-2, -3; -0.7, -3; -0.7, 3; -2, 3]"), tauFast=R("0.8")), 3, "0.3"),
    ("Scale", "Margin in units of a scale of 0.5", "pairs with <code>Base</code>: the margin doubles", dict(polygon=R(BOX), scale=R("0.5")), 3, "1")], dict(nx=3, A=R(A3)))
eig(s, "EigenvaluesWithinRegion", [("OnBoundary", "The only eigenvalue, -1, lies on the boundary of the region", "pairs with <code>Outside</code> for <code>m &gt;= 0</code>: the boundary belongs to the region",
                                   dict(nx=1, A=R("[-1]"), polygon=R("[-2, -2; -1, -2; -1, 2; -2, 2]")), 3, "0")], {})
s.decide("property of a mode", "m >= 0", C("Base") + "; at 0: " + C("OnBoundary"), C("Outside"))
s.decide("property of a mode", "k <= n", C("Outside"), C("Parasitic"))

TDOC = "Referent: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w &plusmn; i w sqrt(1 - zeta^2), w = 2 pi f."
W1 = "2*Modelica.Constants.pi"
s = Suite(LA, "ModeTableCheck", LN + "ModeTableCheck", TDOC)
T2 = dict(nModes=2, f=R("{1, 3}"), zeta=R("{0.1, 0.3}"))
mt = lambda m, b, **k: dict(metric=R(EM + m), bound=R(b), **{a: R(str(x)) if not isinstance(x, bool) else x for a, x in k.items()})
eig(s, "ModeTableCheck", [
    ("Base", "Every damping ratio reaches 0.05", "pairs with <code>DampingMissed</code>", mt("Damping", "0.05"), 3, "0.05"),
    ("DampingMissed", "Not every damping ratio reaches 0.2", "pairs with <code>Base</code> for the bound", mt("Damping", "0.2"), 1, "-0.1"),
    ("RealPart", "Every real part is below -0.5", "the predicate of the real part on a table", mt("RealPart", "-0.5"), 3, f"0.1*{W1} - 0.5"),
    ("TimeConstant", "Every time constant is at most 1 s", "the predicate of the time constant on a table", mt("TimeConstant", "1"), 1, f"1 - 10/({W1})"),
    ("FrequencyMin", "Every frequency reaches 0.5 Hz", "pairs with <code>UndampedFrequency</code>", mt("FrequencyMin", "0.5"), 3, "0.5"),
    ("FrequencyMax", "Not every frequency is at most 2 Hz", "pairs with <code>MassFilter</code>", mt("FrequencyMax", "2"), 1, "-1"),
    ("MassFilter", "The mode of 3 Hz carries too little mass to be checked", "pairs with <code>FrequencyMax</code> for <code>meff &gt;= meffMin</code>",
     mt("FrequencyMax", "2", meff="{0.6, 0.05}", meffMin="0.1"), 3, "1"),
    ("Band", "Only the mode above 2 Hz is checked", "pairs with <code>DampingMissed</code> for the band", mt("Damping", "0.2", fBandLo="2"), 3, "0.1"),
    ("Undamped", "Without a damping column the damping is unknown", "pairs with <code>Base</code> for <code>damped</code>: Undefined", mt("Damping", "0.05", damped=False), 4, "0"),
    ("UndampedFrequency", "Without a damping column a frequency is still decided", "pairs with <code>Undamped</code> for the metric", mt("FrequencyMin", "0.5", damped=False), 3, "0.5"),
    ("UndampedFrequencyMax", "Without a damping column an upper frequency limit is still decided", "pairs with <code>Undamped</code> for the metric", mt("FrequencyMax", "2", damped=False), 1, "-1"),
    ("AtBound", "The least damping ratio is exactly the bound", "pairs with <code>DampingMissed</code>: the bound itself is allowed", mt("Damping", "0.1"), 3, "0"),
    ("Scale", "Margin in units of a scale of 0.5", "pairs with <code>Base</code>: the margin doubles", mt("Damping", "0.05", scale="0.5"), 3, "0.1")], T2)
s.decide("known", "damped", C("Base"), C("Undamped"))
s.decide("known", "metric == FrequencyMin", C("UndampedFrequency"), C("Undamped"))
s.decide("known", "metric == FrequencyMax", C("UndampedFrequencyMax"), C("Undamped"))
s.decide("mode checked", "meff >= meffMin", C("FrequencyMax"), C("MassFilter"))
s = Suite(LA, "ModesWithinRegion", LN + "ModesWithinRegion", TDOC)
eig(s, "ModesWithinRegion", [
    ("Base", "Both modes left of the imaginary axis", "pairs with <code>Outside</code>", dict(polygon=R("[-20, -30; 0, -30; 0, 30; -20, 30]")), 3, f"0.1*{W1}"),
    ("Outside", "The region ends at a real part of -1: the slow mode is outside", "pairs with <code>Base</code> for <code>m &gt;= 0</code>", dict(polygon=R("[-20, -30; -1, -30; -1, 30; -20, 30]")), 1, f"0.1*{W1} - 1"),
    ("Undamped", "Without a damping column the real parts are unknown", "pairs with <code>Base</code> for <code>damped</code>: Undefined", dict(polygon=R("[-20, -30; 0, -30; 0, 30; -20, 30]"), damped=False), 4, "0"),
    ("Scale", "Margin in units of a scale of 0.5", "pairs with <code>Base</code>: the margin doubles", dict(polygon=R("[-20, -30; 0, -30; 0, 30; -20, 30]"), scale=R("0.5")), 3, f"0.2*{W1}")], T2)
eig(s, "ModesWithinRegion", [("OnBoundary", "An undamped mode of 1 rad/s lies on the boundary of the region, its conjugate on a corner", "pairs with <code>Outside</code> for <code>m &gt;= 0</code>: the boundary belongs to the region",
                             dict(nModes=1, f=R("{1/(2*Modelica.Constants.pi)}"), zeta=R("{0}"), polygon=R("[-20, -1; 0, -1; 0, 3; -20, 3]")), 3, "0")], {})
s.decide("property of a mode", "damped", C("Base"), C("Undamped"))
s.decide("property of a mode", "m >= 0", C("Base") + "; at 0: " + C("OnBoundary"), C("Outside"))

s = Suite(LA, "Functions", "Requirements.LinearAnalysis", "The functions that read tables and matrices and convert modes. Referent: a small file with known contents, and the closed forms of the eigenvalues.")
FILE = ("  parameter String file = Modelica.Utilities.Files.loadResource(\"modelica://Testing/Resources/Data/Modes.csv\") \"Table with the columns mode, f, zeta, meff_x\";\n")
values(s, "ModeTable", "Columns of a mode table", "a column found and not found, the last column, a quoted name", [
    ("f[1]", "1.5"), ("f[2]", "4"), ("m[1]", "0.625"), ("m[2]", "0.25"), "hasZeta", "not hasOther", f"{LN}columnIndex(\"mode,f, zeta \", \"zeta\") == 3",
    f"{LN}columnIndex(\"mode,f\", \"g\") == 0", f"{LN}columnIndex(\"\\\"mode\\\",f\", \"mode\") == 1"],
    FILE + f"  parameter Real f[2] = {LN}readModeColumn(file, 2, \"f\") \"Column f\";\n  parameter Real m[2] = {LN}readModeColumn(file, 2, \"meff_x\") \"The last column\";\n"
    f"  parameter Boolean hasZeta = {LN}hasModeColumn(file, \"zeta\") \"The column exists\";\n  parameter Boolean hasOther = {LN}hasModeColumn(file, \"meff_z\") \"The column does not exist\";\n")
values(s, "Modes", "Modes of a matrix and matrix of modes", "round trip: the matrix built from a mode table has the table's eigenvalues", [
    "n == 2", ("re[1]", f"-0.1*{W1}"), ("im[1]", f"{W1}*sqrt(0.99)"), ("re[2]", f"-0.9*{W1}"), ("im[2]", f"3*{W1}*sqrt(0.91)"),
    ("e[1]", f"-0.1*{W1}"), ("e[2]", f"-0.9*{W1}")],
    f"  parameter Real A[4, 4] = {LN}stateMatrixOfModes({{3, 1}}, {{0.3, 0.1}}) \"Two modes, the fast one first\";\n"
    f"  Real e[2] = {LN}eigenvaluesOfModes({{1, 3}}, {{0.1, 0.3}}) \"Real parts from the table\";\n"
    "  Real re[4] \"Real parts of the modes\";\n  Real im[4] \"Imaginary parts of the modes\";\n  Integer n \"Number of modes\";\n", tol="1e-8")
s.models[-1]["eq"] = f"  (re, im, n) = {LN}modes(A);\n"
values(s, "StateMatrix", "A state matrix read from a MATLAB v4 file", "the reader against the same matrix built from its data", [
    ("A[1, 1]", "0"), ("A[1, 2]", "1"), ("A[2, 1]", "A21"), ("A[2, 2]", "A22")],
    "  parameter String file = Modelica.Utilities.Files.loadResource(\"modelica://Requirements/Resources/Data/SecondOrderLinearization.mat\") \"The library's example file\";\n"
    f"  parameter Real A[2, 2] = {LN}readStateMatrix(file, 2) \"Matrix A of the file\";\n"
    "  constant Real A21 = -4 \"Known value\";\n  constant Real A22 = -0.8 \"Known value\";\n")

# ---- Utilities, Units --------------------------------------------------------------------------------------------------------
UT = "Requirements.Utilities."
s = Suite("Functions", "Polygon", "Requirements.Utilities", "Referent: distances read off polygons with right angles.")
Lp = "[0, 0; 4, 0; 4, 4; 2, 4; 2, 2; 0, 2]"
values(s, "Distance", "Signed distance of points to a concave polygon", "inside, outside, in the notch, on an edge, on a corner, both orientations", [
    (f"{UT}distancePointToPolygon(L, {{{p}}})", d) for p, d in (("1, 1", "1"), ("3, 3", "1"), ("1, 3", "-1"), ("5, 1", "-1"), ("-3, -4", "-5"), ("2, 3", "0"), ("4, 4", "0"), ("7, 8", "-5"))]
    + [(f"{UT}distancePointToPolygon({{L[7 - i, :] for i in 1:6}}, {{1, 1}})", "1"), (f"{UT}distancePointToPolygon({{L[7 - i, :] for i in 1:6}}, {{1, 3}})", "-1")],
    f"  constant Real L[6, 2] = {Lp} \"An L-shaped polygon\";\n")
values(s, "Inside", "Points inside, on and outside a triangle", "each condition of the crossing rule and of the edge rule", [
    f"{UT}isInsidePolygon(T, {{1, 1}})", f"not {UT}isInsidePolygon(T, {{3, 3}})", f"{UT}isInsidePolygon(T, {{2, 2}})", f"{UT}isInsidePolygon(T, {{0, 2}})", f"{UT}isInsidePolygon(T, {{0, 0}})",
    f"not {UT}isInsidePolygon(T, {{-1, 0}})", f"not {UT}isInsidePolygon(T, {{5, 0}})", f"not {UT}isInsidePolygon(T, {{0, 5}})", f"not {UT}isInsidePolygon(T, {{1, -1}})",
    f"{UT}isInsidePolygon(S, {{3, 3}})", f"{UT}isInsidePolygon(S, {{5, 1}})", f"{UT}isInsidePolygon(S, {{1, 5}})", f"{UT}isInsidePolygon(S, {{2, 1}})", f"not {UT}isInsidePolygon(S, {{3.5, 3}})", f"not {UT}isInsidePolygon(S, {{0.5, 3}})"],
    "  constant Real T[3, 2] = [0, 0; 4, 0; 0, 4] \"A triangle\";\n  constant Real S[3, 2] = [1, 1; 5, 1; 1, 5] \"The triangle away from the origin\";\n")
s = Suite("Functions", "Units", "Requirements.Units", "Referent: the definitions of the units (the foot is 0.3048 m exactly).")
UN = {"ms": "1000", "mm": "1000", "cm": "100", "km": "1e-3", "ft": "1/0.3048", "kft": "1/304.8", "g": "1000", "kgpmin": "60", "ftps": "1/0.3048", "ftpmin": "60/0.3048",
      "kPa": "1e-3", "MPa": "1e-6", "mbar": "1e-2", "kW": "1e-3", "percent": "100", "kJ": "1e-3", "degps": "180/Modelica.Constants.pi", "degps2": "180/Modelica.Constants.pi",
      "lpmin": "60000", "m3ph": "3600", "kJpkg": "1e-3", "gpkg": "1000", "mH": "1000", "uH": "1e6", "mWb": "1000", "kOhm": "1e-3", "MOhm": "1e-6", "mOhm": "1000", "uF": "1e6",
      "nF": "1e9", "pF": "1e12", "kVA": "1e-3", "kvar": "1e-3", "kJpkgK": "1e-3", "gpcm3": "1e-3", "mPas": "1000", "cm2": "1e4", "mm2": "1e6", "mT": "1000", "barps": "1e-5",
      "Kpmin": "60", "mmps": "1000"}
CV = "Requirements.Units.Conversions."
values(s, "Conversions", f"All {2 * len(UN)} conversion functions", "each factor, and each inverse", [
    f"abs({CV}to_{k}(2)/(2*({v})) - 1) < 1e-12" for k, v in UN.items()] + [f"abs({CV}from_{k}(2)*({v})/2 - 1) < 1e-12" for k, v in UN.items()])
PH = "Requirements.Units.Phasors."
pi = "Modelica.Constants.pi"
values(s, "Phasors", "Polar and rectangular form of phasors", "every quadrant, and the wrapping on both sides", [
    (f"{PH}magnitude(-3, 4)", "5"), (f"{PH}phaseAngle(-1, 1)", f"0.75*{pi}"), (f"{PH}phaseAngle(-1, -1)", f"-0.75*{pi}"), (f"{PH}phaseAngle(1, -1)", f"-0.25*{pi}"),
    (f"{PH}realPart(2, {pi}/3)", "1"), (f"{PH}imaginaryPart(2, {pi}/6)", "1"), (f"{PH}wrapAngle(3.5*{pi})", f"-0.5*{pi}"), (f"{PH}wrapAngle(-2.5*{pi})", f"-0.5*{pi}"),
    (f"{PH}wrapAngle(0.5*{pi})", f"0.5*{pi}"), (f"{PH}phaseDifference(0.9*{pi}, -0.9*{pi})", f"-0.2*{pi}")])
s = Suite("Functions", "SlidingWindow", "Requirements.Internal.SlidingWindow", "The library's own test functions: they stop the run with an error when a value is wrong.")
s.model("OwnTests", "Calls the three test functions of the library", "maximum and accumulated duration, and the overflow of the buffer", [], 1,
        decl="  Boolean passed(start=false, fixed=true) \"= true, once the test functions have returned\";",
        eq="  when sample(0.5, 10) then\n    passed = Testing.Utilities.runSlidingWindowTests(time);\n  end when;\n", passed=None)
s.models[-1]["passed"] = None

s.model("Contents", "The contents of the buffer in a sequence worked out by hand", "values that stay, values that leave, one exactly one window old, the empty buffer, and once around the ring", [], 1,
        decl="  Integer nFail(start=-1, fixed=true) \"Number of deviations; -1 before the call\";\n  Boolean passed = nFail == 0 \"= true, if every value agreed\";",
        eq="  when sample(0.5, 10) then\n    nFail = Testing.Utilities.ringBufferDeviations(time);\n  end when;\n", passed=None)
s.models[-1]["passed"] = None

# ---- Sources -----------------------------------------------------------------------------------------------------------------
SR = "Requirements.Sources."
s = Suite("Sources", "ConstantsAndTables", "Requirements.Sources", "Referent: the values given.")
s.model("Constants", "Constants, expressions and a property table", "each block with a value other than its default", [
    Comp(SR + "RealConstant", "rc", dict(c=R("2.5")), "Real constant", 0), Comp(SR + "IntegerConstant", "ic", dict(c=7), "Integer constant", 0),
    Comp(SR + "BooleanConstant", "bc", dict(c=False), "Boolean constant", 0), Comp(SR + "PropertyConstant", "pc", dict(c=R("P.Undecided")), "Property constant", 0),
    Comp(SR + "RealExpression", "re", dict(y=R("3*time")), "Real expression", 1), Comp(SR + "IntegerExpression", "ie", dict(y=R("if time < 2 then 4 else 5")), "Integer expression", 1),
    Comp(SR + "BooleanExpression", "be", dict(y=R("time >= 2")), "Boolean expression", 1),
    Comp(SR + "PropertyTable", "pt", dict(table=R("[0, 4; 1, 2; 2, 3; 3, 1]")), "Property table", 1),
    Comp(CR, "rcCheck", {"actual": R("rc.y"), "y0": R("{2.5}")}, "Real constant", 2), Comp(CI, "icCheck", {"actual": R("ic.y"), **tl("I", (0, 7))}, "Integer constant", 2),
    Comp(CB, "bcCheck", {"actual": R("bc.y"), **tl("B", (0, False))}, "Boolean constant", 2), Comp(CP, "pcCheck", {"actual": R("pc.y"), **tl("P", (0, 2))}, "Property constant", 2),
    Comp(CR, "reCheck", {"actual": R("re.y"), "slope": R("{3}")}, "Real expression", 3), Comp(CI, "ieCheck", {"actual": R("ie.y"), **tl("I", (0, 4), (2, 5))}, "Integer expression", 3),
    Comp(CB, "beCheck", {"actual": R("be.y"), **tl("B", (0, False), (2, True))}, "Boolean expression", 3),
    Comp(CP, "ptCheck", {"actual": R("pt.y"), **tl("P", (0, 4), (1, 2), (2, 3), (3, 1))}, "Property table", 3)], 4)
s = Suite("Sources", "SignalsFromFile", "Requirements.Sources.PartialSignalsFromFile",
          "Referent: the numbers in <code>Resources/Data/Signals.csv</code>: x rises from 1 to 5 in 2 s, jumps to 3 and falls to 2 at 5 s, so its derivative is 2, 0, -0.5 and 0; b and n change at 2 s and 4 s.")


def reader(stop, **par):
    d = dict(fileName=R("\"modelica://Testing/Resources/Data/Signals.csv\""), extrapolateHold=True, rowEvents=False, runTimeFileName=R("\"\""))
    d.update(par)
    return [Comp(U + "SignalReader", "dut", d, "Reader of the columns x, b and n", 1),
            Comp(CR, "xCheck", {"actual": R("dut.x"), "t": R("{0, 2, 3, 5}"), "y0": R("{1, 3, 3, 2}"), "slope": R("{2, 0, -0.5, 0}"), "tol": R("1e-6")}, "Column x", 2),
            Comp(CR, "dxCheck", {"actual": R("der(dut.x)"), "t": R("{0, 2, 3, 5}"), "y0": R("{2, 0, -0.5, 0}"), "tol": R("1e-6")}, "Time derivative of column x", 3),
            Comp(CB, "bCheck", {"actual": R("dut.b"), **tl("B", (0, False), (2, True), (4, False))}, "Column b", 2),
            Comp(CI, "nCheck", {"actual": R("dut.n"), **tl("I", (0, 0), (2, -3), (4, 12))}, "Column n", 2)]


s.model("Base", "Interpolation, an event row, and the last row held", "every column type, inside and after the file's range", reader(7), 7)
s.variant("RowEvents", "The solver stops at every row", "pairs with <code>Base</code> for <code>rowEvents</code>: the same values", reader(7, rowEvents=True), 7)
s.variant("WithinRange", "The run ends inside the file's range, without extrapolation", "pairs with <code>Base</code> for <code>extrapolateHold</code>; "
          "beyond the range the reader must stop the run (see the refusal cases)", reader(fr("5.8"), extrapolateHold=False), fr("5.8"))
s.variant("RunTimeFile", "The file is named at run time", "pairs with <code>Base</code> for <code>runTimeFileName</code>",
          reader(7, fileName=R("\"modelica://Testing/Resources/Data/Modes.csv\""), runTimeFileName=R("Modelica.Utilities.Files.loadResource(\"modelica://Testing/Resources/Data/Signals.csv\")")), 7)
s.decide("file read", "isEmpty(runTimeFileName)", C("Base"), C("RunTimeFile"))

# ---- Verify ------------------------------------------------------------------------------------------------------------------------
VF = "Verify"
PR = Prop((0, 4), (1, 2), (2, 1), (3, 3), ("3.2", 1), (4, 3), (6, 1), ("8.5", 3), (10, 4), (11, 1), (12, 4))
MG = PWL((0, 5), (2, 0, -1), (3, "0.4"), ("3.2", 0, -1), (4, 2, "-1"), (6, 0, -1), (7, -1, "0.4"), ("8.5", "0.1", "0.1"), (11, "-0.5"), (12, 3))


def stats(prop, marg, mind, gap, stop, method="Continuous", use=True, tol="0.03"):
    edges = [x[0] for x in prop.seg] + [fr(stop)]
    v = []
    for (a, c, *_), b in zip(prop.seg, edges[1:]):
        if c == 1:
            v.append((a, b))

    def episodes(t):
        ep = []
        for a, b in v:
            if a <= t:
                if ep and a - ep[-1][1] <= fr(gap):
                    ep[-1][1] = min(b, t)
                else:
                    ep.append([a, min(b, t)])
        return ep
    counted = lambda t: [e for e in episodes(t) if e[1] - e[0] >= fr(mind)]
    n = lambda t: len(counted(t))
    tot = lambda t: sum((min(b, t) - a for a, b in v if a <= t), F(0))
    cur = lambda t: sum((t - a for a, b in v if a <= t < b), F(0))
    lon = lambda t: max((b - a for a, b in counted(t)), default=F(0))
    ap = lambda t: sum((min(b, t) - a for (a, c, *_), b in zip(prop.seg, edges[1:]) if c != 4 and a <= t), F(0))

    def least(t, keep):
        best = None
        k = 0
        while F(k, 100) <= t:
            x = F(k, 100) + F(1, 2000)
            if x > t:
                x = t
            if keep(x):
                m = marg.at(x)
                best = m if best is None or m < best else best
            k += 1
        if keep(t):
            best = marg.at(t) if best is None else min(best, marg.at(t))
        return F(0) if best is None else best
    dec = lambda x: int(prop.at(x)) in (1, 3)
    end = fr(stop) - F(1, 20)
    fin = f"time > {lit(fr(stop) - F(1, 10))}"
    d = dict(property=R("p_.y"), minDuration=mind, mergeGap=gap, method=R("Requirements.Types.WorstMarginMethod." + method), useMargin=use)
    c = [stim("p_", prop, "Stimulus of property"), stim("m_", marg, "Stimulus of margin"),
         Comp("Requirements.Verify.ViolationStatistics", "dut", {**d, "margin": R("m_.y")}, "Block under test", 1),
         Comp(CI, "nCheck", {"actual": R("dut.nViolations"), **check_mods(n, "Integer", stop)}, "Number of episodes", 2),
         Comp(CR, "totalCheck", {"actual": R("dut.totalDuration"), **check_mods(tot, "Real", stop)}, "Total time violated", 2),
         Comp(CR, "currentCheck", {"actual": R("dut.currentDuration"), **check_mods(cur, "Real", stop)}, "Duration of the running violation", 2),
         Comp(CR, "longestCheck", {"actual": R("dut.longestDuration"), **check_mods(lon, "Real", stop)}, "Longest episode", 2),
         const("fractionCheck", "dut.violatedFraction", lit(tot(end) / ap(end)) if False else f"{float(tot(end)):.10g}/{float(ap(end)):.10g}", "1e-6", fin)]
    el = [e for e in counted(end) if e[1] - e[0] == lon(end)]
    c.append(const("startCheck", "dut.tLongestStart", lit(el[0][0]) if el else "0", "1e-6", fin))
    ep = episodes(end)
    c.append(const("worstCheck", "dut.worstMargin", f"{float(least(end, dec)) if use else 0:.6g}", tol, fin))
    inlast = (lambda x: int(prop.at(x)) == 1 and x >= ep[-1][0]) if ep else (lambda x: False)
    c.append(const("episodeCheck", "dut.episodeWorstMargin", f"{float(least(end, inlast)) if use else 0:.6g}", tol, fin))
    return c


s = Suite(VF, "ViolationStatistics", "Requirements.Verify.ViolationStatistics",
          "Referent: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. "
          "The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03.")
s.model("Base", "Four violations, one of them after a gap of 0.2 s, one after an inapplicable phase", "each output, every violation counted", stats(PR, MG, 0, 0, 14), 14)
s.variant("MergeGap", "Violations less than 0.3 s apart are one episode", "pairs with <code>Base</code> for <code>time - tEpisodeEnd &lt;= mergeGap</code>", stats(PR, MG, 0, fr("0.3"), 14), 14)
s.variant("MinDuration", "Episodes shorter than 0.9 s are not counted", "pairs with <code>Base</code> for <code>episodeDuration &gt;= minDuration</code>", stats(PR, MG, fr("0.9"), 0, 14), 14)
s.variant("MergedAndLong", "Merged episodes count when they are long enough together", "pairs with <code>MinDuration</code> for the gap", stats(PR, MG, fr("1.8"), fr("0.3"), 14), 14)
s.variant("Ratchet", "The worst margin by the ratchet method", "pairs with <code>Base</code> for <code>method</code>: the same margins", stats(PR, MG, 0, 0, 14, "Ratchet"), 14)
s.variant("RunningViolation", "The run ends during the third episode", "pairs with <code>Base</code> for <code>violated</code> at the end: the running episode is included", stats(PR, MG, 0, 0, 8), 8)
s.variant("NeverViolated", "The property is decided and never violated", "pairs with <code>Base</code>: no episode, the closest call as worst margin",
          stats(Prop((0, 4), (1, 3)), PWL((0, -1), (1, 3, -1), (3, 1, "0.5")), 0, 0, 8), 8)
s.variant("ViolatedAtStart", "The property is violated from the start", "pairs with <code>Base</code> for <code>violated</code> at initialization",
          stats(Prop((0, 1), ("1.5", 3), (4, 1), (5, 3)), PWL((0, -1), ("1.5", 1), (4, -2), (5, 1)), 0, 0, 8), 8)
s.model("NoMargin", "Without the margin input the margins are 0", "pairs with <code>Base</code> for <code>useMargin</code>",
        [x if x.name != "dut" else Comp(x.cls, x.name, {k: v for k, v in x.mods.items() if k != "margin"}, x.doc, x.col) for x in stats(PR, MG, 0, 0, 14, use=False)], 14)
s.decide("new episode", "time - tEpisodeEnd <= mergeGap", C("MergeGap"), C("Base"))
s.decide("episode counted", "duration >= minDuration", C("Base"), C("MinDuration"))
s.decide("duration of the episode", "violated", C("RunningViolation"), C("Base"))
s.decide("worst margin", "decided", C("Base"), C("Base"))
s.decide("Conditional input margin", "useMargin", C("Base"), C("NoMargin"))
s.decide("method", "method == Continuous", C("Base"), C("Ratchet"))

s = Suite(VF, "Requirement", "Requirements.Verify.Requirement",
          "Referent: the documented verdict of a run and the documented format of the log line. The verdict is taken at a fixed instant (<code>useEvaluationTime</code>), so that the test "
          "can read the log file afterwards; <code>AtTheEnd</code> takes it at <code>terminal()</code>.")
RQ = "Requirements.Verify.Requirement"


def req(name, desc, role, comps, lines, sat, n, stop=7, decl="", at=5):
    log = f"Testing_{s.name}_{name}_log"
    d = (f"  inner Requirements.Interfaces.ObservationID observationID(name=\"rig\") \"Name of the observed instance\";\n"
         f"  inner Requirements.Verify.PrintViolations printViolations(\n    logFile=\"{log}.txt\",\n    htmlFile=\"{log}.html\",\n    useEvaluationTime=true,\n    evaluationTime={at}) \"Collects the verdicts\";\n"
         "  Integer nFail(start=0, fixed=true) \"Number of missing or wrong log lines\";\n  Boolean passed(start=false, fixed=true) \"= true, if the log file and the satisfaction are as documented\";" + decl)
    e = "  when time >= 6 then\n    nFail = " + "\n      + ".join(f"(if Testing.Utilities.countLinesWith(\"{log}.txt\", {ln}, time) == 1 then 0 else 1)" for ln in lines)
    e += (f"\n      + (if Testing.Utilities.countLinesWith(\"{log}.txt\", \",\", time) == {n} then 0 else 1);\n    passed = nFail == 0 and abs(printViolations.satisfaction - {sat}) < 1e-6;\n  end when;\n")
    s.model(name, desc, role, comps, stop, decl=d, eq=e)
    s.models[-1]["passed"] = None


ln = lambda verdict, inst, rest, model="Base": f"\"{verdict},rig,{model}.{inst},{rest}\""
req("Base", "Four requirements with the four verdicts", "Violated, Undecided and Undefined (both untested), Satisfied", [
    Comp(U + "PropertySignal", "p_", dict(t=R("{0, 1, 2, 3, 4}"), c=R("{P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Satisfied}")), "Violated at 2 s, two attempts", 0),
    Comp(U + "PropertySignal", "q_", dict(t=R("{0, 1, 2}"), c=R("{P.Undefined, P.Undecided, P.Satisfied}")), "Satisfied from 2 s on", 0),
    Comp(RQ, "violated", dict(property=R("p_.y"), text=R("\"first\"")), "Violated once, then satisfied", 1), Comp(RQ, "undecided", dict(property=R("P.Undecided"), text=R("\"second\"")), "Never decided", 1),
    Comp(RQ, "undefined", dict(property=R("P.Undefined"), text=R("\"third\"")), "Never applicable", 1), Comp(RQ, "satisfied", dict(property=R("q_.y"), text=R("\"fourth\"")), "Satisfied", 1)],
    [ln("Violated", "violated", "2,2,first"), ln("Untested", "undecided", "1,second"), ln("Untested", "undefined", "0,third"), ln("Satisfied", "satisfied", "1,fourth")], "50", 4)
req("ViolatedLater", "A violation after the evaluation instant does not count", "pairs with <code>Base</code> for <code>time &lt; evaluationTime</code>", [
    Comp(U + "PropertySignal", "p_", dict(t=R("{0, 5.5}"), c=R("{P.Satisfied, P.Violated}")), "Violated after 5 s", 0), Comp(RQ, "late", dict(property=R("p_.y"), text=R("\"late\"")), "Satisfied at 5 s", 1)],
    [ln("Satisfied", "late", "1,late", "ViolatedLater")], "100", 1)
req("InitiallyViolated", "Violated at the start only", "pairs with <code>Base</code> for the verdict at initialization", [
    Comp(U + "PropertySignal", "p_", dict(t=R("{0, 1}"), c=R("{P.Violated, P.Satisfied}")), "Violated in the first second", 0), Comp(RQ, "start", dict(property=R("p_.y"), text=R("\"start\"")), "Violated at 0", 1)],
    [ln("Violated", "start", "0,1,start", "InitiallyViolated")], "0", 1)
req("BooleanRequirements", "Boolean requirements: always true, and false for a while", "both values of the input", [
    Comp(U + "BooleanSignal", "b_", dict(y0=True, t=R("{3, 4}")), "False from 3 s to 4 s", 0),
    Comp("Requirements.Verify.BooleanRequirement", "kept", dict(u=R("true"), text=R("\"kept\"")), "Always true", 1),
    Comp("Requirements.Verify.BooleanRequirement", "broken", dict(u=R("b_.y"), text=R("\"broken\"")), "False once", 1)], [ln("Satisfied", "kept", "1,kept", "BooleanRequirements"), ln("Violated", "broken", "3,1,broken", "BooleanRequirements")], "50", 2)
req("Statistics", "The statistics are logged beside the verdict", "pairs with <code>Base</code> for <code>computeStatistics</code> and <code>useMargin</code>: "
    "one violation of 2 s in 5 s of applicable time, a fraction of 0.4", [
    Comp(U + "PropertySignal", "p_", dict(t=R("{0, 1, 3}"), c=R("{P.Satisfied, P.Violated, P.Satisfied}")), "Violated from 1 s to 3 s", 0),
    Comp(RQ, "logged", dict(property=R("p_.y"), text=R("\"logged\""), computeStatistics=True, useMargin=True, margin=R("if time < 1 then 1 elseif time < 3 then -0.5 else 1")), "With statistics", 1)],
    [ln("Violated", "logged", "1,1,logged", "Statistics"), "\"Statistics,rig,Statistics.logged,1,2,0.4,2,1,-0.5,1,0,0\""], "0", 2)
req("AtTheInstant", "The property changes exactly at the evaluation instant", "pairs with <code>ViolatedLater</code>: the value that the property takes at the evaluation instant counts", [
    Comp(U + "PropertySignal", "p_", dict(t=R("{0, 5}"), c=R("{P.Satisfied, P.Violated}")), "Violated from 5 s on", 0), Comp(U + "PropertySignal", "q_", dict(t=R("{0, 5}"), c=R("{P.Undecided, P.Violated}")), "Decided at 5 s: Violated", 0),
    Comp(U + "PropertySignal", "r_", dict(t=R("{0, 5}"), c=R("{P.Undecided, P.Satisfied}")), "Decided at 5 s: Satisfied", 0), Comp(U + "PropertySignal", "v_", dict(t=R("{0, 5}"), c=R("{P.Satisfied, P.Undefined}")), "No longer applicable at 5 s", 0),
    Comp(RQ, "lost", dict(property=R("p_.y"), text=R("\"lost\"")), "Satisfied before 5 s", 1), Comp(RQ, "missed", dict(property=R("q_.y"), text=R("\"missed\"")), "Undecided before 5 s", 1),
    Comp(RQ, "met", dict(property=R("r_.y"), text=R("\"met\"")), "Undecided before 5 s", 1), Comp(RQ, "over", dict(property=R("v_.y"), text=R("\"over\"")), "Satisfied before 5 s", 1)],
    [ln("Violated", "lost", "5,1,lost", "AtTheInstant"), ln("Violated", "missed", "5,1,missed", "AtTheInstant"), ln("Satisfied", "met", "1,met", "AtTheInstant"), ln("Satisfied", "over", "1,over", "AtTheInstant")], "50", 4)
BRIEF = ("\n  Boolean at3(start=false, fixed=true) = time >= 3 \"3 s reached\";\n  Boolean at3b(start=false, fixed=true) = pre(at3) \"One event iteration later\";\n  Boolean at3c(start=false, fixed=true) = pre(at3b) \"Two event iterations later\";"
         "\n  Boolean at5(start=false, fixed=true) = time >= 5 \"5 s reached\";\n  Boolean at5b(start=false, fixed=true) = pre(at5) \"One event iteration later\";\n  Boolean at5c(start=false, fixed=true) = pre(at5b) \"Two event iterations later\";")
brief = lambda k, base, short, last: R(f"if at{k} and not at{k}{last} then P.{short} else P.{base}")
req("BriefValues", "Values that last for one or two event iterations only", "pairs with <code>AtTheInstant</code> for the values that are taken back: the property has its old value again at the end of the same event, at 3 s and at the evaluation instant", [
    *[Comp(RQ, f"violated{k}{x}", dict(property=brief(k, "Satisfied", "Violated", x), text=R(f"\"violated{k}{x}\"")), f"Violated at {k} s for {n}", 1) for k in "35" for x, n in (("b", "one iteration"), ("c", "two iterations"))],
    *[Comp(RQ, f"decided{k}{x}", dict(property=brief(k, "Undecided", "Satisfied", x), text=R(f"\"decided{k}{x}\"")), f"Satisfied at {k} s for {n}", 1) for k in "35" for x, n in (("b", "one iteration"), ("c", "two iterations"))]],
    [ln("Satisfied", f"violated{k}{x}", f"1,violated{k}{x}", "BriefValues") for k in "35" for x in "bc"] + [ln("Untested", f"decided{k}{x}", f"1,decided{k}{x}", "BriefValues") for k in "35" for x in "bc"], "75", 8, decl=BRIEF)
SPECTRUM = lambda limit, cond: dict(condition=R(cond), u=R("(if time < 2.5 then 0.1 else 5)*sin(4*Modelica.Constants.pi*time)"), f_resolution=1, f_max=10, storeFFTonFile=False, maxAmplitude=R(f"[0, {limit}; 10, {limit}]"))
req("SpectrumAtTheInstant", "The last spectrum is computed at the evaluation instant, from a buffer that is half full", "pairs with <code>Base</code> for a check block that decides at the evaluation instant only", [
    Comp("Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain", "twice", SPECTRUM("0.5", "time >= 1 and time < 1.5 or time >= 4.47"), "Satisfied at 2 s, violated at 5 s", 0),
    Comp("Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain", "once", SPECTRUM("0.5", "time >= 4.47"), "Violated at 5 s", 0),
    Comp("Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain", "open", SPECTRUM("50", "time >= 4.47"), "Below the limit at 5 s, but the buffer is not full: Undecided", 0),
    Comp(RQ, "lost", dict(property=R("twice.y"), text=R("\"lost\"")), "Satisfied, then violated", 1), Comp(RQ, "missed", dict(property=R("once.y"), text=R("\"missed\"")), "Violated", 1), Comp(RQ, "unknown", dict(property=R("open.y"), text=R("\"unknown\"")), "Never decided", 1)],
    [ln("Violated", "lost", "5,1,lost", "SpectrumAtTheInstant"), ln("Violated", "missed", "5,1,missed", "SpectrumAtTheInstant"), ln("Untested", "unknown", "1,unknown", "SpectrumAtTheInstant")], "1/6*100", 3)
END = "Testing_Requirement_AtTheEnd_log"
s.model("AtTheEnd", "The verdict at the end of the run (<code>terminal()</code>), with properties that change exactly there", "pairs with <code>AtTheInstant</code> for <code>useEvaluationTime</code>. A tool without <code>terminal()</code> writes no verdict; the test then shows nothing", [
    Comp(U + "PropertySignal", "p_", dict(t=R("{0, 5}"), c=R("{P.Satisfied, P.Violated}")), "Violated at 5 s", 0), Comp(U + "PropertySignal", "q_", dict(t=R("{0, 5}"), c=R("{P.Undecided, P.Satisfied}")), "Decided at 5 s: Satisfied", 0),
    Comp(RQ, "lost", dict(property=R("p_.y"), text=R("\"lost\"")), "Satisfied before 5 s", 1), Comp(RQ, "met", dict(property=R("q_.y"), text=R("\"met\"")), "Undecided before 5 s", 1), Comp(RQ, "brief", dict(property=brief("5", "Satisfied", "Violated", "b"), text=R("\"brief\"")), "Violated at 5 s for one event iteration", 1)], 5,
    decl=(f"  inner Requirements.Interfaces.ObservationID observationID(name=\"rig\") \"Name of the observed instance\";\n  inner Requirements.Verify.PrintViolations printViolations(\n    logFile=\"{END}.txt\",\n    htmlFile=\"{END}.html\") \"Collects the verdicts at terminal()\";\n"
          "  Boolean passed = true \"The check is the assert in the last event\";" + BRIEF[BRIEF.index("\n  Boolean at5("):]),
    eq=("  when printViolations.closed then\n    assert(" + "\n      and ".join(f"Testing.Utilities.countLinesWith(\"{END}.txt\", {x}, time) == 1" for x in
        (ln("Violated", "lost", "5,1,lost", "AtTheEnd"), ln("Satisfied", "met", "1,met", "AtTheEnd"), ln("Satisfied", "brief", "1,brief", "AtTheEnd"))) +
        ",\n      \"CheckPropertyAtEnd: a verdict at the end of the run is not the expected one\");\n    Modelica.Utilities.Streams.print(\"CheckPropertyAtEnd: as expected\");\n  end when;\n"))
s.models[-1]["passed"] = None
s.decide("status", "atLeastOneFailure", C("Base"), C("ViolatedLater"))
s.decide("status", "untested", C("Base"), C("ViolatedLater"))
s.decide("verdict still open", "time <= evaluationTime", C("AtTheInstant"), C("ViolatedLater"))
s.decide("violation taken back", "property left Violated at the same instant", C("BriefValues"), C("AtTheInstant"))
s.decide("decision taken back", "property left Satisfied and Violated at the same instant", C("BriefValues"), C("AtTheInstant"))
s.decide("instant of the verdict", "useEvaluationTime", C("AtTheInstant"), C("AtTheEnd"))
s.decide("Conditional statistics", "computeStatistics", C("Statistics"), C("Base"))
