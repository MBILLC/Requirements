within Testing.ChecksInSlidingWindow;
package MaxRising "Tests of Requirements.ChecksInSlidingWindow.MaxRising"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRising\">Requirements.ChecksInSlidingWindow.MaxRising</a>. Referent: the number of rising edges of check in (t - window, t].</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>buffer updated</td><td>rising edge</td><td><code>Base</code>, t = 1</td><td><code>NeverRising</code></td></tr>
<tr><td>buffer updated</td><td>oldest edge leaves</td><td><code>Base</code>, t = 5</td><td><code>NeverRising</code></td></tr>
<tr><td>initial count</td><td>check</td><td><code>InitiallyTrue</code></td><td><code>Base</code></td></tr>
<tr><td>y</td><td>nRising &lt;= nRisingMax</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 3</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MaxRising;
