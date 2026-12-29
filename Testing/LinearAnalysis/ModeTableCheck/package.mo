within Testing.LinearAnalysis;
package ModeTableCheck "Tests of Requirements.LinearAnalysis.ModeTableCheck"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">Requirements.LinearAnalysis.ModeTableCheck</a>. Referent: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w &plusmn; i w sqrt(1 - zeta^2), w = 2 pi f.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>known</td><td>damped</td><td><code>Base</code></td><td><code>Undamped</code></td></tr>
<tr><td>known</td><td>metric == FrequencyMin</td><td><code>UndampedFrequency</code></td><td><code>Undamped</code></td></tr>
<tr><td>known</td><td>metric == FrequencyMax</td><td><code>UndampedFrequencyMax</code></td><td><code>Undamped</code></td></tr>
<tr><td>mode checked</td><td>meff &gt;= meffMin</td><td><code>FrequencyMax</code></td><td><code>MassFilter</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ModeTableCheck;
