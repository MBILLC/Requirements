within Requirements.SignalAnalysis;
block ExactDerivative
  "Output is the analytic derivative of the input (= exact derivative)"

  Modelica.Blocks.Interfaces.RealInput u "Real input signal" annotation (Placement(transformation(extent={{-90,-20},
            {-50,20}}), iconTransformation(extent={{-90,-20},{-50,20}})));
  Modelica.Blocks.Interfaces.RealOutput y "Derivative of the input signal" annotation (Placement(transformation(extent={{50,-10},
            {70,10}}), iconTransformation(extent={{50,-10},{70,10}})));
equation
  y = der(u);

   annotation (defaultComponentName="der1",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-50,50},{50,-50}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Text(
          extent={{-150,100},{150,60}},
          lineColor={175,175,175},
          textString="%name"),
        Text(
          extent={{-50,15},{50,-15}},
          lineColor={0,0,0},
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          textString="der")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
der_u = <b>ExactDerivative</b>(u=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Real output <b>y</b> is the exact (analytic) derivative of the input <b>u</b>.
This is achieved by using the Modelica operator <b>der</b>(..).
This block will only work, if the tool is able to \"somehow\" determine the
analytic derivative of the input u (for example, either der(u) is computed
already somewhere else, or a tool is able to differentiate u analytically).
If this fails, or if this is not practical, for example with measurement data,
then use the blocks that compute a derivative in an approximate way:
<a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithFilter\">ApproximateDerivativeWithFilter</a> or
<a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithWindow\">ApproximateDerivativeWithWindow</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.Derivatives\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Derivatives1.png\">
</blockquote></p>

<p>
that compares different ways to compute a derivative. Simulation results in:
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Derivatives2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
Note, the approximate derivatives have a large error at the start of the simulation, because
no information about the derivative of the signal is known. For this reason, the
ApproximateDerivativeWithFilter block starts, for example, with steady-state (so zero derivative), and then
needs some time until the approximation of the derivative is fine.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "66dc6165845df146cb17f2348a465ebd308e97f21170daa961e198c3117638ee",
      effects = {
        __CMP_Effect(id = "signal-exact-derivative.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-exact-derivative.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the derivative of sin(2 t) is 2 cos(2 t)",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: u = sin(2*time)",
            evidence = "report sec 3.7; Testing.SignalAnalysis.ExactDerivative.Base")})}));
end ExactDerivative;
