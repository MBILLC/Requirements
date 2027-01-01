within Testing.ControlResponse.DisturbanceResponseCheck;
model Event "The rising edge of a Boolean starts the window; its falling edge at 2 s does not"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.4, 2.2, 2.5, 3.1, 3.2},
    y0={1, 1, 0.2, 1, 1.3, 1, 0.98},
    slope={0, -2, 1, 1, -0.5, -0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal event_(
    y0=false,
    t={1, 2, 6}) "The event"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1,
    metric=Requirements.Types.DisturbanceMetric.PeakDeviation,
    bound=1,
    T_window=4,
    band=0.1,
    samplePeriod=0.01,
    useEvent=true,
    event=event_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 5, 6, 10},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.8},
    tol=0.025,
    active=time > 5 + 0.02 and time < 6) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={0.2},
    tol=0.025,
    active=time > 5 + 0.02 and time < 6) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal value2(
    actual=dut.value,
    y0={0.02},
    tol=0.025,
    active=time > 10 + 0.02 and time < 12) "Closed form of value"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal margin2(
    actual=dut.margin,
    y0={0.98},
    tol=0.025,
    active=time > 10 + 0.02 and time < 12) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed and value2.passed and margin2.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The rising edge of a Boolean starts the window; its falling edge at 2 s does not.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>useEvent</code>: the same verdict without a step, and no threshold is asked for</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.peak-deviation/margin",
      "control-disturbance-response-check.peak-deviation/value",
      "control-disturbance-response-check.peak-deviation/verdict"}));
end Event;
