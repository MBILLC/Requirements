within Requirements.LinearAnalysis;
block ModeTableCheck "One eigenvalue predicate over every mode of a mode table (optionally in a frequency band, optionally above an effective-mass fraction): Property and margin, constant over the run"
  import Requirements.Types.Property;
  import Requirements.Types.EigenMetric;
  parameter Integer nModes(min=0) "The number of modes (the table's rows)";
  parameter Real f[nModes] "Natural frequencies [Hz] (readModeColumn(.., \"f\"))";
  parameter Boolean damped = true "= false: the table has no damping (a modal run without a damping matrix); the real part, the damping and the time constant are then unknown, not zero";
  parameter Real zeta[nModes] = zeros(nModes) "Damping ratios [1] (readModeColumn(.., \"zeta\")); not used when damped = false";
  parameter EigenMetric metric "The predicate";
  parameter Real bound "The bound, as for EigenvalueCheck";
  parameter Real fBandLo = 0 "The band's lower frequency [Hz] (0 = none)";
  parameter Real fBandHi = 0 "The band's upper frequency [Hz] (0 = none)";
  parameter Real meff[nModes] = ones(nModes) "Effective-mass fractions [1] in the direction of interest (readModeColumn(.., \"meff_z\")); all 1 = no filter";
  parameter Real meffMin = 0 "Only the modes carrying at least this effective-mass fraction are checked (0 = every mode)";
  parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale";
  final parameter Boolean known = damped or metric == EigenMetric.FrequencyMin or metric == EigenMetric.FrequencyMax "The predicate is decided by the table (false: a damping-dependent predicate on an undamped table)";
  final parameter Real re[nModes] = eigenvaluesOfModes(f, if damped then zeta else zeros(nModes)) "-zeta w (0 for an undamped table: never read)";
  final parameter Real im[nModes] = {2*Modelica.Constants.pi*f[k]*sqrt(1 - (if damped then zeta[k]^2 else 0)) for k in 1:nModes}
    "Imaginary parts w*sqrt(1 - zeta^2) of the modes";
  final parameter Property pAll[nModes] = propertyPerMode(metric, bound, fBandLo, fBandHi, re, im, nModes) "The property per mode before the mass filter";
  final parameter Property p[nModes] = {if known and meff[k] >= meffMin then pAll[k] else Property.Undefined for k in 1:nModes} "The property per mode (Undefined outside the band, below the mass fraction, or not decided by the table)";
  final parameter Real m[nModes] = marginPerMode(metric, bound, fBandLo, fBandHi, re, im, nModes) "The raw margin per mode";
  final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
  final parameter Real marginFixed = worstMargin(p, m)/scale "The least margin over the decided modes";
  Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
  Requirements.Interfaces.MarginOutput margin "Normalized margin: the least over the modes, constant"
    annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
equation
  y = yFixed;
  margin = marginFixed;
  annotation (defaultComponentName="modeCheck",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Text(extent={{-180,60},{180,-60}}, textString="modes", textColor={0,0,0})}),
    Documentation(info="<html>
<p>The predicates of <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> over a
<b>mode table</b> -- each mode's frequency and damping ratio, as a finite-element modal run or an experimental
modal analysis gives them -- with no state matrix: a mode is the eigenvalue
<code>-&zeta;&omega; + j&omega;&radic;(1-&zeta;&sup2;)</code>
(<a href=\"modelica://Requirements.LinearAnalysis.eigenvaluesOfModes\">eigenvaluesOfModes</a>), and the per-mode
functions are the state-matrix route's, so the two give identical margins on the same modes. Read the table with
<a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>.</p>
<p>A table without a damping column (<code>damped = false</code>): the frequency predicates are decided; the
real-part, damping and time-constant predicates are Undefined (untested), because the damping is unknown -- a
modal run without a damping matrix computes none -- and zero is never used in its place.</p>
<p><code>meffMin</code> selects the modes carrying at least that fraction of the mass in the direction whose
column <code>meff</code> holds (the others Undefined), which a state matrix cannot carry.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ModeTableCheck;
