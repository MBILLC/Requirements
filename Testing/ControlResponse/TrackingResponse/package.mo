within Testing.ControlResponse;
package TrackingResponse "Tests of Requirements.ControlResponse.ReferenceTracking.TrackingResponse"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponse\">Requirements.ControlResponse.ReferenceTracking.TrackingResponse</a>. Referent: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>direction</td><td>the reference rises</td><td><code>Base</code></td><td><code>Negative</code></td></tr>
<tr><td>direction</td><td>the reference has moved</td><td><code>Moving</code></td><td><code>NoDirection</code></td></tr>
<tr><td>phase</td><td>useMoving</td><td><code>Moving</code></td><td><code>Base</code></td></tr>
<tr><td>phase</td><td>within the detection window</td><td><code>Staircase</code></td><td><code>StaircaseNoWindow</code></td></tr>
<tr><td>window</td><td>closed by the next movement</td><td><code>CutShort</code></td><td><code>Base</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TrackingResponse;
