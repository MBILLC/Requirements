within Requirements.SignalAnalysis;
block ApproximateDerivativeWithWindow
  "Output is the finite difference quotient of the input (= approximate derivative)"
  parameter SI.Time dt(min=10*Modelica.Constants.eps)
    "Time difference used for difference quotient";
  Modelica.Blocks.Interfaces.RealInput u
    "Real input signal (shall be differentiated)"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.RealOutput y
    "Approximative derivative of u (computed via finite difference)"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  y = (u - delay(u, dt))/dt;
  annotation (defaultComponentName="approxDer1",Diagram(coordinateSystem(preserveAspectRatio=false,
                                                                extent={{-100,-100},{100,100}}),
                         graphics), Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),           graphics={
        Rectangle(
          extent={{-100,50},{100,-50}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-90,10},{90,-40}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,-30},{90,0}},
          lineColor={0,0,0},
          textString="%dt s"),
        Text(
          extent={{-150,100},{150,60}},
          lineColor={175,175,175},
          textString="%name"),
        Text(
          extent={{-90,35},{90,10}},
          lineColor={95,95,95},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          horizontalAlignment=TextAlignment.Left,
          textString="dt"),
        Text(
          extent={{-90,45},{90,15}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="der")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
der_u = <b>ApproximateDerivativeWithWindow</b>(u=..., dt=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Real output <b>y</b> is the approximate derivative of the input <b>u</b>.
This is achieved by computing a backwards finite difference quotient:
</p>
<blockquote>
<pre>
y = (u - delay(u,dt)) / dt;
</pre>
</blockquote>
<p>
where parameter <b>dt</b> is the time increment for the finite difference
quotient and delay(u,dt) is the input signal u delayed by dt.
The smaller dt, the smaller the appropximation error.
</p>

<p>
Alternatively, derivatives might be computed with the following blocks:
<a href=\"modelica://Requirements.SignalAnalysis.ExactDerivative\">ExactDerivative</a> or
<a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithFilter\">ApproximateDerivativeWithFilter</a>.
If the input signal is from measurements, it is better to utilize
the <a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithFilter\">ApproximateDerivativeWithFilter</a>
block to compute the derivative, since the signal noise in the measurement
is low pass filtered (and therefore this unwanted effect is considerably removed).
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
      semanticHash = "5df5287939bf0ff84d4feecf3b0f220d5fe9da81c4b1638c645328e5371c8321",
      effects = {
        __CMP_Effect(id = "signal-approximate-derivative-with-window.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-approximate-derivative-with-window.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: (u(t) - u(t - dt))/dt of a piecewise linear u. The block anyState gives the tests a continuous state. Without one, Modelon Impact (seen on 2026-12-29) returns the value of delay() late, by up to one output interval, and the tests fail; Dymola and OpenModelica are exact either way. A plant model has states and does not need this",
            tolerance = "1e-4 absolute, checked in every establishing test",
            domain = "as run: dt = 2, 0.5",
            evidence = "report sec 3.7; 2 tests in Testing.SignalAnalysis.ApproximateDerivativeWithWindow")})},
      limitations = {"an approximation of the derivative over dt, not at an instant"}));
end ApproximateDerivativeWithWindow;
