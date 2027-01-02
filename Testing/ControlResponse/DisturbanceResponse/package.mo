within Testing.ControlResponse;
package DisturbanceResponse "Tests of Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse\">Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse</a>. Referent: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>side of the return</td><td>first excursion below the reference</td><td><code>Base</code></td><td><code>Negative</code></td></tr>
<tr><td>side of the return</td><td>an excursion was seen</td><td><code>Base</code></td><td><code>InBand</code></td></tr>
<tr><td>start</td><td>outside of the band before the disturbance</td><td><code>OutsideAtStart</code></td><td><code>Base</code></td></tr>
<tr><td>window</td><td>closed by the next disturbance</td><td><code>CutShort</code></td><td><code>Base</code></td></tr>
<tr><td>trigger</td><td>useEvent</td><td><code>Event</code></td><td><code>Base</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end DisturbanceResponse;
