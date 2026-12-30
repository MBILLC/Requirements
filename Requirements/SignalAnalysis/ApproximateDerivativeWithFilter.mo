within Requirements.SignalAnalysis;
block ApproximateDerivativeWithFilter
  "Output is the filtered derivative of the input (= approximate derivative)"
  parameter SI.Frequency f_cut "Cut-off frequency of filter";
  parameter Integer order=2 "Order of filter";

  Modelica.Blocks.Continuous.Filter filter(
    analogFilter=Modelica.Blocks.Types.AnalogFilter.CriticalDamping,
    order=order,
    f_cut=f_cut) "Critical damping low pass filter of the input"  annotation (Placement(transformation(extent={{-39,-10},{-19,10}})));
  Modelica.Blocks.Interfaces.RealInput u "Real input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  ExactDerivative derExact "Analytic derivative of the filter output"
    annotation (Placement(transformation(extent={{-6,-10},{14,10}})));
  Modelica.Blocks.Interfaces.RealOutput y
    "Real output signal (= approximative derivative of input u)"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  connect(filter.u, u) annotation (Line(
      points={{-41,0},{-120,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(filter.y, derExact.u) annotation (Line(
      points={{-18,0},{-3,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(derExact.y, y) annotation (Line(
      points={{10,0},{110,0}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (defaultComponentName="approxDer1",Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics), Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics={
       Rectangle(
          extent={{-100,100},{101,-100}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-90,45},{90,-5}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,75},{90,50}},
          lineColor={95,95,95},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="f_cut",
          horizontalAlignment=TextAlignment.Left),
        Text(
          extent={{-90,35},{90,5}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="%f_cut Hz"),             Text(
          extent={{-150,110},{150,150}},
          lineColor={175,175,175},
          textString="%name"),
        Rectangle(
          extent={{-90,-39},{90,-89}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,-49},{90,-79}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="%order"),
        Text(
          extent={{-90,-10},{90,-35}},
          lineColor={95,95,95},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          horizontalAlignment=TextAlignment.Left,
          textString="order"),
        Text(
          extent={{-90,95},{90,65}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="der")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
der_u = <b>ApproximateDerivativeWithFilter</b>(u=..., f_cut=..., order=2).y;
</p></blockquote>

<h4>Description</h4>

<p>
Real output <b>y</b> is the approximate derivative of the input <b>u</b>.
This is achieved by first filtering the input with a low pass critical damping
filter and then differentiating the filter output analytically
(with the effect that some combinations of filter states are used as
approximate derivative). This block requires to define two parameters:
<b>f_cut</b> the cut-off frequency of the filter in Hz and
<b>order</b> the order of the filter (default of order=2).
The larger the cut-off frequency, the smaller the approximation error.
On the other hand, if the input signal is from measurements, then the
cut-off frequency should be not too large to remove unwanted signal noise
by the filter. The order of the filter defines the \"steepness\" of the
frequency response and therefore a larger order reduces the effect
of frequencies in the input that are above f_cut.
</p>

<p>
Alternatively, derivatives might be computed with the following blocks:
<a href=\"modelica://Requirements.SignalAnalysis.ExactDerivative\">ExactDerivative</a> or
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
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "f761b20bec83121c1e42a41e68e78d12b3b19688efe2a5598a8c19851c9b74cd",
      effects = {
        __CMP_Effect(id = "signal-approximate-derivative-with-filter.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-approximate-derivative-with-filter.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the closed form of the filtered derivative of a ramp for critical damping, with the -3 dB frequency at f_cut",
            tolerance = "1e-5 absolute, checked in every establishing test",
            domain = "as run: f_cut = 0.5; order = 1, 2",
            evidence = "report sec 3.7; 2 tests in Testing.SignalAnalysis.ApproximateDerivativeWithFilter")})},
      limitations = {"an approximation of the derivative, delayed by the filter"}));
end ApproximateDerivativeWithFilter;
