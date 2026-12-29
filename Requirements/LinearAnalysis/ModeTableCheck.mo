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
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "aa5df3098a4dbf1b9de267f44543ff65f2cb5ffa875dad465ff2043a8441b8a9",
      effects = {
        __CMP_Effect(id = "linear-mode-table-check.damping", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-mode-table-check.damping/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric Damping. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 0.1, 0.2, 0.05; fBandLo = 2; damped = false; scale = 0.5",
            evidence = "report sec 3.6; 6 tests in Testing.LinearAnalysis.ModeTableCheck"),
          __CMP_Claim(id = "linear-mode-table-check.damping/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric Damping. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 0.1, 0.2, 0.05; fBandLo = 2; damped = false; scale = 0.5",
            evidence = "report sec 3.6; 6 tests in Testing.LinearAnalysis.ModeTableCheck")}),
        __CMP_Effect(id = "linear-mode-table-check.real-part", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-mode-table-check.real-part/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric RealPart. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nModes = 2; bound = -0.5",
            evidence = "report sec 3.6; Testing.LinearAnalysis.ModeTableCheck.RealPart"),
          __CMP_Claim(id = "linear-mode-table-check.real-part/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric RealPart. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nModes = 2; bound = -0.5",
            evidence = "report sec 3.6; Testing.LinearAnalysis.ModeTableCheck.RealPart")}),
        __CMP_Effect(id = "linear-mode-table-check.time-constant", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-mode-table-check.time-constant/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric TimeConstant. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 1",
            evidence = "report sec 3.6; Testing.LinearAnalysis.ModeTableCheck.TimeConstant"),
          __CMP_Claim(id = "linear-mode-table-check.time-constant/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric TimeConstant. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 1",
            evidence = "report sec 3.6; Testing.LinearAnalysis.ModeTableCheck.TimeConstant")}),
        __CMP_Effect(id = "linear-mode-table-check.frequency-min", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-mode-table-check.frequency-min/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMin. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 0.5; damped = false",
            evidence = "report sec 3.6; 2 tests in Testing.LinearAnalysis.ModeTableCheck"),
          __CMP_Claim(id = "linear-mode-table-check.frequency-min/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMin. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 0.5; damped = false",
            evidence = "report sec 3.6; 2 tests in Testing.LinearAnalysis.ModeTableCheck")}),
        __CMP_Effect(id = "linear-mode-table-check.frequency-max", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-mode-table-check.frequency-max/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMax. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 2; meffMin = 0.1; damped = false",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.ModeTableCheck"),
          __CMP_Claim(id = "linear-mode-table-check.frequency-max/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMax. Definition: two modes of 1 Hz with a damping ratio of 0.1 and 3 Hz with 0.3; the eigenvalues are -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nModes = 2; bound = 2; meffMin = 0.1; damped = false",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.ModeTableCheck")})}));
end ModeTableCheck;
