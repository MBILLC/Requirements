within Requirements.SignalAnalysis;
block CrossingMonitoring
  "Output is true for a positive threshold crossing of the input and false for a negative threshold crossing"
  parameter Real threshold = 0 "Threshold to define crossing";

  Modelica.Blocks.Interfaces.RealInput u "Real input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.BooleanOutput y
    "Boolean output signal (= monitoring zero crossing of u)"                                           annotation (Placement(transformation(extent={{100,-10},{120,10}})));
protected
  Boolean b "= true, if u >= threshold";
initial equation
  y = u >= threshold and
      u <= threshold + max(10*Modelica.Constants.eps, abs(threshold)*10*Modelica.Constants.eps);
equation
  b = u >= threshold;
  when b then
     y = true;
  elsewhen not b then
     y = false;
  end when;

  annotation (defaultComponentName="crossingMon1",Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1})), Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Text(
          extent={{-150,150},{150,110}},
          lineColor={175,175,175},
          textString="%name"), Polygon(
          points={{-73,92},{-81,70},{-65,70},{-73,92}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Line(points={{-73,92},{-73,-2}},
          color={135,135,135}),          Line(points={{-82,6},{70,6}},
          color={135,135,135}),          Polygon(
          points={{91,6},{69,14},{69,-2},{91,6}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
                                    Line(
          points={{-71,21},{-49,76},{-21,55},{10,20},{23,73},{43,57},{52,32},{74,
              31}},
          color={135,135,135},
          smooth=Smooth.Bezier),
        Line(points={{-73,18},{-60,18},{-60,80},{-16,80},{-16,18},{17,18},{17,80},
              {45,80},{45,18},{75,18}},       color={255,0,255}),
        Rectangle(
          extent={{-90,-30},{90,-90}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,-47},{90,-77}},
          lineColor={0,0,0},
          textString="%threshold"),      Line(points={{-81,49},{75,49}},
          color={135,135,135},
          pattern=LinePattern.Dot),
        Text(
          extent={{-80,0},{90,-25}},
          lineColor={102,102,102},
          textString="threshold",
          horizontalAlignment=TextAlignment.Left)}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
b = <b>CrossingMonitoring</b>(u=..., threshold = 0).y;
</p></blockquote>

<h4>Description</h4>

<p>
Whenever the Real input <b>u</b> crosses parameter <b>threshold</b> upwards,
output <b>y</b> is set to true, and whenever u crosses threshold downwards,
y is set to false. The default value for the threshold = 0.
</p>

<p>
The block follows the crossings during the simulation. It does not say whether u is above the threshold.
If u is above the threshold at the start, no crossing has happened yet: y = false until u has fallen below
the threshold and crosses it upwards again. If u is exactly at the threshold at the start (up to rounding errors),
this counts as an upward crossing: y = true. To know whether u is above the threshold, use the expression
<code>u &gt;= threshold</code> instead of this block.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.CrossingMonitoring\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/CrossingMonitoring1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/CrossingMonitoring2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "fff1fb7cdfc56460e98994f102df98c3b1a3f7e2ef7c6e537eaf7c22f9d53436",
      effects = {
        __CMP_Effect(id = "signal-crossing-monitoring.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-crossing-monitoring.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the direction of the last crossing during the run. Before the first one the output is false, also for a start above the threshold; a start exactly at the threshold counts as a crossing",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: threshold = 0, -2",
            evidence = "report sec 3.7; 4 tests in Testing.SignalAnalysis.CrossingMonitoring")})},
      limitations = {"follows the crossings during the run, not the state: false for a start above the threshold until the next upward crossing"}));
end CrossingMonitoring;
