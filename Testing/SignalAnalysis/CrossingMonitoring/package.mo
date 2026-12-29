within Testing.SignalAnalysis;
package CrossingMonitoring "Tests of Requirements.SignalAnalysis.CrossingMonitoring"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">Requirements.SignalAnalysis.CrossingMonitoring</a>. Referent: the side of the threshold after a crossing. The run starts below the threshold: the output for a start above it is not documented, so no test expects one.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>crossing upwards</td><td><code>Base</code>, t = 3</td><td><code>Base</code>, t = 1</td></tr>
<tr><td>y</td><td>crossing downwards</td><td><code>Base</code>, t = 5</td><td><code>Base</code>, t = 3.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end CrossingMonitoring;
