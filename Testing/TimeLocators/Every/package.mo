within Testing.TimeLocators;
package Every "Tests of Requirements.TimeLocators.Every"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.TimeLocators.Every\">Requirements.TimeLocators.Every</a>. Referent: <code>mod(t, interval) &lt; duration</code>: the intervals start at time 0.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>sample</td><td><code>Base</code>, t = 4</td><td><code>Base</code>, t = 3</td></tr>
<tr><td>y</td><td>time &gt;= durationStart + duration</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 1</td></tr>
<tr><td>initial y</td><td>time &lt;= durationStart + duration</td><td><code>StartsInsideDuration</code></td><td><code>StartsAfterDuration</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Every;
