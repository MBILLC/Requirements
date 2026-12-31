within Requirements;
package ControlResponse "Library of blocks to check how well a control loop responds"
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Line(points={{-80,-60},{-46,-60},{-34,0},{-16,54},{6,20},{28,36},{52,30},{80,30}}, color={95,95,95}, thickness=0.5, smooth=Smooth.Bezier),
        Line(points={{-80,30},{80,30}}, color={175,175,175}, pattern=LinePattern.Dash)}),
    Documentation(info="<html>
<p>
Requirements on the response of a control loop. Each sub-package has a block that computes the running metrics of the
response and a check block that bounds one of them and outputs a
<a href=\"modelica://Requirements.Types.Property\">Property</a> and a margin.
</p>
<ul>
<li> <a href=\"modelica://Requirements.ControlResponse.StepResponse\">StepResponse</a>: the response to a step of the setpoint or
     of a disturbance: overshoot, undershoot, rise, delay and settling time, steady-state error, damping and decay ratio.</li>
</ul>
<p>
Examples are in <a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ControlResponse;
