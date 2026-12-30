within Requirements.ChecksInFixedWindow;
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
          fillPattern=FillPattern.Solid)}),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "8c89272e04e2828e26ed38fca93b440c0f2cc8dc20d66535d4d30c7d4121cf72",
      effects = {
        __CMP_Effect(id = "fixed-when-changing.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-when-changing.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the value of check at the last change of the condition",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: scale = 1, 0.5; computeMargin = true, false; useUncertainty = true, false",
            evidence = "report sec 3.2; 8 tests in Testing.ChecksInFixedWindow.WhenChanging")}),
        __CMP_Effect(id = "fixed-when-changing.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-when-changing.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the value of check at the last change of the condition",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: scale = 1, 0.5; computeMargin = true; useUncertainty = true, false",
            evidence = "report sec 3.2; 7 tests in Testing.ChecksInFixedWindow.WhenChanging"),
          __CMP_Claim(id = "fixed-when-changing.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.WhenChanging.NoMargin")}),
        __CMP_Effect(id = "fixed-when-changing.in-band", provides = {"inBand"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-when-changing.in-band/definition",
            referent = "closed-form",
            statement = "The flag inBand equals the value computed outside the library from the definition, at every check instant. Definition: the value of check at the last change of the condition",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: scale = 1; computeMargin = true; useUncertainty = true",
            evidence = "report sec 3.2; 4 tests in Testing.ChecksInFixedWindow.WhenChanging")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end WhenChanging;
