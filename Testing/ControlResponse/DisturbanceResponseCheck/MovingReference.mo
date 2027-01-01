within Testing.ControlResponse.DisturbanceResponseCheck;
model MovingReference "The reference rises by 0.1 per second and the response with it"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.4, 2.2, 2.5, 3.1, 3.2},
    y0={1, 1.1, 0.34, 1.22, 1.55, 1.31, 1.3},
    slope={0.1, -1.9, 1.1, 1.1, -0.4, -0.1, 0.1}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1, 6},
    y0={0, 2, 3},
    slope={0, 0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1 + 0.1*time,
    d=d_.y,
    metric=Requirements.Types.DisturbanceMetric.PeakDeviation,
    bound=1,
    T_window=4,
    band=0.1,
    threshold=0.5,
    samplePeriod=0.01) "Block under test"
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
<p>The reference rises by 0.1 per second and the response with it.</p>
<p>MC/DC role: pairs with <code>Base</code>: the deviation counts from the current reference, so nothing changes</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.peak-deviation/margin",
      "control-disturbance-response-check.peak-deviation/value",
      "control-disturbance-response-check.peak-deviation/verdict"}));
end MovingReference;
