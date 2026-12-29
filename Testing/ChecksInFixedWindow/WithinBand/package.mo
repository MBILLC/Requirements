within Testing.ChecksInFixedWindow;
package WithinBand "Tests of Requirements.ChecksInFixedWindow.WithinBand"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">Requirements.ChecksInFixedWindow.WithinBand</a>. Referent: <code>min(u - u_min, u_max - u) &gt;= 0</code>, evaluated by hand on steps of u.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>active</td><td>condition</td><td><code>Base</code>, t = 1.5</td><td><code>Base</code>, t = 0.5</td></tr>
<tr><td>active</td><td>time &gt;= startTime + delayTime</td><td><code>Base</code>, t = 1.5</td><td><code>Delay</code>, t = 1.5</td></tr>
<tr><td>check</td><td>u &gt;= u_min</td><td><code>Base</code>, t = 1.5</td><td><code>Base</code>, t = 3.5</td></tr>
<tr><td>check</td><td>u &lt;= u_max</td><td><code>Base</code>, t = 1.5</td><td><code>Base</code>, t = 5.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end WithinBand;
