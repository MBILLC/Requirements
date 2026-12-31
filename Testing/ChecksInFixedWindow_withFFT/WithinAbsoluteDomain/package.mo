within Testing.ChecksInFixedWindow_withFFT;
package WithinAbsoluteDomain "Tests of Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain</a>. Referent: the signal is a sum of sines at multiples of the frequency resolution, so its line spectrum is exact: 0.3 at 0 Hz, 1 at 2 Hz (2 after t = 2.5 s) and 0.2 at 6 Hz. The buffer holds 100 samples in 0.99 s, so the verdict comes 1 s after the condition rises. The block raises the limit curve by 0.1 %, hence the stated tolerance of 0.002 on the margin.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>computation of the FFT</td><td>evaluation instant reached (useEvaluationTime = true)</td><td><code>EvaluationTime</code>, t = 3.53</td><td><code>EvaluationTime</code>, t = 3.5</td></tr>
<tr><td>computation of the FFT</td><td>time &lt; nextTime (useEvaluationTime = true)</td><td><code>EvaluationTime</code>, t = 3.53</td><td><code>EvaluationTimeNoBuffer</code>, t = 2.5</td></tr>
<tr><td>property</td><td>scaledDistance &gt;= 0</td><td><code>Base</code>, t = 2.5</td><td><code>Base</code>, t = 4.5</td></tr>
<tr><td>computation of the FFT</td><td>terminal() and time &lt; nextTime</td><td><code>EndsWhileFilling</code></td><td><code>Base</code>: the run ends with no buffer open</td></tr>
<tr><td>y</td><td>condition has risen</td><td><code>InitiallyTrue</code>, t = 0.5</td><td><code>Base</code>, t = 0.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end WithinAbsoluteDomain;
