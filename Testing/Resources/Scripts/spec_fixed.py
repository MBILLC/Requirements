# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Tests of Requirements.ChecksInFixedWindow."""

import oracle as O
from gen import U, Comp, Raw, Suite, check_mods, stim
from oracle import PWL, Bool, fr

G = "ChecksInFixedWindow"
KIND = {"duration": "Real", "countRising": "Integer", "freqHz": "Real", "inBand": "Boolean", "fraction": "Real",
        "margin": "Real", "y": "Property"}
FLAG = ("Boolean", "computeMargin", True, "= true: the margin output exists and is checked; = false: it must not exist")
TAP = '''  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
'''
TAP_EQ = '''  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
'''
MARGIN_ROW = ("computeMargin", "computeMargin")


def build(cls, orc, sig, params, stop, scale=1, margin=True, bind=None, extra=None, outs=(), tol=None, consts=None,
          prefix="Requirements.ChecksInFixedWindow."):
    """The components of one configuration. sig: {input: signal}; params: {parameter: value}."""
    exp = orc(**sig, **params, **(extra or {}))
    dm = {k: Raw(f"{k}_.y") for k in sig}
    dm.update({k: (v if isinstance(v, (int, Raw, str, bool)) else fr(v)) for k, v in params.items()})
    dm.update(consts or {})
    dm.update({"scale": scale, "computeMargin": Raw("computeMargin")})
    comps = [stim(k + "_", s, f"Stimulus of {k}") for k, s in sig.items()]
    comps.append(Comp(prefix + cls, "dut", dm, "Block under test", 1))
    comps.append(Comp(U + "CheckProperty", "yCheck", {"actual": Raw("dut.y"), **check_mods(exp["y"], "Property", stop)},
                      "The verdict against its definition", 2))
    comps.append(Comp(U + "CheckReal", "marginCheck", {"enable": Raw("computeMargin"), "actual": Raw("margin"),
                      **check_mods(lambda t: exp["margin"](t) / fr(scale), "Real", stop), **({"tol": Raw(tol)} if tol else {})},
                      "The margin against its definition", 2))
    for o in outs:
        comps.append(Comp(U + "Check" + KIND[o], o + "Check", {"actual": Raw("dut." + o), **check_mods(exp[o], KIND[o], stop),
                          **({"tol": Raw(tol)} if tol and KIND[o] == "Real" else {})}, f"Output {o} against its definition", 2))
    return comps


def family(cls, orc, doc, base, variants, outs=(), rows=(), subject=None):
    s = Suite(G, cls, f"Requirements.ChecksInFixedWindow.{cls}", doc)
    b = dict(params={}, stop=12, scale=1, margin=True, start=0)
    b.update(base)
    kw = lambda c: {k: c[k] for k in ("sig", "params", "stop", "scale", "extra") if k in c}
    s.model("Base", b["desc"], b["role"], build(cls, orc, outs=outs, **kw(b)), b["stop"], [FLAG], TAP, TAP_EQ)
    for v in variants:
        c = {**b, **{k: x for k, x in v.items() if k not in ("sig", "params")}}
        c["sig"] = {**b["sig"], **v.get("sig", {})}
        c["params"] = {**b["params"], **v.get("params", {})}
        s.variant(v["name"], v["desc"], v["role"], build(cls, orc, outs=outs, **kw(c)), c["stop"],
                  {"computeMargin": c["margin"]})
    s.decide("Conditional output margin", "computeMargin", "<code>Base</code>", "<code>NoMargin</code>")
    for r in rows:
        s.decide(*r)
    return s


def common(params=None):
    """The two variants every check has: the margin's scale, and the margin output switched off."""
    return [dict(name="Scale", desc="Margin in units of a scale of 0.5", scale=fr("0.5"),
                 role="pairs with <code>Base</code>: the margin doubles, the verdict stays"),
            dict(name="NoMargin", desc="No margin output", margin=False,
                 role="pairs with <code>Base</code> for <code>computeMargin</code>: the model has an equation too many "
                      "if the output is still there")]


C = "<code>%s</code>".__mod__

# ---- durations ----------------------------------------------------------------------------------------
# Two phases of the condition: [1, 6) and [8, 11); check is true for a while in both.
cond2 = Bool(0, 1, 6, 8, 11)
DUR = dict(condition=cond2, check=Bool(0, 2, 3, 4, "5.5", 9, "9.5"))
INIT = dict(condition=Bool(1, 5), check=Bool(1, "1.5", 3))
ON = [dict(name="InitialPhase", desc="The condition and check are true from the start", sig=INIT,
           role="pairs with <code>Base</code> for <code>condition</code> and <code>check</code> at initialization: the phase counts from t = 0"),
      dict(name="InitialCheckOnly", desc="Check is true from the start, the condition only later",
           sig=dict(condition=Bool(0, 2, 7), check=Bool(1, 5)),
           role="pairs with <code>InitialPhase</code> for <code>condition</code> at initialization; check is already true when the "
                "phase begins, so there is no rising edge and the duration must count from the start of the phase"),
      dict(name="CheckOverlapsEnd", desc="Check is still true when the phase ends and stays true into the next one",
           sig=dict(condition=Bool(0, 1, 4, 6, 10), check=Bool(0, "2.5", 9)),
           role="pairs with <code>Base</code> for <code>startCheck</code> at the end of the phase: the time up to the end counts, "
                "and the time between the phases does not"),
      dict(name="NeverTrue", desc="Check is never true", sig=dict(check=Bool(0)),
           role="pairs with <code>Base</code> for <code>check</code>: duration 0")]
FELL = "The instant at which check falls is the instant at which the duration reaches the limit"

family("MinDuration", O.min_duration, "Referent: the length of the set of instants of the phase at which check is true.",
       dict(desc="Two phases: the minimum is reached over two true phases of check, then missed", sig=DUR,
            params=dict(durationMin=2),
            role="both outcomes of every run-time condition: reached (first phase), not reached at the end (second phase)"),
       [*ON,
        dict(name="ZeroMinimum", desc="A minimum of 0 is met at once", params=dict(durationMin=0),
             role="pairs with <code>Base</code> for <code>actualDuration &gt;= durationMin</code> at the start of a phase"),
        dict(name="ZeroMinimumInitialPhase", desc="A minimum of 0 in a phase that runs from the start",
             params=dict(durationMin=0), sig=INIT,
             role="pairs with <code>InitialPhase</code> for <code>actualDuration &gt;= durationMin</code> at initialization"),
        dict(name="FallsAtLimit", desc=FELL, params=dict(durationMin=1),
             role="coincidence of <code>duration &gt;= durationMin</code> with the falling edge of check: the duration must stop growing"),
        *common()], ("duration",),
       [("initial y", "condition", C("InitialPhase"), C("Base")),
        ("initial y", "actualDuration >= durationMin", C("ZeroMinimumInitialPhase"), C("InitialPhase")),
        ("startCheck at the start of a phase", "check", C("InitialCheckOnly"), C("Base")),
        ("y at the start of a phase", "actualDuration >= durationMin", C("ZeroMinimum"), C("Base")),
        ("minimum reached", "startCheck", C("Base"), C("NeverTrue")),
        ("minimum reached", "duration >= durationMin", C("Base") + ", first phase", C("Base") + ", second phase"),
        ("actualDuration at the end of the phase", "startCheck", C("CheckOverlapsEnd"), C("Base")),
        ("y at the end of the phase", "actualDuration >= durationMin", C("Base") + ", t = 6", C("Base") + ", t = 11")])

family("MaxDuration", O.max_duration, "Referent: the length of the set of instants of the phase at which check is true.",
       dict(desc="Two phases: the maximum is exceeded over two true phases of check, then kept", sig=DUR,
            params=dict(durationMax=2),
            role="both outcomes of every run-time condition: exceeded (first phase), kept (second phase)"),
       [*ON,
        dict(name="ExceededThenAgain", desc="Check rises again after the maximum was exceeded", params=dict(durationMax=fr("0.6")),
             role="pairs with <code>Base</code> for <code>duration &gt; durationMax</code> at a falling and a rising edge of check: "
                  "the verdict must stay Violated until the phase ends"),
        dict(name="FallsAtMaximum", desc="Check is true for exactly the maximum, 1.5 s", params=dict(durationMax=fr("1.5")), sig=dict(check=Bool(0, 2, "3.5", 9, "9.5")),
             role="pairs with <code>ExceededThenAgain</code> for <code>actualDuration &lt;= durationMax</code>: the maximum itself is allowed"),
        dict(name="ZeroMaximum", desc="A maximum of 0", params=dict(durationMax=0),
             role="pairs with <code>Base</code>: any true instant of check violates"),
        *common()], ("duration",),
       [("initial y", "condition", C("InitialPhase"), C("Base")),
        ("startCheck at the start of a phase", "check", C("InitialCheckOnly"), C("Base")),
        ("falling edge before the maximum", "startCheck", C("Base"), C("NeverTrue")),
        ("falling edge before the maximum", "duration <= durationMax", C("Base"), C("ExceededThenAgain")),
        ("maximum exceeded", "check", C("Base"), C("NeverTrue")),
        ("maximum exceeded", "duration > durationMax", C("Base") + ", first phase", C("Base") + ", second phase"),
        ("actualDuration at the end of the phase", "startCheck", C("CheckOverlapsEnd"), C("Base")),
        ("y at the end of the phase", "actualDuration <= durationMax", C("Base") + ", t = 11", C("Base") + ", t = 6")])

family("BandDuration", O.band_duration, "Referent: the length of the set of instants of the phase at which check is true.",
       dict(desc="Two phases: the duration ends inside the band, then below it", sig=DUR,
            params=dict(durationMin=2, durationMax=fr("3.2")),
            role="inside the band at the end (first phase), below it (second phase)"),
       [*ON,
        dict(name="Exceeded", desc="The maximum is exceeded while check is true", params=dict(durationMin=1, durationMax=2),
             sig=dict(check=Bool(0, "1.5", "5.5", 9, "9.5")),
             role="pairs with <code>Base</code> for <code>duration &gt; durationMax</code>"),
        dict(name="ExceededThenAgain", desc="Check falls and rises again after the maximum was exceeded",
             params=dict(durationMin=fr("0.4"), durationMax=1), sig=dict(check=Bool(0, "1.5", 3, 4, 5, 9, "9.6")),
             role="pairs with <code>Exceeded</code> for the rising edge of check after the violation: the duration stays above "
                  "the maximum, so the verdict must stay Violated"),
        dict(name="ZeroMinimum", desc="A minimum of 0 is met at once", params=dict(durationMin=0),
             role="pairs with <code>Base</code> for <code>actualDuration &gt;= durationMin</code> at the start of a phase"),
        dict(name="ZeroMinimumInitialPhase", desc="A minimum of 0 in a phase that runs from the start",
             params=dict(durationMin=0), sig=INIT,
             role="pairs with <code>InitialPhase</code> for <code>actualDuration &gt;= durationMin</code> at initialization"),
        dict(name="FallsAtLimit", desc=FELL, params=dict(durationMin=1, durationMax=fr("1.8")),
             sig=dict(check=Bool(0, 2, 3, 9, "9.5")),
             role="coincidence of <code>duration &gt;= durationMin</code> with the falling edge of check: the duration must stop "
                  "growing, and the phase ends inside the band"),
        dict(name="FallsAtMaximum", desc="Check is true for exactly the maximum, 1.5 s", params=dict(durationMin=fr("0.5"), durationMax=fr("1.5")), sig=dict(check=Bool(0, 2, "3.5", 9, "9.5")),
             role="pairs with <code>Exceeded</code> for <code>actualDuration &lt;= durationMax</code>: the maximum itself is allowed"),
        *common()], ("duration",),
       [("initial y", "condition", C("InitialPhase"), C("Base")),
        ("initial y", "actualDuration >= durationMin", C("ZeroMinimumInitialPhase"), C("InitialPhase")),
        ("startCheck at the start of a phase", "check", C("InitialCheckOnly"), C("Base")),
        ("y at the start of a phase", "actualDuration >= durationMin", C("ZeroMinimum"), C("Base")),
        ("minimum reached", "startCheck", C("Base"), C("NeverTrue")),
        ("minimum reached", "duration >= durationMin", C("Base") + ", first phase", C("Base") + ", second phase"),
        ("maximum exceeded", "duration > durationMax", C("Exceeded"), C("Base")),
        ("y at the end of the phase", "actualDuration >= durationMin", C("Base") + ", t = 6", C("Base") + ", t = 11"),
        ("y at the end of the phase", "actualDuration <= durationMax", C("Base") + ", t = 6", C("Exceeded") + ", t = 6")])

# ---- counts of rising edges -----------------------------------------------------------------------------
# Rising edges: outside a phase (0.5), three in the first phase, one in the second, one after it.
RISE = dict(condition=cond2, check=Bool(0, "0.5", "0.7", 2, "2.5", 3, "3.5", 4, "4.5", 7, "7.5", 9, "9.5", "11.5"))
RS = (1, "1.5", 3, "3.5", 4, "4.5", 8, 9)          # three edges in the first phase, the first of them at its start; one at the start of the second
CINIT = dict(condition=Bool(1, 5), check=Bool(0, 1, 2, 3, 4))
COUNT = [dict(name="InitialPhase", desc="The condition is true from the start", sig=CINIT,
              role="pairs with <code>Base</code> for <code>condition</code> at initialization"),
         dict(name="CheckTrueAtStart", desc="Check is already true when each phase begins",
              sig=dict(condition=Bool(0, 2, 6, 8, 11), check=Bool(1, 4, 5, 7)),
              role="pairs with <code>Base</code> for a check that is true at the start of a phase: that is no rising edge"),
         dict(name="NoEdge", desc="No rising edge in any phase", sig=dict(check=Bool(0, "0.5", "0.7", 7, "7.5")),
              role="pairs with <code>Base</code> for <code>check</code>; the edges between the phases must not count"),
         dict(name="RiseAtStart", desc="Check rises at the instant at which each phase begins", sig=dict(check=Bool(0, *RS)),
              role="pairs with <code>CheckTrueAtStart</code> for <code>edge(check)</code> at the start of a phase: this rising edge counts"),
         dict(name="RiseAtEnd", desc="Check rises at the instant at which each phase ends", sig=dict(check=Bool(0, 2, 3, 6, 7, 11)),
              role="pairs with <code>RiseAtStart</code>: a rising edge at the end does not count"),
         dict(name="BothInitiallyTrue", desc="The condition and check are true from the start: check has no rising edge yet",
              sig=dict(condition=Bool(1, 5, 7, 10), check=Bool(1, 1, 2, 3)),
              role="pairs with <code>RiseAtStart</code>: a check that is true at t = 0 has not risen")]
CROW = [("rising edge at the start", "edge(check)", C("RiseAtStart") + ", t = 1", C("CheckTrueAtStart") + ", t = 2"),
        ("initial y", "condition", C("InitialPhase"), C("Base")),
        ("rising edge counted", "condition", C("Base") + ", t = 2", C("Base") + ", t = 0.5 and 7"),
        ("rising edge counted", "check", C("Base"), C("NoEdge"))]
R3 = "three rising edges in the first phase, one in the second"


def start_exceeds(**params):
    return dict(name="StartExceeds", desc="A rising edge at the start of a phase already exceeds the limit of 0", params=params, sig=dict(check=Bool(0, *RS)),
                role="pairs with <code>RiseAtStart</code>: violated from the first instant of the phase")


SROW = ("y at the start of a phase", "countRising above its limit", C("StartExceeds") + ", t = 1", C("RiseAtStart") + ", t = 1")

family("NoRising", O.no_rising, "Referent: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not.",
       dict(desc=f"No rising edge allowed; {R3}", sig=RISE, role="violated in both phases"), [*COUNT, *common()],
       ("countRising",), [*CROW, ("y at the end of the phase", "y was Violated", C("Base"), C("NoEdge"))])

ZI = dict(name="ZeroInitialPhase", desc="A limit of 0 in a phase that runs from the start", sig=CINIT)
family("FixedRising", O.fixed_rising, "Referent: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not.",
       dict(desc=f"Exactly 2 rising edges required; {R3}", sig=RISE, params=dict(nRising=2),
            role="reached and then exceeded (first phase), not reached (second phase)"),
       [*COUNT, dict(name="Met", desc="Exactly 3 rising edges required", params=dict(nRising=3),
                     role="pairs with <code>Base</code> for <code>countRising == nRising</code> at the end of the phase"),
        dict(name="Zero", desc="No rising edge required", params=dict(nRising=0),
             role="pairs with <code>Base</code> for <code>nRising == 0</code> at the start of a phase"),
        dict(ZI, params=dict(nRising=0),
             role="pairs with <code>InitialPhase</code> for <code>nRising == 0</code> at initialization"), start_exceeds(nRising=0), *common()],
       ("countRising",),
       [*CROW, SROW, ("initial y", "nRising == 0", C("ZeroInitialPhase"), C("InitialPhase")),
        ("y at an edge", "countRising == nRising", C("Base") + ", t = 3", C("Base") + ", t = 2"),
        ("y at an edge", "countRising < nRising", C("Base") + ", t = 2", C("Base") + ", t = 4"),
        ("y at the start of a phase", "countRising == nRising", C("Zero"), C("Base")),
        ("y at the end of the phase", "countRising == nRising", C("Met"), C("Base"))])

family("MinRising", O.min_rising, "Referent: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not.",
       dict(desc=f"At least 2 rising edges required; {R3}", sig=RISE, params=dict(nRisingMin=2),
            role="reached (first phase), not reached (second phase)"),
       [*COUNT, dict(name="Zero", desc="No rising edge required", params=dict(nRisingMin=0),
                     role="pairs with <code>Base</code> for <code>nRisingMin == 0</code> at the start of a phase"),
        dict(ZI, params=dict(nRisingMin=0),
             role="pairs with <code>InitialPhase</code> for <code>nRisingMin == 0</code> at initialization"), *common()],
       ("countRising",),
       [*CROW, ("initial y", "nRisingMin == 0", C("ZeroInitialPhase"), C("InitialPhase")),
        ("y at the start of a phase", "countRising >= nRisingMin", C("Zero"), C("Base")),
        ("y at an edge", "countRising >= nRisingMin", C("Base") + ", t = 3", C("Base") + ", t = 2"),
        ("y at the end of the phase", "countRising >= nRisingMin", C("Base") + ", t = 6", C("Base") + ", t = 11")])

family("MaxRising", O.max_rising, "Referent: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not.",
       dict(desc=f"At most 2 rising edges allowed; {R3}", sig=RISE, params=dict(nRisingMax=2),
            role="exceeded (first phase), kept (second phase)"),
       [*COUNT, dict(name="Zero", desc="No rising edge allowed", params=dict(nRisingMax=0),
                     role="pairs with <code>Base</code>: the first edge violates"),
        start_exceeds(nRisingMax=0),
        *common()],
       ("countRising",),
       [*CROW, SROW, ("y at an edge", "countRising <= nRisingMax", C("Base") + ", t = 3", C("Base") + ", t = 4")])

family("BandRising", O.band_rising, "Referent: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not.",
       dict(desc=f"2 to 3 rising edges required; {R3}", sig=RISE, params=dict(nRisingMin=2, nRisingMax=3),
            role="inside the band (first phase), below it (second phase)"),
       [*COUNT, dict(name="Exceeded", desc="1 to 2 rising edges required", params=dict(nRisingMin=1, nRisingMax=2),
                     role="pairs with <code>Base</code> for <code>countRising &lt;= nRisingMax</code>"),
        dict(name="Zero", desc="0 to 3 rising edges required", params=dict(nRisingMin=0),
             role="pairs with <code>Base</code> for <code>nRisingMin == 0</code> at the start of a phase"),
        dict(ZI, params=dict(nRisingMin=0),
             role="pairs with <code>InitialPhase</code> for <code>nRisingMin == 0</code> at initialization"),
        dict(ZI, name="ZeroBandInitialPhase", desc="Both limits are 0 in a phase that runs from the start", params=dict(nRisingMin=0, nRisingMax=0),
             role="pairs with <code>ZeroInitialPhase</code>: satisfied up to the first rising edge, then violated"), start_exceeds(nRisingMin=0, nRisingMax=0), *common()],
       ("countRising",),
       [*CROW, SROW, ("initial y", "nRisingMin == 0", C("ZeroInitialPhase"), C("InitialPhase")),
        ("y at the start of a phase", "countRising >= nRisingMin", C("Zero"), C("Base")),
        ("y at an edge", "countRising >= nRisingMin", C("Base") + ", t = 3", C("Base") + ", t = 2"),
        ("y at an edge", "countRising <= nRisingMax", C("Base") + ", t = 4", C("Exceeded") + ", t = 4"),
        ("y at the end of the phase", "countRising >= nRisingMin", C("Base") + ", t = 6", C("Base") + ", t = 11"),
        ("y at the end of the phase", "countRising <= nRisingMax", C("Base") + ", t = 6", C("Exceeded") + ", t = 6")])

family("MaxRisingFrequency", O.max_rising_frequency,
       "Referent: 1/(time between the last two rising edges in the phase, one at its first instant included), 0 before the second one.",
       dict(desc="Rising edges 2 s, then 0.5 s, then 1.6 s apart, at most 1 Hz", params=dict(freqHzMax=1),
            sig=dict(condition=Bool(0, 1, 8, 9, 11), check=Bool(0, "0.5", "0.7", "1.5", 2, "3.5", "3.7", 4, 5, "5.6", 6, "8.5", "8.7", "9.5", 10)),
            role="kept, exceeded and kept again inside one phase; the edges outside the phases must not count"),
       [dict(name="InitialPhase", desc="The condition is true from the start",
             sig=dict(condition=Bool(1, 6), check=Bool(0, 1, 2, "2.8", 3, "3.4", 4, "5.5", "5.8")),
             role="pairs with <code>Base</code> for <code>condition</code> at initialization"),
        dict(name="CheckTrueAtStart", desc="Check is already true when each phase begins",
             sig=dict(condition=Bool(0, 2, 6, 8, 11), check=Bool(1, 3, "3.3", 4, "4.5", 5, 7)),
             role="pairs with <code>Base</code> for <code>computeFrequency</code>: a check that is true at the start gives no first edge"),
        dict(name="RiseAtStart", desc="Check rises at the instant at which each phase begins, and 0.5 s later",
             sig=dict(condition=Bool(0, 1, 6, 8, 11), check=Bool(0, 1, "1.2", "1.5", 3, 8, 9, 10)),
             role="pairs with <code>CheckTrueAtStart</code> for <code>computeFrequency</code>: a rising edge at the start is the first edge"),
        dict(name="AtLimit", desc="Two rising edges 2 s apart are exactly the limit of 0.5 Hz", params=dict(freqHzMax=fr("0.5")),
             sig=dict(condition=Bool(0, 1, 8), check=Bool(0, "1.5", 2, "3.5", 4)),
             role="pairs with <code>Base</code> for <code>freqHz &lt;= freqHzMax</code>: the limit itself is allowed"),
        *common()], ("freqHz",),
       [("initial y", "condition", C("InitialPhase"), C("Base")),
        ("computeFrequency at the start of a phase", "edge(check)", C("RiseAtStart") + ", t = 1.5", C("CheckTrueAtStart") + ", t = 3"),
        ("frequency computed", "computeFrequency", C("Base") + ", t = 3.5", C("Base") + ", t = 1.5"),
        ("y at an edge", "freqHz <= freqHzMax", C("Base") + ", t = 3.5", C("Base") + ", t = 4")])


# ---- checks at an instant, with an uncertainty band ------------------------------------------------------

UFLAG = ("Boolean", "useUncertainty", False, "= true: the band inputs are used and inBand exists; = false: it must not exist")
UTAP = TAP + '''  Modelica.Blocks.Interfaces.BooleanOutput inBand "The band; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}})));
'''
UTAP_EQ = TAP_EQ + '''  connect(dut.inBand, inBand) annotation (Line(points={{1,60},{46,60},{46,-50},{110,-50}}, color={255,0,255}));
  if not useUncertainty then
    inBand = false;
  end if;
'''
# rho falls through 0 at t = 5 and rises again; the uncertainty interval is rho -+ 1 (fast steps, exact)
RHO = PWL((0, 3), (2, "0.5"), (4, "-0.5"), (6, -3), (8, "0.5"), (10, 2))
LOW = PWL((0, 2), (2, "-0.5"), (4, "-1.5"), (6, -4), (8, 0), (10, 1))
HIGH = PWL((0, 4), (2, "1.5"), (4, 0), (6, -2), (8, 1), (10, 3))
ZERO = PWL((0, 0), (2, "-0.5"), (4, "-1.5"), (6, -4), (8, 0), (10, 1))      # as LOW, but at the limit from the start
CHK = Bool(1, 4, 8)          # = (rho >= 0)


def at_instant(cls, orc, doc, conds, rows, role):
    s = Suite(G, cls, f"Requirements.ChecksInFixedWindow.{cls}", doc)

    def comps(cond, scale=1, rho=True, stop=12, low=LOW):
        sig = dict(condition=cond, check=CHK, **(dict(rho=RHO, rhoLow=low, rhoHigh=HIGH) if rho else {}))
        c = build(cls, orc, sig if rho else {**sig}, {}, stop, scale=scale, outs=())
        if rho:
            exp = orc(**sig)
            c.append(Comp(U + "CheckBoolean", "inBandCheck", {"enable": Raw("useUncertainty"), "actual": Raw("inBand"),
                          **check_mods(exp["inBand"], "Boolean", stop)}, "The band against its definition", 2))
            dut = [x for x in c if x.name == "dut"][0]
            dut.mods["useUncertainty"] = Raw("useUncertainty")
        return c
    s.model("Base", "The robustness rho is given; no uncertainty band", role, comps(conds[0][0]), 12, [FLAG, UFLAG], UTAP, UTAP_EQ)
    s.variant("Uncertainty", "With the uncertainty band",
              "pairs with <code>Base</code> for <code>useUncertainty</code>; within the run each of <code>rhoLow &lt; 0</code> and "
              "<code>rhoHigh &gt;= 0</code> takes both values while the other holds", comps(conds[0][0]), 12, {"useUncertainty": True})
    for cond, name, desc, r in conds[1:]:
        s.variant(name, desc, r, comps(cond), 12, {"useUncertainty": True})
    if len(conds) > 1:
        s.variant("LowAtLimit", "The lower end of the uncertainty interval is exactly 0 at the first decision",
                  f"pairs with <code>{conds[1][1]}</code> for <code>rhoLow &lt; 0</code>: a lower end at the limit cannot flip the verdict",
                  comps(conds[1][0], low=ZERO), 12, {"useUncertainty": True})
        s.variant("BandAtStart", "The uncertainty interval contains 0 at the first decision",
                  "pairs with <code>LowAtLimit</code> for <code>rhoLow &lt; 0</code> at initialization: the band is reported at once",
                  comps(conds[1][0], low=PWL((0, "-0.5"), (4, "-1.5"), (6, -4), (8, 0), (10, 1))), 12, {"useUncertainty": True})
        s.decide("initial band", "rhoLow < 0", C("BandAtStart") + ", t = 0", C("LowAtLimit") + ", t = 0")
    s.variant("Scale", "Margin in units of a scale of 0.5", "pairs with <code>Base</code>: the margin doubles, the verdict stays",
              comps(conds[0][0], fr("0.5")), 12)
    s.variant("NoMargin", "No margin output", "pairs with <code>Base</code> for <code>computeMargin</code>", comps(conds[0][0]), 12,
              {"computeMargin": False})
    # the default robustness: +-1 with the sign of check
    cond = conds[0][0]
    s.model("DefaultRho", "Without rho the margin is +1 or -1", "default of <code>rho</code>: <code>if check then 1 else -1</code>, "
            "both branches", [c for c in comps(cond, rho=False)], 12, [FLAG], TAP, TAP_EQ)
    s.decide("Conditional output margin", "computeMargin", C("Base"), C("NoMargin"))
    s.decide("Conditional output inBand", "useUncertainty", C("Uncertainty"), C("Base"))
    s.decide("band", "useUncertainty", C("Uncertainty"), C("Base"))
    s.decide("rho default", "check", C("DefaultRho"), C("DefaultRho"))
    for r in rows:
        s.decide(*r)


at_instant("During", O.during, "Referent: the truth table of <code>if condition then check</code>, else Undefined.",
           [(Bool(0, 1, 3, "3.5", 7, "8.5", 11), ""),
            (Bool(1, 1, "2.5", 9), "InitialPhase", "The condition is true from the start",
             "pairs with <code>Uncertainty</code> for <code>condition</code> at initialization")],
           [("y", "condition", C("Base") + ", t = 2", C("Base") + ", t = 0.5"),
            ("y", "check", C("Base") + ", t = 2", C("Base") + ", t = 5"),
            ("band", "condition", C("Uncertainty") + ", t = 2.5", C("Uncertainty") + ", t = 3.2"),
            ("band", "rhoLow < 0", C("Uncertainty") + ", t = 2.5", C("Uncertainty") + ", t = 9"),
            ("band", "rhoHigh >= 0", C("Uncertainty") + ", t = 5", C("Uncertainty") + ", t = 6.5")],
           "all four combinations of <code>condition</code> and <code>check</code>")
WROW = [("band at the decision", "rhoLow < 0", C("Uncertainty") + ", t = 3", C("Uncertainty") + ", t = 9"),
        ("band at the decision", "rhoHigh >= 0", C("Uncertainty") + ", t = 5", C("Uncertainty") + ", t = 7")]
HOLD = "decisions with check true and check false, each held until the next one"
at_instant("WhenRising", O.when_rising, "Referent: the value of check at the last rising edge of the condition.",
           [(Bool(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10), ""),
            (Bool(1, 2, 3, 6, 7), "InitialPhase", "The condition is true at initialization: that counts as a decision",
             "pairs with <code>Uncertainty</code> for <code>condition</code> at initialization")],
           [("initial y", "condition", C("InitialPhase"), C("Base")),
            ("y at an edge", "check", C("Base") + ", t = 1", C("Base") + ", t = 5"), *WROW], HOLD)
at_instant("WhenFalling", O.when_falling, "Referent: the value of check at the last falling edge of the condition.",
           [(Bool(1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10), ""),
            (Bool(0, 2, 3, 6, 7), "InitiallyFalse", "The condition is false at initialization: that counts as a decision",
             "pairs with <code>Uncertainty</code> for <code>not condition</code> at initialization")],
           [("initial y", "not condition", C("InitiallyFalse"), C("Base")),
            ("y at an edge", "check", C("Base") + ", t = 1", C("Base") + ", t = 5"), *WROW], HOLD)
at_instant("WhenChanging", O.when_changing, "Referent: the value of check at the last change of the condition.",
           [(Bool(0, 1, 3, 5, 7, 9), ""),
            (Bool(1, 3, 5, 7, 9), "InitialPhase", "The condition is true at initialization: no decision before the first change",
             "pairs with <code>Uncertainty</code>: the initial value of the condition must not matter")],
           [("y at a change", "condition rises", C("Base") + ", t = 1", C("Base") + ", t = 3"),
            ("y at a change", "check", C("Base") + ", t = 1", C("Base") + ", t = 5"), *WROW], HOLD)

# ---- limits on a Real --------------------------------------------------------------------------------------
UB = PWL((0, 5), (1, 0), (2, 1), (3, "-1.5"), (4, -1), (5, "1.5"), (6, "0.5"), (8, "-1.2"), (9, "0.8"), (10, -3))
LATE = dict(condition=Bool(0, 1, 7, "8.5", 9, "9.5"))
DEL = [dict(name="InitialPhase", desc="The condition is true from the start", sig=dict(condition=Bool(1, 4)),
            role="pairs with <code>Base</code> for the condition at initialization"),
       dict(name="Delay", desc="The check applies 1.5 s after each rising edge of the condition", params=dict(delayTime=fr("1.5")),
            role="pairs with <code>Base</code> for <code>time &gt;= startTime + delayTime</code>; the second phase is shorter than the delay"),
       dict(name="DelayInitialPhase", desc="The delay counts from the start of the run", params=dict(delayTime=fr("1.5")),
            sig=dict(condition=Bool(1, 4)), role="pairs with <code>InitialPhase</code> for the delay at initialization")]
DROW = [("active", "condition", C("Base") + ", t = 1.5", C("Base") + ", t = 0.5"),
        ("active", "time >= startTime + delayTime", C("Base") + ", t = 1.5", C("Delay") + ", t = 1.5")]
family("WithinBand", O.within_band, "Referent: <code>min(u - u_min, u_max - u) &gt;= 0</code>, evaluated by hand on steps of u.",
       dict(desc="A band of -1 to 1; u inside, on both limits, above and below", params=dict(u_min=-1, u_max=1, delayTime=0),
            sig=dict(**LATE, u=UB), role="both limits, each crossed while the other holds"), [*DEL, *common()], (),
       [*DROW, ("check", "u >= u_min", C("Base") + ", t = 1.5", C("Base") + ", t = 3.5"),
        ("check", "u <= u_max", C("Base") + ", t = 1.5", C("Base") + ", t = 5.5")])
family("GreaterEqual", O.greater_equal, "Referent: <code>u_max - u_min &gt;= 0</code>, evaluated by hand on steps of both inputs.",
       dict(desc="u_max above, equal to and below u_min", params=dict(delayTime=0),
            sig=dict(**LATE, u_max=PWL((0, 5), (2, 3), (3, 1), (5, 4), (10, 0)), u_min=PWL((0, 6), (1, 4), (2, 3), (6, 5))),
            role="both outcomes and the equality"), [*DEL, *common()], (),
       [*DROW, ("check", "u_max >= u_min", C("Base") + ", t = 1.5", C("Base") + ", t = 3.5")])


# ---- RegionFraction ---------------------------------------------------------------------------------------
def region():
    s = Suite(G, "RegionFraction", "Requirements.ChecksInFixedWindow.RegionFraction",
              "Referent: the weighted share of the places at which the state holds, by hand.")
    cond = Bool(0, 1, 11)
    ch = [Bool(0, 2, 7), Bool(0, 3, 8), Bool(0, 4, 9), Bool(0, 5, 10)]

    def comps(params, scale=1, c=cond):
        exp = O.region_fraction(c, ch, **params)
        full = dict(weight=[1, 1, 1, 1], fractionMin=0, fractionMax=1)
        full.update(params)
        out = [stim("condition_", c, "Stimulus of condition")]
        out += [stim(f"check{i + 1}", x, f"State at place {i + 1}") for i, x in enumerate(ch)]
        out.append(Comp("Requirements.ChecksInFixedWindow.RegionFraction", "dut",
                        dict(n=4, condition=Raw("condition_.y"), checks=Raw("{check1.y, check2.y, check3.y, check4.y}"),
                             weight=[fr(x) for x in full["weight"]], fractionMin=fr(full["fractionMin"]), fractionMax=fr(full["fractionMax"]),
                             scale=scale, computeMargin=Raw("computeMargin")), "Block under test", 1))
        out.append(Comp(U + "CheckProperty", "yCheck", {"actual": Raw("dut.y"), **check_mods(exp["y"], "Property", 12)}, "The verdict", 2))
        out.append(Comp(U + "CheckReal", "marginCheck", {"enable": Raw("computeMargin"), "actual": Raw("margin"),
                        **check_mods(lambda t: exp["margin"](t) / fr(scale), "Real", 12)}, "The margin", 2))
        out.append(Comp(U + "CheckReal", "fractionCheck", {"actual": Raw("dut.fraction"), **check_mods(exp["fraction"], "Real", 12)},
                        "The fraction", 2))
        return out
    both = dict(fractionMin=fr("0.3"), fractionMax=fr("0.8"))
    s.model("Base", "No limit set: always satisfied, margin 1", "both limits at their default: neither enters the margin", comps({}), 12,
            [FLAG], TAP, TAP_EQ)
    s.variant("LowerLimit", "At least 30 % of the region", "pairs with <code>Base</code> for <code>fractionMin &gt; 0</code>",
              comps(dict(fractionMin=fr("0.3"))), 12)
    s.variant("UpperLimit", "At most 80 % of the region", "pairs with <code>Base</code> for <code>fractionMax &lt; 1</code>",
              comps(dict(fractionMax=fr("0.8"))), 12)
    s.variant("BothLimits", "30 % to 80 % of the region", "each limit violated while the other holds", comps(both), 12)
    s.variant("Weighted", "Places of unequal weight", "pairs with <code>BothLimits</code>: the weights decide, not the number of places",
              comps(dict(weight=[1, 2, 5, 2], **both)), 12)
    s.variant("InitialPhase", "The condition is true from the start", "pairs with <code>BothLimits</code> for the condition at initialization",
              comps(both, c=Bool(1, 6)), 12)
    s.variant("Scale", "Margin in units of a scale of 0.5", "pairs with <code>BothLimits</code>: the margin doubles",
              comps(both, fr("0.5")), 12)
    s.variant("NoMargin", "No margin output", "pairs with <code>Base</code> for <code>computeMargin</code>", comps({}), 12,
              {"computeMargin": False})
    s.decide("Conditional output margin", "computeMargin", C("Base"), C("NoMargin"))
    s.decide("y", "condition", C("BothLimits") + ", t = 1.5", C("BothLimits") + ", t = 0.5")
    s.decide("check", "fraction >= fractionMin", C("BothLimits") + ", t = 3.5", C("BothLimits") + ", t = 1.5")
    s.decide("check", "fraction <= fractionMax", C("BothLimits") + ", t = 3.5", C("BothLimits") + ", t = 5.5")
    s.decide("robustness", "fractionMin > 0", C("LowerLimit"), C("Base"))
    s.decide("robustness", "fractionMax < 1", C("UpperLimit"), C("Base"))


region()
