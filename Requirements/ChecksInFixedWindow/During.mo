within Requirements.ChecksInFixedWindow;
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
