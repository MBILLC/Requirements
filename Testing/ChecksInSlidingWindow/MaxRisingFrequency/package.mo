within Testing.ChecksInSlidingWindow;
package MaxRisingFrequency "Tests of Requirements.ChecksInSlidingWindow.MaxRisingFrequency"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRisingFrequency\">Requirements.ChecksInSlidingWindow.MaxRisingFrequency</a>. Referent: (n - 1)/window with n the number of rising edges in (t - window, t], 0 for n &lt; 2.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>buffer updated</td><td>rising edge</td><td><code>Base</code>, t = 1</td><td><code>NeverRising</code></td></tr>
<tr><td>buffer updated</td><td>oldest edge leaves</td><td><code>Base</code>, t = 5</td><td><code>NeverRising</code></td></tr>
<tr><td>initial count</td><td>check</td><td><code>InitiallyTrue</code></td><td><code>Base</code></td></tr>
<tr><td>mean frequency</td><td>nRising &gt; 1</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 1</td></tr>
<tr><td>y</td><td>freqHzMean &lt;= freqHzMeanMax</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 3</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MaxRisingFrequency;
