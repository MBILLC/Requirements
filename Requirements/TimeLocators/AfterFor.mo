within Requirements.TimeLocators;
block AfterFor
  "Output is true, after rising edge of input for defined duration (flat version)"
  input Boolean u "Boolean input" annotation(Dialog);
  parameter SI.Time duration(start=1)
    "Duration after rising edge of u";
  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true, after rising edge of u for given duration"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
protected
  discrete Boolean startDuration "= true, while the duration after the last rising edge of u is running";
  discrete Real startTime "Instant of the last rising edge of u (or of the end of the duration)";
initial equation
  startDuration = u;
  startTime = time;
  y = u;
equation
  when u then
    // u has a rising edge (duration starts)
    startDuration = true;
    startTime = time;
    y = true;
  elsewhen pre(startDuration) and time >= pre(startTime) + duration then
    // end of duration reached
    startDuration = false;
    startTime = time;
    y = false;
  end when;

  annotation (defaultComponentName="afterFor1",
      Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics),
                      Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics={
        Rectangle(
          extent={{-200,100},{200,-100}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-190,60},{190,5}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{-190,-30},{190,-90}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-200,110},{200,150}},
          lineColor={175,175,175},
          textString="%name"),
        Text(
          extent={{-190,45},{190,15}},
          lineColor={0,0,0},
          textString="%u"),
        Text(
          extent={{-190,90},{20,65}},
          lineColor={95,95,95},
          textString="after (flat)",
          horizontalAlignment=TextAlignment.Left),
        Text(
          extent={{-190,-5},{20,-30}},
          lineColor={95,95,95},
          horizontalAlignment=TextAlignment.Left,
          textString="for"),
        Text(
          extent={{-190,-45},{190,-75}},
          lineColor={0,0,0},
          textString="%duration s")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
condition = <b>AfterFor</b>(u=..., duration=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Output <b>y</b> = true, after a rising edge of the input <b>u</b> for the defined <b>duration</b>
(if a previous duration was not yet completed, it is implicitely canceled by a new rising
edge of u; this has the effect to make the y=true phase longer; see time = 7 s - 9.5 s in the 
example below).
Otherwise, y = false. If u = true at initialization, y = true for the defined duration.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.AfterFor\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterFor1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterFor2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "936757c646d4c513c9473fb2207095f91e920391ce6268db878221dcd87e2e0b",
      effects = {
        __CMP_Effect(id = "locator-after-for.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "locator-after-for.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the union of [r, r + duration) over the rising edges r of u",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: duration = 3, 4, 1.5",
            evidence = "report sec 3.7; 4 tests in Testing.TimeLocators.AfterFor")})}));
end AfterFor;
