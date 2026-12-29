# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Tests of Requirements.ChecksInSlidingWindow."""

import oracle as O
from gen import U, Comp, Raw, Suite, check_mods, stim
from oracle import PWL, Bool, fr
from spec_fixed import FLAG, TAP, TAP_EQ, C

G = "ChecksInSlidingWindow"
KIND = {"maxDuration": "Real", "accumulatedDuration": "Real", "nRising": "Integer", "freqHzMean": "Real",
        "increase": "Real", "percentageIncrease": "Real"}


def comps(cls, exp, sig, params, stop, scale, out, bind, boolean, tol=None):
    dm = {k: Raw(f"{k}_.y") for k in sig}
    dm.update({k: v if isinstance(v, int) else fr(v) for k, v in params.items()})
    dm.update(scale=scale, computeMargin=Raw("computeMargin"))
    t = {"tol": Raw(tol)} if tol else {}
    c = [stim(k + "_", s, f"Stimulus of {k}") for k, s in sig.items()]
    c.append(Comp(f"Requirements.ChecksInSlidingWindow.{cls}", "dut", dm, "Block under test", 1))
    k = "Boolean" if boolean else "Property"
    c.append(Comp(U + "Check" + k, "yCheck", {"actual": Raw("dut.y"), **check_mods(exp["y"], k, stop)}, "The verdict against its definition", 2))
    c.append(Comp(U + "CheckReal", "marginCheck", {"enable": Raw("computeMargin"), "actual": Raw("margin"),
                  **check_mods(lambda x: exp["margin"](x) / fr(scale), "Real", stop), **t}, "The margin against its definition", 2))
    c.append(Comp(U + "Check" + KIND[out], out + "Check", {"actual": Raw("dut." + out), **check_mods(exp[out], KIND[out], stop),
                  **(t if KIND[out] == "Real" else {})}, f"Output {out} against its definition", 2))
    return c


def family(cls, orc, doc, out, base, variants, rows=(), boolean=False, tol=None):
    s = Suite(G, cls, f"Requirements.ChecksInSlidingWindow.{cls}", doc)
    b = dict(params={}, stop=16, scale=1, margin=True)
    b.update(base)

    def mk(c):
        return comps(cls, orc(c["sig"], c["params"]), c["sig"], c["params"], c["stop"], c["scale"], out, None, boolean, tol)
    s.model("Base", b["desc"], b["role"], mk(b), b["stop"], [FLAG], TAP, TAP_EQ)
    scale = dict(name="Scale", desc="Margin in units of a scale of 0.5", scale=fr("0.5"),
                 role="pairs with <code>Base</code>: the margin doubles, the verdict stays")
    nomargin = dict(name="NoMargin", desc="No margin output", margin=False, role="pairs with <code>Base</code> for <code>computeMargin</code>")
    for v in [*variants, scale, nomargin]:
        c = {**b, **v, "sig": {**b["sig"], **v.get("sig", {})}, "params": {**b["params"], **v.get("params", {})}}
        s.variant(v["name"], v["desc"], v["role"], mk(c), c["stop"], {"computeMargin": c["margin"]})
    s.decide("Conditional output margin", "computeMargin", C("Base"), C("NoMargin"))
    for r in rows:
        s.decide(*r)


# ---- durations in a window of 4 s ------------------------------------------------------------------------
# true: [1, 2), [2.5, 3.2), [5, 8.5), [14, 15): short phases, a long one, a long gap
CH = Bool(0, 1, 2, "2.5", "3.2", 5, "8.5", 14, 15)
TRUE0 = dict(name="InitiallyTrue", desc="Check is true from the start", sig=dict(check=Bool(1, "2.7", 9, 10)),
             role="pairs with <code>Base</code> for <code>check</code> at initialization: the true phase starts with the run")
ALWAYS = dict(name="AlwaysTrue", desc="Check is always true", sig=dict(check=Bool(1)),
              role="pairs with <code>NeverTrue</code>: the duration is limited by the window")
NEVER = dict(name="NeverTrue", desc="Check is never true", sig=dict(check=Bool(0)),
             role="pairs with <code>AlwaysTrue</code>: duration 0, so the verdict changes only when the first window is complete")
RUNS = "Referent: the length of the set of instants in [t - window, t] at which check is true, "
KINDS = {"MaxDuration": (Bool.longest, "its longest interval."), "AccumulatedDuration": (Bool.measure, "all intervals together.")}
W = 4
WROW = [("oldest true phase", "starts inside the window", C("Base") + ", t = 4.5", C("Base") + ", t = 5.5"),
        ("newest value", "check", C("Base") + ", t = 5.5", C("Base") + ", t = 9"),
        ("value before the first change", "check", C("InitiallyTrue"), C("Base"))]


def durations(cls, kind, lo, hi, boolean=False):
    k, d = KINDS[kind]
    out = "maxDuration" if kind == "MaxDuration" else "accumulatedDuration"
    names = {"MaxDuration": ("lowerLimit", "upperLimit"), "AccumulatedDuration": ("lowerLimit", "upperLimit")}[kind]
    params = dict(window=W)
    if lo is not None:
        params[names[0]] = lo
    if hi is not None:
        params[names[1]] = hi

    def orc(sig, p):
        return O.sliding_duration(sig["check"], p["window"], k, p.get("lowerLimit"), p.get("upperLimit"), out, boolean)
    rows = list(WROW)
    if lo is not None:
        rows.append(("y", f"{out} >= lowerLimit", C("Base") + ", t = 8", C("Base") + ", t = 13"))
        if not boolean:
            rows.append(("y", "first", C("NeverTrue") + ", t = 3", C("NeverTrue") + ", t = 5"))
    if hi is not None:
        rows.append(("y", f"{out} <= upperLimit", C("Base") + ", t = 4", C("Base") + ", t = 8.3"))
    variants = [TRUE0, ALWAYS, NEVER]
    both = lo is not None and hi is not None
    for x in [x for x in params if x != "window"]:
        name = "At" + x[0].upper() + x[1:] if both else "AtLimit"
        variants.append(dict(name=name, desc="A true phase of exactly the limit, 1.5 s", sig=dict(check=Bool(0, 1, "2.5")),
                             params={"lowerLimit": fr("0.5"), "upperLimit": 3, x: fr("1.5")} if both else {x: fr("1.5")},
                             role="pairs with <code>Base</code> for the relation with the limit: the limit itself is allowed"))
        rows.append(("y", f"{out} exactly at {x}", C(name) + ", t = 3", C("Base")))
    if lo is not None and hi is not None:
        variants.append(dict(name="ExceededInFirstWindow", desc="The upper limit is exceeded before the first window is complete",
                             sig=dict(check=Bool(0, "0.2", 9)),
                             role="pairs with <code>NeverTrue</code> for <code>duration &lt;= upperLimit</code> while the first window is "
                                  "incomplete: Violated at once, not Undecided"))
        rows.append(("Undecided in the first window", f"{out} <= upperLimit", C("NeverTrue") + ", t = 3",
                     C("ExceededInFirstWindow") + ", t = 3.8"))
    family(cls, orc, RUNS + d, out, dict(desc="Short and long true phases, and a gap longer than the window", sig=dict(check=CH),
           params=params, role="each phase enters the window, is cut by its start, and leaves it"), variants, rows, boolean, "1e-6")


durations("MaxDuration", "MaxDuration", None, fr("3.3"), True)
durations("MinDuration", "MaxDuration", fr("1.3"), None)
durations("BandDuration", "MaxDuration", fr("0.4"), fr("3.2"))
durations("MaxAccumulatedDuration", "AccumulatedDuration", None, fr("3.3"), True)
durations("MinAccumulatedDuration", "AccumulatedDuration", fr("1.3"), None)
durations("MinAccumulatedDuration2", "AccumulatedDuration", fr("1.3"), None, True)
durations("BandAccumulatedDuration", "AccumulatedDuration", fr("0.4"), fr("3.2"))

# ---- counts in a window of 4 s ------------------------------------------------------------------------------
# rising edges at 1, 2, 3 and 9; then none
EDG = Bool(0, 1, "1.5", 2, "2.5", 3, "3.5", 9, "9.5")
CNT = "Referent: the number of rising edges of check in (t - window, t]."
CV = [dict(name="NeverRising", desc="No rising edge at all", sig=dict(check=Bool(0)),
           role="pairs with <code>Base</code>: the count is 0 throughout, and only the end of the first window can change the verdict"),
      dict(name="InitiallyTrue", desc="Check is true from the start: that is not a rising edge", sig=dict(check=Bool(1, "0.5", 6, "6.5")),
           role="pairs with <code>Base</code> for <code>check</code> at initialization")]
CROW = [("buffer updated", "rising edge", C("Base") + ", t = 1", C("NeverRising")),
        ("buffer updated", "oldest edge leaves", C("Base") + ", t = 5", C("NeverRising")),
        ("initial count", "check", C("InitiallyTrue"), C("Base"))]


def count(sig, p, boolean=False):
    return O.sliding_count(sig["check"], p["window"], p.get("nRisingMin"), p.get("nRisingMax"), boolean)


family("MaxRising", lambda s, p: count(s, p, True), CNT, "nRising",
       dict(desc="At most 2 rising edges in 4 s; three come, then one", sig=dict(check=EDG), params=dict(window=W, nRisingMax=2),
            role="exceeded when the third edge comes, kept again when the first one leaves"), CV,
       [*CROW, ("y", "nRising <= nRisingMax", C("Base") + ", t = 2", C("Base") + ", t = 3")], True)
family("MinRising", count, CNT, "nRising",
       dict(desc="At least 1 rising edge in 4 s; three come, then one", sig=dict(check=EDG), params=dict(window=W, nRisingMin=1),
            role="reached, then missed when the last edge leaves the window"),
       [*CV, dict(name="FirstWindowMissed", desc="The minimum is 3; only two edges come in the first window",
                  sig=dict(check=Bool(0, 1, "1.5", 2, "2.5", 7, "7.5")), params=dict(nRisingMin=3),
                  role="pairs with <code>Base</code> for <code>first</code>: the verdict must become Violated when the first window is complete")],
       [*CROW, ("y", "nRising >= nRisingMin", C("Base") + ", t = 2", C("Base") + ", t = 8"),
        ("y", "first", C("NeverRising") + ", t = 3", C("NeverRising") + ", t = 5")])
family("BandRising", count, CNT, "nRising",
       dict(desc="1 to 2 rising edges in 4 s; three come, then one", sig=dict(check=EDG), params=dict(window=W, nRisingMin=1, nRisingMax=2),
            role="inside the band, above it, inside it again, below it"),
       [*CV, dict(name="FirstWindowMissed", desc="The minimum is 3; only two edges come in the first window",
                  sig=dict(check=Bool(0, 1, "1.5", 2, "2.5", 7, "7.5")), params=dict(nRisingMin=3, nRisingMax=4),
                  role="pairs with <code>Base</code> for <code>first</code>: the verdict must become Violated when the first window is complete")],
       [*CROW, ("y", "nRising >= nRisingMin", C("Base") + ", t = 2", C("Base") + ", t = 8"),
        ("y", "nRising <= nRisingMax", C("Base") + ", t = 2", C("Base") + ", t = 3"),
        ("y", "first", C("NeverRising") + ", t = 3", C("NeverRising") + ", t = 5")])

FD = dict(sig=dict(check=EDG), params=dict(window=W, freqHzMeanMax=fr("0.4")))
family("MaxRisingFrequency", lambda s, p: O.sliding_frequency(s["check"], p["window"], p["freqHzMeanMax"], False),
       "Referent: (n - 1)/window with n the number of rising edges in (t - window, t], 0 for n &lt; 2.", "freqHzMean",
       dict(desc="Three rising edges in 4 s, at most 0.4 Hz", **FD, role="0, 1, 2 and 3 edges in the window"),
       [*CV, dict(name="AtLimit", desc="Three rising edges in 4 s are exactly the limit of 0.5 Hz", params=dict(freqHzMeanMax=fr("0.5")),
                  role="pairs with <code>Base</code> for <code>freqHzMean &lt;= freqHzMeanMax</code>: the limit itself is allowed")],
       [*CROW, ("mean frequency", "nRising > 1", C("Base") + ", t = 2", C("Base") + ", t = 1"),
        ("y", "freqHzMean <= freqHzMeanMax", C("Base") + ", t = 2", C("Base") + ", t = 3")], True)
family("MaxFrequency", lambda s, p: O.sliding_frequency(s["check"], p["window"], p["freqHzMeanMax"], True),
       "Referent: (n - 1)/(2*window) with n the number of changes of check in (t - window, t], 0 for n &lt; 2.", "freqHzMean",
       dict(desc="Six changes in 4 s, at most 0.4 Hz", **FD, role="0 to 6 changes in the window"),
       [*CV, dict(name="AtLimit", desc="Six changes in 4 s are exactly the limit of 0.625 Hz", params=dict(freqHzMeanMax=fr("0.625")),
                  role="pairs with <code>Base</code> for <code>freqHzMean &lt;= freqHzMeanMax</code>: the limit itself is allowed")],
       [("buffer updated", "check changes", C("Base") + ", t = 1", C("NeverRising")),
        ("buffer updated", "oldest change leaves", C("Base") + ", t = 5", C("NeverRising")),
        ("mean frequency", "nCrossing > 1", C("Base") + ", t = 1.5", C("Base") + ", t = 1"),
        ("y", "freqHzMean <= freqHzMeanMax", C("Base") + ", t = 2", C("Base") + ", t = 3")], True)
family("MaxRising".replace("Rising", "Increase"), lambda s, p: O.max_increase(s["u"], p["window"], p["upperLimit"]),
       "Referent: u(t) - u(t - window) of a piecewise linear u, with u(t) = u(0) before the start.", "increase",
       dict(desc="A ramp of 1 for 3 s, a rest, a fall", sig=dict(u=PWL((0, 1), (2, 1, 1), (5, 4), (11, 4, -1), (14, 1))),
            params=dict(window=W, upperLimit=fr("2.4")), role="the increase passes the limit upwards and downwards; a decrease never violates"),
       [dict(name="FirstWindow", desc="The increase comes in the first window", sig=dict(u=PWL((0, 1, 1), (3, 4))),
             role="pairs with <code>Base</code>: before t = window the increase counts from the initial value"),
        dict(name="AtLimit", desc="A step of exactly the limit", sig=dict(u=PWL((0, 1), (2, 3))), params=dict(upperLimit=2),
             role="pairs with <code>Base</code> for <code>increase &lt;= upperLimit</code>: the limit itself is allowed")],
       [("y", "increase <= upperLimit", C("Base") + ", t = 4", C("Base") + ", t = 5")], True, "1e-4")
family("MaxPercentageIncrease", lambda s, p: O.max_percentage_increase(s["u"], p["window"], p["upperPercentageLimit"]),
       "Referent: 100*(u(t) - u(t - window))/|u(t - window)| of a piecewise constant u.", "percentageIncrease",
       dict(desc="Steps of +25 %, +60 % and down again", sig=dict(u=PWL((0, 4), (2, 5), (7, 8), (12, 2))),
            params=dict(window=W, upperPercentageLimit=50), role="the limit is kept by the first step and exceeded by the second"),
       [dict(name="NegativeValue", desc="A negative u rises towards 0", sig=dict(u=PWL((0, -4), (2, -3), (7, -1))),
             role="pairs with <code>Base</code> for the sign of the reference value: its magnitude is the base"),
        dict(name="ZeroReference", desc="The value at the start of the window is 0", sig=dict(u=PWL((0, 0), (2, 0), (7, fr("0.000000000001")))),
             role="pairs with <code>Base</code> for <code>max(|u|, u_small)</code>: u_small is the base, no division by zero"),
        dict(name="AtLimit", desc="A step of exactly the limit, 25 %", sig=dict(u=PWL((0, 4), (2, 5))), params=dict(upperPercentageLimit=25),
             role="pairs with <code>Base</code> for <code>percentageIncrease &lt;= upperPercentageLimit</code>: the limit itself is allowed")],
       [("denominator", "|u(t - window)| > u_small", C("Base"), C("ZeroReference")),
        ("y", "percentageIncrease <= upperPercentageLimit", C("Base") + ", t = 3", C("Base") + ", t = 8")], True, "1e-4")
