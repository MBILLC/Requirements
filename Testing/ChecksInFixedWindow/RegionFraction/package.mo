within Testing.ChecksInFixedWindow;
package RegionFraction "Tests of Requirements.ChecksInFixedWindow.RegionFraction"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow.RegionFraction\">Requirements.ChecksInFixedWindow.RegionFraction</a>. Referent: the weighted share of the places at which the state holds, by hand.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>Conditional output margin</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>y</td><td>condition</td><td><code>BothLimits</code>, t = 1.5</td><td><code>BothLimits</code>, t = 0.5</td></tr>
<tr><td>check</td><td>fraction &gt;= fractionMin</td><td><code>BothLimits</code>, t = 3.5</td><td><code>BothLimits</code>, t = 1.5</td></tr>
<tr><td>check</td><td>fraction &lt;= fractionMax</td><td><code>BothLimits</code>, t = 3.5</td><td><code>BothLimits</code>, t = 5.5</td></tr>
<tr><td>robustness</td><td>fractionMin &gt; 0</td><td><code>LowerLimit</code></td><td><code>Base</code></td></tr>
<tr><td>robustness</td><td>fractionMax &lt; 1</td><td><code>UpperLimit</code></td><td><code>Base</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end RegionFraction;
