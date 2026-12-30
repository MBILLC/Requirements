within Testing.ChecksInFixedWindow;
package BandRising "Tests of Requirements.ChecksInFixedWindow.BandRising"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.BandRising\">Requirements.ChecksInFixedWindow.BandRising</a>. Referent: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>rising edge at the start</td><td>edge(check)</td><td><code>RiseAtStart</code>, t = 1</td><td><code>CheckTrueAtStart</code>, t = 2</td></tr>
<tr><td>initial y</td><td>condition</td><td><code>InitialPhase</code></td><td><code>Base</code></td></tr>
<tr><td>rising edge counted</td><td>condition</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 0.5 and 7</td></tr>
<tr><td>rising edge counted</td><td>check</td><td><code>Base</code></td><td><code>NoEdge</code></td></tr>
<tr><td>y at the start of a phase</td><td>countRising above its limit</td><td><code>StartExceeds</code>, t = 1</td><td><code>RiseAtStart</code>, t = 1</td></tr>
<tr><td>initial y</td><td>nRisingMin == 0</td><td><code>ZeroInitialPhase</code></td><td><code>InitialPhase</code></td></tr>
<tr><td>y at the start of a phase</td><td>countRising &gt;= nRisingMin</td><td><code>Zero</code></td><td><code>Base</code></td></tr>
<tr><td>y at an edge</td><td>countRising &gt;= nRisingMin</td><td><code>Base</code>, t = 3</td><td><code>Base</code>, t = 2</td></tr>
<tr><td>y at an edge</td><td>countRising &lt;= nRisingMax</td><td><code>Base</code>, t = 4</td><td><code>Exceeded</code>, t = 4</td></tr>
<tr><td>y at the end of the phase</td><td>countRising &gt;= nRisingMin</td><td><code>Base</code>, t = 6</td><td><code>Base</code>, t = 11</td></tr>
<tr><td>y at the end of the phase</td><td>countRising &lt;= nRisingMax</td><td><code>Base</code>, t = 6</td><td><code>Exceeded</code>, t = 6</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end BandRising;
