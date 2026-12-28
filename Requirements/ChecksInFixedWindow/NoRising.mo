within Requirements.ChecksInFixedWindow;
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
