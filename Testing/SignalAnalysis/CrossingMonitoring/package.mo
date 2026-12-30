within Testing.SignalAnalysis;
package CrossingMonitoring "Tests of Requirements.SignalAnalysis.CrossingMonitoring"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">Requirements.SignalAnalysis.CrossingMonitoring</a>. Referent: the direction of the last crossing during the run. Before the first one the output is false, also for a start above the threshold; a start exactly at the threshold counts as a crossing.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>initial y</td><td>u at the threshold</td><td><code>StartAtThreshold</code></td><td><code>StartAbove</code></td></tr>
<tr><td>y</td><td>crossing upwards</td><td><code>Base</code>, t = 3</td><td><code>Base</code>, t = 1</td></tr>
<tr><td>y</td><td>crossing downwards</td><td><code>Base</code>, t = 5</td><td><code>Base</code>, t = 3.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end CrossingMonitoring;
