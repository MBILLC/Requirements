within Requirements.SignalAnalysis;
block TriggeredIntegrator
  "Output is the integral over the input, as long as the Boolean input active is true (for a rising edge of active the integrator state is reset to 0)"

  Modelica.Blocks.Interfaces.RealInput u "Input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.RealOutput y
    "Output signal = if active then integral over input"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.BooleanInput active
    "Boolean input defining when integral shall be computed)" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-70})));
initial equation
  y = 0;
equation
  der(y) = if active then u else 0;

  when active then
     reinit(y,0);
  end when;
  annotation (defaultComponentName="integrator1",Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics={
        Rectangle(
          extent={{-100,50},{100,-50}},
          lineColor={0,0,0},
          lineThickness=5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Text(
          extent={{-150,100},{150,60}},
          lineColor={175,175,175},
          textString="%name"), Polygon(
          points={{-70,36},{-78,14},{-62,14},{-70,36}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Line(points={{-70,36},{-70,-36}},
          color={135,135,135}),          Polygon(
          points={{84,-28},{62,-20},{62,-36},{84,-28}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Line(points={{-78,-28},{74,-28}},
          color={135,135,135}),
        Polygon(
          points={{-47,-28},{-47,17},{-44,22},{-39,28},{-35,31},{-35,-28},{-47,-28}},
          lineColor={135,135,135},
          fillColor={255,255,255},
          fillPattern=FillPattern.Backward),
        Polygon(
          points={{-5,-28},{-5,29},{0.5,26},{6,22},{10,19},{15,17},{18,16},{21,16},
              {24,17.5},{27,19.5},{28.5,21},{30,22.5},{32,23.5},{32,-28},{-5,-28}},
          lineColor={135,135,135},
          fillColor={255,255,255},
          fillPattern=FillPattern.Backward),
                                    Line(
          points={{-57,2},{-35,36},{-7,32},{19,12},{33,26},{59,32},{67,22},{67,20}},
          color={135,135,135},
          smooth=Smooth.Bezier)}),
                                 Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
integral_u = <b>TriggeredIntegrator</b>(u=..., active=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Real output <b>y</b> is the integral over the input <b>u</b>, that is y = integral(u*dt) whenever
the Boolean input <b>active</b> = true. Output y is initialized to zero.
When active has a rising edge, output y is re-initialized to zero.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.Integrator\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Integrator1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Integrator2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "bb80b7460a009a22da67cf4d53744f3d838e21f3ae076066eefbce7be28bfd03",
      effects = {
        __CMP_Effect(id = "signal-triggered-integrator.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-triggered-integrator.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the exact integral of a piecewise constant u since the last rising edge of active; the value is held while active is false",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.7; 2 tests in Testing.SignalAnalysis.TriggeredIntegrator")})}));
end TriggeredIntegrator;
