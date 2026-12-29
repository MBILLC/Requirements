within Testing.LogicalBlocks;
package DelayedRising "Tests of Requirements.LogicalBlocks.DelayedRising"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">Requirements.LogicalBlocks.DelayedRising</a>. Referent: u has been true without a break for at least the duration.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>u</td><td><code>Base</code>, t = 5</td><td><code>Base</code>, t = 7</td></tr>
<tr><td>y</td><td>time &gt;= startTime + duration</td><td><code>Base</code>, t = 5</td><td><code>Base</code>, t = 3</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end DelayedRising;
