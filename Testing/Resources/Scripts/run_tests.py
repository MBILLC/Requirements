# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Runs the Testing package in OpenModelica, Dymola or Modelon Impact, without a stored reference: every test carries its own verdict.

    python3 run_tests.py om|dymola|impact [regular expression on the model name] [--jobs N] [--requirements DIR] [--json FILE]
    python3 run_tests.py om|dymola|impact --refusals [regular expression]

A test passes when its variable "passed" is true at the end of the run. A refusal case (spec_refusals.py) passes when the run
fails and the guard's own message is in the log. The exit code is 1 when anything failed. Works on a copy of the libraries in a temporary
folder; under WSL it calls the Windows tools (set OMC and DYMOLA to their paths, WORK to a folder that both sides can read).
Dymola results are read with scipy.

Modelon Impact needs modelon-impact-client, the server in MODELON_IMPACT_CLIENT_URL (default: https://impact.modelon.cloud) and the key in
MODELON_IMPACT_CLIENT_API_KEY or ~/.impact/api.key. The libraries go into a workspace made for the run and deleted after it. Impact has no
terminal event: a check in the last event of a run is not evaluated there, and UNEVALUATED names the tests that have one.
"""

import argparse
import concurrent.futures as cf
import csv
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import time
import uuid
import zipfile

import spec_refusals

HERE = pathlib.Path(__file__).resolve()
ROOT = HERE.parents[3]


def tool_path(p):
    """The path as the tool sees it (a Windows path under WSL)."""
    p = str(p)
    return p[5].upper() + ":" + p[6:] if re.match(r"/mnt/[a-z]/", p) else p


DETAILS = {}        # case -> the final value of every counter of its checks
TOOL = {}           # tool -> its version
UNEVALUATED = {}    # tool -> tests with a check that the tool cannot evaluate
LIMIT = None        # seconds for one tool process; None = no limit


def start(cmd, d):
    """Runs the tool in folder d: (what it printed, whether it was stopped at the limit). Stops only processes that name this folder."""
    p = subprocess.Popen(cmd, cwd=d, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
    try:
        return p.communicate(timeout=LIMIT)[0], False
    except subprocess.TimeoutExpired:
        if tool_path(d) != str(d):      # Windows processes started from WSL outlive the process seen here
            key = "/".join(d.parts[-2:])
            subprocess.run(["powershell.exe", "-NoProfile", "-Command", "Get-CimInstance Win32_Process | Where-Object { $_.Name -match '^(Dymola|dymosim|omc)' -and "
                            f"(($_.CommandLine -replace '\\\\','/') -match '{re.escape(key)}/') }} | ForEach-Object {{ Stop-Process -Id $_.ProcessId -Force }}"], capture_output=True)
        p.kill()
        return p.communicate()[0], True


def tests(pattern):
    out = []
    for f in sorted((ROOT / "Testing").rglob("*.mo")):
        t = f.read_text()
        m = re.search(r"^within ([\w.]+);\nmodel (\w+)", t)
        if m and "experiment(" in t and re.search(pattern, m[1] + "." + m[2]):
            def num(k, d):
                return float((re.search(k + r"=([\d.eE+-]+)", t) or [0, d])[1])
            out.append(dict(name=m[1] + "." + m[2], cls=m[1] + "." + m[2], start=num("StartTime", 0), stop=num("StopTime", 1), tol=num("Tolerance", 1e-6), pattern=None, end="CheckPropertyAtEnd" in t))
    return out


def refusals(pattern):
    base = {m["name"]: m for m in tests(".")}
    out = []
    for c in spec_refusals.CASES:
        if re.search(pattern, c["name"]):
            b = base.get(c["base"], dict(start=0, stop=1, tol=1e-8))
            out.append(dict(name=c["name"], cls="RefusalCases." + c["name"], start=b["start"], stop=c["stop"] or b["stop"], tol=b["tol"], pattern=c["pattern"]))
    return out


def verdict(case, last, log):
    DETAILS[case["name"]] = {k: v for k, v in (last or {}).items() if k.split(".")[-1] in ("passed", "nChecked", "nFail", "maxErr")}
    if case["pattern"]:
        ended = last is not None and last["time"] >= case["stop"] - 1e-6
        if ended:
            return case["name"], "FAIL", "ran to the end: the guard did not stop it"
        if re.search(case["pattern"], log, re.S):
            return case["name"], "PASS", ""
        return case["name"], "FAIL", "stopped, but not with the guard's message: " + log[-300:]
    if last is None or "passed" not in last:
        return case["name"], "ERROR", log[-600:]
    bad = []
    for k in last:
        if k.split(".")[-1] == "nFail" and last[k] > 0:
            p = k[:-5]
            bad.append(f"{p.rstrip('.') or 'test'}: {last[k]:.0f} deviations" + (f" from t = {last[p + 'tFirst']:.2f}" if p + "tFirst" in last else "")
                       + (f", at most {last[p + 'maxErr']:.3g}" if p + "maxErr" in last else ""))
    ended = last["time"] >= case["stop"] - 1e-6
    ok = last["passed"] == 1 and (ended or "FallingEdgeTerminate" in case["name"])
    if case.get("end") and "CheckPropertyAtEnd: as expected" not in log:
        ok = False
        bad.append("the check in the last event of the run failed or was never evaluated")
    return case["name"], "PASS" if ok else "FAIL", "; ".join(bad) or ("" if ok else ("" if ended else f"stopped at t = {last['time']:.3g}: ") + log[-300:])


def openmodelica(cases, d, libs):
    s = 'loadModel(Modelica, {"4.1.0"});\n' + "".join(f'loadFile("{tool_path(p)}");\n' for p in libs) + "getErrorString();\nprint(\"@@@version@@\" + getVersion());\n"
    for c in cases:
        n = c["name"]
        s += (f'print("@@{n}@@");\nsimulate({c["cls"]}, startTime={c["start"]}, stopTime={c["stop"]}, numberOfIntervals=200, tolerance={c["tol"]}, outputFormat="csv", fileNamePrefix="{n}", '
              f'variableFilter="passed|nFail|.*[.]nChecked|.*[.]nFail|.*[.]tFirst|.*[.]maxErr");\ngetErrorString();\n')
    (d / "run.mos").write_text(s)
    omc = os.environ.get("OMC", "/mnt/c/Program Files/OpenModelica1.28.0-64bit/bin/omc.exe")
    printed, late = start([omc, tool_path(d / "run.mos")], d)
    said = printed.split("@@")
    said = dict(zip(said[1::2], said[2::2]))
    TOOL["om"] = said.pop("@version", "").strip()
    out = []
    for c in cases:
        r, log, last = d / f"{c['name']}_res.csv", d / f"{c['name']}.log", None
        text = said.get(c["name"], "stopped at the time limit" if late else "the tool stopped before this case: " + printed[-300:]) + (log.read_text(errors="replace") if log.exists() else "")
        if r.exists():
            rows = [x for x in csv.DictReader(r.open()) if x.get("time")]
            if rows:
                last = {k: float(v) for k, v in rows[-1].items() if v not in ("", None)}
        out.append(verdict(c, last, text))
    return out


def dymola(cases, d, libs):
    from scipy.io import loadmat
    s = f'cd("{tool_path(d)}");\n' + "".join(f'openModel("{tool_path(p)}", changeDirectory=false);\n' for p in libs) + 'Modelica.Utilities.Streams.print(DymolaVersion(), "version.txt");\n'
    for c in cases:
        n = c["name"]
        s += (f'Modelica.Utilities.Files.removeFile("dslog.txt");\nclearlog();\nok = simulateModel("{c["cls"]}", startTime={c["start"]}, stopTime={c["stop"]}, numberOfIntervals=200, '
              f'tolerance={c["tol"]}, method="Cvode", resultFile="{n}");\nModelica.Utilities.Streams.print(DymolaCommands.System.getLastError(), "{n}.err");\nsavelog("{n}.txt");\nif Modelica.Utilities.Files.exist("dslog.txt") then\n'
              f'  Modelica.Utilities.Files.copy("dslog.txt", "{n}.dslog", true);\nend if;\n')
    (d / "run.mos").write_text(s + "exit();\n")
    dym = os.environ.get("DYMOLA", "/mnt/c/Program Files/Dymola 2027x/bin64/Dymola.exe")
    late = start([dym, "/nowindow", tool_path(d / "run.mos")], d)[1]
    if (d / "version.txt").exists():
        TOOL["dymola"] = (d / "version.txt").read_text(errors="replace").strip()
    out = []
    for c in cases:
        log = "".join(f.read_text(errors="replace") for f in (d / f"{c['name']}.txt", d / f"{c['name']}.err", d / f"{c['name']}.dslog") if f.exists()) or ("stopped at the time limit" if late else "no log")
        r, last = d / f"{c['name']}.mat", None
        if r.exists():
            try:
                m = loadmat(r, chars_as_strings=False)
                last = {}
                for j, x in enumerate("".join(y).strip().rstrip("\0") for y in m["name"].T):
                    if x in ("Time", "time", "passed") or x.split(".")[-1] in ("nChecked", "nFail", "tFirst", "maxErr"):
                        block, i = m["dataInfo"][0, j], m["dataInfo"][1, j]
                        v = m["data_2" if x.lower() == "time" else f"data_{block}"][abs(i) - 1, -1]
                        last[x.lower() if x == "Time" else x] = float(v) if i > 0 else -float(v)
            except Exception as e:          # an unfinished result file
                log, last = log + repr(e), None
        out.append(verdict(c, last, log))
    return out


class ServerTrouble(Exception):
    """The Impact server did not answer or did not finish: says nothing about the test."""


def impact_workspace(client, name, libs):
    """A new workspace that holds the libraries of this run (folders with a package.mo, or one file) and Modelica 4.1.0."""
    ws = client.create_workspace(name)
    with tempfile.TemporaryDirectory() as tmp:
        for p in libs:
            root = p.parent if p.name == "package.mo" else p
            lib, z = root.stem, pathlib.Path(tmp) / f"{root.stem}.zip"
            with zipfile.ZipFile(z, "w", zipfile.ZIP_DEFLATED) as f:
                rel = lib if root.is_dir() else root.name
                f.writestr(".impact/project.json", json.dumps(dict(name=lib, format="1.0.0", dependencies=[dict(name="Modelica", versionSpecifier="4.1.0")], content=[
                    dict(relpath=rel, contentType="MODELICA", name=lib, defaultDisabled=False, id=uuid.uuid4().hex)])))
                for x in sorted(root.rglob("*")) if root.is_dir() else [root]:
                    if x.is_file():
                        f.write(x, f"{lib}/{x.relative_to(root).as_posix()}" if root.is_dir() else rel)
            ws.import_project_from_zip(str(z)).wait()
    if not any(p.name == "Modelica" and p.version == "4.1.0" for p in ws.get_dependencies()):
        ws.add_dependencies([next(p for p in client.get_projects() if p.name == "Modelica" and p.version == "4.1.0")])
    return ws


def impact_delete(ws):
    projects = list(ws.get_projects())      # deleting a workspace leaves its projects on the server
    ws.delete()
    for p in projects:
        p.delete()


def impact_case(ws, function, c):
    """One case: (final values or None, log). Raises ServerTrouble when the server, not the model, is the reason."""
    from modelon.impact.client.exceptions import OperationTimeOutError
    sim = function.get_simulation_options().with_values(ncp=200).with_result_filter(["passed", "nFail", "*.nChecked", "*.nFail", "*.tFirst", "*.maxErr"])
    try:
        op = ws.execute(ws.get_model(c["cls"]).new_experiment_definition(function.with_parameters(start_time=c["start"], final_time=c["stop"]), simulation_options=sim,
                                                                       solver_options={"rtol": c["tol"]}))
        try:
            exp = op.wait(timeout=IMPACT_LIMIT)
        except OperationTimeOutError as e:
            try:
                op.cancel()
            finally:
                ws.get_experiment(op.id).delete()       # a cancelled one may keep its place in the queue
            raise ServerTrouble(f"no result after {IMPACT_LIMIT} s") from e
        runs = exp.get_cases()
        log = "\n".join([*map(str, exp.run_info.errors), *(str(x.get_log()) for x in runs)])
        if not runs or not log.strip():
            raise ServerTrouble("no case or an empty log")
        if not runs[0].is_successful():
            return None, log
        t = runs[0].get_trajectories()
        return {k: float(t[k][-1]) for k in t.keys()}, log
    except ServerTrouble:
        raise
    except Exception as e:
        raise ServerTrouble(f"{type(e).__name__}: {str(e)[:300]}") from e


IMPACT_LIMIT = 300      # seconds for one case, with its translation


def impact(cases, d, libs):
    """Like openmodelica() and dymola(), one case after the other: the server translates one at a time."""
    client = impact_client()
    ws = impact_workspace(client, os.environ.get("WORKSPACE", "requirements-tests") + "-" + uuid.uuid4().hex[:8], libs)
    try:
        function, out = ws.get_custom_function("dynamic"), []
        TOOL["impact"] = impact_version(client)
        for i, c in enumerate(cases, 1):
            for attempt in (1, 2, 3):
                try:
                    last, log = impact_case(ws, function, c)
                    break
                except ServerTrouble as e:
                    print(f"{c['name']}: {e}" + ("; again" if attempt < 3 else ""), flush=True)
                    last, log = None, f"the server gave no result three times: {e}"
                    time.sleep(20 * attempt)
            if c.get("end") and "CheckPropertyAtEnd: as expected" not in log:
                UNEVALUATED.setdefault("impact", []).append(c["name"])
            out.append(verdict(dict(c, end=False), last, log))
            print(f"{i}/{len(cases)}", *out[-1], flush=True)
        return out
    finally:
        impact_delete(ws)


def impact_client():
    from modelon.impact.client import Client
    key = pathlib.Path.home() / ".impact/api.key"
    if "MODELON_IMPACT_CLIENT_API_KEY" not in os.environ and key.exists():
        os.environ["MODELON_IMPACT_CLIENT_API_KEY"] = key.read_text().strip()
    return Client(url=os.environ.get("MODELON_IMPACT_CLIENT_URL", "https://impact.modelon.cloud"), interactive=False)


def impact_version(client):
    """The client has no public call for it: the version of the server's REST interface, which its login reads too."""
    return f"Modelon Impact, REST interface {client._sal.api_get_metadata()['version']}"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("tool", choices=("om", "dymola", "impact"))
    ap.add_argument("pattern", nargs="?", default=".")
    ap.add_argument("--refusals", action="store_true", help="run the refusal cases")
    ap.add_argument("--jobs", type=int, default=6, help="tool processes at the same time")
    ap.add_argument("--requirements", default=str(ROOT / "Requirements"), help="the library under test (default: beside the Testing package)")
    ap.add_argument("--json", help="write the verdicts to this file")
    ap.add_argument("--keep", action="store_true", help="keep the working folder")
    a = ap.parse_args()
    cases = refusals(a.pattern) if a.refusals else tests(a.pattern)
    if not cases:
        sys.exit("no case matches")
    work = pathlib.Path(tempfile.mkdtemp(prefix=f"requirements_{a.tool}_", dir=os.environ.get("WORK")))
    skip = shutil.ignore_patterns("ModCheck", "HtmlReports", "__pycache__", "Images", "*.npz")
    libs = []
    for name, src in (("Requirements", a.requirements), ("Testing", ROOT / "Testing")):
        shutil.copytree(src, work / "lib" / name, ignore=skip)
        libs.append(work / "lib" / name / "package.mo")
    if a.refusals:
        libs.append(work / "lib" / "RefusalCases.mo")
        libs[-1].write_text(spec_refusals.package())
    t0, jobs = time.time(), 1 if a.tool == "impact" else min(a.jobs, len(cases))
    parts = [(cases[i::jobs], work / f"w{i}") for i in range(jobs)]
    for _, d in parts:
        d.mkdir()
    run = dict(om=openmodelica, dymola=dymola, impact=impact)[a.tool]
    with cf.ThreadPoolExecutor(jobs) as ex:
        res = sorted(sum(ex.map(lambda p: run(*p, libs), parts), []))
    for n, v, why in res:
        if v != "PASS":
            print(v, n, why)
    count = {v: sum(r[1] == v for r in res) for v in ("PASS", "FAIL", "ERROR")}
    print(a.tool, "refusal cases" if a.refusals else "tests", len(res), count, f"{time.time() - t0:.0f} s")
    if a.json:
        pathlib.Path(a.json).write_text(json.dumps([dict(name=n, verdict=v, detail=w) for n, v, w in res], indent=1) + "\n")
    if not a.keep:
        shutil.rmtree(work, ignore_errors=True)
    sys.exit(count["PASS"] != len(res))


if __name__ == "__main__":
    main()
