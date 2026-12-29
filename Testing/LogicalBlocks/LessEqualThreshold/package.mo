within Testing.LogicalBlocks;
package LessEqualThreshold "Tests of Requirements.LogicalBlocks.LessEqualThreshold"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalBlocks.LessEqualThreshold\">Requirements.LogicalBlocks.LessEqualThreshold</a>. Referent: <code>u &lt;= threshold</code> on steps below, at and above the threshold.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>u &lt;= threshold</td><td><code>Base</code>, t = 0.5</td><td><code>Base</code>, t = 3.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end LessEqualThreshold;
