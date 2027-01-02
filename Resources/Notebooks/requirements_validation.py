# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Analysis code for the Requirements credibility report (Requirements_Credibility_Part1..3.ipynb).

The library is mathematics and logic: its evidence is the package Testing, whose tests compare every class with values computed outside
the library. The report runs nothing itself. It reads the results that run_evidence.py stored for a tool, and accepts them only when the
code of both libraries is still the one that ran. A claim holds when every test that establishes it passed, and every check behind it
was evaluated at least once without a deviation. The map from claims to tests and checks is claims.json, written together with the
records; each section first compares it with the __CMP_Establishes records in the tests.
"""
import html
import json
import pathlib
import re

from credible_process import report as _kit
_kit.configure(globals())        # credible-process.yaml above this file; binds this module
from credible_process.report import *   # noqa: E402,F401,F403
from credible_process.report import check_table, kpis, table   # noqa: E402  (named for the linter)

import pandas as pd              # noqa: E402
import yaml                      # noqa: E402

from run_evidence import source_hash   # noqa: E402

_HERE = pathlib.Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
_load = lambda name: json.loads((_HERE / name).read_text(encoding="utf-8")) if (_HERE / name).exists() else None
_CLAIMS = _load("claims.json")
_RUNS = {t: r for t in ("impact", "dymola", "om") if (r := _load(f"results_{t}.json"))}
_ASSERTS, _FAULTS = _load("asserts_removed.json"), _load("seeded_faults.json")
_NOTES = _load("fault_notes.json") or {}

SECTION_OF = {
    "verify_logic": ("3.1", "Four-valued logic"),
    "verify_fixed_window": ("3.2", "Checks in a fixed window"),
    "verify_sliding_window": ("3.3", "Checks in a sliding window"),
    "verify_spectrum": ("3.4", "Checks of a spectrum"),
    "verify_control_response": ("3.5", "Control response"),
    "verify_eigenvalues": ("3.6", "Eigenvalue checks"),
    "verify_signals": ("3.7", "Time locators, signal analysis, sources and units"),
    "verify_verdicts": ("3.8", "Verdicts of a run, log file and violation statistics"),
    "verify_refusals": ("3.9", "Refusal of invalid models"),
    "verify_seeded_faults": ("3.10", "Would the tests notice a defect?"),
}


def _families():
    return yaml.safe_load((_ROOT / "Resources/Traceability/families.yaml").read_text(encoding="utf-8"))["families"]


def _file(cls):
    p = _ROOT / cls.replace(".", "/")
    return p / "package.mo" if p.is_dir() else p.with_suffix(".mo")


def _establishes(test):
    m = re.search(r"__CMP_Establishes\s*\(.*?claims\s*=\s*\{(.*?)\}", _file(test).read_text(encoding="utf-8"), re.S)
    return set(re.findall(r'"([^"]+)"', m[1])) if m else set()


def _why_not(run, test, checks):
    """Why a test does not support a claim in this run; empty when it does."""
    r = run["tests"].get(test)
    if r is None:
        return [f"{test}: did not run"]
    if r["verdict"] != "PASS":
        return [f"{test}: {r['verdict']} {r['detail'][:120]}"]
    bad = []
    for c in checks:
        if c != "passed":
            n, dev = r["checks"].get(c + ".nChecked", 0), r["checks"].get(c + ".nFail")
            if n < 1 or dev != 0:
                bad.append(f"{test}: {c} evaluated {n:.0f} times, {dev} deviations")
    return bad


def _status(cid):
    """{tool: list of reasons against the claim}"""
    return {t: sum((_why_not(r, x, k) for x, k in _CLAIMS[cid]["tests"].items()), []) for t, r in _RUNS.items()}


def _not_checkable(cid, t):
    """The claim is about the last event of a run, and the tool did not evaluate that event: neither shown nor refuted there."""
    return cid.endswith("/end-of-run") and bool(set(_CLAIMS[cid]["tests"]) & set(_RUNS[t].get("unevaluated", ())))


def _verify_section(sec):
    claims = {c: v for c, v in _CLAIMS.items() if v["section"] == sec}
    tests = sorted({t for v in claims.values() for t in v["tests"]})
    drift = [t for t in tests if {c for c in claims if t in claims[c]["tests"]} != {c for c in _establishes(t) if c in claims}]
    kpis([("claims", len(claims), ""), ("tests", len(tests), ""), ("checks", sum(len(k) for v in claims.values() for k in v["tests"].values()), "read from the results"),
          ("tools", len(_RUNS), ", ".join(r["tool"] for r in _RUNS.values()))])
    rows = [("tests whose record disagrees with the claim map", len(drift), 0)]
    rows += [(f"results of another version of the code: {r['tool']}", int(r["source"] != source_hash()), 0) for r in _RUNS.values()]
    ok = check_table(rows, f"{sec} - are the results the ones of this library?", 0, absolute=True, cols=("count", "allowed"))
    rows, notes, by = [], [], {}
    for cid in claims:
        by.setdefault(claims[cid]["cls"], []).append(cid)
    for cls, ids in by.items():
        for t, r in _RUNS.items():
            bad = {c: b for c in ids if (b := _status(c)[t])}
            cannot = sum(_not_checkable(c, t) for c in ids)
            rows.append((f"{cls.replace('Requirements.', '')} ({len(ids) - cannot} claims{f' of {len(ids)}, the rest cannot be checked' if cannot else ''}, {len({x for c in ids for x in claims[c]['tests']})} tests), {r['tool']}", len(bad), 0))
            notes += [f"{c}: {b[0]}" for c, b in bad.items()]
    if not _RUNS:
        rows = [("tools with stored results", 0, 1)]
    note = "A claim holds when every establishing test passed and every check behind it was evaluated without a deviation."
    open_ = [[_RUNS[t]["tool"], c, _CLAIMS[c]["cls"].replace("Requirements.", "")] for t in _RUNS for c in claims if _not_checkable(c, t)]
    if open_:
        table(pd.DataFrame(open_, columns=["tool", "claim", "class"]), f"{sec} - claims that a tool cannot check",
              note="These claims are about the last event of a run, where terminal() is true. Modelon Impact never evaluates it, so the claims are neither shown nor refuted there. "
                   "They count as not holding for that tool in chapter 6; the other tools show them. In such a tool the blocks use evaluationTime instead: the claims /evaluation-time, checked in every tool.")
    return check_table(rows, f"{sec} - claims that do not hold, per class", 0, absolute=True, cols=("claims that fail", "allowed"),
                       note=html.escape(note + (" Failures: " + " | ".join(notes[:20]) if notes else ""))) and ok


def verify_logic():
    """3.1 -- truth tables of the four-valued logic, folds, counts, margins, bands, conversions."""
    return _verify_section("3.1")


def verify_fixed_window():
    """3.2 -- durations, counts, bands, regions and conditions while a condition holds."""
    return _verify_section("3.2")


def verify_sliding_window():
    """3.3 -- the same over the last window, and the ring buffer."""
    return _verify_section("3.3")


def verify_spectrum():
    """3.4 -- amplitude limits and harmonic distortion of an exact line spectrum."""
    return _verify_section("3.4")


def verify_control_response():
    """3.5 -- metrics of the response to a step, a disturbance and a moving reference, and their bounds."""
    return _verify_section("3.5")


def verify_eigenvalues():
    """3.6 -- closed-form eigenvalues of second-order blocks."""
    return _verify_section("3.6")


def verify_signals():
    """3.7 -- locators, signal analysis, sources, file reader, units."""
    return _verify_section("3.7")


def verify_verdicts():
    """3.8 -- verdict of a run, log line, violation statistics."""
    return _verify_section("3.8")


def verify_refusals():
    """3.9 -- the library stops on an invalid model with the guard's own message, and only because of the guard."""
    rows, notes = [], []
    for r in _RUNS.values():
        bad = {n: x["detail"] for n, x in r["refusals"].items() if x["verdict"] != "PASS"}
        rows += [(f"{r['tool']}: invalid models that ran to the end, of {len(r['refusals'])}", sum("ran to the end" in d for d in bad.values()), 0),
                 (f"{r['tool']}: stopped, but without the message of the guard", sum("ran to the end" not in d for d in bad.values()), 0)]
        notes += [f"{r['tool']}: {', '.join(bad)}"] if bad else []
    ok = check_table(rows, "3.9 - invalid models", 0, absolute=True, cols=("count", "allowed"), note="Without the message: " + "; ".join(notes) if notes else "")
    res = [x["result"] for x in _ASSERTS]
    ok2 = check_table([("cases that still pass when no assert can fire", res.count("STILL PASSES"), 0)], "3.9 - counter-test: the same cases without the asserts (Dymola)", 0, absolute=True, cols=("count", "allowed"))
    table(pd.DataFrame([["run to the end and give a result of an invalid model", res.count("runs to the end")], ["never end", res.count("never ends")],
                        ["stop for another reason, without naming the cause", res.count("stops for another reason")]], columns=["without the asserts the cases", "number"]), "What the asserts are worth")
    return ok and ok2


def _judge(faults):
    """(noticed, changes no result, gaps, does not translate)"""
    out = ([], [], [], [])
    for x in faults:
        k = 0 if x["result"] in ("caught", "never ends", "stops the run") else 3 if x["result"] == "not translated" else 1 if _NOTES.get(x["id"], {}).get("equivalent") else 2
        out[k].append(x)
    return out


def verify_seeded_faults():
    """3.10 -- one fault at a time in the code of a class: does a test change its verdict?"""
    again = {x["id"]: x for x in _FAULTS["again"]}
    runs = [("first sample, before tests were added", _FAULTS["first"]), ("first sample, now", [again.get(x["id"], x) for x in _FAULTS["first"]]),
            ("second sample, drawn after the tests were added", _FAULTS["second"])]
    if _FAULTS.get("again2"):
        later = {x["id"]: x for x in _FAULTS["again2"]}
        runs.append(("second sample, now", [later.get(x["id"], x) for x in _FAULTS["second"]]))
    # ControlResponse, new in 0.27.0, has its own samples. Its step-response blocks are in the samples above too, under their names in 0.25.0
    cr, own = _FAULTS.get("ControlResponse"), []
    if cr:
        later = {x["id"]: x for x in cr["again"]}
        later2 = {x["id"]: x for x in cr.get("again2", [])}
        own = [("ControlResponse, 0.27.0: first sample, before tests were added", cr["first"]), ("ControlResponse, 0.27.0: first sample, now", [later.get(x["id"], x) for x in cr["first"]]),
               ("ControlResponse, 0.27.0: second sample, drawn after the tests were added", cr["second"])]
        if later2:
            own.append(("ControlResponse, 0.27.0: second sample, now", [later2.get(x["id"], x) for x in cr["second"]]))
    rows = []
    for name, f in [*runs, *own]:
        hit, same, gap, no = _judge(f)
        rows.append([name, len(f), len(hit), len(gap), len(same), len(no), f"{100*len(hit)/(len(hit) + len(gap)):.0f} %"])
    table(pd.DataFrame(rows, columns=["sample", "faults", "noticed", "not noticed", "change no result", "do not translate", "score"]), "Faults put into the library, one at a time (Dymola)",
          note="Noticed: a test that passes on the library fails, stops with an error or never ends on the copy with the fault, under the tolerances stated in the claims. Score: noticed / (noticed + not noticed). "
               "The samples are random with fixed seeds. The second one is the fairer measure: no test was written for its faults before it was drawn."
               " The samples without a package in the name used the code of version 0.25.0 or earlier, before the FFT blocks got the evaluation at a fixed instant."
               + (" The samples of ControlResponse used the code of version 0.27.0; the first one was drawn before two defects of StepResponse were fixed, and ran without the tests of the check blocks and without the refusal cases. A fault that only a refusal case notices counts as noticed: a model that must be refused ran to its end."
                  f" That is so for {sum(any(c.startswith('RefusalCases.') for c in x['caught_by']) for x in own[1][1] + own[-1][1])} of them." if own else ""))
    now = [x for i, (n, f) in enumerate(runs) if n == "first sample, now" or i == len(runs) - 1 for x in f] + ([*own[1][1], *own[-1][1]] if own else [])
    kinds = sorted({x["kind"] for x in now})
    parts = _judge(now)
    table(pd.DataFrame([[k, *(sum(x["kind"] == k for x in p) for p in parts)] for k in kinds], columns=["kind of fault", "noticed", "changes no result", "not noticed", "does not translate"]), "All samples now, by kind")
    look = parts[1] + parts[2]
    if look:
        table(pd.DataFrame([[x["id"], f"{x['file']}:{x['line']}", "<code>" + html.escape(x["was"][:160]) + "</code>", "<code>" + html.escape(x["now"][:160]) + "</code>",
                             "changes no result" if x in parts[1] else "gap", html.escape(_NOTES.get(x["id"], {}).get("why", "not examined"))] for x in look],
                           columns=["fault", "place", "code", "with the fault", "judgement", "reason"]), "Faults that no test notices, each examined")
    return check_table([("faults that no test notices and that change a result", len(parts[2]), 0)], "3.10 - open gaps of the tests", 0, absolute=True, cols=("count", "allowed"))


def show_gaps():
    """3.11 -- what has no claim, and why."""
    rows = []
    for f, x in _families().items():
        for c in x["classes"]:
            if "__CMP_Claim" not in _file(c).read_text(encoding="utf-8"):
                rows.append([f, c, x.get("explained", {}).get(c, "partial class, connector, enumeration or type: holds no claim of its own")])
        for c in x["classes"]:
            for n, r in re.findall(r'__CMP_Explained\(name = "([^"]+)", reason = "([^"]+)"', _file(c).read_text(encoding="utf-8")):
                rows.append([f, f"{c}.{n}", r])
    table(pd.DataFrame(rows, columns=["family", "class or function", "reason"]), "Classes and functions without a claim")


# ---- chapter 4 ---------------------------------------------------------------------------------------------------------------

def _statements(code):
    out, cur, depth, i = [], "", 0, 0
    while i < len(code):
        ch = code[i]
        if ch == '"':
            j = i + 1
            while code[j] != '"':
                j += 2 if code[j] == "\\" else 1
            cur, i = cur + code[i:j + 1], j + 1
            continue
        if code.startswith("//", i) or code.startswith("/*", i):
            end = "\n" if code[i + 1] == "/" else "*/"
            i = code.find(end, i) + len(end)
            continue
        depth += (ch in "([{") - (ch in ")]}")
        if ch == ";" and depth == 0:
            out, cur = out + [cur], ""
        else:
            cur += ch
        i += 1
    return out


def _parameters(path):
    """[(name, default, range, meaning)] of the public parameters declared in a class file."""
    from credible_process.modelica import annotation as core
    text = core.strip_annotations(path.read_text(encoding="utf-8"))
    asserts = re.findall(r"\bassert\s*\(([^\"]*),", text)
    out = []
    for st in _statements(re.split(r"^\s*(?:protected|equation|algorithm|initial equation)\b", text, maxsplit=1, flags=re.M)[0]):
        m = re.search(r"\bparameter\s+([\w.]+)\s+(\w+)\s*(\[[^\]]*\])?\s*(.*)", st, re.S)
        if not m or re.search(r"\bfinal\s+parameter", st):
            continue
        rest, mods = m[4].strip(), ""
        if rest.startswith("("):
            depth = 0
            for k, ch in enumerate(rest):
                depth += (ch == "(") - (ch == ")")
                if depth == 0:
                    break
            mods, rest = rest[1:k], rest[k + 1:].strip()
        d = re.search(r"\"((?:[^\"\\]|\\.)*)\"\s*$", rest)
        default = re.sub(r"\s+", " ", re.sub(r"\s*\bif\s+\w+\s*$", "", (rest[:d.start()] if d else rest).lstrip("= "))).strip()
        rng = [f"{k} {v.strip()}" for k, v in re.findall(r"\b(min|max)\s*=\s*([^,)]+)", mods)]
        rng += ["asserted: " + re.sub(r"\s+", " ", a.strip()) for a in asserts if re.search(rf"\b{m[2]}\b", a)]
        out.append((m[2] + (m[3] or ""), default or "none", "; ".join(rng) or ("true or false" if m[1] == "Boolean" else "not checked"), re.sub(r"\s+", " ", d[1]) if d else ""))
    return out


def show_parameters():
    """Chapter 4: every public parameter, read from the class files."""
    n = checked = 0
    for f, x in _families().items():
        rows = []
        for c in x["classes"]:
            p = _file(c)
            if x["role"] == "structural" or p.name == "package.mo" or "__CMP_Claim" not in p.read_text(encoding="utf-8") or re.search(r"^package ", p.read_text(encoding="utf-8"), re.M):
                continue
            for name, default, rng, text in _parameters(p):
                rows.append([c.replace("Requirements.", ""), name, html.escape(default), html.escape(rng), html.escape(text)])
                n, checked = n + 1, checked + (rng != "not checked")
        if rows:
            table(pd.DataFrame(rows, columns=["class", "parameter", "default", "range", "meaning"]), x["title"])
    print(f"{n} parameters; {checked} with a range in the declaration, an assertion or a closed set of values. A class also has the parameters of the Interfaces class it extends.")


# ---- chapters 5 to 8 -----------------------------------------------------------------------------------------------------------

def show_numerical_error():
    """5.3 -- the largest deviation of the Real outputs, per family and tool, as it was in the runs."""
    rows = []
    for sec, title in SECTION_OF.values():
        for r in _RUNS.values():
            errs = {}
            for v in _CLAIMS.values():
                if v["section"] == sec:
                    for t, ks in v["tests"].items():
                        for k in ks:
                            e = r["tests"].get(t, {}).get("checks", {}).get(k + ".maxErr")
                            if e is not None:
                                errs[(t, k)] = e
            if errs:
                (t, k), e = max(errs.items(), key=lambda x: x[1])
                exact = sum(x <= 1e-9 for x in errs.values())
                rows.append([sec, title, r["tool"], len(errs), exact, f"{e:.2g}", t.replace("Testing.", "") + ", " + k])
    table(pd.DataFrame(rows, columns=["section", "family", "tool", "Real checks", "within 1e-9", "largest deviation", "where"]), "Deviation from the exact value",
          note="In the unit of the output. The bound of each check is stated in the claim; these are the values of the stored runs.")


_NEXT = {
    "3.1": ("CL2", "sweep: complete, the tables hold every combination; the folds run with up to a few elements"),
    "3.2": ("CL2", "sweep: one or two limits per class, times on a grid of 0.1 s; a change of check at the same instant as one of the condition is covered for the counts of rising edges only"),
    "3.3": ("CL2", "sweep: one window of 4 s; the overflow of the ring buffer is tested in the functions, not through the blocks"),
    "3.4": ("CL2", "sweep: one resolution and one number of samples; no line between two frequencies of the grid (leakage)"),
    "3.5": ("CL2", "sweep: one or a few response shapes per metric and one sample period (10 ms); the error as a function of the sample period is derived, not swept"),
    "3.6": ("CL2", "sweep: two modes per matrix; no repeated or nearly equal eigenvalues, no large matrix"),
    "3.7": ("CL2", "sweep: one or two parameter sets per block"),
    "3.8": ("CL2", "options: the HTML report has no test here"),
}


def show_claim_summary():
    """Chapter 6 -- per family: claims that hold, recorded level, and what the evidence would support."""
    rows, fam = [], [(f, x) for f, x in _families().items() if x["role"] != "structural"]
    for (sec, title), (f, x) in zip(SECTION_OF.values(), fam):
        ids = [c for c, v in _CLAIMS.items() if v["section"] == sec]
        for t, r in _RUNS.items():
            cannot = sum(_not_checkable(c, t) for c in ids)
            good = sum(not _status(c)[t] for c in ids) - cannot
            rows.append([sec, x["title"], r["tool"], len(ids), good, x["level"] + (", not evidenced yet" if x.get("unevidenced") else ""), _NEXT[sec][0] if good == len(ids) else f"{_NEXT[sec][0]}, except {cannot} claims it cannot check (section {sec})" if good + cannot == len(ids) else "none", _NEXT[sec][1]])
    table(pd.DataFrame(rows, columns=["section", "family", "tool", "claims", "hold", "recorded level", "evidence would support", "missing for CL3"]), "Claims and levels per family",
          note="Recorded level: what the records state. 'Would support' is an assessment, not a decision: CL2 and higher are the owner's to set and to sign.")


def show_test_environment():
    """Chapter 7 -- tools, versions and times of the stored runs."""
    rows = []
    for r in _RUNS.values():
        v = [x["verdict"] for x in r["tests"].values()]
        rows.append([r["tool"], r["version"], r["started"], r["finished"], f"{v.count('PASS')} of {len(v)}", f"{sum(x['verdict'] == 'PASS' for x in r['refusals'].values())} of {len(r['refusals'])}", r["source"][:12]])
    table(pd.DataFrame(rows, columns=["tool", "version", "started (UTC)", "finished (UTC)", "tests passed", "refusal cases passed", "code"]), "Runs behind this report",
          note="Library: Requirements with Modelica 4.1.0. Modelon Impact and Dymola: solver CVode; every tool: the tolerance of each test's experiment annotation (1e-8). Code: the first digits of the hash of the code of both libraries. "
               "The assert counter-test and the seeded faults ran on Dymola.")
