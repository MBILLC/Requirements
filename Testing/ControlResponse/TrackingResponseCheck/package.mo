within Testing.ControlResponse;
package TrackingResponseCheck "Tests of Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck\">Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck</a>. Referent: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>path and orientation</td><td>value &gt; bound, path error</td><td><code>PathErrorExceeded</code></td><td><code>PathError</code></td></tr>
<tr><td>path and orientation</td><td>value &gt; bound, speed error</td><td><code>SpeedErrorExceeded</code></td><td><code>SpeedError</code></td></tr>
<tr><td>path and orientation</td><td>value &gt; bound, orientation error</td><td><code>OrientationErrorExceeded</code></td><td><code>OrientationError</code></td></tr>
<tr><td>path and orientation</td><td>late by more than lookBack</td><td><code>PathLateBeyondWindow</code></td><td><code>PathLateByWindow</code></td></tr>
<tr><td>path and orientation</td><td>early by more than lookAhead</td><td><code>PathEarlyBeyondWindow</code></td><td><code>PathEarlyByWindow</code></td></tr>
<tr><td>path and orientation</td><td>the reference moved at the judged sample</td><td><code>PathAtLastSample</code></td><td><code>PathAfterEnd</code></td></tr>
<tr><td>path and orientation</td><td>T_path &gt; 0</td><td><code>PathExtra</code></td><td><code>PathExtraNone</code></td></tr>
<tr><td>path and orientation</td><td>within T_path after a detected end</td><td><code>PathExtraAtLastSample</code></td><td><code>PathExtraAfterLast</code></td></tr>
<tr><td>path and orientation</td><td>within T_path after the Boolean phase</td><td><code>PathExtraMovingAtLast</code></td><td><code>PathExtraMovingAfterLast</code></td></tr>
<tr><td>path and orientation</td><td>before the next movement</td><td><code>PathExtraLastBeforeNext</code></td><td><code>PathExtraFirstOfNext</code></td></tr>
<tr><td>path and orientation</td><td>within T_path after the last step</td><td><code>PathExtraStaircase</code></td><td><code>PathExtraStaircaseAfter</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, tracking error</td><td><code>ErrorExceeded</code></td><td><code>ErrorAtBound</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, RMS</td><td><code>RMSExceeded</code></td><td><code>RMS</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, time lag</td><td><code>TimeLagExceeded</code></td><td><code>TimeLag</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, end overshoot</td><td><code>EndOvershootExceeded</code></td><td><code>EndOvershoot</code></td></tr>
<tr><td>window and decision</td><td>value &gt; bound, end settling</td><td><code>EndSettlingExceeded</code></td><td><code>EndSettling</code></td></tr>
<tr><td>window and decision</td><td>decided before the close</td><td><code>SettleTimeNone</code></td><td><code>RMSRecovers</code></td></tr>
<tr><td>window and decision</td><td>settleTime has passed</td><td><code>SettleTimeReached</code></td><td><code>SettleTimeNotReached</code></td></tr>
<tr><td>window and decision</td><td>a judged sample in the movement</td><td><code>SettleTime</code></td><td><code>ShortMovement</code></td></tr>
<tr><td>window and decision</td><td>speed &gt;= speedMin, movement</td><td><code>SpeedAtMinimum</code></td><td><code>NoMovement</code></td></tr>
<tr><td>window and decision</td><td>speed &gt;= speedMin, time lag</td><td><code>TimeLagSlowPartCounts</code></td><td><code>TimeLagSlowPart</code></td></tr>
<tr><td>window and decision</td><td>outside of the band at the close</td><td><code>EndSettlingNever</code></td><td><code>EndSettling</code></td></tr>
<tr><td>window and decision</td><td>closed by the next movement</td><td><code>EndCutShort</code></td><td><code>EndSettlingNever</code></td></tr>
<tr><td>window and decision</td><td>within the detection window</td><td><code>Staircase</code></td><td><code>StaircaseNoWindow</code></td></tr>
<tr><td>window and decision</td><td>another step follows</td><td><code>StaircaseLeavesBetween</code></td><td><code>StaircaseLeavesAfterEnd</code></td></tr>
<tr><td>window and decision</td><td>useMoving</td><td><code>Moving</code></td><td><code>Base</code></td></tr>
<tr><td>window and decision</td><td>computeMargin</td><td><code>Base</code></td><td><code>NoMargin</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TrackingResponseCheck;
