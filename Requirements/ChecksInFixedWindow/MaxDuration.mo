within Requirements.ChecksInFixedWindow;
block MaxDuration
  "In every true condition phase, check must be true for at most the defined duration"
  extends Requirements.Interfaces.PartialCheck;
  import Requirements.Types.Property;

  parameter SI.Time durationMax(start=1, min=0)
    "Maximum duration in true condition phase";
  Modelica.Blocks.Interfaces.RealOutput duration(final unit="s")
    "Accumulated time in the current (or last) true condition phase in which check was true"
    annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
protected
  discrete Real actualDuration "Accumulated time in the current true condition phase in which check was true, up to the last falling edge of check";
  discrete Real startTime "Instant at which the current true condition phase or the current true check phase started";
  discrete Boolean startCheck "= true, while condition and check are both true (duration is accumulating)";
initial equation
  actualDuration = 0.0;
  startTime = time;
  startCheck = condition and check;
  y = if not condition then Property.Undefined elseif check and actualDuration >= durationMax then
         Property.Violated else Property.Satisfied;

equation
  duration = actualDuration + (if condition and startCheck then time - startTime else 0);
  robustness = durationMax - duration;

algorithm
  when condition then
     // condition has a rising edge (true condition phase started)
     actualDuration :=0.0;
     startTime :=time;
     startCheck :=check;
     y :=if check and actualDuration >= durationMax then Property.Violated else Property.Satisfied;

  elsewhen condition and check then
     // true condition phase and rising edge of check
     startTime := time;
     startCheck := true;
     if pre(actualDuration) >= durationMax then
        // Maximum duration already used up: exceeded from now on (no crossing of the limit follows)
        y :=Property.Violated;
     end if;

  elsewhen condition and startCheck and pre(actualDuration) + time - pre(startTime) <= durationMax and not check then
     // true condition phase and falling edge of check before the Maximum duration expired;
     startCheck := false;
     actualDuration := pre(actualDuration) + time - pre(startTime);
     y :=Property.Satisfied;

  elsewhen condition and check and pre(actualDuration) + time - pre(startTime) > durationMax then
     // Maximum duration has been exceded before the falling edge of check
      y :=Property.Violated;

   elsewhen condition and not check then
     // true condition phase and falling edge of check
     startCheck :=false;
     actualDuration := pre(actualDuration) + time - pre(startTime);

  elsewhen not condition then
     // condition has a falling edge (true condition phase terminated)
     actualDuration := if startCheck then pre(actualDuration) + time - pre(startTime) else pre(actualDuration);
     y :=if actualDuration <= durationMax then Property.Satisfied else Property.Violated;
  end when;

  annotation (defaultComponentName="maxDuration1",
       Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},
            {200,100}}), graphics={
        Rectangle(
          extent={{-160,60},{20,10}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-160,45},{20,15}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%durationMax s"),
        Line(
          points={{-168,18},{-168,18},{-168,64},{26,64},{26,22},{26,22}},
          color={255,0,0},
          smooth=Smooth.None),
        Line(
          points={{-192,18},{-168,18}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{26,22},{50,22}},
          color={0,0,0},
          smooth=Smooth.None),
        Text(
          extent={{-160,90},{20,65}},
          lineColor={95,95,95},
          textString="<=")}),    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MaxDuration</b>(condition=..., check=..., durationMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the Boolean input <b>check</b> must be true for at most the time span 
defined by parameter <b>durationMax</b>.
Whenever this property is fulfilled, property output y = Satisfied.
If this property is not fulfilled during a true condition phase,
property output y = Violated. This is also the case as soon as check is true while durationMax is already used up;
with durationMax = 0, check must never be true.
If condition=false during initialization, property output y = Undefined (not applicable).
Output y keeps its value, until one of the above conditions occur.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MaxDuration\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>durationMax - duration</code> with output <b>duration</b> the running accumulated duration of the phase</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
During a phase in which the property is still Undecided the margin is provisional (the duration is still accumulating); a consumer takes the worst value over the decided points only.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "d4a00219cca36a30e993f338b8c3592a31901ac3def85a1624b608b20394199d",
      effects = {
        __CMP_Effect(id = "fixed-max-duration.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-max-duration.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants of the phase at which check is true",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: durationMax = 0, 2, 0.6, 1.5; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 10 tests in Testing.ChecksInFixedWindow.MaxDuration")}),
        __CMP_Effect(id = "fixed-max-duration.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-max-duration.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants of the phase at which check is true",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: durationMax = 0, 2, 0.6, 1.5; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 9 tests in Testing.ChecksInFixedWindow.MaxDuration"),
          __CMP_Claim(id = "fixed-max-duration.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.MaxDuration.NoMargin")}),
        __CMP_Effect(id = "fixed-max-duration.duration", provides = {"duration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-max-duration.duration/definition",
            referent = "closed-form",
            statement = "The output duration equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants of the phase at which check is true",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: durationMax = 0, 2, 0.6, 1.5; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 10 tests in Testing.ChecksInFixedWindow.MaxDuration")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end MaxDuration;
