within Requirements.LogicalBlocks;
block DelayedRising
  "Output y is true after a duration of a rising input edge and false after a falling input edge"
  input Boolean u "Boolean input" annotation(Dialog);
  parameter SI.Time duration(start=1)
    "Duration after rising edge of u";
  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true, after rising edge of u for given duration"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
protected
  discrete SI.Time startTime "Instant of the last rising edge of u (the start time while u is true initially)";
initial equation
  startTime = time;
equation
  when u then
    // u has a rising edge, duration starts
    startTime = time;
  end when;
  // y is u gated by the elapsed time, not a when-assigned state: at an instant where u falls
  // and the duration runs out together, y is false whatever order the tool handles the two
  // events in (version 0.12.1)
  y = u and time >= startTime + duration;

  annotation (defaultComponentName="delayedRising1",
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
          extent={{-190,90},{190,65}},
          lineColor={95,95,95},
          horizontalAlignment=TextAlignment.Left,
          textString="delay rising"),
        Text(
          extent={{-190,-5},{20,-30}},
          lineColor={95,95,95},
          horizontalAlignment=TextAlignment.Left,
          textString="by"),
        Text(
          extent={{-190,-45},{190,-75}},
          lineColor={0,0,0},
          textString="%duration s")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
condition = <b>DelayedRising</b>(u=..., duration=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Output <b>y</b> = true, after a rising edge of the input <b>u</b> and after u remains true for at least the defined <b>duration</b> .
After a falling edge of u, y = false immediately.
</p>

<p>
y is computed as <code>u and time &gt;= startTime + duration</code>, with <code>startTime</code> the instant of the last rising
edge of u. So y is never true while u is false. In particular, if u is true for exactly <b>duration</b>, y does not become
true: the duration runs out at the instant u falls. Before version 0.12.1, y was assigned in a <code>when</code>/<code>elsewhen</code>
chain, and when u fell at the instant the duration ran out, the result depended on the order in which the tool handled the
two events: in Modelon Impact y became true and stayed true until the next rising edge of u.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.DelayedRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/DelayedRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/DelayedRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "7e297486187f033e5994bc906621a29d2a85c04937bde0dfedd19ff62fe0fe25",
      effects = {
        __CMP_Effect(id = "logical-delayed-rising.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-delayed-rising.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: u has been true without a break for at least the duration",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: duration = 0, 1.5",
            evidence = "report sec 3.7; 3 tests in Testing.LogicalBlocks.DelayedRising")})}));
end DelayedRising;
