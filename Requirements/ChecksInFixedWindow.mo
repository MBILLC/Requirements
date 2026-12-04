within Requirements;
package ChecksInFixedWindow
  "Library of check blocks (if the condition input is true, a property must hold)"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  block During "In every true condition phase, check must be true"
    extends Requirements.Interfaces.PartialCheck;
    extends Requirements.Interfaces.PartialUncertaintyBand;
    import Requirements.Types.Property;
    input Real rho = if check then 1 else -1
      "Signed distance of check to its limit in the quantity's unit, >= 0 exactly when check is true (u - limit for check = u > limit); the default +-1 is uninformative"
      annotation(Dialog(tab="Margin"));

  equation
     y = if condition then
          (if check then Property.Satisfied else Property.Violated) else Property.Undefined;
     robustness = rho;
     band = useUncertainty and condition and rhoLow < 0 and rhoHigh >= 0;
    annotation (defaultComponentName="during1",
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
            smooth=Smooth.None)}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>During</b>(condition=..., check=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the Boolean input <b>check</b> must be true.
During a true condition phase, property output <b>y</b> = Satisfied if check = true,
and Violated if check = false.
During a false condition phase, property output y = Undefined (the check is not applicable).
</p>


<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Uncertainty band</h4>
<p>
With <b>useUncertainty</b> = true (version 0.19.0), inputs <b>rhoLow</b> and <b>rhoHigh</b> are rho at the
pessimistic and the optimistic end of the checked value's uncertainty interval, and output <b>inBand</b> is true
while the condition is true and rhoLow &lt; 0 &le; rhoHigh: the verdict could flip inside the interval. y and
margin are unchanged. See <a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>
and the examples in <a href=\"modelica://Requirements.Examples.Uncertainty\">Examples.Uncertainty</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.During\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/During1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/During2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em>the input <b>rho</b> (the caller writes it from the check's expression, u &minus; limit for check = u &gt; limit; the default &plusmn;1 carries the sign only)</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
  end During;

  block MinDuration
    "In every true condition phase, check must be true for at least the defined duration"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    parameter SI.Time durationMin(start=1, min=0)
      "Minimum duration in true condition phase";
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
    y = if not condition then Property.Undefined elseif actualDuration >= durationMin then
           Property.Satisfied else Property.Undecided;

  equation
    duration = actualDuration + (if condition and startCheck then time - startTime else 0);
    robustness = duration - durationMin;

  algorithm
    when condition then
       // condition has a rising edge (true condition phase started)
       actualDuration :=0.0;
       startTime :=time;
       startCheck :=check;
       y :=if actualDuration >= durationMin then Property.Satisfied else Property.Undecided;

    elsewhen condition and check then
       // true condition phase and rising edge of check
       startTime :=time;
       startCheck :=true;

    elsewhen condition and startCheck and
             pre(actualDuration) + time - pre(startTime) >= durationMin then
       // Minimum duration reached
       y :=Property.Satisfied;

    elsewhen condition and not check then
       // true condition phase and falling edge of check
       startCheck := false;
       actualDuration := pre(actualDuration) + time - pre(startTime);

    elsewhen not condition then
       // condition has a falling edge (true condition phase terminated)
       actualDuration := if startCheck then pre(actualDuration) + time - pre(startTime) else pre(actualDuration);
       y :=if actualDuration >= durationMin then Property.Satisfied else Property.Violated;
    end when;

    annotation (defaultComponentName="minDuration1",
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
            textString="%durationMin s"),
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
            textString=">=")}),    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MinDuration</b>(condition=..., check=..., durationMin=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the Boolean input <b>check</b> must be true for at least the time span 
defined by parameter <b>durationMin</b>.
Whenever this property is fulfilled, property output y = Satisfied.
If this property is not fulfilled at the end of a true condition phase,
property output y = Violated. 
At initialization with condition = false, property output y = Undefined (the check is
not applicable before the first true condition phase); when entering a true condition phase,
property output y = Undecided.
Output y keeps its value, until one of the above conditions occur.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MinDuration\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>duration - durationMin</code> with output <b>duration</b> the running accumulated duration of the phase</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
During a phase in which the property is still Undecided the margin is provisional (the duration is still accumulating); a consumer takes the worst value over the decided points only.</p>
</html>"));
  end MinDuration;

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
    y = if condition then Property.Satisfied else Property.Undefined;

  equation
    duration = actualDuration + (if condition and startCheck then time - startTime else 0);
    robustness = durationMax - duration;

  algorithm
    when condition then
       // condition has a rising edge (true condition phase started)
       actualDuration :=0.0;
       startTime :=time;
       startCheck :=check;
       y :=Property.Satisfied;

    elsewhen condition and check then
       // true condition phase and rising edge of check
       startTime := time;
       startCheck := true;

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
property output y = Violated. 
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
</html>"));
  end MaxDuration;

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
    y = if not condition then Property.Undefined elseif actualDuration >= durationMin then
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
       y :=if actualDuration >= durationMin then Property.Satisfied else Property.Undecided;

    elsewhen condition and check then
       // true condition phase and rising edge of check
       startTime := time;
       startCheck := true;

    elsewhen condition and startCheck and
             pre(actualDuration) + time - pre(startTime) >= durationMin then
       // Minimum duration reached
       y :=Property.Satisfied;

    elsewhen condition and check and pre(actualDuration) + time - pre(startTime) > durationMax then
       // Maximum duration has been exceeded before the falling edge of check
        y :=Property.Violated;

     elsewhen condition and not check then
       // true condition phase and falling edge of check
       startCheck :=false;
       actualDuration := pre(actualDuration) + time - pre(startTime);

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
If condition=true and durationMin=0 during initialization, property output y = Satisfied,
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
</html>"));
  end BandDuration;

  block NoRising
    "In every true condition phase, no rising edge of check is allowed"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    Modelica.Blocks.Interfaces.IntegerOutput countRising
      "Number of check rising edges in the current (or last) true condition phase"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
  initial equation
    countRising = 0;
    y = if condition then Property.Undecided else Property.Undefined;
  equation
    when condition then
       countRising = 0;
       y = Property.Undecided;
    elsewhen condition and check then
       countRising = pre(countRising) + 1;
       y = Property.Violated;
    elsewhen not condition then
       countRising = pre(countRising);
       y = if pre(y) == Property.Violated then Property.Violated else Property.Satisfied;
    end when;
    robustness = -countRising;

    annotation (defaultComponentName="noRising1",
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
            extent={{-162,52},{18,27}},
            lineColor={95,95,95},
            textString="#edges == 0")}),
                                       Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>NoRising</b>(condition=..., check=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the Boolean input <b>check</b> must not have any rising edges. 
Property output <b>y</b> is initialized to Undefined (not applicable) if condition=false, and to Undecided if condition=true.
When condition becomes true (so entering a duration), property output y = Undecided 
until either check has a rising edge in this duration, then y = Violated,
or the condition becomes false without any rising edge of check,
then y = Satisfied.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.NoRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/NoRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/NoRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>-countRising</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
  end NoRising;

  block FixedRising
    "In every true condition phase, a defined number of check rising edges must occur"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    parameter Integer nRising(min=0)=1 "Number of required check rising edges";
    Modelica.Blocks.Interfaces.IntegerOutput countRising
      "Number of check rising edges in the current (or last) true condition phase"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
  initial equation
    countRising = 0;
    y = if not condition then Property.Undefined elseif nRising == 0 then Property.Satisfied else Property.Undecided;
  equation
    when condition then
       countRising = 0;
       y = if countRising == nRising then Property.Satisfied else
           (if countRising < nRising then Property.Undecided else Property.Violated);
    elsewhen condition and check then
       countRising = pre(countRising) + 1;
       y = if countRising == nRising then Property.Satisfied else
           (if countRising < nRising then Property.Undecided else Property.Violated);
    elsewhen not condition then
       countRising = pre(countRising);
       y = if countRising == nRising then Property.Satisfied else Property.Violated;
    end when;
    robustness = -abs(countRising - nRising);

    annotation (defaultComponentName="fixedRising1",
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
            textString="%nRising"),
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
            textString="#edges ==")}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>FixedRising</b>(condition=..., check=..., nRising=1).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
a number of <b>nRising</b> edges of the Boolean input <b>check</b> 
must occur. The default for nRising=1 (so exactly one rising edge).
Property output <b>y</b> is initialized to Undefined (not applicable) if condition=false, and to Undecided if condition=true.
When condition becomes true (so entering a duration), property output y = Undecided,
as long as the number of rising edges &lt; nRising. If condition is true and
the number of rising edges == nRising, output y = Satisfied. If 
the number of rising edges &gt; nRising or the number of rising
edges &ne; nRising at the end of a true condition phase, 
y = Violated.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.FixedRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/FixedRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/FixedRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>-abs(countRising - nRising)</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
The margin of an exact count is 0 when satisfied and negative otherwise: it carries the sign, not headroom.</p>
</html>"));
  end FixedRising;

  block MinRising
    "In every true condition phase, a minimum number of check rising edges must occur"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    parameter Integer nRisingMin(min=0)=1
      "Minimum number of check rising edges";
    Modelica.Blocks.Interfaces.IntegerOutput countRising
      "Number of check rising edges in the current (or last) true condition phase"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
  initial equation
    countRising = 0;
    y = if not condition then Property.Undefined elseif nRisingMin == 0 then Property.Satisfied else Property.Undecided;
  equation
    when condition then
       countRising = 0;
       y = if countRising >= nRisingMin then Property.Satisfied else Property.Undecided;
    elsewhen condition and check then
       countRising = pre(countRising) + 1;
       y = if countRising >= nRisingMin then Property.Satisfied else Property.Undecided;
    elsewhen not condition then
       countRising = pre(countRising);
       y = if countRising >= nRisingMin then Property.Satisfied else Property.Violated;
    end when;
    robustness = countRising - nRisingMin;

    annotation (defaultComponentName="minRising1",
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
            textString="%nRisingMin"),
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
            textString="#edges >=")}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MinRising</b>(condition=..., check=..., nRisingMin=1).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
a minimum number of <b>nRisingMin</b> edges of the Boolean input <b>check</b> 
must occur. The default for nRisingMin=1 (so at least one rising edge).
Property output <b>y</b> is initialized to Undefined (not applicable) if condition=false, and to Undecided if condition=true.
When condition becomes true (so entering a duration), property output y = Undecided,
as long as the number of rising edges &lt; nRisingMin. If condition is true and
the number of rising edges &ge; nRisingMin, output y = Satisfied. If at the end
of a true condition phase the number of rising edges in this phase &lt; nRisingMin,
y = Violated.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MinRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>countRising - nRisingMin</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
  end MinRising;

  block MaxRising
    "In every true condition phase, the number of check rising edges must be bounded"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    parameter Integer nRisingMax(min=0)=1
      "Maximum number of check rising edges";
    Modelica.Blocks.Interfaces.IntegerOutput countRising
      "Number of check rising edges in the current (or last) true condition phase"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
  initial equation
    countRising = 0;
    y = if condition then Property.Satisfied else Property.Undefined;
  equation
    when condition then
       countRising = 0;
       y = Property.Satisfied;
    elsewhen condition and check then
       countRising = pre(countRising) + 1;
       y = if countRising <= nRisingMax then Property.Satisfied else Property.Violated;
    elsewhen not condition then
       countRising = 0;
       y = Property.Undefined;
    end when;
    robustness = nRisingMax - countRising;

    annotation (defaultComponentName="maxRising1",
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
            textString="%nRisingMax"),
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
            textString="#edges <=")}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MaxRising</b>(condition=..., check=..., nRisingMax=1).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the number of rising edges of the Boolean input <b>check</b> is not allowed to exceed
parameter <b>nRisingMax</b>. The default for nRisingMax=1 (so at most one rising edge).
Property output <b>y</b> is initialized to Undefined (not applicable) if condition=false,
and is initialized to Satisfied if condition=true.
When condition becomes true (so entering a duration), property output y = Satisfied,
as long as the number of rising edges &le; nRisingMax. If condition is true and
the number of rising edges &gt; nRisingMax, output y = Violated.
If condition is false, output y = Undefined.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MaxRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>nRisingMax - countRising</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
  end MaxRising;

  block BandRising
    "In every true condition phase, a minimum number of check rising edges must occur and the number of check rising edges is bounded"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    parameter Integer nRisingMin(min=0)=1
      "Minimum number of check rising edges";
    parameter Integer nRisingMax(min=0)=2
      "Maximum number of check rising edges";
    Modelica.Blocks.Interfaces.IntegerOutput countRising
      "Number of check rising edges in the current (or last) true condition phase"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
  initial equation
    countRising = 0;
    y = if not condition then Property.Undefined elseif nRisingMin==0 and nRisingMax>=0 then Property.Satisfied else Property.Undecided;
  equation
    assert(nRisingMin <= nRisingMax, "nRisingMin > nRisingMax");
    when condition then
       countRising = 0;
       y = if countRising >= nRisingMin and countRising <= nRisingMax then Property.Satisfied else Property.Undecided;
    elsewhen condition and check then
       countRising = pre(countRising) + 1;
       y = if countRising >= nRisingMin and countRising <= nRisingMax then Property.Satisfied elseif countRising > nRisingMax then Property.Violated else Property.Undecided;
    elsewhen not condition then
       countRising = pre(countRising);
       y = if countRising >= nRisingMin and countRising <= nRisingMax then Property.Satisfied else Property.Violated;
    end when;
    robustness = min(countRising - nRisingMin, nRisingMax - countRising);

    annotation (defaultComponentName="minRising1",
         Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{
              200,100}}),  graphics={
          Rectangle(
            extent={{-160,60},{-75,10}},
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
            textString="%nRisingMin"),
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
            extent={{-162,90},{18,65}},
            lineColor={95,95,95},
            textString="<= #edges <="),
          Rectangle(
            extent={{-66,60},{19,10}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-65,45},{20,20}},
            lineColor={0,0,0},
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid,
            textString="%nRisingMax")}),
                                    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>BandRising</b>(condition=..., check=..., nRisingMin=1, nRisingMax=2).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
a minimum number of <b>nRisingMin</b> edges of the Boolean input <b>check</b> 
must occur and a maximum number of <b>nRisingMax</b> edges is allowed. The default for nRisingMin=1 (so at least one rising edge), whereas
the default for nRisingMax=2 (so at most two rising edges). If condition = true and
nRisingMin = 0, then Property output <b>y</b> is initialized to Satisfied, to Undecided if condition = true and
nRisingMin &gt; 0, and to Undefined (not applicable) if condition = false.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.BandRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>min(countRising - nRisingMin, nRisingMax - countRising)</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{
              200,100}}), graphics));
  end BandRising;

  block MaxRisingFrequency
    "In every true condition phase, the frequency of the check rising edges is limited"
    extends Requirements.Interfaces.PartialCheck;
    import Requirements.Types.Property;

    parameter SI.Frequency freqHzMax(min=0.0)
      "Maximum frequency of rising edges in true condition phase";
    Modelica.Blocks.Interfaces.RealOutput freqHz(final quantity="Frequency",final unit="Hz")
      "Check rising edge frequency in true condition phase, otherwise zero"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));

  protected
    constant Real eps = 100*Modelica.Constants.eps
      "Small number to guard against division of zero";
    discrete SI.Time timeOfLastRising
      "Time instance of last rising edge";
    discrete SI.Time T
      "Duration between actual time and last rising";
    Boolean computeFrequency
      "= true, if frequency can be computed at the next rising";

  initial equation
    pre(check) = false;
    computeFrequency = false;
    timeOfLastRising = time;
    T = 0;
    freqHz = 0;
    y = if condition then Property.Satisfied else Property.Undefined;

  equation
    when condition then
       // Start of true condition phase
       computeFrequency = edge(check);
       timeOfLastRising = time;
       T = 0;
       freqHz = 0;
       y = Property.Satisfied;

    elsewhen condition and check then
       // Check rising edge in a true-condition phase
       computeFrequency = true;
       timeOfLastRising = time;
       T = time - pre(timeOfLastRising);
       freqHz = if pre(computeFrequency) and T >= eps then 1/T else 0.0;
       y = if freqHz <= freqHzMax then Property.Satisfied else Property.Violated;

    elsewhen not condition then
       // True condition phase is left
       computeFrequency = false;
       timeOfLastRising = time;
       T = 0;
       freqHz = 0;
       y = Property.Undefined;
    end when;
    robustness = freqHzMax - freqHz;

    annotation (defaultComponentName="maxFrequency1",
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
            textString="%freqHzMax Hz"),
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
          Line(
            points={{-166,70},{-132,70},{-132,88},{-86,88},{-86,70},{-42,70},{-42,88},{10,
                88}},
            color={0,0,0},
            smooth=Smooth.None),
          Line(
            points={{-132,94},{-132,70}},
            color={255,0,0},
            smooth=Smooth.None),
          Line(
            points={{-42,94},{-42,70}},
            color={255,0,0},
            smooth=Smooth.None)}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MaxRisingFrequency</b>(condition=..., check=..., freqHzMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the frequency of the rising edges of Boolean input <b>check</b> 
is limited by <b>freqHzMax</b>. Therefore, in every true condition phase the
constraint shall hold:
</p>

<blockquote><pre>
1/T &le; freqHzMax
</pre></blockquote>

<p>
where T is the time duration between two rising edges of check.
The frequency 1/T is also provided as additional output
signal <b>freqHz</b>. Once the frequency cannot be computed
(outside of the true condition phase, or before the second
rising edge of check in a true condition phase), it is set to freqHz = 0.
If the frequency is not larger as freqHzMax, property output
<b>y</b> is set to Satisfied. If the limit is violated,
y = Violated. While condition is false, y = Undefined (not applicable).
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MaxRisingFrequency\">example</a>
where the check signal has first a frequency of 2 Hz, then of 4 Hz, and then again of 2 Hz and the maximum allowed frequency is 3 Hz: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRisingFrequency1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRisingFrequency2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>freqHzMax - freqHz</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
  end MaxRisingFrequency;

  block WhenRising "When condition input has a rising edge, check must be true"
    extends Requirements.Interfaces.PartialCheck;
    extends Requirements.Interfaces.PartialUncertaintyBand;
    import Requirements.LogicalFunctions.*;
    import Requirements.Types.Property;
    input Real rho = if check then 1 else -1
      "Signed distance of check to its limit in the quantity's unit, >= 0 exactly when check is true (u - limit for check = u > limit); the default +-1 is uninformative"
      annotation(Dialog(tab="Margin"));
  protected
    discrete Real rhoHeld "rho sampled at the last decision";
    discrete Boolean bandHeld "the band sampled at the last decision";

  initial equation
    y=if condition then BooleanToProperty(check) else Property.Undefined;
    rhoHeld = if condition then rho else 0;
    bandHeld = useUncertainty and condition and rhoLow < 0 and rhoHigh >= 0;
  equation
    when condition then
       y = BooleanToProperty(check);
       rhoHeld = rho;
       bandHeld = useUncertainty and rhoLow < 0 and rhoHigh >= 0;
    end when;
    robustness = rhoHeld;
    band = bandHeld;
    annotation (defaultComponentName="whenRising1",
         Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WhenRising</b>(condition=..., check=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
At the time instants where condition has a rising edge, property is set to 
\"<a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">BooleanToProperty</a>(check)\" (so either Satisfied or Violated)
and keeps this value until the next rising edge. Before the first rising edge,
property = Undefined (not applicable). If condition = true during initialization, property = toProperty(check)
at initialization. 
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Uncertainty band</h4>
<p>
With <b>useUncertainty</b> = true (version 0.19.0), inputs <b>rhoLow</b> and <b>rhoHigh</b> are rho at the
pessimistic and the optimistic end of the checked value's uncertainty interval; output <b>inBand</b> is sampled at
each rising edge of condition with y and kept with it until the next: true when rhoLow &lt; 0 &le; rhoHigh there, the
decision could flip inside the interval. See
<a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.WhenRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em>the input <b>rho</b> sampled at the edge that decides the property and held with it (the caller writes rho from the check's expression; the default &plusmn;1 carries the sign only)</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"),   Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},
              {200,100}}), graphics={
          Line(
            points={{-188,22},{-154,22},{-154,48},{-108,48},{-108,22},{-64,22},{-64,
                48},{-12,48}},
            color={0,0,0},
            smooth=Smooth.None),
          Line(
            points={{-154,96},{-154,22}},
            color={255,0,0},
            smooth=Smooth.None),
          Polygon(
            points={{-168,74},{-154,50},{-138,74},{-154,68},{-168,74}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Polygon(
            points={{-78,74},{-64,50},{-48,74},{-64,68},{-78,74}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Line(
            points={{-64,96},{-64,22}},
            color={255,0,0},
            smooth=Smooth.None)}));
  end WhenRising;

  block WhenFalling
    "When condition input has a falling edge, check must be true"
    extends Requirements.Interfaces.PartialCheck;
    extends Requirements.Interfaces.PartialUncertaintyBand;
    import Requirements.LogicalFunctions.*;
    import Requirements.Types.Property;
    input Real rho = if check then 1 else -1
      "Signed distance of check to its limit in the quantity's unit, >= 0 exactly when check is true (u - limit for check = u > limit); the default +-1 is uninformative"
      annotation(Dialog(tab="Margin"));
  protected
    discrete Real rhoHeld "rho sampled at the last decision";
    discrete Boolean bandHeld "the band sampled at the last decision";

  initial equation
    y=if not condition then BooleanToProperty(check) else Property.Undefined;
    rhoHeld = if not condition then rho else 0;
    bandHeld = useUncertainty and not condition and rhoLow < 0 and rhoHigh >= 0;
  equation
    when not condition then
       y = BooleanToProperty(check);
       rhoHeld = rho;
       bandHeld = useUncertainty and rhoLow < 0 and rhoHigh >= 0;
    end when;
    robustness = rhoHeld;
    band = bandHeld;
    annotation (defaultComponentName="whenFalling1",
         Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WhenFalling</b>(condition=..., check=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
At the time instants where condition has a falling edge, property is set to 
\"<a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">BooleanToProperty</a>(check)\" (so either Satisfied or Violated)
and keeps this value until the next falling edge. Before the first falling edge,
property = Undefined (not applicable). If condition = false during initialization, property = toProperty(check)
at initialization. 
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Uncertainty band</h4>
<p>
With <b>useUncertainty</b> = true (version 0.19.0), inputs <b>rhoLow</b> and <b>rhoHigh</b> are rho at the
pessimistic and the optimistic end of the checked value's uncertainty interval; output <b>inBand</b> is sampled at
each falling edge of condition with y and kept with it until the next: true when rhoLow &lt; 0 &le; rhoHigh there, the
decision could flip inside the interval. See
<a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.WhenFalling\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenFalling1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenFalling2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td></tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em>the input <b>rho</b> sampled at the edge that decides the property and held with it (the caller writes rho from the check's expression; the default &plusmn;1 carries the sign only)</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>
</html>"),   Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},
              {200,100}}), graphics={
          Line(
            points={{-188,22},{-154,22},{-154,48},{-108,48},{-108,22},{-64,22},{-64,
                48},{-12,48}},
            color={0,0,0},
            smooth=Smooth.None),
          Line(
            points={{-108,96},{-108,22}},
            color={255,0,0},
            smooth=Smooth.None),
          Polygon(
            points={{-122,72},{-108,48},{-92,72},{-108,66},{-122,72}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Polygon(
            points={{-26,72},{-12,48},{4,72},{-12,66},{-26,72}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Line(
            points={{-12,96},{-12,22}},
            color={255,0,0},
            smooth=Smooth.None)}));
  end WhenFalling;

  block WhenChanging
    "When condition input has a changing edge, check must be true"
    extends Requirements.Interfaces.PartialCheck;
    extends Requirements.Interfaces.PartialUncertaintyBand;
    import Requirements.LogicalFunctions.*;
    import Requirements.Types.Property;
    input Real rho = if check then 1 else -1
      "Signed distance of check to its limit in the quantity's unit, >= 0 exactly when check is true (u - limit for check = u > limit); the default +-1 is uninformative"
      annotation(Dialog(tab="Margin"));
  protected
    discrete Real rhoHeld "rho sampled at the last decision";
    discrete Boolean bandHeld "the band sampled at the last decision";

  initial equation
    y = Property.Undefined;
    rhoHeld = 0;
    bandHeld = false;
  equation
    when {condition, not condition} then
       y = BooleanToProperty(check);
       rhoHeld = rho;
       bandHeld = useUncertainty and rhoLow < 0 and rhoHigh >= 0;
    end when;
    robustness = rhoHeld;
    band = bandHeld;
    annotation (defaultComponentName="whenChanging1",
         Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WhenChanging</b>(condition=..., check=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
At the time instants where condition has a changing edge, property is set to 
\"<a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">BooleanToProperty</a>(check)\" (so either Satisfied or Violated)
and keeps this value until the next changing edge. At initialization, property = Undefined (not applicable), independently of the value of condition. 
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Uncertainty band</h4>
<p>
With <b>useUncertainty</b> = true (version 0.19.0), inputs <b>rhoLow</b> and <b>rhoHigh</b> are rho at the
pessimistic and the optimistic end of the checked value's uncertainty interval; output <b>inBand</b> is sampled at
each changing edge of condition with y and kept with it until the next: true when rhoLow &lt; 0 &le; rhoHigh there, the
decision could flip inside the interval. See
<a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.WhenChanging\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenChanging1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenChanging2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em>the input <b>rho</b> sampled at the edge that decides the property and held with it (the caller writes rho from the check's expression; the default &plusmn;1 carries the sign only)</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"),   Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},
              {200,100}}), graphics={
          Line(
            points={{-188,22},{-154,22},{-154,48},{-108,48},{-108,22},{-64,22},{-64,
                48},{-12,48}},
            color={0,0,0},
            smooth=Smooth.None),
          Line(
            points={{-154,96},{-154,22}},
            color={255,0,0},
            smooth=Smooth.None),
          Polygon(
            points={{-168,74},{-154,50},{-138,74},{-154,68},{-168,74}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Polygon(
            points={{-122,72},{-108,48},{-92,72},{-108,66},{-122,72}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Line(
            points={{-108,96},{-108,22}},
            color={255,0,0},
            smooth=Smooth.None),
          Line(
            points={{-64,96},{-64,22}},
            color={255,0,0},
            smooth=Smooth.None),
          Line(
            points={{-12,96},{-12,22}},
            color={255,0,0},
            smooth=Smooth.None),
          Polygon(
            points={{-78,72},{-64,48},{-48,72},{-64,66},{-78,72}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid),
          Polygon(
            points={{-26,72},{-12,48},{4,72},{-12,66},{-26,72}},
            lineColor={255,0,0},
            smooth=Smooth.None,
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid)}));
  end WhenChanging;

  model WithinDomain
    "In every true condition phase, point input must be within the domain defined by a polygon"
    import Requirements.Types.Property;

    Modelica.Blocks.Interfaces.BooleanInput condition
      "Boolean input condition signal"
      annotation (Placement(transformation(extent={{-240,-19},{-200,21}})));

    Modelica.Blocks.Interfaces.RealInput point[2] "Point to test" annotation (Placement(
          transformation(extent={{-240,-120},{-200,-80}}),  iconTransformation(
            extent={{-240,-120},{-200,-80}})));

    Requirements.Interfaces.PropertyOutput y
      "Property output signal (Satisfied, if point is within polygon)"
      annotation (Placement(transformation(extent={{200,-10},{220,10}}),
          iconTransformation(extent={{200,-10},{220,10}})));

    Modelica.Blocks.Interfaces.RealOutput distance
      "Minimum distance of point to polygon (>= 0 if inside or on polygon, otherwise outside of polygon)"
       annotation (Placement(
          transformation(extent={{200,-110},{220,-90}}),  iconTransformation(
            extent={{200,-110},{220,-90}})));
    parameter Real scale(min=Modelica.Constants.eps) = 1
      "Scale of the margin: margin = distance/scale, with scale the requirement's tolerance (1 = the raw distance)"
      annotation(Dialog(tab="Margin"));
    parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
      annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
    Requirements.Interfaces.MarginOutput margin = distance/scale if computeMargin
      "Normalized margin of the check: >= 0 exactly when the point is inside, in units of scale"
      annotation (Placement(transformation(extent={{200,-150},{220,-130}}),
          iconTransformation(extent={{200,-150},{220,-130}})));
    output Real polygonPoint[2] "Point on polygon that is closest to point";

    parameter Real polygon[:,2]
      "Polygon defining the boundary of the domain (polygon[i,2] is point i of polygon)";

  protected
    type Color = Integer[3](each min=0, each max=255);
    parameter Color inSide = {0, 127, 0} "Color when inside polygon (= green)";
    parameter Color outSide = {255, 0, 0} "Color when outside polygon (= red)";
    parameter Real icon_max = 195 "Length of x and y axis of icon";
    parameter Real x_min = -icon_max*0.8 "Minimum x-value of scaled polygon";
    parameter Real x_max = +icon_max*0.8 "Maximum x-value of scaled polygon";
    parameter Real y_min = -icon_max*0.8 "Minimum y-value of scaled polygon";
    parameter Real y_max = +icon_max*0.8 "Maximum y-value of scaled polygon";
    parameter Real poly_x_min = min(polygon[:,1]) "Minimum x-value of polygon";
    parameter Real poly_x_max = max(polygon[:,1]) "Maximum x-value of polygon";
    parameter Real poly_y_min = min(polygon[:,2]) "Minimum y-value of polygon";
    parameter Real poly_y_max = max(polygon[:,2]) "Maximum y-value of polygon";
    parameter Real x_scale = (x_max - x_min) / (poly_x_max - poly_x_min) "Scale factor from polygon to icon coordinates in x-direction";
    parameter Real y_scale = (y_max - y_min) / (poly_y_max - poly_y_min) "Scale factor from polygon to icon coordinates in y-direction";
    parameter Real scaledPoly[size(polygon,1),2]=
                      [x_min .+ x_scale*(polygon[:, 1].-poly_x_min),
                       y_min .+ y_scale*(polygon[:, 2].-poly_y_min)]
      "Scaled polygon" annotation(HideResult=false);

    Real px_temp = x_min + x_scale*(point[1]-poly_x_min) "x-coordinate of point in icon coordinates (unlimited)";
    Real py_temp = y_min + y_scale*(point[2]-poly_y_min) "y-coordinate of point in icon coordinates (unlimited)";
    Real px = max(min(px_temp, icon_max), -icon_max) "x-coordinate of point in icon coordinates (limited to the icon)";
    Real py = max(min(py_temp, icon_max), -icon_max) "y-coordinate of point in icon coordinates (limited to the icon)";
    Real poly_px "x-coordinate of polygonPoint in icon coordinates";
    Real poly_py "y-coordinate of polygonPoint in icon coordinates";
    Real line1[2,2] "Icon line from point to the closest polygon point" annotation(HideResult=false);
    Real circle1[2,2] "Extent of the icon circle around point" annotation(HideResult=false);
    Real circle2[2,2] "Extent of the icon circle around the closest polygon point" annotation(HideResult=false);
    Color varColor "Icon line color (green inside, red outside of polygon)" annotation(HideResult=false);
    Color fillColor "Icon fill color of the polygon (depends on whether point is inside)" annotation(HideResult=false);
  equation
    (distance, polygonPoint) = Requirements.Utilities.distancePointToPolygon(polygon, point);
    y = if condition then
           (if distance >= 0 then Property.Satisfied else Property.Violated) else
           Property.Undefined;

    poly_px = x_min + x_scale*(polygonPoint[1]-poly_x_min);
    poly_py = y_min + y_scale*(polygonPoint[2]-poly_y_min);
    line1 = {{px,py},{poly_px, poly_py}};
    circle1 = {{px-10, py-10}, {px+10, py+10}};
    circle2 = {{poly_px-10, poly_py-10}, {poly_px+10, poly_py+10}};
    varColor = if distance >= 0 then inSide else outSide;
    fillColor = if distance >= 0 then {245,245,245} else {255,218,213};

    annotation (defaultComponentName="withinDomain1",Icon(coordinateSystem(preserveAspectRatio=false,extent={{-200,-200},
              {200,200}}), graphics={
          Rectangle(
            extent={{-200,200},{200,-200}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-190,190},{190,-190}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Polygon(
            points=DynamicSelect({{-140,116},{-2,158},{158,98},{116,-88},{-14,-158},{-140,-142},{-140,116}},scaledPoly),
            lineColor={0,0,0},
            fillColor=DynamicSelect({245,245,245},fillColor),
            fillPattern=FillPattern.Solid),
          Line(points=DynamicSelect({{0,0},{-140,0}}, line1),
               color=DynamicSelect({0,127,0},varColor)),
          Ellipse(
            extent=DynamicSelect({{-10,10},{10,-10}}, circle1),
            fillPattern=FillPattern.Solid,
            lineColor=DynamicSelect({0,127,0}, varColor),
            fillColor=DynamicSelect({0,127,0}, varColor)),
          Ellipse(
            extent=DynamicSelect({{-150,10},{-130,-10}}, circle2),
            lineColor={135,135,135},
            fillPattern=FillPattern.Solid,
            fillColor={135,135,135}),
          Text(
            extent={{-250,210},{250,250}},
            textColor={175,175,175},
            textString="%name")}), Diagram(coordinateSystem(preserveAspectRatio=false,
            extent={{-200,-200},{200,200}}), graphics),
      Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WithinDomain</b>(condition=..., point=..., polygon=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the <b>point</b> must be within the domain defined by the <b>polygon</b>.
The polygon is defined by a set of points <b>polygon</b>[:,2],
where polygon[i,1] is the x-coordinate of
polygon point i and polygon[i,2] is the y-coordinate. The last point of the polygon
can be identical to the first point, so polygon[1,:] = polygon[end,:].
If this is not the case, the block assumes that the last point
polygon[end,:] is connected implicitely to the first point polygon[1,:].
The area inside the polygon is the desired domain.
</p>

<p>
When condition is true, output y = Satisfied if the point is on or 
within the polygon, and y = Violated if the point is outside of the 
polygon. When condition is false, y = Undefined (not applicable).
</p>

<p>
The block provides additionally output <b>distance</b>
which is the minimum distance between the point and the polygon. <br>
If distance &gt; 0, then point is inside of the polygon.<br>
If distance &lt; 0, then point is outside of the polygon.<br>
If distance = 0, then point is on the polygon.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.WithinDomain\">example</a>: 
</p>
<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain1a.png\">
</blockquote></p>

<p>
The polygon and the point are dynamically displayed in the icon of the block.
If the point is within the polygon,
the point is displayed in green and the polygon area in grey (the grey point on the polygon
marks the polygon point that is closest to the point).
If the point is outside of the polygon, it is displayed in red and the polygon area
in light red:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain1b.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Note, that the point is outside of the domain defined by the polygon if distance &lt; 0.
</p>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em>the output <b>distance</b></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
  end WithinDomain;
  block StepResponseCheck
    "One step-response metric of u after a step of r, bounded: Property and margin"
    import Requirements.Types.Property;
    import Requirements.Types.StepMetric;
    import Requirements.Types.StepTarget;

    Modelica.Blocks.Interfaces.RealInput u "The response"
      annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
    Modelica.Blocks.Interfaces.RealInput r "The stepping signal"
      annotation (Placement(transformation(extent={{-240,-20},{-200,20}})));
    parameter StepTarget target = StepTarget.Stepping "The target: the stepping signal after the step, or the yRef input"
      annotation(Evaluate=true);
    Modelica.Blocks.Interfaces.RealInput yRef if target == StepTarget.Reference "The reference (target = Reference)"
      annotation (Placement(transformation(extent={{-240,-80},{-200,-40}})));
    parameter StepMetric metric = StepMetric.Overshoot "The metric bounded";
    parameter Real bound "The bound: at most (at least for the damping ratio) -- in percent of the change when boundIsPercent, seconds for a time, u's unit otherwise";
    parameter Boolean boundIsPercent = true "= true: an overshoot / undershoot / steady-state error bound in percent of |deltaY|; false: in u's unit"
      annotation(Dialog(enable=metric == StepMetric.Overshoot or metric == StepMetric.Undershoot or metric == StepMetric.SteadyStateError));
    parameter Real threshold(min=0) = 0 "A step is a change of r between two samples of at least this (0: any change)";
    parameter SI.Time samplePeriod(min=Modelica.Constants.eps) = 1e-3 "The sampling period of the metrics";
    parameter Real level1(min=0, max=1) = 0.1 "Lower rise-time level (fraction of the change)";
    parameter Real level2(min=0, max=1) = 0.9 "Upper rise-time level";
    parameter Real band(min=0) = 0.02 "Settling band: a fraction of the change (bandIsFraction) or absolute";
    parameter Boolean bandIsFraction = true "= true: band is a fraction of |deltaY|";
    parameter SI.Time T_window(min=0) = 0 "0: the window runs to the next step; > 0: closes T_window after the step";
    parameter Real scale(min=Modelica.Constants.eps) = 1
      "Scale of the margin: margin = robustness/scale, with scale the requirement's tolerance (1 = the raw robustness in the metric's unit)"
      annotation(Dialog(tab="Margin"));
    parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
      annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
    Requirements.Interfaces.PropertyOutput y "Property output signal"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    Requirements.Interfaces.MarginOutput margin = robustness/scale if computeMargin
      "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
    Modelica.Blocks.Interfaces.RealOutput value "The metric's running value (its final value at the window's close)"
      annotation (Placement(transformation(extent={{200,60},{220,80}})));
    Requirements.SignalAnalysis.StepResponse stepResponse(
      target=target, threshold=threshold, samplePeriod=samplePeriod, level1=level1, level2=level2,
      band=band, bandIsFraction=bandIsFraction, T_window=T_window)
      "Computes the step-response metrics of u after each step of r"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));
  protected
    discrete Real robustness "Signed distance of the metric to its bound, in the metric's unit (>= 0 exactly when the check holds)";
    discrete Boolean decided "The open window's property has been decided (held until the window closes)";
    discrete Boolean pendingStart "A window opened at a sample that also closed the previous one: Undecided from the next sample";
    discrete Boolean closingByStep "The window closed at this sample by the next step (the metrics read with pre())";
    discrete Real ov "Overshoot of the window being judged";
    discrete Real us "Undershoot of the window being judged";
    discrete Real dy "Change deltaY of the window being judged";
    discrete Real tl1 "Instant the lower level is first reached in the window being judged (-1 until then)";
    discrete Real tl2 "Instant the upper level is first reached in the window being judged (-1 until then)";
    discrete Real th "Instant half the change is first reached in the window being judged (-1 until then)";
    discrete Real rt "Rise time of the window being judged";
    discrete Real dl "Delay time of the window being judged";
    discrete Real st "Settling time of the window being judged";
    discrete Real er "Steady-state error |u - yInf| of the window being judged";
    discrete Real oa "Amplitude of the open extremum segment of the window being judged";
    discrete Real aa1 "Amplitude of the first extremum (including the open one)";
    discrete Real aa2 "Amplitude of the second extremum (including the open one)";
    discrete Real aa3 "Amplitude of the third extremum (including the open one)";
    discrete Real ts "Instant of the step of the window being judged";
    discrete Integer ne "Number of extrema of the window being judged (including the open one)";
    discrete Integer os "Sign of the open extremum segment (0: none)";
    discrete Integer neClosed "Number of closed extrema of the window being judged";
    discrete Real zetaClosed "Damping ratio from the closed extrema only (decides early)";
    discrete Real decayClosed "Decay ratio a3/a1 from the closed extrema only (decides early)";
    discrete Boolean ib "= true while u is inside the settling band (window being judged)";
    discrete Boolean nb "= true if the step has no base for a percent metric (a disturbance)";
    discrete Real val "The metric's value now";
    discrete Real rho "The running robustness";
    discrete Boolean early "The bound is provably broken (or met) now";
    discrete Property yNew "Property computed at the current sample, assigned to y";
  equation
    connect(u, stepResponse.u)
      annotation (Line(points={{-220,60},{-140,60},{-140,12},{-64,12}}, color={0,0,127}));
    connect(r, stepResponse.r)
      annotation (Line(points={{-220,0},{-64,0}}, color={0,0,127}));
    connect(yRef, stepResponse.yRef)
      annotation (Line(points={{-220,-60},{-140,-60},{-140,-12},{-64,-12}}, color={0,0,127}));
  algorithm
    when sample(samplePeriod/2, samplePeriod) then
      closingByStep := stepResponse.closed and stepResponse.nSteps > pre(stepResponse.nSteps);
      // the metrics of the window being judged: the previous sample's when the next step reset them
      ov := if closingByStep then pre(stepResponse.overshoot) else stepResponse.overshoot;
      us := if closingByStep then pre(stepResponse.undershoot) else stepResponse.undershoot;
      dy := if closingByStep then pre(stepResponse.deltaY) else stepResponse.deltaY;
      tl1 := if closingByStep then pre(stepResponse.tLevel1) else stepResponse.tLevel1;
      tl2 := if closingByStep then pre(stepResponse.tLevel2) else stepResponse.tLevel2;
      th := if closingByStep then pre(stepResponse.tHalf) else stepResponse.tHalf;
      rt := if closingByStep then pre(stepResponse.riseTime) else stepResponse.riseTime;
      dl := if closingByStep then pre(stepResponse.delayTime) else stepResponse.delayTime;
      st := if closingByStep then pre(stepResponse.settlingTime) else stepResponse.settlingTime;
      er := if closingByStep then pre(stepResponse.error) else stepResponse.error;
      ib := if closingByStep then pre(stepResponse.inBand) else stepResponse.inBand;
      nb := if closingByStep then pre(stepResponse.noBase) else stepResponse.noBase;
      ts := if closingByStep then pre(stepResponse.tStep) else stepResponse.tStep;
      ne := if closingByStep then pre(stepResponse.nExtrema) else stepResponse.nExtrema;
      aa1 := if closingByStep then pre(stepResponse.a1) else stepResponse.a1;
      aa2 := if closingByStep then pre(stepResponse.a2) else stepResponse.a2;
      aa3 := if closingByStep then pre(stepResponse.a3) else stepResponse.a3;
      oa := if closingByStep then pre(stepResponse.openAmplitude) else stepResponse.openAmplitude;
      os := if closingByStep then pre(stepResponse.openSign) else stepResponse.openSign;
      // the extrema closed so far decide early; the open one counts for the running value
      // and at the window's close (every segment of the window counts)
      neClosed := ne;
      zetaClosed := if ne >= 2 and aa2 > 0 then 2*log(aa1/aa2)/sqrt(4*Modelica.Constants.pi^2 + (2*log(aa1/aa2))^2) else 1;
      decayClosed := if ne >= 3 and aa1 > 0 then aa3/aa1 else 0;
      if os <> 0 then
        ne := ne + 1;
        if ne == 1 then
          aa1 := oa;
        elseif ne == 2 then
          aa2 := oa;
        elseif ne == 3 then
          aa3 := oa;
        end if;
      end if;
      // -- the metric, its robustness and whether it is decided before the window closes
      early := false;
      if metric == StepMetric.Overshoot or metric == StepMetric.Undershoot then
        val := if boundIsPercent then (if abs(dy) > 0 then 100*(if metric == StepMetric.Overshoot then ov else us)/abs(dy) else 0)
               else (if metric == StepMetric.Overshoot then ov else us);
        rho := bound - val;
        early := rho < 0;
      elseif metric == StepMetric.RiseTime then
        val := rt;
        rho := bound - val;
        early := tl2 >= 0 or rho < 0;
      elseif metric == StepMetric.DelayTime then
        val := dl;
        rho := bound - val;
        early := th >= 0 or rho < 0;
      elseif metric == StepMetric.SettlingTime then
        val := st;
        rho := bound - val;
        early := time > ts + bound and not ib;
      elseif metric == StepMetric.SteadyStateError then
        val := if boundIsPercent then (if abs(dy) > 0 then 100*er/abs(dy) else 0) else er;
        rho := bound - val;
      elseif metric == StepMetric.DampingRatio then
        if ne >= 2 and aa2 > 0 then
          val := 2*log(aa1/aa2)/sqrt(4*Modelica.Constants.pi^2 + (2*log(aa1/aa2))^2);
        elseif ne == 1 and not nb and abs(dy) > 0 then
          val := if aa1/abs(dy) >= 1 then 0 else -log(aa1/abs(dy))/sqrt(Modelica.Constants.pi^2 + log(aa1/abs(dy))^2);
        else
          val := 1;
        end if;
        rho := val - bound;
        early := neClosed >= 2 and zetaClosed - bound < 0;
      else
        val := if ne >= 3 and aa1 > 0 then aa3/aa1 else 0;
        rho := bound - val;
        early := neClosed >= 3 and bound - decayClosed < 0;
      end if;
      // -- the property
      yNew := pre(y);
      if pendingStart then
        // the window that opened at the last sample: Undecided from now
        yNew := Property.Undecided;
        pendingStart := false;
        decided := false;
      end if;
      if stepResponse.closed then
        // the window being judged closes: its decision, unless decided already
        if not pre(decided) then
          if boundIsPercent and nb and (metric == StepMetric.Overshoot or metric == StepMetric.Undershoot or metric == StepMetric.SteadyStateError) then
            yNew := Property.Undefined;          // a percent metric on a disturbance: no base (never applicable)
          else
            yNew := if rho >= 0 then Property.Satisfied else Property.Violated;
          end if;
        end if;
        decided := false;
        pendingStart := closingByStep;           // a new window opens at this sample: Undecided from the next
        if not closingByStep then
          decided := true;                        // hold the decision until the next step
        end if;
      elseif stepResponse.nSteps > pre(stepResponse.nSteps) then
        // the first window (or one after a closed-and-held window) opens
        yNew := Property.Undecided;
        decided := false;
      elseif stepResponse.active and not pre(decided) and (early or (boundIsPercent and nb and
             (metric == StepMetric.Overshoot or metric == StepMetric.Undershoot or metric == StepMetric.SteadyStateError))) then
        // decided before the window closes; a percent metric on a disturbance (no base) is
        // Undefined as soon as that is known: it is never applicable
        if boundIsPercent and nb and (metric == StepMetric.Overshoot or metric == StepMetric.Undershoot or metric == StepMetric.SteadyStateError) then
          yNew := Property.Undefined;
        else
          yNew := if rho >= 0 then Property.Satisfied else Property.Violated;
        end if;
        decided := true;
      end if;
      y := yNew;
      // the robustness follows the running metric while the window is open -- after an early
      // decision too, so a violated overshoot's margin reaches the eventual peak's -- and
      // holds the final value after the close
      if stepResponse.active or stepResponse.closed then
        robustness := rho;
      end if;
    end when;
  initial equation
    y = Property.Undefined;
    yNew = Property.Undefined;
    robustness = 0;
    decided = false;
    pendingStart = false;
    closingByStep = false;
    val = 0;
    rho = 0;
    early = false;
    ov = 0; us = 0; dy = 0; tl1 = -1; tl2 = -1; th = -1; rt = 0; dl = 0; st = 0; er = 0; oa = 0; aa1 = 0; aa2 = 0; aa3 = 0; ts = -1;
    ne = 0; os = 0; neClosed = 0; zetaClosed = 1; decayClosed = 0;
    ib = true; nb = false;
  equation
    value = val;
    annotation (defaultComponentName="stepCheck1",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
            fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
          Rectangle(extent={{-190,0},{190,-90}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={245,245,245},
            fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Sunken),
          Line(points={{-170,-70},{-110,-70},{-110,-30},{-80,-8},{-50,-26},{-20,-18},{40,-22},{170,-22}}, color={0,0,255}, thickness=0.5),
          Line(points={{-110,-22},{170,-22}}, color={0,140,72}, pattern=LinePattern.Dash),
          Text(extent={{-190,90},{190,10}}, textColor={0,0,0}, textString="%metric <= %bound")}),
      Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
property = <b>StepResponseCheck</b>(u=..., r=..., metric=..., bound=...).y;
</p></blockquote>

<h4>Description</h4>
<p>
One metric of the step response of <b>u</b> after a step of <b>r</b>, bounded: the metric is computed by an inner
<a href=\"modelica://Requirements.SignalAnalysis.StepResponse\">SignalAnalysis.StepResponse</a> at every
<b>samplePeriod</b>, and the Property output <b>y</b> is Undefined before the first step, Undecided from a step
to the earliest sample at which the bound is provably met or broken -- an overshoot exceeding its bound, a
level not reached <b>bound</b> after the lower level (rise time) or after the step (delay time), the band left
after the deadline (settling time), a damping or decay ratio known from two or three extrema -- and decided
at the window's close otherwise (the peak is only known then; the steady-state error is read there). The
window closes at the next step of r or <b>T_window</b> after the step; a window that runs to the end of the
run stays Undecided, its running <b>value</b> and margin the evidence. A window closed by the next step is
judged on the previous sample's metrics (the step resets them) and the new window is Undecided from the
sample after.
</p>
<p>
The bound of an overshoot, undershoot or steady-state error is a percent of the change |deltaY| when
<b>boundIsPercent</b> (a disturbance step, whose change is below a quarter of its deviation, has no base:
the property is Undefined), else in u's unit; the bound of a time is in seconds; the damping ratio must be
<em>at least</em> the bound, every other metric <em>at most</em>.
</p>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true) is the signed distance of the running metric to
its bound -- <code>bound - value</code>, <code>zeta - bound</code> for the damping ratio -- divided by
<b>scale</b>, followed while the window is open (after an early decision too, so a violated overshoot's
margin reaches the eventual peak's) and held after the close: at every decided sample margin &ge; 0 exactly
when the check holds, and at the window's close it is the margin of the closed window. Set
<b>scale</b> to the requirement's tolerance.
</p>
<p>
The metrics are sampled, so an instant is known to one <b>samplePeriod</b>. Where a step-response requirement
is also evaluated on the stored trajectory after the run (at the full resolution of the result), the decided
Property and the margin of this block agree with that evaluation to one sampling period in time. A target
<em>the response's final value</em> is only known after the run and is not offered here.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>.
</p>
</html>"));
  end StepResponseCheck;

  block WithinBand
    "In every true condition phase (after an optional delay), the Real input must stay within a lower and an upper limit"
    extends Requirements.Interfaces.PartialCheck(final check=uAct >= u_min and uAct <= u_max);
    import Requirements.Types.Property;

    parameter Real u_max "Upper limit";
    parameter Real u_min "Lower limit";
    parameter SI.Time delayTime(min=0) = 0
      "Time after each rising edge of condition before the check applies (to skip a start-up transient)";
    Modelica.Blocks.Interfaces.RealInput u "Monitored quantity"
      annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
  protected
    Requirements.LogicalBlocks.DelayedRising delayedCondition(
      u=condition,
      final duration=delayTime) "condition, delayed by delayTime after each rising edge";
    Boolean active = delayedCondition.y "= true, while the check applies";
    Real uAct = if active then u else (u_max + u_min)/2
      "u while the check applies, the middle of the band otherwise (an inactive check generates no state events)";
  equation
    assert(u_min <= u_max, "WithinBand: u_min <= u_max required");
    y = if active then (if check then Property.Satisfied else Property.Violated) else Property.Undefined;
    robustness = min(uAct - u_min, u_max - uAct);

    annotation (defaultComponentName="withinBand1",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Line(points={{-180,75},{20,75}}, color={95,95,95}),
          Line(points={{-180,15},{20,15}}, color={95,95,95}),
          Line(
            points={{-180,40},{-140,62},{-100,28},{-60,52},{-20,30},{20,45}},
            color={0,140,72},
            smooth=Smooth.Bezier,
            thickness=0.5),
          Text(
            extent={{30,90},{190,60}},
            textColor={95,95,95},
            textString="%u_max"),
          Text(
            extent={{30,30},{190,0}},
            textColor={95,95,95},
            textString="%u_min")}),
      Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WithinBand</b>(condition=..., u=..., u_min=..., u_max=..., delayTime=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true, the Real input <b>u</b> must satisfy
<b>u_min</b> &le; u &le; <b>u_max</b> (both limits included). The check applies <b>delayTime</b> after each rising edge
of condition (default 0: at once), which skips the transient that follows, for example, switching a plant
on. While the check applies, property output y = Satisfied if u is within the band and y = Violated
otherwise. While condition is false, and during the delay, y = Undefined: the check is not applicable.
</p>

<p>
This is <a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a> with
<code>check = u_min &le; u &le; u_max</code> and its margin, plus the delay. Use it when the monitored
quantity is a signal with a band, the most common requirement on a controlled variable.
While the check does not apply, the band test is evaluated on the middle of the band instead of on u,
so an inactive check generates no state events.
</p>

<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of u to the
nearer limit, <code>min(u - u_min, u_max - u)</code>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when
the check holds, margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. While the
check does not apply, the margin is that of the middle of the band, <code>(u_max - u_min)/2/scale</code>; a
consumer takes the worst value over the applicable points only, as
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> does.
</p>

<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.WithinBand\">Examples.Elementary.ChecksInFixedWindow.WithinBand</a>
and, with the margin asserted in closed form,
<a href=\"modelica://Requirements.Examples.Elementary.Margin.Gated\">Examples.Elementary.Margin.Gated</a>.
</p>

<h4>Origin</h4>
<p>
Ported in version 0.13.0 from block <code>Buildings_Requirements.WithinBand</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, Lawrence Berkeley National Laboratory, 2024-2025), whose activation input and delay became
<b>condition</b> and <b>delayTime</b>. Changes: a check block (Property and margin output) rather than a complete
requirement, so it combines with the other blocks of this library and feeds
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a>; y = Undefined, not Undecided,
while the check does not apply (four-valued logic, version 0.8.0); no dependency on the Buildings library.
Copyright (c) 1998-2024 Modelica Association, International Building Performance Simulation Association (IBPSA),
The Regents of the University of California, through Lawrence Berkeley National Laboratory, and contributors;
see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"));
  end WithinBand;

  block GreaterEqual
    "In every true condition phase (after an optional delay), Real input u_max must be greater than or equal to Real input u_min"
    extends Requirements.Interfaces.PartialCheck(final check=u_max >= uMinAct);
    import Requirements.Types.Property;

    parameter SI.Time delayTime(min=0) = 0
      "Time after each rising edge of condition before the check applies (to skip a start-up transient)";
    Modelica.Blocks.Interfaces.RealInput u_max "Quantity that must be the greater one"
      annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
    Modelica.Blocks.Interfaces.RealInput u_min "Quantity that must be the smaller one"
      annotation (Placement(transformation(extent={{-240,-80},{-200,-40}})));
  protected
    Requirements.LogicalBlocks.DelayedRising delayedCondition(
      u=condition,
      final duration=delayTime) "condition, delayed by delayTime after each rising edge";
    Boolean active = delayedCondition.y "= true, while the check applies";
    Real uMinAct = if active then u_min else u_max
      "u_min while the check applies, u_max otherwise (an inactive check generates no state events)";
  equation
    y = if active then (if check then Property.Satisfied else Property.Violated) else Property.Undefined;
    robustness = u_max - uMinAct;

    annotation (defaultComponentName="greaterEqual1",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Line(
            points={{-180,60},{-140,40},{-100,45},{-60,70},{-20,50}},
            color={0,0,0},
            smooth=Smooth.Bezier,
            thickness=0.5),
          Line(
            points={{-180,20},{-140,10},{-100,65},{-60,35},{-20,25}},
            color={95,95,95},
            smooth=Smooth.Bezier,
            thickness=0.5),
          Text(
            extent={{20,70},{190,20}},
            textColor={95,95,95},
            textString="u_max >= u_min")}),
      Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>GreaterEqual</b>(condition=..., u_max=..., u_min=..., delayTime=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true, the Real input <b>u_max</b> must be greater
than or equal to the Real input <b>u_min</b>. Both are signals, for example a supply temperature that must
not fall below its set point. The check applies <b>delayTime</b> after each rising edge of condition
(default 0: at once). While the check applies, property output y = Satisfied if u_max &ge; u_min and
y = Violated otherwise. While condition is false, and during the delay, y = Undefined.
</p>

<p>
This is <a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a> with
<code>check = u_max &ge; u_min</code> and its margin, plus the delay. While the check does not apply,
u_max is compared with itself, so an inactive check generates no state events.
</p>

<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is <code>(u_max - u_min)/scale</code>:
margin &ge; 0 exactly when the check holds. While the check does not apply, the margin is 0; a consumer takes
the worst value over the applicable points only, as
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> does.
</p>

<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.GreaterEqual\">Examples.Elementary.ChecksInFixedWindow.GreaterEqual</a>
and, with the margin asserted in closed form,
<a href=\"modelica://Requirements.Examples.Elementary.Margin.Gated\">Examples.Elementary.Margin.Gated</a>.
</p>

<h4>Origin</h4>
<p>
Ported in version 0.13.0 from block <code>Buildings_Requirements.GreaterEqual</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, Lawrence Berkeley National Laboratory, 2024-2025), with the changes listed in
<a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>.
Copyright (c) 1998-2024 Modelica Association, International Building Performance Simulation Association (IBPSA),
The Regents of the University of California, through Lawrence Berkeley National Laboratory, and contributors;
see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"));
  end GreaterEqual;

  block StableSignal
    "In every true condition phase (after an optional delay), the moving average of the input's rate of change must stay at or below a limit"
    extends Requirements.Interfaces.PartialCheck(final check=not unstable);
    import Requirements.Types.Property;

    parameter SI.Time window(min=Modelica.Constants.eps) = 360
      "Length of the moving window over which |du/dt| is averaged (a few times the settling time of the loop)";
    parameter Real upperLimit(min=0) = 0.01
      "Largest moving average of |du/dt| (unit of u per second) at which u counts as stable";
    parameter Real h(min=0) = 0
      "Hysteresis: once unstable, u counts as stable again only at or below upperLimit - h (0: none, and the sign of the margin is the verdict)";
    parameter SI.Time delayTime(min=0) = 0
      "Time after each rising edge of condition before the averaging starts (to skip a start-up transient)";
    parameter SI.Time Td(min=Modelica.Constants.eps) = 0.1
      "Time constant of the filter that approximates du/dt: at most a tenth of the fastest movement of u to be counted and a hundredth of window (see Choosing Td)"
      annotation(Dialog(tab="Advanced"));
    Modelica.Blocks.Interfaces.RealInput u "Monitored quantity"
      annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
    Modelica.Blocks.Interfaces.RealOutput rateAverage
      "Moving average of |du/dt| over the last window, 0 until a full window has passed in the current phase"
      annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
  protected
    Requirements.LogicalBlocks.DelayedRising delayedCondition(
      u=condition,
      final duration=delayTime) "condition, delayed by delayTime after each rising edge";
    Boolean active = delayedCondition.y "= true, while u is being averaged";
    Requirements.LogicalBlocks.DelayedRising windowFilled(
      u=active,
      final duration=window) "= true, once the moving average covers a full window of the current phase";
    Modelica.Blocks.Continuous.Derivative derivative(
      final k=1,
      final T=Td,
      initType=Modelica.Blocks.Types.Init.SteadyState,
      u=u) "Approximate du/dt, started in steady state and fed u at all times: no spike at the start of a phase";
    Real I(start=0, fixed=true)
      "Integral of |du/dt| since the start of the current phase";
    Real I_delayed "I, delayed by window";
    Boolean unstable "= true, if the moving average is above the limit (with hysteresis h)";
  initial equation
    pre(unstable) = false;
  equation
    der(I) = if active then abs(derivative.y) else 0;
    when active then
      reinit(I, 0);
    end when;
    // the exact moving average over the last window: a difference of the integral, whose numerical error does
    // not accumulate (an integrator of u - delay(u, window), as SignalAnalysis.MovingAverage is, keeps every error
    // forever, and the derivative's spike at the start of a phase is never cancelled exactly by its delayed copy)
    // delay() outside the if-expression: a tool may record a delay() in conditional code only while its branch is
    // active (Dymola does, and warns), and the window's first delayed values would then be missing
    I_delayed = delay(I, window);
    rateAverage = if windowFilled.y then (I - I_delayed)/window else 0;
    unstable = not pre(unstable) and rateAverage > upperLimit or pre(unstable) and rateAverage > upperLimit - h;
    y = if not active then Property.Undefined elseif not windowFilled.y then Property.Undecided
        elseif check then Property.Satisfied else Property.Violated;
    robustness = upperLimit - rateAverage;

    annotation (defaultComponentName="stableSignal1",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Line(
            points={{-180,45},{-160,45},{-150,75},{-140,20},{-130,60},{-120,35},{-110,50},{-100,42},
                    {-80,46},{20,45}},
            color={0,140,72},
            smooth=Smooth.Bezier,
            thickness=0.5),
          Text(
            extent={{30,90},{190,60}},
            textColor={95,95,95},
            textString="%window s"),
          Text(
            extent={{30,40},{190,10}},
            textColor={95,95,95},
            textString="%upperLimit /s")}),
      Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>StableSignal</b>(condition=..., u=..., window=..., upperLimit=..., delayTime=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true, the Real input <b>u</b> must be <em>stable</em>:
it must not oscillate. Stability is measured by the average speed of u, the moving average of
|du/dt| over the last <b>window</b> seconds, output <b>rateAverage</b>; u is stable while it is at or below
<b>upperLimit</b>. Averaging starts <b>delayTime</b> after each rising edge of condition; it needs a full
window of the phase before the first verdict.
</p>

<ul>
<li> y = Undefined while condition is false and during the delay: the check is not applicable.</li>
<li> y = Undecided during the first window of a phase: the average does not yet cover a full window.</li>
<li> y = Satisfied while rateAverage &le; upperLimit, y = Violated while it is above.</li>
</ul>

<p>
Set delayTime to the time the system needs to reach quasi steady state, for example 600 s after a chiller
switches on, and the window to a few times the settling time of the closed loop: a valve that settles in
about 120 s suggests window = 360 s. With the output rateAverage one sees how close the signal comes to
the limit and can adjust upperLimit.
</p>

<h4>Implementation</h4>
<p>
du/dt is approximated with a first-order filter (time constant <b>Td</b>, default 0.1 s; see Choosing Td). Its absolute value is
integrated from the start of each phase, and the moving average is the difference of that integral over the last
window, <code>(I(t) - I(t - window))/window</code>. This avoids the state events that a test on changes of direction
would generate. The filter is started in steady state and always sees u: the original held its input at 0 while the
check did not apply, and the step to u at the start of a phase (290 K for a temperature in kelvin) put a derivative
spike into the first window -- harmless during that window, but at the instant it was full the spike was still at its
edge, and the average read 290 K / window for a few seconds: a violation that never happened. The original averaged with
<a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">SignalAnalysis.MovingAverage</a>, which integrates
<code>u - delay(u, window)</code>: its numerical error never decays, and over a long run (or a pulsed condition, whose
derivative spike at every start is not cancelled exactly by its delayed copy) the average drifts by tens of percent
with the solver's step sequence. The difference of the integral has no such drift. Parameter <b>h</b> adds a hysteresis: once unstable, u counts as stable again only at
or below upperLimit - h, which avoids chattering verdicts at the limit.
</p>

<h4>Choosing Td</h4>
<p>
The filter is <code>s/(1 + Td s)</code>: it follows u only on time scales well above Td, and the check measures what
the filter lets through, not the signal's own rate of change.
</p>
<ul>
<li> <b>A sine</b> of angular frequency &omega; reaches |du/dt| with the gain <code>1/sqrt(1 + (&omega; Td)&sup2;)</code>, so
     rateAverage reads low by that factor: 0.1 % at &omega; Td = 0.045, 29 % at &omega; Td = 1.</li>
<li> <b>A move faster than Td is smeared</b>, and back-and-forth movements within about Td partly cancel before the
     absolute value is taken: the average reads closer to the net change than to the travel. Measured (Chaperone,
     2026-11-19): a level with an inverse response, (1 - 0.1 s&middot;s)/(1 + 0.2 s&middot;s)&sup2; after a 0.1 m step, dips
     by 7.5 mm within 67 ms and then rises; over a 1 s window its travel is 0.109 m. With Td = 1 s the block read
     rateAverage = 0.053 m/s; with Td = 0.01 s, 0.1087 m/s. A requirement checked with a filter as long as its window
     passed where the signal violated it.</li>
<li> <b>The rule:</b> Td at most a tenth of the fastest time constant of the movements the requirement means to count,
     and at most a hundredth of <b>window</b>. A window of minutes on a building's temperatures is met by the default;
     a window of a second on a mechanical or a level loop needs Td = window/100 or less.</li>
<li> <b>Not smaller than needed:</b> the filter is a state with time constant Td, which the solver has to resolve;
     a small Td on a long run of a slow signal costs steps and accuracy for nothing. Measured on
     <a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.StableSignal\">Examples.Elementary.ChecksInFixedWindow.StableSignal</a>
     (a 120 s sine, a 360 s window, an hour): at 100 times the rtol the final rateAverage moves by 0.26 % with Td = 0.1 s
     and by 0.01 % with Td = 1 s, which the rule gives there and the example sets. Fast noise on u (a measured signal, a
     chattering controller) passes a small Td and counts in |du/dt|: there a Td above the noise's time scale is the
     point, and the requirement's limit has to allow for it.</li>
</ul>
<p>
The default is 0.1 s since version 0.18.0. It was 1 s before, the original's fixed value, which is negligible for the
windows of minutes it was written for and wrong for windows of a few seconds. A model that relied on the old default
and wants its old results sets <code>Td = 1</code>.
</p>

<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is <code>(upperLimit - rateAverage)/scale</code>.
With h = 0 (the default), margin &ge; 0 exactly when the check holds. With h &gt; 0, the verdict stays Violated
while the margin lies between 0 and h/scale after a violation, so the sign of the margin is no longer the
verdict there. During the first window of a phase the margin is provisional (rateAverage is 0 then); a
consumer takes the worst value over the decided points only.
</p>

<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.StableSignal\">Examples.Elementary.ChecksInFixedWindow.StableSignal</a>
and, with the moving average and the margin asserted in closed form,
<a href=\"modelica://Requirements.Examples.Elementary.Margin.StableSignal\">Examples.Elementary.Margin.StableSignal</a>.
</p>

<h4>Origin</h4>
<p>
Ported in version 0.13.0 from block <code>Buildings_Requirements.StableContinuousSignal</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, Lawrence Berkeley National Laboratory, 2024-2025). Parameters <code>T</code> and <code>t</code> of the
original are <b>window</b> and <b>upperLimit</b> here, the activation input and its delay are <b>condition</b> and
<b>delayTime</b>. Changes besides those listed in
<a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>: the hysteresis is a parameter
<b>h</b> with default 0 (the original fixed it to upperLimit/20) so that the margin's sign is the verdict, and
the derivative filter's time constant is a parameter <b>Td</b> (fixed to 1 s in the original; default 1 s up to
version 0.17.0, 0.1 s from 0.18.0, see Choosing Td), the moving
average is the difference of an integral instead of <code>SignalAnalysis.MovingAverage</code>, and the derivative filter
always sees u instead of 0 while inactive (see Implementation for both).
Copyright (c) 1998-2024 Modelica Association, International Building Performance Simulation Association (IBPSA),
The Regents of the University of California, through Lawrence Berkeley National Laboratory, and contributors;
see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"));
  end StableSignal;

  block RegionFraction
    "In every true condition phase, the weighted fraction of n places where a check holds must stay within a lower and an upper limit"
    extends Requirements.Interfaces.PartialCheck(final check=fraction >= fractionMin and fraction <= fractionMax);
    import Requirements.Types.Property;

    parameter Integer n(min=1) = 1 "Number of places (nodes, cells or layers of a discretized region)";
    parameter Real weight[n](each min=0) = fill(1, n)
      "Weight of each place, its share of the region (volume, area or length; only the ratios count)";
    parameter Real fractionMin(min=0, max=1) = 0
      "Smallest permitted fraction of the region where checks holds (0: no lower limit)";
    parameter Real fractionMax(min=0, max=1) = 1
      "Largest permitted fraction of the region where checks holds (1: no upper limit)";
    Modelica.Blocks.Interfaces.BooleanInput checks[n]
      "Per place: = true where the checked state holds"
      annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
    Real fraction "Weighted fraction of the region where checks holds (0 to 1)";
  protected
    final parameter Real weightSum = sum(weight) "Sum of the weights";
  equation
    assert(weightSum > 0, "RegionFraction: the weights must not all be zero");
    assert(fractionMin <= fractionMax, "RegionFraction: fractionMin <= fractionMax required");
    fraction = sum(if checks[i] then weight[i] else 0 for i in 1:n)/weightSum;
    y = if condition then (if check then Property.Satisfied else Property.Violated) else Property.Undefined;
    // a limit left at its default (0 below, 1 above) bounds nothing, so it does not enter the margin; 1 is the
    // largest distance a fraction can have
    robustness = min(if fractionMin > 0 then fraction - fractionMin else 1,
                     if fractionMax < 1 then fractionMax - fraction else 1);

    annotation (defaultComponentName="regionFraction1",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-180,70},{-120,20}}, lineColor={95,95,95}, fillColor={0,140,72}, fillPattern=FillPattern.Solid),
          Rectangle(extent={{-120,70},{-60,20}}, lineColor={95,95,95}, fillColor={0,140,72}, fillPattern=FillPattern.Solid),
          Rectangle(extent={{-60,70},{0,20}}, lineColor={95,95,95}, fillColor={238,46,47}, fillPattern=FillPattern.Solid),
          Rectangle(extent={{0,70},{60,20}}, lineColor={95,95,95}, fillColor={0,140,72}, fillPattern=FillPattern.Solid),
          Text(
            extent={{70,70},{190,20}},
            textColor={95,95,95},
            textString="%fractionMax")}),
      Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>RegionFraction</b>(condition=..., n=..., checks=..., weight=..., fractionMin=..., fractionMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
A spatial measure: the counterpart over a region of
<a href=\"modelica://Requirements.ChecksInFixedWindow.MaxDuration\">MaxDuration</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow.MinDuration\">MinDuration</a> over time. The region is
discretized into <b>n</b> places (the nodes of a pipe, the cells of a wall, the layers of a plate), each with a
<b>weight</b>, its share of the region (default: all equal). The Boolean vector input <b>checks</b> tells at each
place whether the checked state holds there. Output <b>fraction</b> is the weighted fraction of the region where it
holds:
</p>

<pre>   fraction = sum(weight[i] for checks[i]) / sum(weight)</pre>

<p>
In every duration where the Boolean input <b>condition</b> is true, property output y = Satisfied while
<b>fractionMin</b> &le; fraction &le; <b>fractionMax</b> and y = Violated otherwise; while condition is false,
y = Undefined. A requirement such as \"the wall temperature shall be above 80 &deg;C over at most 10 % of the
wall\" is <code>checks[i] = T[i] &gt; 353.15</code>, <code>fractionMax = 0.1</code>; \"over at least 90 %\" is
<code>fractionMin = 0.9</code>. The check holds at each instant; the verdict over a run is the worst instant, as for
<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a>.
</p>

<p>
The weights are those of the discretization: a finite-volume pipe's cells weigh their volume (or length), a
nodal discretization a node's share of the region (half a cell at either end). A fraction of places with equal
weights is a fraction of the region only on a uniform grid.
</p>

<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the distance of the fraction to the
nearer limit, <code>min(fraction - fractionMin, fractionMax - fraction)</code>, divided by parameter <b>scale</b>
(a fraction too: <code>scale = 0.02</code> is a tolerance of 2 %). A limit left at its default (fractionMin = 0,
fractionMax = 1) bounds nothing and does not enter the margin; with neither set, the robustness is 1. The fraction
moves in steps of a place's weight, so the margin does too.
</p>

<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.RegionFraction\">Examples.Elementary.ChecksInFixedWindow.RegionFraction</a>.
</p>

<h4>Origin</h4>
<p>
New in this library: Chaperone's spatial-measure requirement shape <code>RegionFraction</code> (\"&lt;state&gt; shall
be ... over at least / at most &lt;p&gt; % of the region\"), which Chaperone decides in Python over a field
solver's places and this block decides over the places of a Modelica model.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end RegionFraction;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics={
        Line(
          points={{-88,-40},{-60,-40},{-60,40},{60,40},{60,-40},{90,-40}},
          color={0,0,0},
          smooth=Smooth.None),
        Rectangle(
          extent={{-40,0},{40,-40}},
          lineColor={175,175,175},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-40,-40},{-60,-40},{-60,-40}},
          color={175,175,175},
          smooth=Smooth.None),
        Line(
          points={{60,-40},{40,-40},{40,-40}},
          color={175,175,175},
          smooth=Smooth.None)}), Documentation(info="<html>
<p>
This library provides blocks that check properties in <b>fixed windows</b>
defined by the true value of Boolean input variable <b>condition</b>.
Whenever this variable is true, the check is performed.
Blocks performing checks in a sliding time window are provided in sublibrary
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>.
</p>

<p>
All blocks of this library have the following interface:
</p>

<ul>
<li> Boolean input <b>condition</b>. If true, the check is performed.
     Typically, condition is the output of a time locator from library
     <a href=\"modelica://Requirements.TimeLocators\">TimeLocators</a>.</li>

<li> Boolean input <b>check</b> is a Boolean expression that must be true
     according to the property check of the particular block. The blocks
     <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>,
     <a href=\"modelica://Requirements.ChecksInFixedWindow.GreaterEqual\">GreaterEqual</a> and
     <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a> (ported from the Modelica
     Buildings_Requirements library in version 0.13.0) form check from their Real inputs instead, and apply it only
     <b>delayTime</b> after each rising edge of condition. </li>

<li> Property output <b>y</b> is of enumeration type 
     <a href=\"modelica://Requirements.Types.Property\">Property</a>.
     If the check is successful, y = Property.Satisfied. If the check fails,
     y = Property.Violated. If neither of the two properties hold yet inside a true
     condition phase (a duration not yet reached, a count still below its minimum),
     y = Property.Undecided. While condition = false, and before the first true condition phase,
     y = Property.Undefined: the check is not applicable (before version 0.8.0 this was Undecided
     too; the two are distinguished so that a combination of checks and a requirement over a set
     of components can leave the inapplicable ones out, see
     <a href=\"modelica://Requirements.Types.Property\">Property</a>). A block that decides at the
     end of a condition phase (the duration and count checks) keeps that verdict on y after the
     phase, until the next phase starts.</li>
</ul>
</html>"));
end ChecksInFixedWindow;
