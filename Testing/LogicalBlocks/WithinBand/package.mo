within Testing.LogicalBlocks;
package WithinBand "Tests of Requirements.LogicalBlocks.WithinBand"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">Requirements.LogicalBlocks.WithinBand</a>. Referent: <code>u_min &lt;= u &lt;= u_max</code> on steps inside, at and outside the limits.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>u &gt;= u_min</td><td><code>Base</code>, t = 0.5</td><td><code>Base</code>, t = 7.5</td></tr>
<tr><td>y</td><td>u &lt;= u_max</td><td><code>Base</code>, t = 0.5</td><td><code>Base</code>, t = 3.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end WithinBand;
