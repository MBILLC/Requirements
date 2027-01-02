within Testing.ControlResponse;
package StepResponseCheck "Tests of Requirements.ControlResponse.StepResponse.StepResponseCheck"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">Requirements.ControlResponse.StepResponse.StepResponseCheck</a>. Referent: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>early decision</td><td>metric Overshoot: rho &lt; 0</td><td><code>OvershootExceeded</code></td><td><code>Base</code></td></tr>
<tr><td>early decision</td><td>metric Undershoot: rho &lt; 0</td><td><code>UndershootExceeded</code></td><td><code>Undershoot</code></td></tr>
<tr><td>early decision</td><td>metric RiseTime: tl2 &gt;= 0</td><td><code>RiseTime</code></td><td><code>RiseTimeExceeded</code></td></tr>
<tr><td>early decision</td><td>metric RiseTime: rho &lt; 0</td><td><code>RiseTimeExceeded</code></td><td><code>RiseTime</code></td></tr>
<tr><td>window and base</td><td>rise time: tLevel1 &gt;= 0</td><td><code>RiseTime</code></td><td><code>RiseTimeAfterDeadTime</code></td></tr>
<tr><td>early decision</td><td>metric DelayTime: th &gt;= 0</td><td><code>DelayTime</code></td><td><code>DelayTimeExceeded</code></td></tr>
<tr><td>early decision</td><td>metric DelayTime: rho &lt; 0</td><td><code>DelayTimeExceeded</code></td><td><code>DelayTime</code></td></tr>
<tr><td>early decision</td><td>metric SettlingTime: time &gt; ts + bound and not inBand</td><td><code>SettlingTimeExceeded</code></td><td><code>SettlingTime</code></td></tr>
<tr><td>early decision</td><td>metric DampingRatio: neClosed &gt;= 2 and zeta &lt; bound</td><td><code>DampingRatioMissed</code></td><td><code>DampingRatio</code></td></tr>
<tr><td>early decision</td><td>metric DecayRatio: neClosed &gt;= 3</td><td><code>DecayRatioEarly</code></td><td><code>DecayRatioExceeded</code></td></tr>
<tr><td>early decision</td><td>metric DecayRatio: decay &gt; bound</td><td><code>DecayRatioEarly</code></td><td><code>DecayRatio</code></td></tr>
<tr><td>window and base</td><td>boundIsPercent</td><td><code>SteadyStateError</code></td><td><code>SteadyStateErrorAbsolute</code></td></tr>
<tr><td>window and base</td><td>no base</td><td><code>Disturbance</code></td><td><code>Base</code></td></tr>
<tr><td>window and base</td><td>time metric: no base</td><td><code>BaseLostFirst</code></td><td><code>SetpointStepTimes</code></td></tr>
<tr><td>window and base</td><td>time metric: disturbance</td><td><code>PushedAwayLittle</code></td><td><code>SetpointStepTimes</code></td></tr>
<tr><td>window and base</td><td>decided before the base is lost</td><td><code>BaseLostLater</code></td><td><code>BaseLostFirst</code></td></tr>
<tr><td>window and base</td><td>T_window &gt; 0</td><td><code>Base</code></td><td><code>ClosedByNextStep</code></td></tr>
<tr><td>window and base</td><td>closed by a step</td><td><code>NextStepBeforeWindowEnds</code></td><td><code>Base</code></td></tr>
<tr><td>window and base</td><td>|change of r| &gt;= threshold</td><td><code>AtThreshold</code></td><td><code>BelowThreshold</code></td></tr>
<tr><td>window and base</td><td>bandIsFraction</td><td><code>SettlingTime</code></td><td><code>SettlingBandAbsolute</code></td></tr>
<tr><td>window and base</td><td>target == Reference</td><td><code>DisturbanceAbsolute</code></td><td><code>Base</code></td></tr>
<tr><td>window and base</td><td>yRef stepped with r</td><td><code>SetpointStepWithReference</code></td><td><code>DisturbanceWithOffset</code></td></tr>
<tr><td>window and base</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end StepResponseCheck;
