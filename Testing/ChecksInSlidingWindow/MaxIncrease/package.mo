within Testing.ChecksInSlidingWindow;
package MaxIncrease "Tests of Requirements.ChecksInSlidingWindow.MaxIncrease"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxIncrease\">Requirements.ChecksInSlidingWindow.MaxIncrease</a>. Referent: u(t) - u(t - window) of a piecewise linear u, with u(t) = u(0) before the start.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>y</td><td>increase &lt;= upperLimit</td><td><code>Base</code>, t = 4</td><td><code>Base</code>, t = 5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MaxIncrease;
