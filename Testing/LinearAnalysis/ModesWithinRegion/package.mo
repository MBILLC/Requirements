within Testing.LinearAnalysis;
package ModesWithinRegion "Tests of Requirements.LinearAnalysis.ModesWithinRegion"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">Requirements.LinearAnalysis.ModesWithinRegion</a>. Referent: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w &plusmn; i w sqrt(1 - zeta^2), w = 2 pi f.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>property of a mode</td><td>damped</td><td><code>Base</code></td><td><code>Undamped</code></td></tr>
<tr><td>property of a mode</td><td>m &gt;= 0</td><td><code>Base</code>; at 0: <code>OnBoundary</code></td><td><code>Outside</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ModesWithinRegion;
