# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Writes the __CMP_Evidence records of the library, families.yaml and the claim map of the report.

    python3 Resources/Traceability/write_records.py [--stamp om|dymola]        (needs credible-process-tools)

The claims come from Testing/Resources/Scripts/evidence.py, which derives them from the test specifications. The __CMP_Establishes
records of the tests are written by Testing/Resources/Scripts/generate_tests.py from the same source: run both after a change.
A record that already carries a stamp keeps it (updated, semanticHash): csp modelica stale tells when the class has changed since.
--stamp renews the stamp of every class whose claims all hold in the stored results of that tool (Resources/Notebooks/results_<tool>.json),
with the time of the run; it refuses results of another version of the code.
"""

import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "Testing/Resources/Scripts"))
sys.dont_write_bytecode = True

import evidence as E                                                   # noqa: E402
from credible_process.modelica import functions as FN                  # noqa: E402
from credible_process.modelica.stamp import q, replace_or_insert, strlist   # noqa: E402

UNSET = ("1970-01-01T00:00:00Z", "unset-until-the-generator-exists")


def path_of(cls):
    p = ROOT / cls.replace(".", "/")
    return p / "package.mo" if p.is_dir() else p.with_suffix(".mo")


def holds(c, run):
    """Every establishing test passed, and every check behind a claim was evaluated without a deviation."""
    for e in c["effects"].values():
        for k in e["claims"].values():
            for t, checks in k["tests"].items():
                r = run["tests"].get(t, dict(verdict="", checks={}))
                if r["verdict"] != "PASS" or any(n != "passed" and (r["checks"].get(n + ".nChecked", 0) < 1 or r["checks"].get(n + ".nFail") != 0) for n in checks):
                    return False
    return True


def record(cls, c, text, stamp_with=None):
    old = [re.search(rf'__CMP_Evidence\(.*?{k} = "([^"]*)"', text, re.S) for k in ("updated", "semanticHash")]
    updated, stamp = stamp_with or [m[1] if m else u for m, u in zip(old, UNSET)]
    package = any(e["covers"] for e in c["effects"].values())
    out = [f'__CMP_Evidence(schema = "{"0.3" if package else "0.1"}", updated = "{updated}",', f'      semanticHash = "{stamp}",', "      effects = {"]
    effects = []
    for eid, e in c["effects"].items():
        covers = e["covers"]
        if covers == "ALL":
            done = {n for x in c["effects"].values() if x["covers"] != "ALL" for n in x["covers"]} | set(c["explained"])
            covers = [n for n, m in FN.members(path_of(cls)).items() if m.needs_evidence and n not in done]
        claims = []
        for cid, k in e["claims"].items():
            tests = sorted(k["tests"])
            where = tests[0] if len(tests) == 1 else f"{len(tests)} tests in {', '.join(sorted({t.rsplit('.', 1)[0] for t in tests}))}"
            claims.append("          __CMP_Claim(id = " + q(cid) + ",\n            referent = " + q(k["referent"]) + ",\n            statement = " + q(k["statement"])
                          + ",\n            tolerance = " + q(E.tolerance_text(k)) + ",\n            domain = " + q(E.domain_text(k))
                          + ",\n            evidence = " + q(f"report sec {E.SECTION[cls]}; {where}") + ")")
        effects.append("        __CMP_Effect(id = " + q(eid) + ", provides = " + strlist(e["provides"], 10) + ("" if not covers else ",\n          covers = " + strlist(covers, 12))
                       + ",\n          domain = " + q("the documented parameter ranges; verified at the values named in each claim")
                       + ",\n          claims = {\n" + ",\n".join(claims) + "})")
    out.append(",\n".join(effects) + "}")
    if c["limitations"]:
        out[-1] += ",\n      limitations = " + strlist([E.ascii_(x) for x in dict.fromkeys(c["limitations"])], 8)
    if c["explained"]:
        out[-1] += ",\n      explained = {" + ",\n        ".join(f"__CMP_Explained(name = {q(n)}, reason = {q(r)})" for n, r in c["explained"].items()) + "}"
    return "\n".join(out) + ")"


def families():
    f = ROOT / "Resources/Traceability/families.yaml"
    old = f.read_text(encoding="utf-8")
    head = old[:old.index("schema: 1")]
    mark = {m[1] for m in re.finditer(r"^  ([\w-]+):\n(?:    .*\n)*?    unevidenced: true", old, re.M)} if "four-valued-logic:" in old else None
    out = [head + "schema: 1\nfamilies:"]
    listed = set()
    for sec, x in E.FAMILIES.items():
        out += [f"  {x['name']}:", "    role: mathematical-algorithmic", "    level: CL1"]
        if mark is None or x["name"] in mark:
            out.append("    unevidenced: true")
        out += [f"    title: '{x['title']}'", "    summary: '" + x["summary"].replace("'", "''") + "'", "    classes:"] + [f"    - {m}" for m in x["members"]]
        if x["explained"]:
            out += ["    explained:"] + [f"      {k}: '{v}'" for k, v in x["explained"].items()]
        listed |= set(x["members"])
    structure = ["Requirements.Interfaces", "Requirements.Types", "Requirements.Units.NonSI", "Requirements.Sources.PartialSignalsFromFile"]
    out += ["  structure:", "    role: structural", "    level: CL1", "    title: 'Connectors, partial classes and types'",
            "    summary: 'Connectors, partial blocks, enumerations and unit types: they carry no claims, and the CL1 is nominal.'", "    classes:"] + [f"    - {m}" for m in structure]
    f.write_text("\n".join(out) + "\n", encoding="utf-8")


def main():
    E.build()
    run = None
    if "--stamp" in sys.argv:
        sys.path.insert(0, str(ROOT / "Resources/Notebooks"))
        from run_evidence import source_hash
        run = json.loads((ROOT / f"Resources/Notebooks/results_{sys.argv[-1]}.json").read_text())
        if run["source"] != source_hash():
            sys.exit("the results belong to another version of the code")
    n, claims, open_ = 0, {}, []
    for cls, c in E.CLASSES.items():
        p = path_of(cls)
        text = p.read_text(encoding="utf-8")
        good = run and holds(c, run)
        if run and not good:
            open_.append(cls)
        new = replace_or_insert(text, record(cls, c, text, (run["finished"], FN.evidence_hash(p, text)) if good else None))
        if new != text:
            p.write_text(new, encoding="utf-8")
        for eid, e in c["effects"].items():
            for cid, k in e["claims"].items():
                n += 1
                claims[cid] = dict(section=E.SECTION[cls], cls=cls, referent=k["referent"], tests=k["tests"])
    families()
    (ROOT / "Resources/Notebooks/claims.json").write_text(json.dumps(claims, indent=1) + "\n", encoding="utf-8")
    print(f"{n} claims in {len(E.CLASSES)} records" + (f"; not stamped: {', '.join(open_) or 'none'}" if run else ""))


if __name__ == "__main__":
    main()
