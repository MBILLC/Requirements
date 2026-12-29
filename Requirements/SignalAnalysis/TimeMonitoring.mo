within Requirements.SignalAnalysis;
block TimeMonitoring
  "Output is the time duration where the Boolean input was true"

  Modelica.Blocks.Interfaces.BooleanInput u "Boolean input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));

  Modelica.Blocks.Interfaces.RealOutput y(quantity="Time", unit="s")
    "Real output signal = duration of input signal u being true"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Logical.Timer timer "Measures the time since u became true" annotation (Placement(transformation(extent={{-10,-10},
            {10,10}})));
equation
  connect(timer.u, u)
    annotation (Line(points={{-12,0},{-120,0}},          color={255,0,255}));
  connect(timer.y, y)
    annotation (Line(points={{11,0},{58,0},{110,0}},        color={0,0,127}));
  annotation (defaultComponentName="timeMon1",Icon(coordinateSystem(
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
          points={{-70,42},{-78,20},{-62,20},{-70,42}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Line(points={{-70,36},{-70,-41}},
          color={135,135,135}),          Polygon(
          points={{84,-34},{62,-26},{62,-42},{84,-34}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Line(points={{-78,-34},{74,-34}},
          color={135,135,135}),        Line(points={{-70,-24},{-34,-24},{-34,
              0},{34,0},{34,-24},{62,-24}},
                                color={255,0,255}),Line(points={{-70,14},{-34,
              14},{34,40},{34,14},{62,14}},        color={0,0,255})}),
                                 Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
duration = <b>TimeMonitoring</b>(u=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Real output <b>y</b> is the duration in seconds, since the input <b>u</b> was true.
</p>

<p>
The block is implemented with
<a href=\"modelica://Modelica.Blocks.Logical.Timer\">Modelica.Blocks.Logical.Timer</a>:
when u becomes true, y starts at zero and increases with slope one (the time elapsed since the
rising edge of u); when u becomes false, y is reset to zero. The output can be compared against a
duration limit, for example to check that a condition does not hold longer than allowed, or be
used with the blocks of
<a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>.
A related block that monitors a Real signal is
<a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.TimeMonitoring\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/TimeMonitoring1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/TimeMonitoring2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "48512a676b20982e289127236fd0265945b8a4c2ad5a4165e9977014f8a1fa45",
      effects = {
        __CMP_Effect(id = "signal-time-monitoring.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-time-monitoring.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the time since the last rising edge of u while u is true, else 0",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.7; 2 tests in Testing.SignalAnalysis.TimeMonitoring")})}));
end TimeMonitoring;
