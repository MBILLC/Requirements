within Testing.ChecksInFixedWindow;
package WhenChanging "Tests of Requirements.ChecksInFixedWindow.WhenChanging"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.WhenChanging\">Requirements.ChecksInFixedWindow.WhenChanging</a>. Referent: the value of check at the last change of the condition.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>initial band</td><td>rhoLow &lt; 0</td><td><code>BandAtStart</code>, t = 0</td><td><code>LowAtLimit</code>, t = 0</td></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>Conditional output inBand</td><td>useUncertainty</td><td><code>Uncertainty</code></td><td><code>Base</code></td></tr>
<tr><td>band</td><td>useUncertainty</td><td><code>Uncertainty</code></td><td><code>Base</code></td></tr>
<tr><td>rho default</td><td>check</td><td><code>DefaultRho</code></td><td><code>DefaultRho</code></td></tr>
<tr><td>y at a change</td><td>condition rises</td><td><code>Base</code>, t = 1</td><td><code>Base</code>, t = 3</td></tr>
<tr><td>y at a change</td><td>check</td><td><code>Base</code>, t = 1</td><td><code>Base</code>, t = 5</td></tr>
<tr><td>band at the decision</td><td>rhoLow &lt; 0</td><td><code>Uncertainty</code>, t = 3</td><td><code>Uncertainty</code>, t = 9</td></tr>
<tr><td>band at the decision</td><td>rhoHigh &gt;= 0</td><td><code>Uncertainty</code>, t = 5</td><td><code>Uncertainty</code>, t = 7</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end WhenChanging;
