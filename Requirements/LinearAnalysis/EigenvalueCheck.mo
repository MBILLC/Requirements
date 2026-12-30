within Requirements.LinearAnalysis;
block EigenvalueCheck "One eigenvalue predicate over every mode of a state matrix (optionally in a frequency band): Property and margin, constant over the run"
  import Requirements.Types.Property;
  import Requirements.Types.EigenMetric;
  parameter Integer nx(min=0) "The number of states: the size of A (a plain parameter, so that A itself need not be evaluated when the model is translated -- some tools refuse to evaluate the impure file read at flattening)";
  parameter Real A[nx, nx] "The state matrix (readStateMatrix on the linearisation file)";
  parameter EigenMetric metric "The predicate";
  parameter Real bound "The bound: a real part [1/s] the modes stay below, a damping ratio [1] they reach, a frequency [Hz] they reach or stay below, a time constant [s] the slowest stays below";
  parameter Real fBandLo = 0 "The band's lower frequency [Hz] (0 = none): only the modes with a frequency above it are checked";
  parameter Real fBandHi = 0 "The band's upper frequency [Hz] (0 = none): only the modes with a frequency below it are checked";
  parameter Real tauSlow = 0 "The slowest expected time constant [s] (the integrator rule); 0 = roundoff";
  parameter Real tauFast = 0 "The fastest expected time constant [s] (the parasitic cut); 0 = none";
  parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale, the requirement's tolerance in the metric's unit";
  final parameter Real re[nx] = modesRe "Real parts of the modes kept";
  final parameter Real im[nx] = modesIm "Imaginary parts of the modes kept";
  final parameter Integer n = modesN "The number of modes kept";
  final parameter Property p[nx] = propertyPerMode(metric, bound, fBandLo, fBandHi, re, im, n) "The property per mode (Undefined outside the band and beyond n)";
  final parameter Real m[nx] = marginPerMode(metric, bound, fBandLo, fBandHi, re, im, n) "The raw margin per mode (-inf for a non-decaying mode against a time constant)";
  final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
  final parameter Real marginFixed = worstMargin(p, m)/scale "The least margin over the decided modes (-inf when a violated mode has none)";
  Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
  Requirements.Interfaces.MarginOutput margin "Normalized margin: the least over the modes, constant"
    annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
protected
  parameter Real modesRe[nx](each fixed=false) "Real parts of the modes, computed at initialization by modes()";
  parameter Real modesIm[nx](each fixed=false) "Imaginary parts of the modes, computed at initialization by modes()";
  parameter Integer modesN(fixed=false) "Number of modes kept, computed at initialization by modes()";
initial equation
  (modesRe, modesIm, modesN) = modes(A, tauSlow, tauFast);
equation
  y = yFixed;
  margin = marginFixed;
  annotation (defaultComponentName="eigen",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Text(extent={{-180,60},{180,-60}}, textString="eig(A)", textColor={0,0,0})}),
    Documentation(info="<html>
<p>One eigenvalue predicate over the modes of a state matrix read from a linearization file, evaluated
once on parameters and emitted as a constant <code>Property</code> and <code>margin</code>:</p>
<ul>
<li><code>RealPart</code>: every mode's real part below <code>bound</code> [1/s]; margin <code>bound - Re</code>.</li>
<li><code>Damping</code>: every mode's damping ratio <code>-Re/|&lambda;|</code> at least <code>bound</code>; margin the difference.</li>
<li><code>FrequencyMin</code> / <code>FrequencyMax</code>: every mode's frequency <code>|&lambda;|/2&pi;</code> [Hz] at least / at most <code>bound</code>.</li>
<li><code>TimeConstant</code>: every decaying mode's <code>-1/Re</code> [s] at most <code>bound</code>; a non-decaying mode
violates it with no finite margin (<code>-inf</code>).</li>
</ul>
<p>A band (<code>fBandLo</code>, <code>fBandHi</code>) selects the modes by frequency, the others being
Undefined; no mode in the band leaves the fold Undefined (untested). The fold over the modes is
<code>and4All</code>, the margin the least over the decided modes. <code>tauSlow</code> and <code>tauFast</code>
are the slowest and fastest time constants expected of the plant (see
<a href=\"modelica://Requirements.LinearAnalysis.modes\">modes</a>).</p>
<p>Connect <code>y</code> to a <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> to have
the verdict printed by <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> at the end
of the run.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "bcc382cce2dbd12adff0596d02a5fb980121876c565fe0f0b83099dce774f68f",
      effects = {
        __CMP_Effect(id = "linear-eigenvalue-check.real-part", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-eigenvalue-check.real-part/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric RealPart. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nx = 3; bound = -0.4, -0.7; scale = 0.5",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.EigenvalueCheck"),
          __CMP_Claim(id = "linear-eigenvalue-check.real-part/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric RealPart. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nx = 3; bound = -0.4, -0.7; scale = 0.5",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.EigenvalueCheck")}),
        __CMP_Effect(id = "linear-eigenvalue-check.damping", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-eigenvalue-check.damping/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric Damping. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nx = 3; bound = 0.2, 0.3; tauSlow = 1.5; tauFast = 0.8",
            evidence = "report sec 3.6; 4 tests in Testing.LinearAnalysis.EigenvalueCheck"),
          __CMP_Claim(id = "linear-eigenvalue-check.damping/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric Damping. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nx = 3; bound = 0.2, 0.3; tauSlow = 1.5; tauFast = 0.8",
            evidence = "report sec 3.6; 4 tests in Testing.LinearAnalysis.EigenvalueCheck")}),
        __CMP_Effect(id = "linear-eigenvalue-check.frequency-min", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-eigenvalue-check.frequency-min/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMin. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nx = 3; bound = 0.1, 0.2; fBandLo = 1, 0.2",
            evidence = "report sec 3.6; 4 tests in Testing.LinearAnalysis.EigenvalueCheck"),
          __CMP_Claim(id = "linear-eigenvalue-check.frequency-min/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMin. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nx = 3; bound = 0.1, 0.2; fBandLo = 1, 0.2",
            evidence = "report sec 3.6; 4 tests in Testing.LinearAnalysis.EigenvalueCheck")}),
        __CMP_Effect(id = "linear-eigenvalue-check.frequency-max", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-eigenvalue-check.frequency-max/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMax. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nx = 3; bound = 0.3, 0.4; fBandHi = 0.2",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.EigenvalueCheck"),
          __CMP_Claim(id = "linear-eigenvalue-check.frequency-max/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric FrequencyMax. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nx = 3; bound = 0.3, 0.4; fBandHi = 0.2",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.EigenvalueCheck")}),
        __CMP_Effect(id = "linear-eigenvalue-check.time-constant", provides = {"y",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "linear-eigenvalue-check.time-constant/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric TimeConstant. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nx = 3; bound = 3, 1.5",
            evidence = "report sec 3.6; 3 tests in Testing.LinearAnalysis.EigenvalueCheck"),
          __CMP_Claim(id = "linear-eigenvalue-check.time-constant/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric TimeConstant. Definition: the state matrix is block diagonal with the eigenvalues -1 and -0.5 +/- 2i, so real part, damping ratio 0.5/sqrt(4.25), frequencies and time constants follow by hand",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: nx = 3; bound = 3, 1.5",
            evidence = "report sec 3.6; 2 tests in Testing.LinearAnalysis.EigenvalueCheck")})}));
end EigenvalueCheck;
