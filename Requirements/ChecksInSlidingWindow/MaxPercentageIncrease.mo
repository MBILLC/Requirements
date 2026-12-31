within Requirements.ChecksInSlidingWindow;
block MaxPercentageIncrease
  "In every sliding time window, the percentage increase of the input is limited"

  parameter SI.Time window(min=Modelica.Constants.eps)
    "Length of sliding time window (> 0)";
  parameter Real upperPercentageLimit(min=Modelica.Constants.eps)
    "(in [%]) In sliding time window, percentageIncrease <= upperPercentageLimit of input u required";
  parameter Real u_small = 1e-10
    "Small number to guard against a division by zero";

  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true if percentageIncrease <= upperPercentageLimit"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));

  Modelica.Blocks.Interfaces.RealOutput percentageIncrease
    "Increase of the input signal in the sliding time window in [%]"
   annotation (Placement(transformation(extent={{100,-70},{120,-50}})));

  parameter Real scale(min=Modelica.Constants.eps) = 1
    "Scale of the margin: margin = (upperPercentageLimit - percentageIncrease)/scale, with scale the requirement's tolerance (1 = raw)"
    annotation(Dialog(tab="Margin"));
  parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
    annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
  Requirements.Interfaces.MarginOutput margin = (upperPercentageLimit - percentageIncrease)/scale if computeMargin
    "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
    annotation (Placement(transformation(extent={{100,-100},{120,-80}})));
  Modelica.Blocks.Interfaces.RealInput u "Real input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
protected
  Real u_delayed "Input u delayed by window (value at the start of the sliding time window)";
equation
  assert(u_small > 0, "u_small > 0 required");
  u_delayed = delay(u, window);
  percentageIncrease = 100*(u - u_delayed)/noEvent(max( abs(u_delayed), u_small));
  y = percentageIncrease <= upperPercentageLimit;

  annotation (defaultComponentName="maxIncrease1",Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics), Icon(coordinateSystem(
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
        Rectangle(
          extent={{-90,46},{90,-4}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,76},{90,51}},
          lineColor={95,95,95},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          horizontalAlignment=TextAlignment.Left,
          textString="window"),
        Text(
          extent={{-90,36},{90,6}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="%window s"),             Text(
          extent={{-150,109},{150,149}},
          lineColor={175,175,175},
          textString="%name"),
        Rectangle(
          extent={{-90,-39},{90,-89}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,-49},{90,-79}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="%upperPercentageLimit %%"),
        Text(
          extent={{-90,-12},{90,-37}},
          lineColor={95,95,95},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="increase <=",
          horizontalAlignment=TextAlignment.Left),
        Line(points={{56,56},{82,56}}, color={135,135,135}),
        Line(points={{78,91},{78,56}}, color={255,0,0}),
        Line(points={{42,50},{54,55},{66,64},{71,75},{73,85},{75,89},{82,93},{94,
              93}}, color={0,0,0})}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
percentageIncreaseLimited = <b>MaxPercentageIncrease</b>(window=..., upperPercentageLimit=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In any (sliding) time window of length <b>window</b>, the percentage increase of input <b>u</b>
is limited by parameter <b>upperPercentageLimit</b>, that is
</p>
<blockquote><pre>
percentageIncrease(t) = 100*(u(t) - u(t-window)/max(|u(t-window)|,u<sub>small</sub>), if t &ge; t<sub>0</sub> + window
                      = 100*(u(t) - u(t<sub>0</sub>)/max(|u(t<sub>0</sub>)|,u<sub>small</sub>), if t &lt; t<sub>0</sub> + window
                 y(t) = percentageIncrease(t) &le; upperPercentageLimit
</pre></blockquote>
<p>
Whenever this property is fulfilled, Boolean output y = true,
otherwise y = false.
</p>

<p>
The denominator of the percentageIncrease uses the max(...,u<sub>small</sub>)) construction to
guard against division by 0.
</p>

<p>
Note, percentageIncrease and upperPercentageLimit have unit [%].
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxPercentageIncrease\">example</a> calling the block as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxPercentageIncrease1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxPercentageIncrease2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>upperPercentageLimit - percentageIncrease</code> (in %)</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "cd40c1ea3221c02526c363f7f5d38172fa025f011ef4cca94a64529ac0e40130",
      effects = {
        __CMP_Effect(id = "sliding-max-percentage-increase.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-percentage-increase.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: 100*(u(t) - u(t - window))/|u(t - window)| of a piecewise constant u",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: window = 4; upperPercentageLimit = 25, 50; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 6 tests in Testing.ChecksInSlidingWindow.MaxPercentageIncrease")}),
        __CMP_Effect(id = "sliding-max-percentage-increase.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-percentage-increase.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: 100*(u(t) - u(t - window))/|u(t - window)| of a piecewise constant u",
            tolerance = "1e-4 absolute, checked in every establishing test",
            domain = "as run: window = 4; upperPercentageLimit = 25, 50; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.3; 5 tests in Testing.ChecksInSlidingWindow.MaxPercentageIncrease"),
          __CMP_Claim(id = "sliding-max-percentage-increase.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.3; Testing.ChecksInSlidingWindow.MaxPercentageIncrease.NoMargin")}),
        __CMP_Effect(id = "sliding-max-percentage-increase.percentage-increase", provides = {"percentageIncrease"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-percentage-increase.percentage-increase/definition",
            referent = "closed-form",
            statement = "The output percentageIncrease equals the value computed outside the library from the definition, at every check instant. Definition: 100*(u(t) - u(t - window))/|u(t - window)| of a piecewise constant u",
            tolerance = "1e-4 absolute, checked in every establishing test",
            domain = "as run: window = 4; upperPercentageLimit = 25, 50; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 6 tests in Testing.ChecksInSlidingWindow.MaxPercentageIncrease")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "before the end of the first window the change counts from the initial value"}));
end MaxPercentageIncrease;
