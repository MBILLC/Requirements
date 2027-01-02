within Testing.ControlResponse;
package StepResponse "Tests of Requirements.ControlResponse.StepResponse.StepResponse"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">Requirements.ControlResponse.StepResponse.StepResponse</a>. Referent: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent).</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>disturbance</td><td>the reference did not step</td><td><code>DisturbanceWithOffset</code></td><td><code>SetpointStep</code></td></tr>
<tr><td>damping ratio</td><td>nExtrema &gt;= 2</td><td><code>Base</code></td><td><code>OneExtremum</code></td></tr>
<tr><td>damping ratio</td><td>nExtrema == 1</td><td><code>OneExtremum</code></td><td><code>Monotone</code></td></tr>
<tr><td>orientation</td><td>deltaY &gt; 0</td><td><code>Base</code></td><td><code>Negative</code></td></tr>
<tr><td>band</td><td>bandIsFraction</td><td><code>Base</code></td><td><code>Levels</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end StepResponse;
