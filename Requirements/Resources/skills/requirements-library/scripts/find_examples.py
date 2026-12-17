#!/usr/bin/env python3
# Copyright © 2026 Model Based Innovation LLC. BSD-3-Clause, see the library's LICENSE.
"""List the example models of the Modelica Requirements library that instantiate a class.

The Examples packages of the library are the canonical wiring templates. Before
configuring a check block, find how the library's own authors used it.

Usage:
  find_examples.py [<library-root>...] <class> [--all] [--max N] [--mods]

  <library-root>  zero or more directories that each hold a top-level package, e.g.
                  .../Requirements/Requirements. Give it for a skill folder copied
                  with cp -r (and for the collection copy). Left out, the root is the
                  library that contains this script; that works only when the skill
                  folder is linked from the library with ln -s, or the script is run
                  from inside the library checkout.
  <class>         full path (Requirements.ChecksInFixedWindow.MaxDuration) or a
                  trailing part (ChecksInFixedWindow.MaxDuration, MaxDuration)
  --all           also search non-example models (default: only files under a
                  package named Examples, Validation, Tutorial, Tests or Applications)
  --mods          print the modifier text of each instantiation (first 400 chars)
  --max N         stop after N hits (default 40)

Exit code: 0 with hits, 1 with no hit, 2 on a usage error.

Output, one block per model and matched class: the model path, the full path of the
class the instantiation matched, its experiment annotation (StopTime / Tolerance /
Interval / Algorithm) and, with --mods, the modifiers. A short name that several
classes share (MaxDuration exists in ChecksInFixedWindow and ChecksInSlidingWindow)
lists the hits of every class, each with its own full path.
Pure text search: a miss is not proof of absence. When a short written name cannot be
resolved to one class (by its import or its within clause), the block lists all the
candidates.
"""

import argparse
import pathlib
import re
import sys

EX_DIRS = {"Examples", "Validation", "Tutorial", "Tests", "Applications"}
# what may follow an instance name: array dimensions, then modifiers, a description
# string, a binding, an annotation, the end of the declaration or of the line
AFTER_NAME = r"\s*(?:\[[^\]]*\])?(?=\s*(?:[(;=\"]|\n|annotation\b))"


def model_path(lib_root: pathlib.Path, f: pathlib.Path) -> str:
    rel = f.relative_to(lib_root.parent).with_suffix("")
    parts = list(rel.parts)
    if parts[-1] == "package":
        parts = parts[:-1]
    return ".".join(parts)


def experiment(txt: str) -> str:
    m = re.search(r"experiment\s*\(([^)]*)\)", txt, re.S)
    if not m:
        return ""
    return " ".join(m.group(1).split())


def grab_mods(txt: str, start: int) -> str:
    """Return the balanced (...) after position start, if any."""
    i = txt.find("(", start)
    if i < 0 or txt[start:i].strip().count("\n") > 1:
        return ""
    depth = 0
    for j in range(i, min(len(txt), i + 20000)):
        c = txt[j]
        if c == "(":
            depth += 1
        elif c == ")":
            depth -= 1
            if depth == 0:
                return " ".join(txt[i : j + 1].split())
    return ""


def default_root() -> pathlib.Path | None:
    """The library package that contains this script, if there is one."""
    cand = pathlib.Path(__file__).resolve().parents[4]
    pkg = cand / "package.mo"
    if pkg.is_file():
        head = pkg.read_text(encoding="utf-8", errors="replace")
        if re.search(r"^\s*package\s+Requirements\b", head, re.M):
            return cand
    return None


CLASS_START = re.compile(
    r"^\s*(?:(?:encapsulated|partial|final|replaceable|expandable|pure|impure)\s+)*"
    r"(?:operator\s+)?(?:package|block|model|class|function|record|connector|type)\s+(\w+)\b(?!\s*=)"
)
CLASS_END = re.compile(r"^\s*end\s+(\w+)\s*;")


def nested_class_paths(base: str, txt: str) -> list[str]:
    """Full paths of the classes declared in one file, nested ones included.

    A line-based scan: a class line opens a class and `end Name;` closes it. Lines of
    documentation text that look like a class line are ignored unless a matching
    `end` follows.
    """
    return [path for path, _, _ in class_spans(base, txt)]


def class_spans(base: str, txt: str) -> list[tuple[str, int, int]]:
    """(full path, start offset, end offset) of every class declared in one file."""
    ends = {m.group(1) for m in re.finditer(r"^\s*end\s+(\w+)\s*;", txt, re.M)}
    stack: list[tuple[str, int]] = []
    spans = []
    pos = 0
    for line in txt.splitlines(keepends=True):
        m = CLASS_END.match(line)
        if m and stack and stack[-1][0] == m.group(1):
            names = [n for n, _ in stack]
            path = ".".join([base, *names[1:]]) if len(names) > 1 else base
            spans.append((path, stack.pop()[1], pos + len(line)))
        else:
            m = CLASS_START.match(line)
            if m and m.group(1) in ends:
                stack.append((m.group(1), pos))
        pos += len(line)
    return spans


def innermost(spans: list[tuple[str, int, int]], pos: int):
    """The smallest span that contains the offset, or None."""
    inside = [s for s in spans if s[1] <= pos < s[2]]
    return min(inside, key=lambda s: s[2] - s[1]) if inside else None


def own_experiment(txt: str, span: tuple[str, int, int], spans) -> str:
    """The experiment annotation of a class, ignoring the classes nested in it."""
    _, start, end = span
    body = txt[start:end]
    for _, s, e in sorted(spans, key=lambda x: -x[1]):
        if start < s and e <= end and (s, e) != (start, end):
            body = body[: s - start] + body[e - start :]
    return experiment(body)


def defined_classes(roots: list[pathlib.Path], tail: str) -> list[str]:
    """Full paths of the classes (file layout plus nested classes) ending with the tail."""
    want = tail.split(".")
    found = []
    for root in roots:
        for f in root.rglob("*.mo"):
            base = model_path(root, f)
            try:
                txt = f.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            paths = [base]
            if want[-1] in txt:
                paths += nested_class_paths(base, txt)
            found += [p for p in paths if p.split(".")[-len(want) :] == want]
    return sorted(set(found))


def resolve(written: str, txt: str, cands: list[str], tail: str) -> list[str]:
    """Full paths of the candidates a written class name can mean, in this file."""
    segs = written.split(".")
    fits = [c for c in cands if c.split(".")[-len(segs) :] == segs]
    if len(fits) <= 1:
        return fits or [tail]
    imported = [
        c
        for c in fits
        if re.search(r"import\s+(?:\w+\s*=\s*)?" + re.escape(c) + r"\s*;", txt)
    ]
    if len(imported) == 1:
        return imported
    within = re.search(r"^\s*within\s+([\w.]*)\s*;", txt, re.M)
    if within:
        own = [c for c in fits if c.rsplit(".", 1)[0] == within.group(1)]
        if len(own) == 1:
            return own
    api = [c for c in fits if not EX_DIRS & set(c.split("."))]
    return api if api and len(api) < len(fits) else fits


def main() -> int:
    ap = argparse.ArgumentParser(
        description="Find example models that instantiate a class."
    )
    ap.add_argument("args", nargs="+", metavar="[library-root...] class")
    ap.add_argument("--all", action="store_true")
    ap.add_argument("--mods", action="store_true")
    ap.add_argument("--max", type=int, default=40)
    a = ap.parse_args()

    cls = a.args[-1]
    roots = [pathlib.Path(r).resolve() for r in a.args[:-1]]
    if not roots:
        found_root = default_root()
        if found_root is None:
            print(
                "library root not given and the script is not inside the Requirements library; "
                "a copied skill folder needs it: find_examples.py <checkout>/Requirements <class>",
                file=sys.stderr,
            )
            return 2
        roots = [found_root]
    for root in roots:
        if not root.is_dir():
            print(f"not a directory: {root}", file=sys.stderr)
            return 2

    short = cls.split(".")[-1]
    pkg = cls.split(".")[-2] if "." in cls else ""
    cands = defined_classes(roots, cls)
    # match the given tail, optionally prefixed by more package names
    segs = cls.split(".")
    tails = "|".join(
        re.escape(".".join(segs[i:])) for i in range(max(len(segs) - 1, 1))
    )
    pat = re.compile(
        r"(?<![\w.])((?:[A-Z]\w*\.)*(?:"
        + tails
        + r"))\s+(?:\w+\s*\.\s*)?(\w+)"
        + AFTER_NAME
    )
    pat_short = re.compile(
        r"(?<![\w.])(" + re.escape(short) + r")\s+(\w+)" + AFTER_NAME
    )
    hits = 0
    files = [(root, f) for root in roots for f in sorted(root.rglob("*.mo"))]
    for root, f in files:
        if not a.all and not (EX_DIRS & set(f.relative_to(root.parent).parts)):
            continue
        try:
            txt = f.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        found = list(pat.finditer(txt))
        if "." in cls:
            within = re.search(r"^\s*within\s+([\w.]*)\s*;", txt, re.M)
            in_pkg = (
                bool(pkg) and within is not None and pkg in within.group(1).split(".")
            )
            imports = re.search(
                r"import\s+(?:\w+\s*=\s*)?[\w.]*" + re.escape(cls) + r"\s*;", txt
            )
            if in_pkg or imports:
                seen = {m.start(2) for m in found}
                found += [m for m in pat_short.finditer(txt) if m.start(2) not in seen]
                found.sort(key=lambda m: m.start())
        found = [m for m in found if m.group(2) not in {"extends", "constrainedby"}]
        if not found:
            continue
        base = model_path(root, f)
        spans = class_spans(base, txt)
        groups: dict[tuple[str, tuple[str, ...]], list[re.Match]] = {}
        for m in found:
            span = innermost(spans, m.start())
            key = (
                span[0] if span else base,
                tuple(resolve(m.group(1), txt, cands, cls)),
            )
            groups.setdefault(key, []).append(m)
        for (where, classes), ms in sorted(groups.items()):
            hits += 1
            span = next((s for s in spans if s[0] == where), None)
            exp = own_experiment(txt, span, spans) if span else experiment(txt)
            print(f"{where}  [{len(ms)} instance(s)]")
            label = (
                classes[0] if len(classes) == 1 else "ambiguous: " + " | ".join(classes)
            )
            print(f"    class: {label}")
            if exp:
                print(f"    experiment: {exp}")
            if a.mods:
                for m in ms[:3]:
                    mods = grab_mods(txt, m.end(2))
                    print(f"    {m.group(2)}{mods[:400]}")
            if hits >= a.max:
                print(f"... stopped at --max {a.max}")
                return 0
    if hits == 0:
        print(
            "no instantiations found (text search; try a shorter class tail or --all)"
        )
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
