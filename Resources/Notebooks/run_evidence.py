# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Runs the tests and the refusal cases for the credibility report and stores what the report reads.

    python3 Resources/Notebooks/run_evidence.py om|dymola|impact [--jobs N]      (needs credible-process-tools and scipy)

Writes results_<tool>.json: tool and version, start and end of the run, the hash of the code of both libraries, and per test the verdict
and the counters of every check. The hash leaves out annotations, comments and descriptions, so that a new record or a new text does not
make the results stale, while any change of the code does.

Modelon Impact runs in the workflow regression.yml (input evidence), which has no credible-process-tools: there the file gets the commit
instead of the hash. Take it over with

    python3 Resources/Notebooks/run_evidence.py adopt FILE                       (hashes the code of that commit)
"""

import argparse
import concurrent.futures as cf
import datetime
import hashlib
import json
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "Testing/Resources/Scripts"))


def source_hash(root=ROOT):
    from credible_process.modelica import annotation as core
    h = hashlib.sha256()
    for lib in ("Requirements", "Testing"):
        for f in sorted((root / lib).rglob("*.mo")):
            rel = f.relative_to(root)
            if rel.parts[1] not in ("Examples", "UsersGuide"):
                h.update(f"{rel.as_posix()} {core.semantic_hash(f.read_text(encoding='utf-8'))}\n".encode())
    for f in sorted((root / "Requirements/Resources/Include").glob("*.h")) + sorted((root / "Testing/Resources/Data").iterdir()):
        h.update(f.name.encode() + f.read_bytes())
    return h.hexdigest()


def adopt(file):
    """A result file of the workflow, with the hash of the code of the commit that it ran."""
    out = json.loads(pathlib.Path(file).read_text(encoding="utf-8"))
    with tempfile.TemporaryDirectory() as tmp:
        tar = subprocess.run(["git", "-C", str(ROOT), "archive", out["commit"], "Requirements", "Testing"], capture_output=True, check=True).stdout
        subprocess.run(["tar", "-x", "-C", tmp], input=tar, check=True)
        out["source"] = source_hash(pathlib.Path(tmp))
    (HERE / "results_impact.json").write_text(json.dumps(out, indent=1, sort_keys=True) + "\n", encoding="utf-8")
    print("the code of", out["commit"][:10], "is", "the one here" if out["source"] == source_hash() else "NOT the one here")


def main():
    if sys.argv[1:2] == ["adopt"]:
        return adopt(sys.argv[2])
    import run_tests as rt
    import spec_refusals
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("tool", choices=("om", "dymola", "impact"))
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--only", default=".", help="regular expression: a trial run of some cases, stored in results_<tool>.trial.json, which the report does not read")
    a = ap.parse_args()
    now = lambda: datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    run = dict(om=rt.openmodelica, dymola=rt.dymola, impact=rt.impact)[a.tool]
    out = dict(tool={"om": "OpenModelica", "dymola": "Dymola", "impact": "Modelon Impact"}[a.tool], started=now(), source="")
    if os.environ.get("GITHUB_SHA"):
        out["commit"] = os.environ["GITHUB_SHA"]
    else:
        out["source"] = source_hash()
    work = pathlib.Path(tempfile.mkdtemp(prefix=f"requirements_evidence_{a.tool}_", dir=os.environ.get("WORK")))
    skip = shutil.ignore_patterns("ModCheck", "HtmlReports", "__pycache__", "Images", "*.npz")
    libs = []
    for name in ("Requirements", "Testing"):
        shutil.copytree(ROOT / name, work / "lib" / name, ignore=skip)
        libs.append(work / "lib" / name / "package.mo")
    refusal = work / "lib" / "RefusalCases.mo"
    refusal.write_text(spec_refusals.package())
    for key, cases, files in (("tests", rt.tests(a.only), libs), ("refusals", rt.refusals(a.only), [*libs, refusal])):
        if not cases:
            out[key] = {}
            continue
        jobs = 1 if a.tool == "impact" else a.jobs
        parts = [(cases[i::jobs], work / f"{key}{i}") for i in range(jobs)]
        for _, d in parts:
            d.mkdir()
        with cf.ThreadPoolExecutor(jobs) as ex:
            res = sorted(sum(ex.map(lambda p: run(*p, files), parts), []))
        out[key] = {n: dict(verdict=v, detail="" if v == "PASS" else w[-300:], **({"checks": rt.DETAILS[n]} if key == "tests" else {})) for n, v, w in res}
        print(key, len(res), {v: sum(r[1] == v for r in res) for v in ("PASS", "FAIL", "ERROR")}, flush=True)
    out.update(version=rt.TOOL.get(a.tool, ""), finished=now())
    if a.tool in rt.UNEVALUATED:
        out["unevaluated"] = sorted(rt.UNEVALUATED[a.tool])
    if out["source"] and source_hash() != out["source"]:
        sys.exit("the libraries changed during the run: nothing stored")
    (HERE / f"results_{a.tool}{'' if a.only == '.' else '.trial'}.json").write_text(json.dumps(out, indent=1, sort_keys=True) + "\n", encoding="utf-8")
    shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
