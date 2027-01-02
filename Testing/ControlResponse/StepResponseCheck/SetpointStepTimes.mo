within Testing.ControlResponse.StepResponseCheck;
model SetpointStepTimes "The setpoint steps and is the reference too: the rise time of 0.533 s and the delay time of 0.667 s keep their bounds of 1 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.2, 2, 2.4, 3.2, 3.6, 4},
    y0={0, 0, -0.2, 1, 1.4, 0.8, 1.1, 1},
    slope={0, -1, 1.5, 1, -0.75, 0.75, -0.25, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The stepping signal"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    T_window=4,
    metric=Requirements.Types.StepMetric.RiseTime,
    bound=1,
    target=Requirements.Types.StepTarget.Reference,
    yRef=r_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck delay(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    T_window=4,
    metric=Requirements.Types.StepMetric.DelayTime,
    bound=1,
    target=Requirements.Types.StepTarget.Reference,
    yRef=r_.y) "The same with the delay time"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 1.933},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict on the rise time against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckProperty delayCheck(
    actual=delay.y,
    t={0, 1, 1.667},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict on the delay time against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and delayCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The setpoint steps and is the reference too: the rise time of 0.533 s and the delay time of 0.667 s keep their bounds of 1 s.</p>
<p>MC/DC role: pairs with <code>PushedAwayLittle</code> for the step of the reference: judged as with <code>target = Stepping</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.rise-time/verdict"}));
end SetpointStepTimes;
