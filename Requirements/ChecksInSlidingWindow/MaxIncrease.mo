within Requirements.ChecksInSlidingWindow;
block MaxIncrease
  "In every sliding time window, the increase of the input is limited"

  parameter SI.Time window(min=Modelica.Constants.eps)
    "Length of sliding time window (> 0)";
  parameter Real upperLimit(min=Modelica.Constants.eps)
    "In sliding time window, increase <= upperLimit of input u required";

  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true if increase <= upperLimit"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));

  Modelica.Blocks.Interfaces.RealOutput increase
    "Increase of the input signal in the sliding time window"
   annotation (Placement(transformation(extent={{100,-70},{120,-50}})));

  parameter Real scale(min=Modelica.Constants.eps) = 1
    "Scale of the margin: margin = (upperLimit - increase)/scale, with scale the requirement's tolerance (1 = raw)"
    annotation(Dialog(tab="Margin"));
  parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
    annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
  Requirements.Interfaces.MarginOutput margin = (upperLimit - increase)/scale if computeMargin
    "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
    annotation (Placement(transformation(extent={{100,-100},{120,-80}})));
  Modelica.Blocks.Interfaces.RealInput u "Real input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));

equation
  increase = u - delay(u,window);
  y = increase <= upperLimit;

  annotation (defaultComponentName="upperLimit1",Diagram(coordinateSystem(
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
          textString="%upperLimit"),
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
increaseLimited = <b>MaxIncrease</b>(window=..., upperLimit=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In any (sliding) time window of length <b>window</b>, the increase of input <b>u</b>
is limited by parameter <b>upperLimit</b>, that is
</p>
<blockquote><pre>
increase(t) = u(t) - u(t-window)
       y(t) = increase(t) &le; upperLimit
</pre></blockquote>
<p>
Whenever this property is fulfilled, Boolean output y = true,
otherwise y = false:
</p>

<p>
Hereby it is assumed that u(t-window) = u(t<sub>0</sub>) for
t<sub>0</sub> &le; t &lt; t<sub>0</sub> + window, where t<sub>0</sub> is the
start time of the simulation.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxIncrease\">example</a> calling the block as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxIncrease1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxIncrease2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>upperLimit - increase</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
end MaxIncrease;
