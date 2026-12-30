within Requirements.TimeLocators;
block Every "Output is true, during every interval for a defined duration"
  parameter SI.Time interval(start=1) "Length of interval"
    annotation (Dialog);
  parameter SI.Time duration(start=0.5)
    "Duration within interval (< interval)";
  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true, during every interval for defined duration"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
protected
  discrete Real durationStart "Start instant of the current interval (or end of the current duration)";
  constant Real startTime = 0 "Start instant of the first interval";
initial equation
  if time >= startTime then
     durationStart = startTime + interval*floor((time-startTime)/interval);
  else
     durationStart = startTime;
  end if;
  y = time >= pre(durationStart) and time < pre(durationStart) + duration;
equation
  assert(0 < duration and duration < interval,
         "Relationship 0 < duration < interval required");

  when sample(startTime, interval) then
     durationStart = time;
     y = true;
  elsewhen time >= pre(durationStart) + duration then
     durationStart = time;
     y = false;
  end when;

  annotation (defaultComponentName="every1",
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
          textString="%interval s"),
        Text(
          extent={{-190,90},{20,65}},
          lineColor={95,95,95},
          horizontalAlignment=TextAlignment.Left,
          textString="every"),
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
condition = <b>Every</b>(interval=..., duration=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Output <b>y</b> = true, after every <b>interval</b> seconds for <b>duration</b> seconds.
Otherwise y = false. The periodic interval starts at time = 0s,
also when the simulation starts at another time: a run that starts within an interval gets the output of that instant.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.Every\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Every1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Every2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "c92ee1852d79e9263c9f797ab54dce3402a6c660a32af247484b01c1eacfe642",
      effects = {
        __CMP_Effect(id = "locator-every.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "locator-every.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: mod(t, interval) < duration: the intervals start at time 0",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: interval = 4; duration = 1.5",
            evidence = "report sec 3.7; 3 tests in Testing.TimeLocators.Every")})}));
end Every;
