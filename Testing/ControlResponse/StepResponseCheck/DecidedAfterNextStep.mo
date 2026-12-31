within Testing.ControlResponse.StepResponseCheck;
model DecidedAfterNextStep "The second step closes the first window; the overshoot is exceeded at the first sample of the new one"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 2, 5},
    y0={0, 1, 3},
    slope={0, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4},
    y0={0, 1, 2},
    slope={0, 0, 0}) "The stepping signal"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=1,
    metric=Requirements.Types.StepMetric.Overshoot,
    bound=0.5,
    boundIsPercent=false) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 4.5, 5.5},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The second step closes the first window; the overshoot is exceeded at the first sample of the new one.</p>
<p>MC/DC role: pairs with <code>ClosedByNextStep</code> for <code>decided</code>: the decision of the old window must not delay the one of the new window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/verdict"}));
end DecidedAfterNextStep;
