within Testing.ControlResponse.StepResponseCheck;
model PushedAwayReturnsLate "The response rests at 0.8 for the reference 1, a disturbance takes it to -0.2, and it returns: half the way is reached 2.1 s after the step, later than the bound of 2 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 3.2},
    y0={0.8, 0.8, -0.2, 1},
    slope={0, -1, 1, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    target=Requirements.Types.StepTarget.Reference,
    yRef=1,
    metric=Requirements.Types.StepMetric.DelayTime,
    bound=2,
    T_window=4) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rests at 0.8 for the reference 1, a disturbance takes it to -0.2, and it returns: half the way is reached 2.1 s after the step, later than the bound of 2 s.</p>
<p>MC/DC role: pairs with <code>PushedAwayDelayTime</code>: the response moves away from its reference first, and that reaches no level</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.delay-time/verdict"}));
end PushedAwayReturnsLate;
