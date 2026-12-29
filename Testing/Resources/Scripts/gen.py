# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Writes the Modelica text of the Testing package: one Base model per class under test, one variant per
option or MC/DC pair, each with its own verdict. Edit the specifications (spec_*.py), never the models.
"""

import html
import pathlib
from fractions import Fraction

import oracle as O

ROOT = pathlib.Path(__file__).resolve().parents[2]          # the Testing package
NOTICE = "<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>"
U = "Testing.Utilities."
CELL = Fraction(1, 10)
SUITES = []


class Raw(str):
    """A Modelica expression, written as it is."""


def lit(v):
    """A Modelica literal."""
    if isinstance(v, Raw):
        return str(v)
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, str):
        return '"' + v.replace("\\", "\\\\").replace('"', '\\"') + '"'
    if isinstance(v, Fraction):
        if v.denominator == 1:
            return str(v.numerator)
        f = float(v)
        s = repr(f)
        return s
    if isinstance(v, (list, tuple)):
        return "{" + ", ".join(lit(x) for x in v) + "}"
    return str(v)


def arr(v, empty="fill(0.0, 0)"):
    return Raw(lit(list(v)) if v else empty)


def prop(c):
    return Raw("P." + O.NAMES[c])


# ---- time lines -------------------------------------------------------------------------------------

def cells(stop):
    return [CELL * i for i in range(int(O.fr(stop) / CELL))]


def steps(fun, stop, conv=lambda x: x):
    """The time line of a piecewise constant output: change instants and values."""
    t, y = [], []
    for c in cells(stop):
        v = fun(c + CELL / 2)
        if not y or v != y[-1]:
            t.append(c)
            y.append(v)
    return t, [conv(v) for v in y]


def ramps(fun, stop):
    """The time line of a piecewise linear output: start, value and slope of each segment."""
    seg = []
    for c in cells(stop):
        a, b = c + CELL / 5, c + 4 * CELL / 5
        k = (fun(b) - fun(a)) / (b - a)
        v = fun(a) - k * (a - c)
        assert fun(c + CELL / 2) == v + k * CELL / 2, f"kink inside the cell at t = {float(c)}: put it on the 0.1 s grid"
        if not seg or seg[-1][2] != k or seg[-1][1] + k * (c - seg[-1][0]) != v:
            seg.append((c, v, k))
    return seg


def check_mods(fun, kind, stop):
    if kind == "Real":
        s = ramps(fun, stop)
        return {"t": arr([x[0] for x in s]), "y0": arr([x[1] for x in s]), "slope": arr([x[2] for x in s])}
    t, y = steps(fun, stop, prop if kind == "Property" else (bool if kind == "Boolean" else lambda x: x))
    return {"t": arr(t), "expected": arr(y)}


def bool_mods(s):
    return {"y0": s.y0, "t": arr(s.t)}


def real_mods(s):
    return {"t": arr([x[0] for x in s.seg]), "y0": arr([x[1] for x in s.seg]), "slope": arr([x[2] for x in s.seg])}


def prop_mods(s):
    return {"t": arr([x[0] for x in s.seg]), "c": arr([prop(int(x[1])) for x in s.seg])}


def stim(name, s, doc):
    if isinstance(s, O.Bool):
        return Comp(U + "BooleanSignal", name, bool_mods(s), doc, 0)
    if isinstance(s, O.Prop):
        return Comp(U + "PropertySignal", name, prop_mods(s), doc, 0)
    return Comp(U + "RealSignal", name, real_mods(s), doc, 0)


# ---- models -----------------------------------------------------------------------------------------

class Comp:
    def __init__(self, cls, name, mods, doc, col, dim=""):
        self.cls, self.name, self.mods, self.doc, self.col, self.dim = cls, name, dict(mods), doc, col, dim


class Suite:
    """One package of tests: the class under test, its Base, its variants and its decision table."""

    def __init__(self, pkg, name, subject, doc):
        self.pkg, self.name, self.subject, self.doc = pkg, name, subject, doc
        self.models, self.decisions, self.base = [], [], None
        SUITES.append(self)

    @property
    def path(self):
        return "Testing." + ((self.pkg + ".") if self.pkg else "") + self.name

    def model(self, name, desc, role, comps, stop, flags=(), decl="", eq="", passed=None, imports=True, start=0,
              tolerance="1e-8"):
        """A complete model (Base, or a test that shares nothing)."""
        checks = [c.name for c in comps if c.cls.startswith(U + "Check")]
        m = dict(name=name, desc=desc, role=role, comps=comps, stop=stop, flags=list(flags), decl=decl, eq=eq,
                 passed=passed or " and ".join(c.name + ".passed" for c in comps if c.name in checks and not c.cls.endswith("AtEnd")), start=start, tolerance=tolerance)
        self.models.append(m)
        if name == "Base":
            self.base = m
        return m

    def variant(self, name, desc, role, comps, stop, flags=None, start=0):
        """A variant of Base: only the modifiers that differ from it are written."""
        base = {c.name: c.mods for c in self.base["comps"]}
        over = {}
        for c in comps:
            d = {k: v for k, v in c.mods.items() if base[c.name].get(k) != v}
            missing = set(base[c.name]) - set(c.mods)
            assert not missing, (self.path, name, c.name, missing)
            if d:
                over[c.name] = d
        fl = {k: v for k, v in (flags or {}).items() if lit(v) != dict((f[1], lit(f[2])) for f in self.base["flags"])[k]}
        assert over or fl, (self.path, name, "does not differ from Base")
        self.models.append(dict(name=name, desc=desc, role=role, over=over, flagmods=fl, stop=stop, start=start,
                                tolerance=self.base["tolerance"]))

    def decide(self, decision, condition, true, false):
        """One row of the MC/DC decision table: the pair that shows the condition's independent effect."""
        self.decisions.append((decision, condition, true, false))


def mods_text(m, indent):
    pad = ",\n" + " " * indent
    return pad.join(f"{k}={lit(v)}" for k, v in m.items())


def esc(s):
    """Documentation text (HTML allowed) inside a Modelica string."""
    return s.replace("\\", "\\\\").replace('"', '\\"')


def establishes(test):
    """The record of the claims this test establishes (evidence.py), or nothing."""
    import evidence
    ids = evidence.establishes(test)
    return ',\n    __CMP_Establishes(schema="0.1", claims={' + ",\n      ".join(f'"{x}"' for x in ids) + "})" if ids else ""


def annotation(desc, role, m, test):
    start = f"StartTime={lit(O.fr(m['start']))}, " if m["start"] else ""
    return (f"  annotation (experiment({start}StopTime={lit(O.fr(m['stop']))}, Tolerance={m['tolerance']}),\n"
            f"    Documentation(info=\"<html>\n<p>{esc(desc)}.</p>\n<p>MC/DC role: {esc(role)}</p>\n{NOTICE}\n</html>\"){establishes(test)});\n")


def plain(s):
    """A description string: no HTML."""
    import re
    return html.unescape(re.sub(r"<[^>]+>", "", s))


def write_model(suite, m):
    out = [f"within {suite.path};", f"model {m['name']} {lit(plain(m['desc']))}"]
    if "over" in m:
        parts = [f"{k}={lit(v)}" for k, v in m["flagmods"].items()]
        parts += [f"{c}({mods_text(d, 6 + len(c))})" for c, d in m["over"].items()]
        text = ",\n    ".join(parts)
        if "P." in text:
            out.append("  import P = Requirements.Types.Property;")
        out.append(f"  extends Base(\n    {text});")
    else:
        out.append("  extends Modelica.Icons.Example;")
        body = []
        for typ, name, default, doc in m["flags"]:
            body.append(f"  parameter {typ} {name} = {lit(default)} {lit(doc)}" + (" annotation (Evaluate=true);" if typ == "Boolean" else ";"))
        row = {}
        for c in m["comps"]:
            i = row[c.col] = row.get(c.col, -1) + 1
            x, y = -70 + 60 * c.col, 70 - 30 * i
            mt = f"(\n    {mods_text(c.mods, 4)})" if c.mods else ""
            body.append(f"  {c.cls} {c.name}{c.dim}{mt} {lit(c.doc)}\n"
                        f"    annotation (Placement(transformation(extent={{{{{x - 10},{y - 10}}},{{{x + 10},{y + 10}}}}})));")
        if m["decl"]:
            body.append(m["decl"].rstrip())
        if m["passed"]:
            body.append(f"  Boolean passed = {m['passed']} \"= true, if every check of this test passed\";")
        if m["eq"]:
            body.append("equation\n" + m["eq"].rstrip())
        text = "\n".join(body)
        if "P." in text:
            out.append("  import P = Requirements.Types.Property;")
        out.append(text)
    out.append(annotation(m["desc"], m["role"], m, f"{suite.path}.{m['name']}") + f"end {m['name']};\n")
    return "\n".join(out)


def table(suite):
    if not suite.decisions:
        return ""
    rows = "\n".join("<tr>" + "".join(f"<td>{html.escape(x) if i < 2 else x}</td>" for i, x in enumerate(d)) + "</tr>"
                     for d in suite.decisions)
    return ("<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">\n<tr><th>Decision</th><th>Condition</th>"
            "<th>shown true by</th><th>shown false by</th></tr>\n" + rows + "\n</table>")


def write_package(path, within, name, desc, doc, order, icon="ExamplesPackage"):
    path.mkdir(parents=True, exist_ok=True)
    (path / "package.mo").write_text(
        f"within {within};\npackage {name} {lit(plain(desc))}\n  extends Modelica.Icons.{icon};\n"
        f"  annotation (Documentation(info=\"<html>\n{esc(doc)}\n{NOTICE}\n</html>\"));\nend {name};\n")
    (path / "package.order").write_text("\n".join(order) + "\n")


def write_all(groups):
    """groups: {package name: description}, in the order of the package."""
    import re
    import shutil
    for g, gdesc in groups.items():
        d = ROOT / g
        if d.exists():
            shutil.rmtree(d)
        mine = [s for s in SUITES if s.pkg == g]
        write_package(d, "Testing", g, gdesc, f"<p>{gdesc}.</p>", [s.name for s in mine])
        for s in mine:
            names = {m["name"] for m in s.models}
            for row in s.decisions:
                for cell in row[2:]:
                    used = set(re.findall(r"<code>(\w+)</code>", cell))
                    assert used and used <= names, (s.path, row, used - names)
            p = d / s.name
            write_package(p, "Testing." + g, s.name, f"Tests of {s.subject}",
                          f"<p>Tests of <a href=\"modelica://{s.subject}\">{s.subject}</a>. {s.doc}</p>\n{table(s)}",
                          [m["name"] for m in s.models])
            for m in s.models:
                (p / (m["name"] + ".mo")).write_text(write_model(s, m))
