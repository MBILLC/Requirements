within Testing.LinearAnalysis;
package EigenvaluesWithinRegion "Tests of Requirements.LinearAnalysis.EigenvaluesWithinRegion"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">Requirements.LinearAnalysis.EigenvaluesWithinRegion</a>. Referent: the state matrix is block diagonal with the eigenvalues -1 and -0.5 &plusmn; 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand. The region is a rectangle, so the distance to its nearest side is read off.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>property of a mode</td><td>m &gt;= 0</td><td><code>Base</code>; at 0: <code>OnBoundary</code></td><td><code>Outside</code></td></tr>
<tr><td>property of a mode</td><td>k &lt;= n</td><td><code>Outside</code></td><td><code>Parasitic</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end EigenvaluesWithinRegion;
