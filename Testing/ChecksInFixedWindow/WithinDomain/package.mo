within Testing.ChecksInFixedWindow;
package WithinDomain "Tests of Requirements.ChecksInFixedWindow.WithinDomain"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinDomain\">Requirements.ChecksInFixedWindow.WithinDomain</a>. Referent: the distance of a point to a rectangle, worked out by hand; the sign by the side.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>y</td><td>condition</td><td><code>Base</code>, t = 3</td><td><code>Base</code>, t = 8</td></tr>
<tr><td>y</td><td>distance &gt;= 0</td><td><code>Base</code>, t = 1.5</td><td><code>Base</code>, t = 3</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end WithinDomain;
