within Requirements.ChecksInFixedWindow;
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
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "648d34df6a161571d19239d36ed69addbac565a49889ccaff5864032fdb9dbf7",
      effects = {
        __CMP_Effect(id = "fixed-within-band.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-within-band.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: min(u - u_min, u_max - u) >= 0, evaluated by hand on steps of u",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: u_min = -1; u_max = 1; delayTime = 0, 1.5; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 6 tests in Testing.ChecksInFixedWindow.WithinBand")}),
        __CMP_Effect(id = "fixed-within-band.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-within-band.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: min(u - u_min, u_max - u) >= 0, evaluated by hand on steps of u",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: u_min = -1; u_max = 1; delayTime = 0, 1.5; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 5 tests in Testing.ChecksInFixedWindow.WithinBand"),
          __CMP_Claim(id = "fixed-within-band.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.WithinBand.NoMargin")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end WithinBand;
