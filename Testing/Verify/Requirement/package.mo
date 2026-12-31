within Testing.Verify;
package Requirement "Tests of Requirements.Verify.Requirement"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.Verify.Requirement\">Requirements.Verify.Requirement</a>. Referent: the documented verdict of a run and the documented format of the log line. The verdict is taken at a fixed instant (<code>useEvaluationTime</code>), so that the test can read the log file afterwards; <code>AtTheEnd</code> takes it at <code>terminal()</code>.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>status</td><td>atLeastOneFailure</td><td><code>Base</code></td><td><code>ViolatedLater</code></td></tr>
<tr><td>status</td><td>untested</td><td><code>Base</code></td><td><code>ViolatedLater</code></td></tr>
<tr><td>verdict still open</td><td>time &lt;= evaluationTime</td><td><code>AtTheInstant</code></td><td><code>ViolatedLater</code></td></tr>
<tr><td>violation taken back</td><td>property left Violated at the same instant</td><td><code>BriefValues</code></td><td><code>AtTheInstant</code></td></tr>
<tr><td>decision taken back</td><td>property left Satisfied and Violated at the same instant</td><td><code>BriefValues</code></td><td><code>AtTheInstant</code></td></tr>
<tr><td>instant of the verdict</td><td>useEvaluationTime</td><td><code>AtTheInstant</code></td><td><code>AtTheEnd</code></td></tr>
<tr><td>Conditional statistics</td><td>computeStatistics</td><td><code>Statistics</code></td><td><code>Base</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Requirement;
