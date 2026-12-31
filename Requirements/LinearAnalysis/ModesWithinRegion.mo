within Requirements.LinearAnalysis;
block ModesWithinRegion "Every mode of a mode table inside a polygon of the (Re, Im) plane: Property and margin, constant over the run"
  import Requirements.Types.Property;
  parameter Integer nModes(min=0) "The number of modes";
  parameter Real f[nModes] "Natural frequencies [Hz]";
  parameter Boolean damped = true "= false: the table has no damping; the region is then Undefined (the real parts are unknown)";
  parameter Real zeta[nModes] = zeros(nModes) "Damping ratios [1]";
  parameter Real polygon[:, 2] "The region's vertices (Re [1/s], Im [rad/s])";
  parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale, in 1/s";
  final parameter Real re[nModes] = eigenvaluesOfModes(f, if damped then zeta else zeros(nModes))
    "Real parts -zeta*w of the modes (0 for an undamped table)";
  final parameter Real im[nModes] = {2*Modelica.Constants.pi*f[k]*sqrt(1 - (if damped then zeta[k]^2 else 0)) for k in 1:nModes}
    "Imaginary parts w*sqrt(1 - zeta^2) of the modes";
  final parameter Real m[nModes] = regionMargins(polygon, re, im, nModes)
    "The signed distance to the polygon per mode (the least of the mode and its conjugate)";
  final parameter Property p[nModes] = {if not damped then Property.Undefined elseif m[k] >= 0 then Property.Satisfied else Property.Violated for k in 1:nModes}
    "The property per mode (Undefined for an undamped table)";
  final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
  final parameter Real marginFixed = worstMargin(p, m)/scale "The least signed distance over the modes, over scale";
  Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
  Requirements.Interfaces.MarginOutput margin "Normalized margin: the least signed distance over the modes, constant"
    annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
equation
  y = yFixed;
  margin = marginFixed;
  annotation (defaultComponentName="modeRegion",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Text(extent={{-180,60},{180,-60}}, textString="modes in D", textColor={0,0,0})}),
    Documentation(info="<html>
<p><a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a> over a
mode table: each mode's eigenvalue <code>-&zeta;&omega; &plusmn; j&omega;&radic;(1-&zeta;&sup2;)</code> and its
signed distance to the polygon, positive inside. Undefined for a table without damping.</p>
<p>The eigenvalues are computed with <a href=\"modelica://Requirements.LinearAnalysis.eigenvaluesOfModes\">eigenvaluesOfModes</a> from the natural frequencies <code>f</code> [Hz] and
damping ratios <code>zeta</code>, which are typically read from the table with <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>. The distances
are computed by <a href=\"modelica://Requirements.LinearAnalysis.regionMargins\">regionMargins</a> for each mode and its conjugate (the smaller counts), so a polygon need not
be symmetric about the real axis. A mode with <code>m &ge; 0</code> is Satisfied, otherwise Violated; the fold over
the modes is <code>and4All</code> and the <code>margin</code> output is the least distance over the decided modes
(see <a href=\"modelica://Requirements.LinearAnalysis.worstMargin\">worstMargin</a>) divided by <code>scale</code>, both constant over the run. Connect <code>y</code> to a
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "4e717ec51a01759f40e101dd51e3103ff9e730d4970a69ebc8d08de01ccbb01f",
      effects = {
        __CMP_Effect(id = "linear-modes-within-region.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-modes-within-region.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nModes = 1, 2; damped = false; scale = 0.5",
            evidence = "report sec 3.6; 5 tests in Testing.LinearAnalysis.ModesWithinRegion")}),
        __CMP_Effect(id = "linear-modes-within-region.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-modes-within-region.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nModes = 1, 2; damped = false; scale = 0.5",
            evidence = "report sec 3.6; 5 tests in Testing.LinearAnalysis.ModesWithinRegion")})}));
end ModesWithinRegion;
