within Testing.ChecksInSlidingWindow;
package BandDuration "Tests of Requirements.ChecksInSlidingWindow.BandDuration"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandDuration\">Requirements.ChecksInSlidingWindow.BandDuration</a>. Referent: the length of the set of instants in [t - window, t] at which check is true, its longest interval.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>oldest true phase</td><td>starts inside the window</td><td><code>Base</code>, t = 4.5</td><td><code>Base</code>, t = 5.5</td></tr>
<tr><td>newest value</td><td>check</td><td><code>Base</code>, t = 5.5</td><td><code>Base</code>, t = 9</td></tr>
<tr><td>value before the first change</td><td>check</td><td><code>InitiallyTrue</code></td><td><code>Base</code></td></tr>
<tr><td>y</td><td>maxDuration &gt;= lowerLimit</td><td><code>Base</code>, t = 8</td><td><code>Base</code>, t = 13</td></tr>
<tr><td>y</td><td>first</td><td><code>NeverTrue</code>, t = 3</td><td><code>NeverTrue</code>, t = 5</td></tr>
<tr><td>y</td><td>maxDuration &lt;= upperLimit</td><td><code>Base</code>, t = 4</td><td><code>Base</code>, t = 8.3</td></tr>
<tr><td>y</td><td>maxDuration exactly at lowerLimit</td><td><code>AtLowerLimit</code>, t = 3</td><td><code>Base</code></td></tr>
<tr><td>y</td><td>maxDuration exactly at upperLimit</td><td><code>AtUpperLimit</code>, t = 3</td><td><code>Base</code></td></tr>
<tr><td>Undecided in the first window</td><td>maxDuration &lt;= upperLimit</td><td><code>NeverTrue</code>, t = 3</td><td><code>ExceededInFirstWindow</code>, t = 3.8</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end BandDuration;
