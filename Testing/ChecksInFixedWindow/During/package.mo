within Testing.ChecksInFixedWindow;
package During "Tests of Requirements.ChecksInFixedWindow.During"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.During\">Requirements.ChecksInFixedWindow.During</a>. Referent: the truth table of <code>if condition then check</code>, else Undefined.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>initial band</td><td>rhoLow &lt; 0</td><td><code>BandAtStart</code>, t = 0</td><td><code>LowAtLimit</code>, t = 0</td></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>Conditional output inBand</td><td>useUncertainty</td><td><code>Uncertainty</code></td><td><code>Base</code></td></tr>
<tr><td>band</td><td>useUncertainty</td><td><code>Uncertainty</code></td><td><code>Base</code></td></tr>
<tr><td>rho default</td><td>check</td><td><code>DefaultRho</code></td><td><code>DefaultRho</code></td></tr>
<tr><td>y</td><td>condition</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 0.5</td></tr>
<tr><td>y</td><td>check</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 5</td></tr>
<tr><td>band</td><td>condition</td><td><code>Uncertainty</code>, t = 2.5</td><td><code>Uncertainty</code>, t = 3.2</td></tr>
<tr><td>band</td><td>rhoLow &lt; 0</td><td><code>Uncertainty</code>, t = 2.5</td><td><code>Uncertainty</code>, t = 9</td></tr>
<tr><td>band</td><td>rhoHigh &gt;= 0</td><td><code>Uncertainty</code>, t = 5</td><td><code>Uncertainty</code>, t = 6.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end During;
