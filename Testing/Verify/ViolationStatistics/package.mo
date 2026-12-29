within Testing.Verify;
package ViolationStatistics "Tests of Requirements.Verify.ViolationStatistics"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Requirements.Verify.ViolationStatistics</a>. Referent: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>new episode</td><td>time - tEpisodeEnd &lt;= mergeGap</td><td><code>MergeGap</code></td><td><code>Base</code></td></tr>
<tr><td>episode counted</td><td>duration &gt;= minDuration</td><td><code>Base</code></td><td><code>MinDuration</code></td></tr>
<tr><td>duration of the episode</td><td>violated</td><td><code>RunningViolation</code></td><td><code>Base</code></td></tr>
<tr><td>worst margin</td><td>decided</td><td><code>Base</code></td><td><code>Base</code></td></tr>
<tr><td>Conditional input margin</td><td>useMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
<tr><td>method</td><td>method == Continuous</td><td><code>Base</code></td><td><code>Ratchet</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ViolationStatistics;
