within Testing.TimeLocators;
package AfterFor "Tests of Requirements.TimeLocators.AfterFor"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.TimeLocators.AfterFor\">Requirements.TimeLocators.AfterFor</a>. Referent: the union of [r, r + duration) over the rising edges r of u.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>initial y</td><td>u</td><td><code>InitiallyTrue</code></td><td><code>Base</code></td></tr>
<tr><td>start</td><td>u rises</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 1</td></tr>
<tr><td>end</td><td>startDuration</td><td><code>Base</code>, t = 3.5</td><td><code>Base</code>, t = 1.5</td></tr>
<tr><td>end</td><td>time &gt;= startTime + duration</td><td><code>Base</code>, t = 5 (over)</td><td><code>Retriggered</code>, t = 5 (running)</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end AfterFor;
