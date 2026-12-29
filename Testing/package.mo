within ;
package Testing "Verification tests of the Requirements library"
  extends Modelica.Icons.Package;
  annotation (
    version="0.24.0",
    uses(Requirements(version="0.24.0"), Modelica(version="4.1.0")),
    Documentation(info="<html>
<p>Verification tests of the library <a href=\"modelica://Requirements\">Requirements</a>. The library is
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
<code>generate_tests.py</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Testing;
