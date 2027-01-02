# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Regenerate the Testing package:

    python3 Testing/Resources/Scripts/generate_tests.py

Edit the specifications (spec_*.py), never the generated models. Testing/Utilities is written by hand.
"""

import importlib

import gen
import spec_refusals

GROUPS = {
    "ChecksInFixedWindow": "Tests of the checks in a fixed window",
    "ChecksInSlidingWindow": "Tests of the checks in a sliding window",
    "ChecksInFixedWindow_withFFT": "Tests of the checks of a spectrum",
    "TimeLocators": "Tests of the time locators",
    "LogicalBlocks": "Tests of the logical blocks",
    "LogicalFunctions": "Tests of the logical functions",
    "SignalAnalysis": "Tests of the signal analysis blocks",
    "ControlResponse": "Tests of the control-response blocks",
    "LinearAnalysis": "Tests of the eigenvalue checks",
    "Sources": "Tests of the sources",
    "Verify": "Tests of the verdicts, the log file and the violation statistics",
    "Functions": "Tests of the geometry, unit and buffer functions",
}
SPECS = ("spec_fixed", "spec_sliding", "spec_logic", "spec_signals")

DOC = """<p>Verification tests of the library <a href="modelica://Requirements">Requirements</a>. The library is
mathematics: a check is right when it computes its documented definition. Each test drives one class with known
stimuli and compares its outputs with values that were computed from the definition, outside the library
(closed forms, truth tables, the published four-valued logic).</p>
<p>Each package tests one class: a <code>Base</code> model, and one variant per option or per pair that MC/DC
(modified condition/decision coverage) needs. The package's documentation holds the decision table: for each condition,
the test that shows it true and the test that shows it false. Coverage is argued by construction, from these tables; it
was not measured on instrumented code.</p>
<p>Every test has a Boolean <code>passed</code>. It is true at the end of the run when every check agreed at every check
instant and the run reached the last expected value.</p>
<p>The models are generated: edit <code>Resources/Scripts/spec_*.py</code> and run
<code>generate_tests.py</code>.</p>"""

for spec in SPECS:
    importlib.import_module(spec)
gen.write_all(GROUPS)
refusals = "RefusalCases"
n_refusals = spec_refusals.write_models(gen, refusals, "Invalid models that the library must refuse")
utilities = ["BooleanSignal", "RealSignal", "PropertySignal", "CheckProperty", "CheckPropertyAtEnd", "CheckBoolean", "CheckInteger", "CheckReal",
             "SignalReader", "countLinesWith", "runSlidingWindowTests", "ringBufferDeviations"]
gen.write_package(gen.ROOT / "Utilities", "Testing", "Utilities", "Stimuli and check blocks of the tests",
                  "<p>Stimuli with exact switching instants, and blocks that compare an output with the expected time line.</p>",
                  utilities, "UtilitiesPackage")
(gen.ROOT / "package.mo").write_text(
    'within ;\npackage Testing "Verification tests of the Requirements library"\n  extends Modelica.Icons.Package;\n'
    '  annotation (\n    version="0.27.0",\n    uses(Requirements(version="0.27.0"), Modelica(version="4.1.0")),\n'
    '    Documentation(info="<html>\n' + gen.esc(DOC) + "\n" + gen.NOTICE + '\n</html>"));\nend Testing;\n')
(gen.ROOT / "package.order").write_text("\n".join(["Utilities", *GROUPS, refusals]) + "\n")
print(sum(len(s.models) for s in gen.SUITES), "models in", len(gen.SUITES), "suites,", n_refusals, "refusal models")
