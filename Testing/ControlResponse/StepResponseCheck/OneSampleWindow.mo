within Testing.ControlResponse.StepResponseCheck;
model OneSampleWindow "One sample per second and a window of 1 s: it closes at the sample after the disturbance"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1},
    y0={1, 0.5},
    slope={0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The stepping signal"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=1,
    T_window=1,
    metric=Requirements.Types.StepMetric.RiseTime,
    bound=1,
    target=Requirements.Types.StepTarget.Reference,
    yRef=1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck delay(
    u=u_.y,
    r=r_.y,
    samplePeriod=1,
    T_window=1,
    metric=Requirements.Types.StepMetric.DelayTime,
    bound=1,
    target=Requirements.Types.StepTarget.Reference,
    yRef=1) "The same with the delay time"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 2.5},
    expected={P.Undefined, P.Undecided, P.Undefined}) "The verdict on the rise time against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckProperty delayCheck(
    actual=delay.y,
    t={0, 1.5, 2.5},
    expected={P.Undefined, P.Undecided, P.Undefined}) "The verdict on the delay time against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and delayCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>One sample per second and a window of 1 s: it closes at the sample after the disturbance.</p>
<p>MC/DC role: pairs with <code>AtRestFallsStays</code> for a window that closes before the sample at which the disturbance is reported: Undefined at the close</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.rise-time/verdict"}));
end OneSampleWindow;
