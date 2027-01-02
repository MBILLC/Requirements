within Requirements.ControlResponse;
package DisturbanceRejection "Blocks to check how well a loop rejects a disturbance"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Line(points={{-80,30},{-50,30},{-36,-20},{-24,-46},{-8,-20},{10,24},{26,44},{46,36},{80,30}}, color={95,95,95}, thickness=0.5, smooth=Smooth.Bezier),
        Line(points={{-80,30},{80,30}}, color={175,175,175}, pattern=LinePattern.Dash)}),
    Documentation(info="<html>
<p>
The deviation of a controlled variable from its reference after a disturbance: a step of a disturbance signal, or an event given
by a Boolean.
</p>
<ul>
<li> <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse\">DisturbanceResponse</a>: the running metrics, sampled; no verdict.</li>
<li> <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">DisturbanceResponseCheck</a>: bounds one metric.</li>
</ul>
<p>
A loop with a good response to its setpoint can reject a disturbance badly: if the controller cancels a slow pole of the plant, the
setpoint response does not show that pole, but the response to a load at the plant input does. State both requirements.
</p>
<p>
Examples are in <a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection\">Examples.Elementary.DisturbanceRejection</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end DisturbanceRejection;
