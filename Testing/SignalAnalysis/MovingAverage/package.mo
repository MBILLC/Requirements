within Testing.SignalAnalysis;
package MovingAverage "Tests of Requirements.SignalAnalysis.MovingAverage"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">Requirements.SignalAnalysis.MovingAverage</a>. Referent: the exact average of a piecewise constant u over the last 2 s, with u = u(0) before the start.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>active</td><td><code>AlwaysActive</code>, t = 5.5</td><td><code>Base</code>, t = 5.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MovingAverage;
