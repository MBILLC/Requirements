# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""The claims of the library's credibility records, derived from the test specifications.

One effect per checked output of a class (one per metric in the classes that select a metric), one claim per kind of check. A test
establishes a claim only when the check of that claim is enabled in it. The parameter values in a claim's domain are those the
establishing tests ran, never a wider range; its tolerance is the bound of the checks. Used by generate_tests.py (the
__CMP_Establishes records of the tests) and by Resources/Traceability/write_records.py (the __CMP_Evidence records of the library).
"""

import importlib
import re

import gen

SPECS = ("spec_fixed", "spec_sliding", "spec_logic", "spec_signals")
LIB = "Requirements."
PREFIX = {"ChecksInFixedWindow": "fixed", "ChecksInSlidingWindow": "sliding", "ChecksInFixedWindow_withFFT": "spectrum", "TimeLocators": "locator",
          "LogicalBlocks": "logical", "SignalAnalysis": "signal", "ControlResponse": "control", "LinearAnalysis": "linear", "Sources": "source", "Verify": "verify"}
# classes that moved to another package keep the ids of their claims
CLAIM_IDS = {"Requirements.ControlResponse.StepResponse.StepResponse": "signal-step-response",
             "Requirements.ControlResponse.StepResponse.StepResponseCheck": "fixed-step-response-check"}
# report section -> family, title, what its classes compute, members; the order of the report
FAMILIES = {}
CLASSES = {}        # class -> {"effects": {id: {...}}, "limitations": [...], "explained": {...}}
TESTS = {}          # test -> set of claim ids
SECTION = {}        # class -> report section


def ascii_(s):
    s = gen.plain(s)
    for a, b in (("±", "+/-"), ("≤", "<="), ("≥", ">="), ("–", "-"), ("—", "-"), ("’", "'"), ('"', "'"), ("\\", "/"), ("\n", " ")):
        s = s.replace(a, b)
    s = re.sub(r"\s+", " ", s).strip()
    assert s.isascii(), s
    return s


def kebab(s):
    return re.sub(r"(?<=[a-z0-9])(?=[A-Z])|(?<=[A-Z])(?=[A-Z][a-z])", "-", s).replace("_", "-").lower().strip("-")


def family(sec, name, title, summary, members, explained=None):
    FAMILIES[sec] = dict(name=name, title=title, summary=summary, members=[LIB + m for m in members], explained={LIB + k: v for k, v in (explained or {}).items()})
    for m in members:
        SECTION[LIB + m] = sec


def effect(cls, eid, provides, covers=None):
    c = CLASSES.setdefault(cls, dict(effects={}, limitations=[], explained={}))
    return c["effects"].setdefault(eid, dict(provides=[], covers=covers, claims={}))


def claim(cls, eid, slug, provides, statement, tolerance, test, checks, domain, referent="closed-form", covers=None):
    e = effect(cls, eid, provides, covers)
    e["provides"] += [p for p in provides if p not in e["provides"]]
    cid = f"{eid}/{slug}"
    c = e["claims"].setdefault(cid, dict(statement=ascii_(statement), referent=referent, tol=set(), tests={}, domain={}))
    if tolerance:
        c["tol"].add(tolerance)
    c["tests"].setdefault(test, [])
    c["tests"][test] += [k for k in checks if k not in c["tests"][test]]
    for k, v in domain.items():
        c["domain"].setdefault(k, [])
        if v not in c["domain"][k]:
            c["domain"][k].append(v)
    TESTS.setdefault(test, set()).add(cid)


# ---- the models as they run ----------------------------------------------------------------------------------------------

def configurations(suite):
    """[(test, {component: (class, modifiers)}, {flag: value})] with the variants' modifiers applied to Base."""
    out = []
    for m in suite.models:
        if "over" in m:
            comps = {c.name: (c.cls, {**c.mods, **m["over"].get(c.name, {})}) for c in suite.base["comps"]}
            flags = {**{f[1]: f[2] for f in suite.base["flags"]}, **m["flagmods"]}
        else:
            comps = {c.name: (c.cls, dict(c.mods)) for c in m["comps"]}
            flags = {f[1]: f[2] for f in m["flags"]}
        out.append((f"{suite.path}.{m['name']}", comps, flags))
    return out


def shown(v):
    """A parameter value for the domain text, or None when it is a signal, an array or a text."""
    t = gen.lit(v)
    t = re.sub(r"Requirements\.Types\.\w+\.", "", t)
    if '"' in t or "{" in t or "[" in t or "_." in t or len(t) > 30 or "Resource" in t:
        return None
    return t


def domain_of(mods, flags):
    d = {}
    for k, v in mods.items():
        if isinstance(v, gen.Raw) and str(v) in flags:
            v = flags[str(v)]
        s = shown(v)
        if s is not None:
            d[k] = s
    return d


def enabled(mods, flags):
    v = mods.get("enable", True)
    return flags[str(v)] if isinstance(v, gen.Raw) and str(v) in flags else v is True or str(v) == "true"


KIND = {"CheckProperty": "exact", "CheckBoolean": "exact", "CheckInteger": "exact"}
WORD = {"y": "The output y", "margin": "The margin", "inBand": "The flag inBand", "value": "The value of the metric"}


def referent_text(suite):
    return ascii_(suite.doc).split("Referent: ", 1)[-1].rstrip(". ")


PUBLISHED = ("PropertyAnd", "PropertyOr", "PropertyNot")


def block_suite(suite, cls, dut="dut"):
    short = cls.split(".")[-1]
    base = CLAIM_IDS.get(cls) or PREFIX[cls.split(".")[1]] + "-" + kebab(short)
    ref = referent_text(suite)
    kind = "published-analytical" if short in PUBLISHED else "closed-form"
    for test, comps, flags in configurations(suite):
        if dut not in comps:
            raise SystemExit(f"{test}: no component {dut}")
        dom = domain_of(comps[dut][1], flags)
        metric = dom.pop("metric", None)
        checks = [(n, c, m) for n, (c, m) in comps.items() if c.startswith(gen.U + "Check")]
        if not checks:
            claim(cls, base + ".behaviour", "definition", ["y"] if short != "FallingEdgeTerminate" else ["u"], f"The class behaves as documented: {ref}", "exact (Boolean passed of the test)",
                  test, ["passed"], dom, kind)
            continue
        for n, c, m in checks:
            if not enabled(m, flags):
                continue
            if c.endswith("CheckPropertyAtEnd"):
                claim(cls, base + ".verdict", "end-of-run", ["y"], "In the last event of a run that ends while a buffer is being filled, the verdict is Undecided unless the partly filled buffer violates the limit. Shown for the first case",
                      "exact", test, ["passed"], dom, kind)
                continue
            out = str(m["actual"]).split(".")[-1].split("[")[0]
            if out == "y" and "printViolations" in comps:
                claim(cls, base + ".verdict", "evaluation-time", ["y"], "With useEvaluationTime = true in the inner printViolations, a buffer that is being filled at evaluationTime is evaluated there, with the "
                      "verdict that the last event of a run gives; without an open buffer nothing is evaluated, and a buffer that starts later is not evaluated before it is full. This takes the place of the last "
                      "event in a tool that has none", "exact, checked in every establishing test", test, [n], {**dom, "evaluationTime": shown(comps["printViolations"][1]["evaluationTime"])}, kind)
                continue
            tol = KIND.get(c.split(".")[-1]) or f"{gen.lit(m.get('tol', gen.Raw('1e-6')))} absolute"
            eid = f"{base}.{kebab(metric)}" if metric else f"{base}.{kebab(out) if out != 'y' else 'verdict' if 'Property' in c else 'output'}"
            slug = kebab(out) if metric else "definition"
            if metric and out == "y":
                slug = "verdict"
            what = WORD.get(out, f"The output {out}")
            text = f"{what} equals the value computed outside the library from the definition, at every check instant" + (f", for the metric {metric}" if metric else "") + f". Definition: {ref}"
            claim(cls, eid, slug, [out], text, tol, test, [n], dom, kind)
        if flags.get("computeMargin") is False:
            claim(cls, base + ".margin", "absent-without-option", ["margin"], "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
                  "translation of the test succeeds", test, ["passed"], {"computeMargin": "false"})


def function_claim(pkg, eid, covers, provides, statement, tests, tolerance="1e-6 absolute, logic exact", referent="closed-form", domain="the arguments listed in the test"):
    for t in tests:
        claim(LIB + pkg if pkg else "Requirements", eid, "definition", provides, statement, tolerance, "Testing." + t, ["passed"], {"arguments": domain}, referent, covers)


def limit(cls, *texts):
    CLASSES[LIB + cls]["limitations"] += texts


def explain(pkg, **reasons):
    CLASSES[LIB + pkg]["explained"].update(reasons)


def build():
    if FAMILIES:
        return
    for s in SPECS:
        importlib.import_module(s)
    by = {s.path: s for s in gen.SUITES}

    fixed = [s.subject[len(LIB):] for s in gen.SUITES if s.pkg == "ChecksInFixedWindow"]
    sliding = [s.subject[len(LIB):] for s in gen.SUITES if s.pkg == "ChecksInSlidingWindow"]
    logic = ["PropertyAnd", "PropertyOr", "PropertyNot", "AllTrue", "AnyTrue", "BooleanToProperty", "IntegerToProperty", "PropertyToBoolean", "PropertyToInteger"]
    signals = [s.subject[len(LIB):] for s in gen.SUITES if s.pkg in ("TimeLocators", "SignalAnalysis")]
    signals += ["LogicalBlocks." + s.name for s in gen.SUITES if s.pkg == "LogicalBlocks" and s.name not in logic]
    constants = ["RealConstant", "IntegerConstant", "BooleanConstant", "PropertyConstant", "RealExpression", "IntegerExpression", "BooleanExpression", "PropertyTable"]
    family("3.1", "four-valued-logic", "Four-valued logic", "Conjunction, disjunction and negation of the values Violated, Undecided, Satisfied and Undefined, their folds, counts, margins and bands, "
           "and the conversions. Referents: the published truth tables (CRML/ETL) and the documented tables.", ["LogicalFunctions", *("LogicalBlocks." + x for x in logic)])
    family("3.2", "fixed-window-checks", "Checks in a fixed window", "Verdict, margin and measured quantity of a check while a condition holds: durations, counts of rising edges, bands, regions and conditions. "
           "Referents: sets of instants, counts and distances worked out from the stimuli in exact arithmetic.", [*fixed, "Utilities"])
    family("3.3", "sliding-window-checks", "Checks in a sliding window", "Durations, counts, frequencies and increases over the last window, and the ring buffer behind them. Referents: the same sets and counts over [t - window, t], in exact arithmetic.",
           [*sliding, "Internal.SlidingWindow", "Internal.TestSlidingWindow"], {"Internal.TestSlidingWindow": "test functions of the ring buffer: they establish the claims of Internal.SlidingWindow and are not used by any block"})
    family("3.4", "spectrum-checks", "Checks of a spectrum", "Amplitude limits over the frequency and the total harmonic distortion of a sampled phase of a signal. Referent: the line spectrum of a sum of sines at multiples of the frequency resolution.",
           ["ChecksInFixedWindow_withFFT." + x for x in ("WithinAbsoluteDomain", "WithinRelativeDomain", "MaxTotalHarmonicDistortion", "Internal")])
    family("3.5", "control-response", "Control response", "Metrics of a control loop and their bounds. Step response: overshoot, undershoot, rise, delay and settling time, steady-state error, damping and decay ratio of a sampled response. "
           "Disturbance rejection: peak and residual deviation from the reference, recovery time and return overshoot. "
           "Reference tracking: tracking error, time lag, path, speed and orientation error, overshoot and settling time at the end point. "
           "Referents: the corner points of polygonal signals, closed forms of the distance to a circle and a line, rotations by a known angle.",
           ["ControlResponse.StepResponse.StepResponse", "ControlResponse.StepResponse.StepResponseCheck", "ControlResponse.DisturbanceRejection.DisturbanceResponse", "ControlResponse.DisturbanceRejection.DisturbanceResponseCheck",
            "ControlResponse.ReferenceTracking.TrackingResponse", "ControlResponse.ReferenceTracking.TrackingResponseCheck", "ControlResponse.ReferenceTracking.PathDistance", "ControlResponse.ReferenceTracking.OrientationError"])
    family("3.6", "eigenvalue-checks", "Eigenvalue checks", "Real part, damping, frequency and time constant of the modes of a state matrix or a mode table, and regions of the complex plane. Referent: closed forms of the eigenvalues of second-order blocks.",
           ["LinearAnalysis", *("LinearAnalysis." + x for x in ("EigenvalueCheck", "EigenvaluesWithinRegion", "ModeTableCheck", "ModesWithinRegion"))])
    family("3.7", "signals-and-locators", "Time locators, signal analysis, sources and units", "Blocks that say when a check applies, that prepare its signals, or that supply constants and data, and the unit conversions. Referents: truth tables, exact integrals and derivatives, unit definitions.",
           [*signals, *("Sources." + x for x in constants), "Internal.CSV", "Units.Conversions", "Units.Phasors"])
    family("3.8", "verdicts-and-statistics", "Verdicts of a run, log file and violation statistics", "The verdict of a requirement over a run, its line in the log file, and how often, how long and how badly it was violated. Referents: the documented rules and formats, applied by hand to given verdicts.",
           ["Verify.Requirement", "Verify.BooleanRequirement", "Verify.PrintViolations", "Verify.ViolationStatistics", "Internal", "Internal.ContinuousWorst", "Internal.RatchetWorst", "Internal.StatisticsLogger", "Internal.SortingPort"],
           {"Internal.ContinuousWorst": "part of Verify.ViolationStatistics, where its result (worstMargin, episodeWorstMargin with method Continuous) is claimed",
            "Internal.RatchetWorst": "part of Verify.ViolationStatistics, where its result (worstMargin, episodeWorstMargin with method Ratchet) is claimed",
            "Internal.StatisticsLogger": "writes the statistics line of the log file; that line is claimed at Verify.Requirement",
            "Internal.SortingPort": "connector-like port that orders the log lines; no value is computed"})

    # blocks with a suite of their own
    for s in gen.SUITES:
        cls = s.subject
        if s.pkg in PREFIX and SECTION.get(cls) and cls.split(".")[-1] == s.name and s.path != "Testing.Verify.Requirement":
            block_suite(s, cls)
    # constants and tables: eight blocks in one test
    s = by["Testing.Sources.ConstantsAndTables"]
    (test, comps, flags), = configurations(s)
    for n, (c, m) in comps.items():
        if c.startswith(LIB + "Sources."):
            chk = next(k for k, (cc, mm) in comps.items() if str(mm.get("actual")) == n + ".y")
            claim(c, f"source-{kebab(c.split('.')[-1])}.output", "definition", ["y"], "The output y equals the given constant, expression or table at every check instant", KIND.get(comps[chk][0].split(".")[-1], "1e-6 absolute"), test, [chk],
                  domain_of(m, flags) or {"y": "one value or expression of time"})
    # verdicts and the log file
    v = "Testing.Verify.Requirement."
    log = ("Violated when the property was Violated at any instant up to the evaluation, Satisfied when it was Satisfied and never Violated, else Untested; "
           "each requirement writes one line with verdict, instance, model, instants and text to the log file")
    for t in ("Base", "ViolatedLater", "InitiallyViolated"):
        claim(LIB + "Verify.Requirement", "verify-requirement.verdict", "log-line", ["property"], "The verdict of the run and its log line are as documented. " + log, "exact text", v + t, ["passed"], {"evaluation": "at a fixed instant (useEvaluationTime = true)"})
        claim(LIB + "Verify.PrintViolations", "verify-print-violations.satisfaction", "share-satisfied", ["satisfaction"], "The satisfaction is the share of all requirements that are Satisfied, in percent, and the log file holds one line per requirement",
              "1e-6 absolute", v + t, ["passed"], {"requirements": {"Base": "4", "ViolatedLater": "1", "InitiallyViolated": "1"}[t]})
    claim(LIB + "Verify.Requirement", "verify-requirement.verdict", "last-instant", ["property"], "The value that the property has at the instant of the verdict counts, whether it was decided before or not", "exact text", v + "AtTheInstant", ["passed"],
          {"evaluation": "at a fixed instant (useEvaluationTime = true)"})
    claim(LIB + "Verify.Requirement", "verify-requirement.verdict", "last-instant", ["property"], "The value that the property has at the instant of the verdict counts, whether it was decided before or not", "exact text", v + "SpectrumAtTheInstant", ["passed"],
          {"evaluation": "at a fixed instant (useEvaluationTime = true)"})
    claim(LIB + "Verify.Requirement", "verify-requirement.verdict", "settled-values", ["property"], "A violation, or a first decision, that the property leaves again within the same event does not count", "exact text", v + "BriefValues", ["passed"],
          {"evaluation": "at a fixed instant (useEvaluationTime = true)", "duration": "one and two event iterations"})
    claim(LIB + "Verify.Requirement", "verify-requirement.verdict", "end-of-run", ["property"], "Without a fixed instant the verdict is taken in the last event of the run, with the values that the properties have there", "exact text", v + "AtTheEnd", ["passed"],
          {"evaluation": "at terminal()"})
    claim(LIB + "Verify.Requirement", "verify-requirement.statistics", "log-line", ["property"], "With computeStatistics = true a second log line gives number, total and longest duration, fraction, worst margin and their instants as documented", "exact text",
          v + "Statistics", ["passed"], {"evaluation": "at a fixed instant (useEvaluationTime = true)"})
    claim(LIB + "Verify.BooleanRequirement", "verify-boolean-requirement.verdict", "log-line", ["u"], "The verdict of the run is Satisfied when u was true throughout and Violated when it was false at any instant, and the log line says so", "exact text",
          v + "BooleanRequirements", ["passed"], {"u": "always true; false for 1 s"})

    # functions
    LF = [("and4", ["and4"], "And4", "and4 equals the published four-valued conjunction for all 16 pairs", "published-analytical"), ("and4-all", ["and4All"], "And4All", "and4All equals the fold of the published conjunction, Undefined for the empty vector", "published-analytical"),
          ("or4", ["or4"], "Or4", "or4 equals the published four-valued disjunction for all 16 pairs", "published-analytical"), ("or4-all", ["or4All"], "Or4All", "or4All equals the fold of the published disjunction, Undefined for the empty vector", "published-analytical"),
          ("not4", ["not4"], "Not4", "not4 equals the published four-valued negation for all 4 values", "published-analytical"), ("forall3", ["forall3"], "Forall3", "forall3 equals the published conjunction, Undecided for the empty vector as documented", "published-analytical"),
          ("conversions", ["PropertyToInteger", "IntegerToProperty", "BooleanToProperty", "PropertyToBoolean"], "Conversions", "The conversions follow the documented codes, PropertyToBoolean with both options for Undecided and Undefined", "closed-form"),
          ("during", ["during", "during3"], "During", "during and during3 equal their documented truth tables", "closed-form"),
          ("boolean-vectors", ["card", "exists", "forall", "oneTrue", "first", "last", "implies"], "BooleanVectors", "The Boolean vector functions equal their truth tables; for the empty vector card = 0, exists = false, forall = true", "closed-form"),
          ("property-counts", ["cardViolated", "cardUndecided", "cardSatisfied", "cardUndefined"], "PropertyCounts", "The four counts equal the number of elements with that value", "closed-form"),
          ("margins", ["marginAnd", "marginOr"], "Margins", "marginAnd and marginOr equal the least and the greatest margin of the elements that are not Undefined, 0 without one", "closed-form"),
          ("bands", ["bandAnd", "bandOr"], "Bands", "bandAnd and bandOr follow the documented rule: a conjunction that is Violated is in band when no violated element is certain, one that is Satisfied when some satisfied element is in band; the disjunction likewise", "closed-form")]
    for slug, fns, suite, text, ref in LF:
        function_claim("LogicalFunctions", "logic-functions." + slug, fns, fns, text, [t[len("Testing."):] for t, _, _ in configurations(by["Testing.LogicalFunctions." + suite])], "exact; margins 1e-6 absolute", ref, "every value, or every combination, listed in the test")
    function_claim("Utilities", "polygon.distance", ["distancePointToPolygon"], ["distancePointToPolygon"], "The signed distance of a point to a polygon with right angles is the distance read off the drawing, positive inside, for both orientations", ["Functions.Polygon.Distance"], domain="10 points at one concave polygon")
    function_claim("Utilities", "polygon.inside", ["isInsidePolygon"], ["isInsidePolygon"], "isInsidePolygon is true for points inside, on an edge and on a corner of a triangle, and false outside", ["Functions.Polygon.Inside"], "exact", domain="15 points at a triangle, at the origin and away from it")
    function_claim("Units.Conversions", "unit-conversions.factors", "ALL", ["to_ms", "from_ms"], "Each conversion multiplies by the factor of the unit's definition, and its inverse divides by it", ["Functions.Units.Conversions"], "1e-12 relative", domain="the value 2; every function is linear or a pure factor")
    function_claim("Units.Phasors", "phasors.polar-form", "ALL", ["magnitude", "phaseAngle"], "Magnitude, phase angle, parts, wrapped angle and phase difference equal their closed forms in every quadrant", ["Functions.Units.Phasors"], domain="12 arguments, all four quadrants")
    function_claim("Internal.SlidingWindow", "ring-buffer.durations", ["maxDuration", "accumulatedDuration"], ["maxDuration", "accumulatedDuration"],
                   "The longest and the accumulated duration from the ring buffer equal the lengths of the intervals pushed, also after the buffer has overflowed", ["Functions.SlidingWindow.OwnTests"], "library test functions stop the run on a deviation above their own eps", domain="up to 25 changes in a buffer of 20 elements")
    function_claim("Internal.SlidingWindow", "ring-buffer.contents", ["init", "push", "removeOldest", "nextLeaving", "firstValue", "lastValue", "indexValue", "indexTime", "numberOfValues"], ["push", "removeOldest", "numberOfValues", "nextLeaving"],
                   "The buffer holds exactly the values of the last window, in order; a value exactly one window old has left, and nextLeaving is the instant at which the oldest one leaves, or two windows back for an empty buffer", ["Functions.SlidingWindow.Contents"], "exact; instants 1e-9 s", domain="one window of 4 s, 28 values, once around the ring of 20 elements")
    sweep = lambda *p: [t[len("Testing."):] for x in p for t, _, _ in configurations(by["Testing." + x])]
    function_claim("LinearAnalysis", "mode-functions.tables", ["readModeColumn", "hasModeColumn", "columnIndex"], ["readModeColumn", "hasModeColumn", "columnIndex"], "The columns of a mode table are found by name and read with the values written in the file", ["LinearAnalysis.Functions.ModeTable"], domain="one table of 2 modes")
    function_claim("LinearAnalysis", "mode-functions.eigenvalues", ["modes", "eigenvaluesOfModes", "stateMatrixOfModes"], ["modes", "eigenvaluesOfModes", "stateMatrixOfModes"], "The eigenvalues of the state matrix of two modes equal -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f", ["LinearAnalysis.Functions.Modes"], "1e-8 absolute", domain="modes of 1 Hz, 0.1 and 3 Hz, 0.3")
    function_claim("LinearAnalysis", "mode-functions.state-matrix", ["readStateMatrix"], ["readStateMatrix"], "The matrix A read from a MATLAB v4 file has the elements it was written with", ["LinearAnalysis.Functions.StateMatrix"], domain="one file with a 2 x 2 matrix")
    function_claim("LinearAnalysis", "mode-functions.predicates", ["marginPerMode", "propertyPerMode", "worstMargin", "regionMargins"], ["marginPerMode", "propertyPerMode", "worstMargin", "regionMargins"], "Seen through the four check blocks that call them: margin and property per mode, their worst case and the distance to a region give the verdict and the margin of the closed-form eigenvalues",
                   sweep("LinearAnalysis.EigenvalueCheck", "LinearAnalysis.EigenvaluesWithinRegion", "LinearAnalysis.ModeTableCheck", "LinearAnalysis.ModesWithinRegion"), "1e-9 absolute", domain="the modes of these tests")
    function_claim("ChecksInFixedWindow_withFFT.Internal", "spectrum-functions.through-the-blocks", ["get_ns", "fftScaled", "interpolate", "checkDomain", "checkRelativeDomain", "checkTHD", "findBaseFrequency", "calculateTHD"], ["fftScaled", "checkDomain", "calculateTHD"],
                   "Seen through the three check blocks that call them: the scaled amplitudes, the limit curve and the distortion give the verdict and the margin of the exact line spectrum", sweep("ChecksInFixedWindow_withFFT.WithinAbsoluteDomain", "ChecksInFixedWindow_withFFT.WithinRelativeDomain", "ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion"),
                   "2e-3 absolute on the margin", domain="lines at 0, 2 and 6 Hz, resolution 1 Hz, 100 samples")
    explain("ChecksInFixedWindow_withFFT.Internal", amplitudeFrequencyCurveForIcon="draws the icon; no result uses it", maxAmplitudeCurveForIcon="draws the icon; no result uses it", baseAmplitudeForIcon="draws the icon; no result uses it",
            saveFFTonFile="writes the spectrum to a file for plotting; no verdict uses it", removeFFTresultFiles="removes the files of an earlier run; no verdict uses it")
    function_claim("Internal.CSV", "csv-reader.values", ["nextTimeEvent", "getReal", "getBoolean", "getInteger"], ["getReal", "getBoolean", "getInteger"], "Seen through a reader that extends Sources.PartialSignalsFromFile: Real, Boolean and Integer columns have the values of the file, linear between rows, with the jump at a repeated time and the last value held after the end",
                   sweep("Sources.SignalsFromFile"), domain="one file with 3 columns; extrapolateHold and rowEvents true and false")
    function_claim("Internal.CSV", "csv-reader.derivative", ["getRealDer"], ["getRealDer"], "The time derivative of a Real column is the slope of the segment between two rows, and zero after the last row",
                   sweep("Sources.SignalsFromFile"), domain="one Real column with segments of slope 2, 0 and -0.5; extrapolateHold and rowEvents true and false")
    function_claim("Internal", "log-functions.lines", ["initializeLogFile", "printViolationsToLogFile", "printStatisticsToLogFile"], ["printViolationsToLogFile", "printStatisticsToLogFile"], "Seen through Verify.PrintViolations: the log file is emptied at the start and then holds one line per requirement in the documented format", sweep("Verify.Requirement"), "exact text", domain="the requirements of these tests")
    explain("Internal", getFirstName="gives the default file names; no verdict uses it", removeFirstName="shortens names for the output window and the file names; no verdict uses it", printViolationsToOutput="prints to the output window only; no result uses it", getElements="splits a log line for the HTML report; no verdict uses it", removeFirstElement="splits a log line for the HTML report; no verdict uses it")

    GENERAL = "says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"
    for c in CLASSES:
        if (c.split(".")[1].startswith("Checks") and not c.endswith("Internal")) or (c.split(".")[1] == "ControlResponse" and c.endswith("Check")):
            CLASSES[c]["limitations"].append(GENERAL)
    for c in sliding:
        limit(c, "the ring buffer holds 20 changes: with more changes in one window the result covers only the newest ones" if c.split(".")[-1] not in ("MaxIncrease", "MaxPercentageIncrease") else "before the end of the first window the change counts from the initial value")
    limit("ControlResponse.StepResponse.StepResponseCheck", "samples u: instants are known to samplePeriod and peaks to slope * samplePeriod")
    limit("ControlResponse.StepResponse.StepResponse", "samples u: instants are known to samplePeriod and peaks to slope * samplePeriod", "the final value of the response itself is not offered as a target")
    for c in ("TrackingResponse", "TrackingResponseCheck"):
        limit("ControlResponse.ReferenceTracking." + c, "samples u and r: instants are known to samplePeriod and values to slope * samplePeriod; a pause of the movement shorter than samplePeriod is not seen",
              "the path error covers the samples of the movement and those up to T_path after it: with the default T_path = 0 the last piece of the path that a late response follows after the end of the movement is not judged",
              "the time lag has no meaning near rest and is evaluated at speedMin and above only")
    limit("ControlResponse.ReferenceTracking.PathDistance", "the path is straight between two samples of r: on an arc of radius R at the speed v it deviates by up to (v*samplePeriod)^2/(8 R)",
          "a window that holds two passes of a path near each other can find the wrong one and give a distance that is too small")
    limit("ControlResponse.ReferenceTracking.OrientationError", "close to pi the angle is known to about 1e-8 rad only")
    for c in ("DisturbanceResponse", "DisturbanceResponseCheck"):
        limit("ControlResponse.DisturbanceRejection." + c, "samples u, yRef and d: instants are known to samplePeriod and peaks to slope * samplePeriod; a step of d that returns between two samples is not seen",
              "a disturbance that changes gradually is seen only if it changes by the threshold between two samples")
    limit("ChecksInFixedWindow.StableSignal", "the derivative is filtered with the time constant Td: the rate is approximate, with an error of about 2*Td/window for slopes up to 1")
    limit("ChecksInFixedWindow_withFFT.Internal", "a direct call of fftScaled returns twice the amplitude of a line at half the sampling frequency")
    for c in ("WithinAbsoluteDomain", "WithinRelativeDomain", "MaxTotalHarmonicDistortion"):
        limit("ChecksInFixedWindow_withFFT." + c, "a line between two multiples of f_resolution leaks into its neighbours: exact amplitudes only for multiples of the resolution", "the limit curve is raised by 0.1 percent before it is compared" if "Domain" in c else "harmonics above f_max are not counted")
    limit("SignalAnalysis.CrossingMonitoring", "follows the crossings during the run, not the state: false for a start above the threshold until the next upward crossing")
    limit("SignalAnalysis.ApproximateDerivativeWithFilter", "an approximation of the derivative, delayed by the filter")
    limit("SignalAnalysis.ApproximateDerivativeWithWindow", "an approximation of the derivative over dt, not at an instant")
    limit("TimeLocators.AfterUntil", "both inputs must not rise at the same instant: the simulation stops with an error (refusal case AfterUntil_SameInstant)")
    limit("Verify.Requirement", "the verdict at the end of the simulation (useEvaluationTime = false) is not tested here, only used in the examples")
    limit("Verify.ViolationStatistics", "sees what the solver resolves: a plant without a state lets the solver step over short violations", "the worst margin is late by about T (Continuous) or known to resolution (Ratchet)")
    limit("Internal.CSV", "one header line and scalar columns; no array fields")


def tolerance_text(c):
    return "; ".join(sorted(c["tol"])) + ", checked in every establishing test"


def domain_text(c):
    d = "; ".join(f"{k} = {', '.join(sorted(v, key=lambda x: (len(x), x)))}" for k, v in c["domain"].items() if v and all(v))
    return ascii_("as run: " + (d or "the stimuli of the establishing tests"))


def establishes(test):
    build()
    return sorted(TESTS.get(test, ()))
