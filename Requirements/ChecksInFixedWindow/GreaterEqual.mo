within Requirements.ChecksInFixedWindow;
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
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "f921d44c056b976b29666ce1060190ccb4a95f9cb7f1ef8e39aae8b831b053b9",
      effects = {
        __CMP_Effect(id = "fixed-greater-equal.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-greater-equal.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: u_max - u_min >= 0, evaluated by hand on steps of both inputs",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: delayTime = 0, 1.5; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 6 tests in Testing.ChecksInFixedWindow.GreaterEqual")}),
        __CMP_Effect(id = "fixed-greater-equal.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-greater-equal.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: u_max - u_min >= 0, evaluated by hand on steps of both inputs",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: delayTime = 0, 1.5; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 5 tests in Testing.ChecksInFixedWindow.GreaterEqual"),
          __CMP_Claim(id = "fixed-greater-equal.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.GreaterEqual.NoMargin")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end GreaterEqual;
