within Requirements.ControlResponse;
package ReferenceTracking "Blocks to check how well a response follows a moving reference"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Line(points={{-80,-60},{-46,-60},{30,40},{80,40}}, color={175,175,175}, pattern=LinePattern.Dash),
        Line(points={{-80,-60},{-40,-60},{-24,-48},{46,46},{60,48},{70,40},{80,40}}, color={95,95,95}, thickness=0.5)}),
    Documentation(info="<html>
<p>
How well a response follows a moving reference: a setpoint ramp, the speed or position of a servo, or a path in the plane or in space.
</p>
<ul>
<li> <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponse\">TrackingResponse</a>: the running metrics of each movement, sampled; no verdict.</li>
<li> <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck\">TrackingResponseCheck</a>: bounds one metric.</li>
<li> <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.PathDistance\">PathDistance</a>: the distance of a point to the path of its reference, whatever the timing.</li>
<li> <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.OrientationError\">OrientationError</a>: the angle between two frames.</li>
</ul>
<p>
Examples are in <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking\">Examples.Elementary.ReferenceTracking</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ReferenceTracking;
