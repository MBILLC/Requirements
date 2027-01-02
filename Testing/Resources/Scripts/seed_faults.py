# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Would the Testing package notice a defect? Runs it on copies of the library that are wrong on purpose.

    python3 seed_faults.py asserts om|dymola [--jobs N] [--json FILE]
    python3 seed_faults.py faults  om|dymola [regular expression on the class] [--jobs N] [--per-class N] [--json FILE] [--list]

asserts: every assert of the library gets the condition "true", its message stays. Every refusal case must then stop passing.
faults:  one fault at a time in the code of a class (never in documentation, declarations of attributes or asserts), and only the suites
         of that class run. A fault is caught when a test that passes on the unchanged library gives another verdict. A fault with which
         tests no longer translate, and that no other test notices, is not counted: it cannot stay hidden. The sample is reproducible: fixed seed, spread over the kinds of fault.
--refusals also runs the refusal cases of the class when none of its tests notices the fault: a model that must be refused and now runs
counts as caught, and caught_by names the refusal case.
--like FILE puts the faults of an earlier result in again, found by their text: a change of the library draws other faults for the same number.
A tool process that does not end is stopped (some guards prevent an endless loop) and counted as noticed.
The library itself is never changed. The settings of run_tests.py apply (OMC, DYMOLA, WORK).
"""

import argparse
import concurrent.futures as cf
import json
import os
import pathlib
import random
import re
import shutil
import sys
import tempfile
import time

import run_tests as rt
import spec_refusals

LIB = rt.ROOT / "Requirements"
SKIP = shutil.ignore_patterns("ModCheck", "HtmlReports", "__pycache__", "Images", "*.npz")
# Files that hold functions, and the suites that test them; every other file has the suite of its own name
SHARED = {
    "LogicalFunctions.mo": r"Testing\.LogicalFunctions\.",
    "Internal/SlidingWindow.mo": r"Testing\.(Functions\.SlidingWindow|ChecksInSlidingWindow\.(MaxDuration|MaxAccumulatedDuration|BandRising))\.",
    "Utilities.mo": r"Testing\.Functions\.Polygon\.",
}
FUNCTIONS = tuple(SHARED)        # these files get a larger sample
# The metric blocks of ControlResponse are tested by the suites of their check blocks as well
SHARED.update({f"ControlResponse/{p}/{c}.mo": rf"Testing\.ControlResponse\.{c}(Check)?\." for p, c in
               (("StepResponse", "StepResponse"), ("DisturbanceRejection", "DisturbanceResponse"), ("ReferenceTracking", "TrackingResponse"))})
FLIP = {"<": ">", ">": "<", "<=": ">=", ">=": "<="}
EDGE = {"<": "<=", ">": ">=", "<=": "<", ">=": ">"}
OTHER = {"Satisfied": "Violated", "Violated": "Satisfied", "Undecided": "Satisfied", "Undefined": "Satisfied"}


def closing(s, i):
    """The index of the bracket that closes the one at i."""
    depth = 0
    for j in range(i, len(s)):
        depth += (s[j] in "([{") - (s[j] in ")]}")
        if depth == 0:
            return j
    raise ValueError("unbalanced brackets")


def code_only(t):
    """The text with strings, comments and annotations blanked; all positions stay."""
    blank = lambda m: re.sub(r"[^\n]", " ", m[0])
    s = re.sub(r'"(?:\\.|[^"\\])*"|//[^\n]*|/\*.*?\*/', blank, t, flags=re.S)
    for word in ("annotation", "assert"):
        for m in list(re.finditer(rf"\b{word}\s*\(", s)):
            e = closing(s, m.end() - 1) + 1
            s = s[:m.start()] + re.sub(r"[^\n]", " ", s[m.start():e]) + s[e:]
    return s


def sites(t):
    """All faults that can be seeded: (kind, start, end, new text)."""
    s, out = code_only(t), []
    first = re.search(r"^\s*(initial\s+)?(equation|algorithm)\b", s, re.M)
    body = first.end() if first else 0
    for m in re.finditer(r"(?<![<>=:])(<=|>=|<|>)(?![>=])", s):
        out += [("relation reversed", *m.span(), FLIP[m[0]]), ("limit included or not", *m.span(), EDGE[m[0]])]
    for m in re.finditer(r"\b(and|or)\b", s):
        out.append(("and / or", *m.span(), "or" if m[0] == "and" else "and"))
    for m in re.finditer(r"\bnot\b", s):
        out.append(("not dropped", *m.span(), ""))
    for m in re.finditer(r"\bProperty\.(Satisfied|Violated|Undecided|Undefined)\b", s):
        out.append(("wrong verdict", *m.span(1), OTHER[m[1]]))
    for m in re.finditer(r"(?<=[\w)\]])\s*([+-])\s*(?=[\w(])", s):
        if m.start() > body and not re.search(r"\d[eE]$", s[:m.start(1)]):
            out.append(("sign", *m.span(1), "-" if m[1] == "+" else "+"))
    for m in re.finditer(r"\b(min|max)(?=\()", s):
        if m.start() > body:
            out.append(("min / max", *m.span(), "max" if m[0] == "min" else "min"))
    return out


def sample(t, n, seed):
    """n faults, spread over the kinds."""
    rng, by = random.Random(seed), {}
    for x in sites(t):
        by.setdefault(x[0], []).append(x)
    for v in by.values():
        rng.shuffle(v)
    kinds, out = sorted(by), []
    rng.shuffle(kinds)
    while len(out) < n and any(by.values()):
        for k in kinds:
            if by[k] and len(out) < n:
                out.append(by[k].pop())
    return sorted(out, key=lambda x: x[1])


STOPPED = re.compile(r"error was detected at time|Integrator failed|restart conditions failed|[Aa]ssertion", re.S)     # a test that ran on the library stops with an error


def seeded(t, kind, a, b, new):
    """(the line before, the line after, the whole text after)."""
    ls, le = t.rfind("\n", 0, a) + 1, (t.find("\n", b) + 1 or len(t)) - 1
    return t[ls:le].strip(), (t[ls:a] + new + t[b:le]).strip(), t[:a] + new + t[b:]


def again(results, ids=()):
    """The faults of an earlier result in the present text. One whose line is gone is listed and left out."""
    out = []
    for x in results:
        if ids and x["id"] not in ids:
            continue
        t = (LIB / x["file"]).read_text()
        found = [(abs(t.count("\n", 0, s[1]) + 1 - x["line"]), s) for s in sites(t) if s[0] == x["kind"] and seeded(t, *s)[:2] == (x["was"], x["now"])]
        if not found:
            print(f"{x['id']}: its line is no longer in {x['file']}")
            continue
        s = min(found)[1]
        suite = SHARED.get(x["file"], "Testing\\." + re.escape(x["file"].split("/")[0] + "." + pathlib.Path(x["file"]).stem) + r"\.")
        out.append(dict(id=x["id"], file=x["file"], line=t.count("\n", 0, s[1]) + 1, kind=x["kind"], was=x["was"], now=x["now"], text=seeded(t, *s)[2], suite=suite))
    return out


def faults(pattern, per, seed=0, ids=()):
    names = [c["name"] for c in rt.tests(".")]
    out = []
    for f in sorted(LIB.rglob("*.mo")):
        rel = f.relative_to(LIB).as_posix()
        suite = SHARED.get(rel, "Testing\\." + re.escape(rel.split("/")[0] + "." + f.stem) + r"\.")      # a suite carries the names of the top package and the class
        mine = [n for n in names if re.match(suite, n)]
        if rel.startswith(("Examples", "UsersGuide")) or not mine or not re.search(pattern, rel[:-3].replace("/", ".")):
            continue
        t = f.read_text()
        n = 4*per if rel in FUNCTIONS else per + len(sites(t))//25
        for i, (kind, a, b, new) in enumerate(sample(t, n, rel + (f" {seed}" if seed else ""))):
            line = t.count("\n", 0, a) + 1
            was, now, text = seeded(t, kind, a, b, new)
            out.append(dict(id=f"{rel[:-3].replace('/', '.')}#{f'{seed}.' if seed else ''}{i + 1}", file=rel, line=line, kind=kind, was=was, now=now, text=text, suite=suite))
    return [x for x in out if not ids or x["id"] in ids]


def copy(work):
    libs = []
    for name in ("Requirements", "Testing"):
        shutil.copytree(rt.ROOT / name, work / "lib" / name, ignore=SKIP)
        libs.append(work / "lib" / name / "package.mo")
    return libs


def without_asserts(lib):
    """Every assert gets the condition true, and the reader of signal files does not report."""
    n = 0
    for f in lib.rglob("*.mo"):
        if "Examples" in f.parts or "UsersGuide" in f.parts:
            continue
        t = f.read_text()
        s = re.sub(r'"(?:\\.|[^"\\])*"|//[^\n]*|/\*.*?\*/', lambda m: re.sub(r"[^\n]", " ", m[0]), t, flags=re.S)
        for m in reversed(list(re.finditer(r"\bassert\s*\(", s))):
            depth, j = 0, m.end()
            while depth or s[j] != ",":
                depth += (s[j] in "([{") - (s[j] in ")]}")
                j += 1
            t, n = t[:m.end()] + "true" + t[j:], n + 1
        f.write_text(t)
    h = lib / "Resources/Include/RequirementsCsv.h"
    t, k = re.subn(r'ModelicaFormatError\(("RequirementsCsv: (?:cannot open|time %g is after|Real column))', r"if (0) ModelicaFormatError(\1", h.read_text())
    h.write_text(t)
    return n, k


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("what", choices=("asserts", "faults"))
    ap.add_argument("tool", choices=("om", "dymola"))
    ap.add_argument("pattern", nargs="?", default=".")
    ap.add_argument("--jobs", type=int, default=4, help="tool processes at the same time")
    ap.add_argument("--per-class", type=int, default=2, help="faults per class; more in long classes")
    ap.add_argument("--seed", type=int, default=0, help="another number draws another sample")
    ap.add_argument("--ids", nargs="+", default=(), help="only these faults of the sample")
    ap.add_argument("--refusals", action="store_true", help="also run the refusal cases of the class if no test notices the fault")
    ap.add_argument("--like", help="put the faults of this result file in again")
    ap.add_argument("--json", help="write the results to this file, during the run")
    ap.add_argument("--list", action="store_true", help="only list the faults")
    a = ap.parse_args()
    run, t0 = rt.openmodelica if a.tool == "om" else rt.dymola, time.time()
    fs = [] if a.what == "asserts" else again(json.loads(pathlib.Path(a.like).read_text()), a.ids) if a.like else faults(a.pattern, a.per_class, a.seed, a.ids)
    if a.list:
        for f in fs:
            print(f"{f['id']} [{f['kind']}] {f['file']}:{f['line']}\n    {f['was']}\n    {f['now']}")
        sys.exit(f"{len(fs)} faults")
    work = pathlib.Path(tempfile.mkdtemp(prefix=f"requirements_{a.what}_{a.tool}_", dir=os.environ.get("WORK")))
    done = []

    def note(r):
        done.append(r)
        print(f"{len(done)} {r['id']}: {r['result']}", flush=True)
        if a.json:
            pathlib.Path(a.json).write_text(json.dumps(sorted(done, key=lambda x: x["id"]), indent=1) + "\n")

    if a.what == "asserts":
        libs = copy(work)
        print("asserts without effect: %d in Modelica, %d in C" % without_asserts(work / "lib" / "Requirements"))
        libs.append(work / "lib" / "RefusalCases.mo")
        libs[-1].write_text(spec_refusals.package())
        cases = rt.refusals(a.pattern)
        parts = [([c], work / f"w{i}") for i, c in enumerate(cases)]       # one process per case: some never end without their guard
        for _, d in parts:
            d.mkdir()
        rt.LIMIT = 150
        with cf.ThreadPoolExecutor(a.jobs) as ex:
            for [(name, v, why)] in ex.map(lambda p: run(*p, libs), parts):
                note(dict(id=name, result="STILL PASSES" if v == "PASS" else "runs to the end" if why.startswith("ran to the end") else
                          "never ends" if "stopped at the time limit" in why else "stops for another reason", detail=why))
        bad = [r for r in done if r["result"] == "STILL PASSES"]
    else:
        # a suite that is only long must not look like one that never ends
        rt.LIMIT = max([600, *(30*len(rt.tests(x)) for x in {f["suite"] for f in fs})])

        def one(x):
            i, f = x
            d = work / f"m{i}"
            d.mkdir()
            libs = copy(d)
            (d / "lib" / "Requirements" / f["file"]).write_text(f["text"])
            # the suite of the class itself first; that of its check block only if nothing was noticed
            cases, own = rt.tests(f["suite"]), "." + pathlib.Path(f["file"]).stem + "."
            res, hit = [], []
            for j, part in enumerate(([c for c in cases if own in c["name"]], [c for c in cases if own not in c["name"]])):
                if part and not hit:
                    (d / f"w{j}").mkdir()
                    res += run(part, d / f"w{j}", libs)
                    hit = [n for n, v, _ in res if v == "FAIL"]
            r = {k: v for k, v in f.items() if k not in ("text", "suite")}
            r.update(tests=len(res), caught_by=hit, not_run=[n for n, v, _ in res if v == "ERROR"])
            r["result"] = "caught" if hit else "never ends" if any("stopped at the time limit" in w for _, _, w in res) else "stops the run" if any(v == "ERROR" and STOPPED.search(w) for _, v, w in res) else "not translated" if r["not_run"] else "SURVIVED"
            guard = "Requirements." + f["file"][:-3].replace("/", ".")
            names = {c["name"] for c in spec_refusals.CASES if c["guard"] == guard}
            cases = [c for c in rt.refusals(".") if c["name"] in names] if a.refusals and r["result"] == "SURVIVED" else []
            if cases:
                libs.append(d / "lib" / "RefusalCases.mo")
                libs[-1].write_text(spec_refusals.package())
                (d / "r").mkdir()
                # only a model that runs to the end counts: a refusal for another reason says nothing about this fault
                r["caught_by"] = ["RefusalCases." + n for n, v, w in run(cases, d / "r", libs) if v == "FAIL" and w.startswith("ran to the end")]
                r["refusals"] = len(cases)
                r["result"] = "caught" if r["caught_by"] else r["result"]
            r["detail"] = "" if r["caught_by"] else "; ".join(w for _, v, w in res if v == "ERROR")[:600]
            shutil.rmtree(d, ignore_errors=True)
            return r
        with cf.ThreadPoolExecutor(a.jobs) as ex:
            for x in cf.as_completed([ex.submit(one, x) for x in enumerate(fs)]):
                note(x.result())
        bad = [r for r in done if r["result"] == "SURVIVED"]
    count = {k: sum(r["result"] == k for r in done) for k in sorted({r["result"] for r in done})}
    print(a.what, a.tool, len(done), count, f"{time.time() - t0:.0f} s")
    shutil.rmtree(work, ignore_errors=True)
    sys.exit(bool(bad))


if __name__ == "__main__":
    main()
