within Testing.SignalAnalysis;
package TriggeredIntegrator "Tests of Requirements.SignalAnalysis.TriggeredIntegrator"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.SignalAnalysis.TriggeredIntegrator\">Requirements.SignalAnalysis.TriggeredIntegrator</a>. Referent: the exact integral of a piecewise constant u since the last rising edge of active; the value is held while active is false.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>der(y)</td><td>active</td><td><code>Base</code>, t = 3</td><td><code>Base</code>, t = 6</td></tr>
<tr><td>reset</td><td>active rises</td><td><code>Base</code>, t = 8</td><td><code>Base</code>, t = 9</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TriggeredIntegrator;
