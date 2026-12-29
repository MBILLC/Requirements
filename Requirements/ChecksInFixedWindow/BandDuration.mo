within Requirements.ChecksInFixedWindow;
block BandDuration
  "In every true condition phase, check must be true for at least a minimum duration and at most a maximum duration"
  extends Requirements.Interfaces.PartialCheck;
  import Requirements.Types.Property;
  parameter SI.Time durationMin(start=1) "Minimum duration";
  parameter SI.Time durationMax(start=2) "Maximum duration";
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
         Property.Violated elseif actualDuration >= durationMin then
         Property.Satisfied else Property.Undecided;

equation
  duration = actualDuration + (if condition and startCheck then time - startTime else 0);
  robustness = min(duration - durationMin, durationMax - duration);
  assert(durationMax >= durationMin, "durationMax >= durationMin required");

algorithm
  when condition then
     // condition has a rising edge (true condition phase started)
     actualDuration :=0.0;
     startTime :=time;
     startCheck :=check;
     y :=if check and actualDuration >= durationMax then Property.Violated elseif actualDuration >= durationMin then
            Property.Satisfied else Property.Undecided;

  elsewhen condition and check then
     // true condition phase and rising edge of check
     startTime := time;
     startCheck := true;
     if pre(actualDuration) >= durationMax then
        // Maximum duration already used up: exceeded from now on (no crossing of the limit follows)
        y :=Property.Violated;
     end if;

  elsewhen condition and not check then
     // true condition phase and falling edge of check (before the next branches: a limit may be reached at the same instant)
     startCheck :=false;
     actualDuration := pre(actualDuration) + time - pre(startTime);
     y :=if actualDuration < durationMin then Property.Undecided elseif actualDuration <= durationMax then
            Property.Satisfied else Property.Violated;

  elsewhen condition and check and pre(actualDuration) + time - pre(startTime) > durationMax then
     // Maximum duration has been exceeded before the falling edge of check
      y :=Property.Violated;

  elsewhen condition and startCheck and pre(y) == Property.Undecided and
           pre(actualDuration) + time - pre(startTime) >= durationMin then
     // Minimum duration reached (only from Undecided: Violated is kept until the phase ends)
     y :=Property.Satisfied;

  elsewhen not condition then
     // condition has a falling edge (true condition phase terminated)
     actualDuration := if startCheck then pre(actualDuration) + time - pre(startTime) else pre(actualDuration);
     y :=if actualDuration >= durationMin and actualDuration <= durationMax then
            Property.Satisfied else Property.Violated;
  end when;

  annotation (defaultComponentName="bandDuration1",
       Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},
            {200,100}}), graphics={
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
          extent={{-160,90},{-75,65}},
          lineColor={95,95,95},
          textString=">="),
        Rectangle(
          extent={{-160,60},{-75,10}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{-66,60},{19,10}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-160,45},{-75,20}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%durationMin"),
        Text(
          extent={{-65,45},{20,20}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%durationMax"),
        Text(
          extent={{28,46},{60,24}},
          lineColor={95,95,95},
          textString="s"),
        Text(
          extent={{-65,90},{20,65}},
          lineColor={95,95,95},
          textString="<=")}),         Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>BandDuration</b>(condition=..., check=..., durationMin=..., durationMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the Boolean input <b>check</b> must be true at least for the time span defined by  parameter <b>durationMin</b> and for at most the time span 
defined by parameter <b>durationMax</b>.
Whenever this property is fulfilled, property output y = Satisfied.
If this property is not fulfilled during a true condition phase, property output y = Violated.
Once durationMax is exceeded, y stays Violated until the end of this condition phase.
If condition=true and durationMin=0 during initialization, property output y = Satisfied
(Violated, if also durationMax=0 and check=true),
if condition=true and durationMin&gt;0 then y = Undecided, and if condition=false then
y = Undefined (not applicable). Output y keeps its value, until one of the above conditions occur.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.BandDuration\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>min(duration - durationMin, durationMax - duration)</code> with output <b>duration</b> the running accumulated duration of the phase</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
During a phase in which the property is still Undecided the margin is provisional (the duration is still accumulating); a consumer takes the worst value over the decided points only.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "e5c9982eb5d21e1edbc12623dc2c0a087446a49d229daf8df79c9ace2e1fa93e",
      effects = {
        __CMP_Effect(id = "fixed-band-duration.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-band-duration.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants of the phase at which check is true",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: durationMin = 0, 1, 2, 0.4, 0.5; durationMax = 1, 2, 1.5, 1.8, 3.2; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 13 tests in Testing.ChecksInFixedWindow.BandDuration")}),
        __CMP_Effect(id = "fixed-band-duration.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-band-duration.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants of the phase at which check is true",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: durationMin = 0, 1, 2, 0.4, 0.5; durationMax = 1, 2, 1.5, 1.8, 3.2; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 12 tests in Testing.ChecksInFixedWindow.BandDuration"),
          __CMP_Claim(id = "fixed-band-duration.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.BandDuration.NoMargin")}),
        __CMP_Effect(id = "fixed-band-duration.duration", provides = {"duration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-band-duration.duration/definition",
            referent = "closed-form",
            statement = "The output duration equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants of the phase at which check is true",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: durationMin = 0, 1, 2, 0.4, 0.5; durationMax = 1, 2, 1.5, 1.8, 3.2; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 13 tests in Testing.ChecksInFixedWindow.BandDuration")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end BandDuration;
