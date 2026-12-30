within Testing.ChecksInFixedWindow;
package MaxRisingFrequency "Tests of Requirements.ChecksInFixedWindow.MaxRisingFrequency"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.MaxRisingFrequency\">Requirements.ChecksInFixedWindow.MaxRisingFrequency</a>. Referent: 1/(time between the last two rising edges in the phase, one at its first instant included), 0 before the second one.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>initial y</td><td>condition</td><td><code>InitialPhase</code></td><td><code>Base</code></td></tr>
<tr><td>computeFrequency at the start of a phase</td><td>edge(check)</td><td><code>RiseAtStart</code>, t = 1.5</td><td><code>CheckTrueAtStart</code>, t = 3</td></tr>
<tr><td>frequency computed</td><td>computeFrequency</td><td><code>Base</code>, t = 3.5</td><td><code>Base</code>, t = 1.5</td></tr>
<tr><td>y at an edge</td><td>freqHz &lt;= freqHzMax</td><td><code>Base</code>, t = 3.5</td><td><code>Base</code>, t = 4</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MaxRisingFrequency;
