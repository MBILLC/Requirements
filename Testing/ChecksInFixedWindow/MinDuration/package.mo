within Testing.ChecksInFixedWindow;
package MinDuration "Tests of Requirements.ChecksInFixedWindow.MinDuration"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.MinDuration\">Requirements.ChecksInFixedWindow.MinDuration</a>. Referent: the length of the set of instants of the phase at which check is true.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>initial y</td><td>condition</td><td><code>InitialPhase</code></td><td><code>Base</code></td></tr>
<tr><td>initial y</td><td>actualDuration &gt;= durationMin</td><td><code>ZeroMinimumInitialPhase</code></td><td><code>InitialPhase</code></td></tr>
<tr><td>startCheck at the start of a phase</td><td>check</td><td><code>InitialCheckOnly</code></td><td><code>Base</code></td></tr>
<tr><td>y at the start of a phase</td><td>actualDuration &gt;= durationMin</td><td><code>ZeroMinimum</code></td><td><code>Base</code></td></tr>
<tr><td>minimum reached</td><td>startCheck</td><td><code>Base</code></td><td><code>NeverTrue</code></td></tr>
<tr><td>minimum reached</td><td>duration &gt;= durationMin</td><td><code>Base</code>, first phase</td><td><code>Base</code>, second phase</td></tr>
<tr><td>actualDuration at the end of the phase</td><td>startCheck</td><td><code>CheckOverlapsEnd</code></td><td><code>Base</code></td></tr>
<tr><td>y at the end of the phase</td><td>actualDuration &gt;= durationMin</td><td><code>Base</code>, t = 6</td><td><code>Base</code>, t = 11</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MinDuration;
