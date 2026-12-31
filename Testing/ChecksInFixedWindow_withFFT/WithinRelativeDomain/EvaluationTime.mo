within Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain;
model EvaluationTime "The evaluation instant of printViolations comes while the second buffer is being filled, and the run goes on"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  inner Requirements.Verify.PrintViolations printViolations(
    useEvaluationTime=true,
    evaluationTime=3.53) "The evaluation instant of the model"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 1.5, 3, 3.5}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain dut(
    condition=condition_.y,
    u=0.3 + (if time < 2.5 then 1 else 2)*sin(4*Modelica.Constants.pi*time) + 0.2*sin(12*Modelica.Constants.pi*time),
    f_resolution=1,
    storeFFTonFile=false,
    scale=1,
    f_max=10,
    f_base=2,
    maxAmplitude=[0, 1000; 10, 1000]) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 2, 3.53},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={0.9},
    tol=2e-3,
    active=time > 2 and time < 3) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The evaluation instant of <code>printViolations</code> comes while the second buffer is being filled, and the run goes on.</p>
<p>MC/DC role: <code>evaluationTime</code> takes the place of the last event: the verdict falls from Satisfied to Undecided at 3.53 s, as in <code>EndsWhileFilling</code>, and stays there: the documented verdict after an FFT of a partly filled buffer</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-relative-domain.margin/definition",
      "spectrum-within-relative-domain.verdict/evaluation-time"}));
end EvaluationTime;
