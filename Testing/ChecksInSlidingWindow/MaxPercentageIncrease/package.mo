within Testing.ChecksInSlidingWindow;
package MaxPercentageIncrease "Tests of Requirements.ChecksInSlidingWindow.MaxPercentageIncrease"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxPercentageIncrease\">Requirements.ChecksInSlidingWindow.MaxPercentageIncrease</a>. Referent: 100*(u(t) - u(t - window))/|u(t - window)| of a piecewise constant u.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>denominator</td><td>|u(t - window)| &gt; u_small</td><td><code>Base</code></td><td><code>ZeroReference</code></td></tr>
<tr><td>y</td><td>percentageIncrease &lt;= upperPercentageLimit</td><td><code>Base</code>, t = 3</td><td><code>Base</code>, t = 8</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MaxPercentageIncrease;
