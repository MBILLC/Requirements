within Testing.LinearAnalysis;
package EigenvalueCheck "Tests of Requirements.LinearAnalysis.EigenvalueCheck"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">Requirements.LinearAnalysis.EigenvalueCheck</a>. Referent: the state matrix is block diagonal with the eigenvalues -1 and -0.5 &plusmn; 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>property of a mode</td><td>RealPart: re &lt; bound</td><td><code>Base</code></td><td><code>RealPartMissed</code></td></tr>
<tr><td>property of a mode</td><td>Damping: zeta &gt;= bound</td><td><code>Damping</code></td><td><code>DampingMissed</code></td></tr>
<tr><td>property of a mode</td><td>FrequencyMin: f &gt;= bound</td><td><code>FrequencyMin</code></td><td><code>FrequencyMinMissed</code></td></tr>
<tr><td>property of a mode</td><td>FrequencyMax: f &lt;= bound</td><td><code>FrequencyMax</code></td><td><code>FrequencyMaxExceeded</code></td></tr>
<tr><td>property of a mode</td><td>TimeConstant: -1/re &lt;= bound</td><td><code>TimeConstant</code></td><td><code>TimeConstantExceeded</code></td></tr>
<tr><td>property of a mode</td><td>TimeConstant: re &lt; 0</td><td><code>TimeConstant</code></td><td><code>NonDecaying</code></td></tr>
<tr><td>property of a mode</td><td>mode checked: f &gt; fBandLo</td><td><code>BandLow</code></td><td><code>EmptyBand</code></td></tr>
<tr><td>property of a mode</td><td>mode checked: f &lt; fBandHi</td><td><code>FrequencyMaxExceeded</code></td><td><code>BandHigh</code></td></tr>
<tr><td>property of a mode</td><td>|re| &lt;= 1/tauSlow</td><td><code>Integrator</code></td><td><code>Damping</code></td></tr>
<tr><td>property of a mode</td><td>|lambda| &gt; 1/tauFast</td><td><code>Parasitic</code></td><td><code>DampingMissed</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end EigenvalueCheck;
