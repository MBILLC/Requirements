within Requirements.ControlResponse;
package StepResponse "Blocks to check the response to a step"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Line(points={{-80,-60},{-46,-60},{-34,0},{-16,54},{6,20},{28,36},{52,30},{80,30}}, color={95,95,95}, thickness=0.5, smooth=Smooth.Bezier),
        Line(points={{-80,30},{80,30}}, color={175,175,175}, pattern=LinePattern.Dash)}),
    Documentation(info="<html>
<p>
The response of a signal to a step of another one, usually the setpoint or a disturbance.
</p>
<ul>
<li> <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">StepResponse</a>: the running metrics, sampled;
     no verdict.</li>
<li> <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a>: bounds one metric.</li>
</ul>
<p>
Until version 0.26.0 the blocks were <code>SignalAnalysis.StepResponse</code> and
<code>ChecksInFixedWindow.StepResponseCheck</code>. The conversion script of the library renames them in a model.
</p>
<p>
Examples are in <a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end StepResponse;
