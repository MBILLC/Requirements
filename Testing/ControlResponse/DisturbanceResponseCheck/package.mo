within Testing.ControlResponse;
package DisturbanceResponseCheck "Tests of Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck</a>. Referent: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>window and decision</td><td>value &gt; bound, peak</td><td><code>PeakExceeded</code></td><td><code>Base</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, recovery</td><td><code>RecoveryTimeExceeded</code></td><td><code>RecoveryTime</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, return</td><td><code>ReturnOvershootExceeded</code></td><td><code>ReturnOvershoot</code></td></tr>
<tr><td>window and decision</td><td>decided before the close</td><td><code>PeakExceeded</code></td><td><code>ResidualDeviationExceeded</code></td></tr>
<tr><td>window and decision</td><td>outside of the band at the close</td><td><code>RecoveryNever</code></td><td><code>RecoveryTime</code></td></tr>
<tr><td>window and decision</td><td>closed by the next disturbance</td><td><code>CutShort</code></td><td><code>RecoveryTime</code></td></tr>
<tr><td>window and decision</td><td>metric == RecoveryTime</td><td><code>CutShort</code></td><td><code>CutShortPeak</code></td></tr>
<tr><td>window and decision</td><td>|change of d| &gt;= threshold</td><td><code>AtThreshold</code></td><td><code>BelowThreshold</code></td></tr>
<tr><td>window and decision</td><td>useEvent</td><td><code>Event</code></td><td><code>Base</code></td></tr>
<tr><td>window and decision</td><td>outside at the start</td><td><code>OutsideAtStart</code></td><td><code>Base</code></td></tr>
<tr><td>window and decision</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end DisturbanceResponseCheck;
