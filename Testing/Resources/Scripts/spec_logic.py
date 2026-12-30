# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Tests of Requirements.TimeLocators, LogicalBlocks and LogicalFunctions."""

from itertools import product

import oracle as O
from gen import U, Comp, Raw, Suite, check_mods, lit, prop, stim
from oracle import PWL, Bool, Prop, fr
from spec_fixed import C

E = "Requirements.Types.Property"


def block(pkg, cls, doc, orc, kind, base, variants=(), rows=(), stop=12):
    """A block with inputs, parameters and the one output y."""
    s = Suite(pkg, cls, f"Requirements.{pkg}.{cls}", doc)

    def mk(c):
        exp = orc(**c["sig"], **c["params"])
        dm = {k: Raw(f"{k}_.y") for k in c["sig"]}
        dm.update({k: v if isinstance(v, (int, Raw)) else fr(v) for k, v in c["params"].items()})
        out = [stim(k + "_", x, f"Stimulus of {k}") for k, x in c["sig"].items()]
        out.append(Comp(f"Requirements.{pkg}.{cls}", "dut", dm, "Block under test", 1))
        out.append(Comp(U + "Check" + kind, "yCheck", {"actual": Raw("dut.y"), **check_mods(exp["y"], kind, c["stop"])},
                        "The output against its definition", 2))
        return out
    b = dict(params={}, sig={}, stop=stop)
    b.update(base)
    s.model("Base", b["desc"], b["role"], mk(b), b["stop"])
    for v in variants:
        c = {**b, **v, "sig": {**b["sig"], **v.get("sig", {})}, "params": {**b["params"], **v.get("params", {})}}
        s.variant(v["name"], v["desc"], v["role"], mk(c), c["stop"])
    for r in rows:
        s.decide(*r)
    return s


# ---- TimeLocators ----------------------------------------------------------------------------------------------
T = "TimeLocators"
PU = Bool(0, 2, 3, 5, 6)
INIT = dict(name="InitiallyTrue", desc="The input is true from the start", sig=dict(u=Bool(1, 3, 5, 6)),
            role="pairs with <code>Base</code> for <code>u</code> at initialization")
IR = ("initial y", "u", C("InitiallyTrue"), C("Base"))
block(T, "After", "Referent: true from the first instant at which u has been true.", O.after, "Boolean",
      dict(desc="The input rises twice", sig=dict(u=PU), role="before and after the first rising edge; the falling edge and the second rise change nothing"),
      [INIT], [IR, ("y", "u rises", C("Base") + ", t = 2", C("Base") + ", t = 1")])
block(T, "Until", "Referent: true up to the first instant at which u has been true.", O.until, "Boolean",
      dict(desc="The input rises twice", sig=dict(u=PU), role="before and after the first rising edge"),
      [INIT], [IR, ("y", "u rises", C("Base") + ", t = 2", C("Base") + ", t = 1")])
block(T, "AfterFor", "Referent: the union of [r, r + duration) over the rising edges r of u.", O.after_for, "Boolean",
      dict(desc="Two separate pulses", sig=dict(u=PU), params=dict(duration=fr("1.5")), role="the duration runs out before the next rising edge"),
      [INIT, dict(name="Retriggered", desc="A second rising edge comes before the duration has run out", params=dict(duration=4),
                  role="pairs with <code>Base</code> for <code>time &gt;= startTime + duration</code> at the second edge: the phase gets longer"),
       dict(name="RetriggeredInitially", desc="The initial phase is extended by a rising edge", sig=dict(u=Bool(1, 1, 2, 3)),
            params=dict(duration=3), role="pairs with <code>InitiallyTrue</code> for the second edge")],
      [IR, ("start", "u rises", C("Base") + ", t = 2", C("Base") + ", t = 1"),
       ("end", "startDuration", C("Base") + ", t = 3.5", C("Base") + ", t = 1.5"),
       ("end", "time >= startTime + duration", C("Base") + ", t = 5 (over)", C("Retriggered") + ", t = 5 (running)")])
s = block(T, "AfterUntil", "Referent: true when the last rising edge of u1 is later than the last one of u2. Rising edges at the same instant are refused: refusal case <code>AfterUntil_SameInstant</code>.", O.after_until, "Boolean",
      dict(desc="Both inputs rise in turn", sig=dict(u1=Bool(0, 2, 3, 6, 7), u2=Bool(0, 1, "1.5", 4, 5, 9, 10)),
           role="an edge of u2 before the first one of u1, and two phases"),
      [dict(name="InitiallyTrue", desc="u1 is true from the start", sig=dict(u1=Bool(1, 3, 6, 7)), role="pairs with <code>Base</code> for <code>u1</code> at initialization"),
       dict(name="BothInitiallyTrue", desc="Both inputs are true from the start: u2 has no rising edge yet",
            sig=dict(u1=Bool(1, 3), u2=Bool(1, 2, 5)), role="pairs with <code>InitiallyTrue</code>: u2 must not end the phase without a rising edge")],
      [("initial y", "u1", C("InitiallyTrue"), C("Base")), ("y", "u1 rises", C("Base") + ", t = 2", C("Base") + ", t = 1"),
       ("y", "u2 rises", C("Base") + ", t = 4", C("Base") + ", t = 3")])
_u = dict(u1=Bool(0, 2, 3, 5, 6), u2=Bool(0, 2, 3, 8, 9))
for _n, _k, _on in (("SameInstantPreU2", "u2", (5, 8)), ("SameInstantPreU1", "u1", (2, 8))):
    s.model(_n, f"Both inputs rise at t = 2, and {_k} passes through pre()", f"the documented way out of the refusal: {_k} acts last at that instant",
            [stim(k + "_", x, f"Stimulus of {k}") for k, x in _u.items()] + [
                Comp("Modelica.Blocks.Logical.Pre", "last", {"u": Raw(_k + "_.y")}, "Makes this edge the later one, at the same instant", 1),
                Comp("Requirements.TimeLocators.AfterUntil", "dut", {k: Raw("last.y" if k == _k else k + "_.y") for k in _u}, "Block under test", 1),
                Comp(U + "CheckBoolean", "yCheck", {"actual": Raw("dut.y"), **check_mods(lambda t, on=_on: on[0] <= t < on[1], "Boolean", 12)},
                     "The output against its definition", 2)], 12)
s = block(T, "Every", "Referent: <code>mod(t, interval) &lt; duration</code>: the intervals start at time 0.", O.every, "Boolean",
          dict(desc="1.5 s of every 4 s", params=dict(interval=4, duration=fr("1.5")), role="start and end of three intervals"),
          rows=[("y", "sample", C("Base") + ", t = 4", C("Base") + ", t = 3"),
                ("y", "time >= durationStart + duration", C("Base") + ", t = 2", C("Base") + ", t = 1")])


def every_from(name, start, desc, role):
    """The run starts later: the time line of the checks counts from 0, so its first instant is the start."""
    exp = O.every(4, fr("1.5"))["y"]
    m = check_mods(exp, "Boolean", 16)
    s.model(name, desc, role, [
        Comp("Requirements.TimeLocators.Every", "dut", dict(interval=4, duration=fr("1.5")), "Block under test", 1),
        Comp(U + "CheckBoolean", "yCheck", {"actual": Raw("dut.y"), "offset": fr(start) + fr("0.05"), **m}, "The output against its definition", 2)],
        16, start=start)


every_from("StartsInsideDuration", 9, "The run starts at 9 s, inside the true part of the third interval",
           "pairs with <code>Base</code> for the interval in which the run starts")
every_from("StartsAfterDuration", 7, "The run starts at 7 s, after the true part of the second interval",
           "pairs with <code>StartsInsideDuration</code> for <code>time &lt;= durationStart + duration</code> at initialization")
s.decide("initial y", "time <= durationStart + duration", C("StartsInsideDuration"), C("StartsAfterDuration"))

# ---- LogicalBlocks -------------------------------------------------------------------------------------------------
L = "LogicalBlocks"
block(L, "DelayedRising", "Referent: u has been true without a break for at least the duration.", O.delayed_rising, "Boolean",
      dict(desc="A long and a short pulse", sig=dict(u=Bool(0, 2, 6, 8, 9)), params=dict(duration=fr("1.5")),
           role="the duration runs out in the first pulse, not in the second"),
      [dict(name="InitiallyTrue", desc="The input is true from the start", sig=dict(u=Bool(1, 3, 5, 6)), role="pairs with <code>Base</code> for u at initialization"),
       dict(name="ZeroDuration", desc="Without a delay the output is the input", params=dict(duration=0), role="pairs with <code>Base</code> for the elapsed time")],
      [("y", "u", C("Base") + ", t = 5", C("Base") + ", t = 7"), ("y", "time >= startTime + duration", C("Base") + ", t = 5", C("Base") + ", t = 3")])
RAMP = PWL((0, 0), (1, 1), (2, 2), (3, 3), (4, "1.5"), (5, "-1.5"), (6, -2), (7, -3))
for cls, f, op in (("GreaterThreshold", lambda a, b: a > b, "&gt;"), ("GreaterEqualThreshold", lambda a, b: a >= b, "&gt;="),
                   ("LessThreshold", lambda a, b: a < b, "&lt;"), ("LessEqualThreshold", lambda a, b: a <= b, "&lt;=")):
    block(L, cls, f"Referent: <code>u {op} threshold</code> on steps below, at and above the threshold.",
          lambda u, threshold, f=f: dict(y=lambda t: f(u.at(t), fr(threshold))), "Boolean",
          dict(desc="Steps below, at and above a threshold of 2", sig=dict(u=RAMP), params=dict(threshold=2), role="both outcomes and the equality"),
          [dict(name="Negative", desc="A negative threshold", params=dict(threshold=-2), role="pairs with <code>Base</code> for the sign of the threshold")],
          [("y", f"u {op} threshold".replace("&gt;", ">").replace("&lt;", "<"),
            C("Base") + (", t = 3.5" if "Greater" in cls else ", t = 0.5"), C("Base") + (", t = 0.5" if "Greater" in cls else ", t = 3.5"))])
block(L, "WithinBand", "Referent: <code>u_min &lt;= u &lt;= u_max</code> on steps inside, at and outside the limits.",
      lambda u, u_min, u_max: dict(y=lambda t: fr(u_min) <= u.at(t) <= fr(u_max)), "Boolean",
      dict(desc="A band of -2 to 2", sig=dict(u=RAMP), params=dict(u_min=-2, u_max=2), role="each limit crossed while the other holds"),
      [dict(name="Asymmetric", desc="A band of -1.5 to 1", params=dict(u_min=fr("-1.5"), u_max=1), role="pairs with <code>Base</code>: each limit has its own parameter")],
      [("y", "u >= u_min", C("Base") + ", t = 0.5", C("Base") + ", t = 7.5"), ("y", "u <= u_max", C("Base") + ", t = 0.5", C("Base") + ", t = 3.5")])

ALL4 = Prop((0, 1), (1, 2), (2, 3), (3, 4), (4, 3), (5, 1), (6, 4), (7, 2))
block(L, "BooleanToProperty", "Referent: false is Violated, true is Satisfied.", lambda u: dict(y=lambda t: O.sv(u.at(t))), "Property",
      dict(desc="Both values", sig=dict(u=PU), role="both values of <code>u</code>"), rows=[("y", "u", C("Base") + ", t = 2.5", C("Base") + ", t = 1")])
block(L, "PropertyToInteger", "Referent: the code 1 (Violated), 2 (Undecided), 3 (Satisfied), 4 (Undefined).", lambda u: dict(y=lambda t: int(u.at(t))), "Integer",
      dict(desc="All four values", sig=dict(u=ALL4), role="all four values"), rows=[("y", "each value of u", C("Base"), C("Base"))])


def to_boolean(u, undecided, undefined):
    m = {1: False, 2: undecided, 3: True, 4: undefined}
    return dict(y=lambda t: m[int(u.at(t))])


block(L, "PropertyToBoolean", "Referent: Satisfied is true, Violated is false, the other two are what the parameters say.", to_boolean, "Boolean",
      dict(desc="All four values, both options false", sig=dict(u=ALL4), params=dict(undecided=False, undefined=False), role="all four values"),
      [dict(name="Undecided", desc="Undecided counts as true", params=dict(undecided=True), role="pairs with <code>Base</code> for <code>undecided</code>"),
       dict(name="Undefined", desc="Undefined counts as true", params=dict(undefined=True), role="pairs with <code>Base</code> for <code>undefined</code>")],
      [("y", "undecided", C("Undecided"), C("Base")), ("y", "undefined", C("Undefined"), C("Base")),
       ("y", "u == Satisfied", C("Base") + ", t = 2.5", C("Base") + ", t = 0.5")])
block(L, "PropertyNot", "Referent: the published table; Undecided and Undefined are fixed points.", lambda u: dict(y=lambda t: O.not4(int(u.at(t)))), "Property",
      dict(desc="All four values", sig=dict(u=ALL4), role="all four values"), rows=[("y", "each value of u", C("Base"), C("Base"))])


def table_block(cls, n, name, desc, role, sigs, fun, kind, vtype, stop):
    s = [x for x in S if x.name == cls]
    s = s[0] if s else Suite(L, cls, f"Requirements.LogicalBlocks.{cls}", DOCS[cls])
    if s not in S:
        S.append(s)
    c = [stim(f"u{i + 1}", x, f"Input {i + 1}") for i, x in enumerate(sigs)]
    u = "{" + ", ".join(f"u{i + 1}.y" for i in range(n)) + "}" if n else f"fill({'false' if vtype is bool else 'P.Undefined'}, 0)"
    c.append(Comp(f"Requirements.LogicalBlocks.{cls}", "dut", dict(nu=n, **(dict(u=Raw(u)) if n else {})), "Block under test", 1))
    c.append(Comp(U + "Check" + kind, "yCheck", {"actual": Raw("dut.y"), **check_mods(fun(sigs), kind, stop)}, "The output against the truth table", 2))
    s.model(name, desc, role, c, stop)
    return s


S = []
DOCS = {"AllTrue": "Referent: the truth table of the conjunction.", "AnyTrue": "Referent: the truth table of the disjunction.",
        "PropertyAnd": "Referent: the published four-valued conjunction (CRML/ETL): Undefined is neutral, then the least of Violated &lt; Undecided &lt; Satisfied.",
        "PropertyOr": "Referent: the published four-valued disjunction (CRML/ETL): Undefined is neutral, then the greatest of Violated &lt; Undecided &lt; Satisfied."}
bits = [Bool(0, *[i for i in range(1, 8)]), Bool(0, 2, 4, 6), Bool(0, 4)]
for cls, f in (("AllTrue", all), ("AnyTrue", any)):
    fun = lambda x, f=f: (lambda t: f(b.at(t) for b in x))
    s = table_block(cls, 3, "Base", "All eight combinations of three inputs", "every row of the truth table", bits, fun, "Boolean", bool, 8)
    table_block(cls, 1, "OneInput", "One input: the output is the input", "pairs with <code>Base</code> for the number of inputs", bits[:1], fun, "Boolean", bool, 8)
    table_block(cls, 0, "NoInput", "No input: the neutral element", "pairs with <code>Base</code> for the number of inputs", [], fun, "Boolean", bool, 2)
    for i in range(3):
        s.decide("y", f"u[{i + 1}]", C("Base"), C("Base"))


def props(n):
    combos = list(product((1, 2, 3, 4), repeat=n))
    return [Prop(*[(fr("0.2") * k, c[i]) for k, c in enumerate(combos)]) for i in range(n)], fr("0.2") * len(combos)


def fold(op):
    def fun(sigs):
        def y(t):
            r = 4
            for x in sigs:
                r = op(r, int(x.at(t)))
            return r
        return y
    return fun


for cls, op in (("PropertyAnd", O.and4), ("PropertyOr", O.or4)):
    for n, name, desc, role in ((2, "Base", "All 16 combinations of two inputs", "every row of the truth table"),
                                (3, "ThreeInputs", "All 64 combinations of three inputs", "pairs with <code>Base</code>: the fold over more than two inputs"),
                                (1, "OneInput", "One input: the output is the input", "pairs with <code>Base</code> for the number of inputs")):
        sg, stop = props(n)
        s = table_block(cls, n, name, desc, role, sg, fold(op), "Property", E, stop)
    table_block(cls, 0, "NoInput", "No input: the neutral element Undefined", "pairs with <code>Base</code> for the number of inputs", [], fold(op), "Property", E, 2)
    s.decide("y", "each value of u[1], u[2]", C("Base"), C("Base"))


def integer_to_property():
    s = Suite(L, "IntegerToProperty", "Requirements.LogicalBlocks.IntegerToProperty", "Referent: the code 1 (Violated), 2 (Undecided), 3 (Satisfied), 4 (Undefined).")
    sig = Prop((0, 1), (1, 2), (2, 3), (3, 4), (4, 1))
    s.model("Base", "All four codes", "all four values; other codes are refused (see the refusal cases)", [
        Comp("Modelica.Blocks.Sources.IntegerTable", "u_", dict(table=Raw("[0, 1; 1, 2; 2, 3; 3, 4; 4, 1]")), "Stimulus of u", 0),
        Comp("Requirements.LogicalBlocks.IntegerToProperty", "dut", dict(u=Raw("u_.y")), "Block under test", 1),
        Comp(U + "CheckProperty", "yCheck", {"actual": Raw("dut.y"), **check_mods(lambda t: int(sig.at(t)), "Property", 5)}, "The output against the table", 2)], 5)
    s.decide("y", "each value of u", C("Base"), C("Base"))


integer_to_property()


def terminate():
    s = Suite(L, "FallingEdgeTerminate", "Requirements.LogicalBlocks.FallingEdgeTerminate",
              "Referent: the run ends at the falling edge, or the stated delay after it. The verdict is false again from 0.3 s after the instant "
              "at which the run must end, so it is only true at the end of a run that was terminated in time.")
    for name, d, desc, role in (("Base", 0, "Terminates at the falling edge at 3 s", "<code>delay &lt;= 0</code>"),
                                ("Delayed", 1, "Terminates 1 s after the falling edge at 3 s", "pairs with <code>Base</code> for <code>delay &gt; 0</code>")):
        s.model(name, desc, role, [
            Comp(U + "BooleanSignal", "u_", dict(y0=False, t=Raw("{1, 3}")), "True from 1 s to 3 s", 0),
            Comp("Requirements.LogicalBlocks.FallingEdgeTerminate", "dut", dict(u=Raw("u_.y"), delay=d), "Block under test", 1)], 10,
            decl=f"  Boolean passed = time >= {3 + d} - 1e-6 and time < {3 + d}.3 \"= true at the instant at which the run must end\";", passed=None)
        s.models[-1]["passed"] = None
    s.decide("terminate at the edge", "delay <= 0", C("Base"), C("Delayed"))


terminate()

# ---- LogicalFunctions ----------------------------------------------------------------------------------------------
F_ = "LogicalFunctions"
FN = "Requirements.LogicalFunctions."
PV = "  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} \"All values of Property\";\n"


def ftest(name, subject, desc, doc, decl, expr, rows=()):
    """A test of functions: every input combination, the number of deviations from the stated table."""
    s = Suite(F_, name, "Requirements.LogicalFunctions", doc)
    s.model("Table", desc, "every combination of the inputs", [], 1,
            decl=(PV if "v[" in decl + expr else "") + decl + f"  Integer nFail = {expr} \"Number of deviations from the table\";\n"
            "  Boolean passed = nFail == 0 \"= true, if every combination agreed\";", passed=None)
    s.models[-1]["passed"] = None
    for r in rows or [("result", "each input value", C("Table"), C("Table"))]:
        s.decide(*r)


def i2(m):
    return Raw(lit(m))


V = (1, 2, 3, 4)
B2 = (False, True)
cnt = lambda e, it: f"sum(if {e} then 0 else 1 {it})"
ALLP2, IJ = "for i in 1:4, j in 1:4", "Integer(%s(v[i], v[j])) == e[i, j]"
for fn, op in (("and4", O.and4), ("or4", O.or4)):
    ftest(fn.capitalize(), fn, f"{fn} for all 16 pairs", f"<code>{fn}</code>. Referent: the published four-valued logic (CRML/ETL).",
          f"  constant Integer e[4, 4] = {lit([[op(a, b) for b in V] for a in V])} \"Expected result, as Integer code\";\n",
          cnt(IJ % (FN + fn), ALLP2))
    ftest(fn.capitalize() + "All", fn + "All", f"{fn}All for all 64 triples and the empty vector",
          f"<code>{fn}All</code>. Referent: the fold of the published table; the empty vector gives the neutral element Undefined.",
          f"  constant Integer e[4, 4, 4] = {lit([[[op(op(a, b), c) for c in V] for b in V] for a in V])} \"Expected result, as Integer code\";\n"
          f"  P none = {FN}{fn}All(fill(P.Satisfied, 0)) \"Result for the empty vector\";\n",
          cnt(f"Integer({FN}{fn}All({{v[i], v[j], v[k]}})) == e[i, j, k]", "for i in 1:4, j in 1:4, k in 1:4") + " + (if none == P.Undefined then 0 else 1)")
ftest("Forall3", "forall3", "forall3 for all 16 pairs, one element and the empty vector",
      "<code>forall3</code>. Referent: the published conjunction; Undecided for the empty vector, as documented.",
      f"  constant Integer e[4, 4] = {lit([[O.and4(a, b) for b in V] for a in V])} \"Expected result, as Integer code\";\n"
      f"  P none = {FN}forall3(fill(P.Satisfied, 0)) \"Result for the empty vector\";\n",
      cnt(f"Integer({FN}forall3({{v[i], v[j]}})) == e[i, j]", ALLP2) + " + (if none == P.Undecided then 0 else 1)\n    + " + cnt(f"{FN}forall3({{v[i]}}) == v[i]", "for i in 1:4"),
      [("empty vector", "size(p, 1) < 1", C("Table"), C("Table"))])
ftest("Not4", "not4", "not4 for all four values", "<code>not4</code>. Referent: the published table.",
      f"  constant Integer e[4] = {lit([O.not4(a) for a in V])} \"Expected result, as Integer code\";\n", cnt(f"Integer({FN}not4(v[i])) == e[i]", "for i in 1:4"))
ftest("Conversions", "conversions", "The conversions between Boolean, Integer and Property",
      "<code>PropertyToInteger</code>, <code>IntegerToProperty</code>, <code>BooleanToProperty</code> and <code>PropertyToBoolean</code> with both options. "
      "Referent: the documented codes.",
      "  constant Boolean b[2] = {false, true} \"Both Booleans\";\n",
      cnt(f"{FN}PropertyToInteger(v[i]) == i", "for i in 1:4") + "\n    + " + cnt(f"{FN}IntegerToProperty(i) == v[i]", "for i in 1:4")
      + f"\n    + (if {FN}BooleanToProperty(true) == P.Satisfied and {FN}BooleanToProperty(false) == P.Violated then 0 else 1)"
      + "\n    + " + cnt(f"{FN}PropertyToBoolean(v[i], b[j], b[k]) == (if i == 3 then true elseif i == 2 then b[j] elseif i == 4 then b[k] else false)",
                         "for i in 1:4, j in 1:2, k in 1:2"))
ftest("During", "during", "during and during3 for all inputs", "<code>during</code> and <code>during3</code>. Referent: the documented truth tables.", "",
      f"(if {FN}during(true, true) == P.Satisfied and {FN}during(true, false) == P.Violated and {FN}during(false, true) == P.Undefined\n"
      f"      and {FN}during(false, false) == P.Undefined then 0 else 1)\n    + "
      + cnt(f"{FN}during3(true, v[i]) == v[i] and {FN}during3(false, v[i]) == P.Undefined", "for i in 1:4"),
      [("result", "condition", C("Table"), C("Table")), ("result", "check", C("Table"), C("Table"))])
card = lambda x: sum(x)
tri = list(product(B2, repeat=3))
ftest("BooleanVectors", "Boolean vectors", "card, exists, forall, oneTrue, first and last for all vectors of three elements",
      "<code>card</code>, <code>exists</code>, <code>forall</code>, <code>oneTrue</code>, <code>first</code>, <code>last</code> and <code>implies</code>. "
      "Referent: the truth tables; for the empty vector card = 0, exists = false, forall = true.",
      f"  constant Boolean b[8, 3] = {lit([list(x) for x in tri])} \"All vectors of three elements\";\n"
      f"  constant Integer n[8] = {lit([sum(x) for x in tri])} \"Number of true elements\";\n"
      f"  constant Boolean none[0] = fill(true, 0) \"The empty vector\";\n",
      cnt(f"{FN}card(b[i, :]) == n[i]", "for i in 1:8") + "\n    + " + cnt(f"{FN}exists(b[i, :]) == (n[i] > 0)", "for i in 1:8")
      + "\n    + " + cnt(f"{FN}forall(b[i, :]) == (n[i] == 3)", "for i in 1:8") + "\n    + " + cnt(f"{FN}oneTrue(b[i, :]) == (n[i] == 1)", "for i in 1:8")
      + "\n    + " + cnt(f"{FN}first(b[i, :]) == b[i, 1] and {FN}last(b[i, :]) == b[i, 3]", "for i in 1:8")
      + f"\n    + (if {FN}card(none) == 0 and not {FN}exists(none) and {FN}forall(none) then 0 else 1)"
      + f"\n    + (if {FN}implies(true, true) and not {FN}implies(true, false) and {FN}implies(false, true) and {FN}implies(false, false) then 0 else 1)")
pr = list(product(V, repeat=3))
ftest("PropertyCounts", "Property counts", "cardSatisfied, cardUndecided, cardViolated and cardUndefined for all 64 triples",
      "<code>cardViolated</code>, <code>cardUndecided</code>, <code>cardSatisfied</code>, <code>cardUndefined</code>. Referent: counting.",
      f"  constant Integer c[64, 3] = {lit([list(x) for x in pr])} \"All triples, as Integer codes\";\n"
      f"  constant Integer e[64, 4] = {lit([[x.count(k) for k in V] for x in pr])} \"Number of each value in the triple\";\n",
      cnt(f"{FN}cardViolated({{v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}}) == e[i, 1] and {FN}cardUndecided({{v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}}) == e[i, 2]\n"
          f"      and {FN}cardSatisfied({{v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}}) == e[i, 3] and {FN}cardUndefined({{v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}}) == e[i, 4]",
          "for i in 1:64"))
m = (3, -2)


def fold_margin(a, b, f):
    d = [x for x, p in zip(m, (a, b)) if p != 4]
    return f(d) if d else 0


ftest("Margins", "margins", "marginAnd and marginOr for all 16 pairs of properties",
      "<code>marginAnd</code> and <code>marginOr</code>. Referent: the least and the greatest margin of the elements that are not Undefined, 0 without one.",
      f"  constant Real eAnd[4, 4] = {lit([[fold_margin(a, b, min) for b in V] for a in V])} \"Expected marginAnd of the margins 3 and -2\";\n"
      f"  constant Real eOr[4, 4] = {lit([[fold_margin(a, b, max) for b in V] for a in V])} \"Expected marginOr of the margins 3 and -2\";\n",
      cnt(f"abs({FN}marginAnd({{3, -2}}, {{v[i], v[j]}}) - eAnd[i, j]) < 1e-12 and abs({FN}marginOr({{3, -2}}, {{v[i], v[j]}}) - eOr[i, j]) < 1e-12", ALLP2),
      [("element counted", "p[i] <> Undefined", C("Table"), C("Table")), ("result", "any", C("Table"), C("Table"))])


def could_flip(ps, bs, op):
    """The definition: some choice of the values in band changes the combined verdict (Violated against Satisfied)."""
    comb = lambda x: __import__("functools").reduce(op, x, 4)
    now = comb(ps)
    if now not in (1, 3):
        return False
    ways = [(p, 4 - p) if b and p in (1, 3) else (p,) for p, b in zip(ps, bs)]
    return any(comb(x) == 4 - now for x in product(*ways))


def band_doc(ps, bs, op, now, other):
    """The documented rule, word for word."""
    comb = __import__("functools").reduce(op, ps, 4)
    if comb == now:
        return all(b for p, b in zip(ps, bs) if p == now)
    if comb == other:
        return any(b for p, b in zip(ps, bs) if p == other)
    return False


bb = list(product(B2, repeat=2))
eA = [[[band_doc((a, b), x, O.and4, 1, 3) for x in bb] for b in V] for a in V]
eO = [[[band_doc((a, b), x, O.or4, 3, 1) for x in bb] for b in V] for a in V]
ftest("Bands", "bands", "bandAnd and bandOr for all 64 combinations of two elements",
      "<code>bandAnd</code> and <code>bandOr</code>. Referent: the documented rule, evaluated outside the library: a conjunction that is Violated is in band when no "
      "violated element is certain, one that is Satisfied when some satisfied element is in band; the disjunction likewise.",
      f"  constant Boolean b[4, 2] = {lit([list(x) for x in bb])} \"All band pairs\";\n"
      f"  constant Boolean eAnd[4, 4, 4] = {lit(eA)} \"Expected bandAnd\";\n  constant Boolean eOr[4, 4, 4] = {lit(eO)} \"Expected bandOr\";\n",
      cnt(f"{FN}bandAnd(b[k, :], {{v[i], v[j]}}) == eAnd[i, j, k] and {FN}bandOr(b[k, :], {{v[i], v[j]}}) == eOr[i, j, k]", "for i in 1:4, j in 1:4, k in 1:4"),
      [("in band", "p[i] == Violated and not b[i]", C("Table"), C("Table")), ("in band", "p[i] == Satisfied and b[i]", C("Table"), C("Table"))])
