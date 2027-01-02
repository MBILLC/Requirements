within Testing.ControlResponse.TrackingResponseCheck;
model TimeLagExceeded "0.5 s late, bound 0.4 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 4.7, 5.2, 5.3, 7.2, 10.2},
    y0={0, 0, 1, 6.4, 5.9, 6, 6, 0},
    slope={0, 1, 2, -1, 1, 0, -2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4, 7, 10},
    y0={0, 0, 6, 6, 0},
    slope={0, 2, 0, -2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.TimeLag,
    bound=0.4,
    speedMin=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 1.8, 7, 10},
    expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.5},
    tol=0.03,
    active=time > 4 + 0.03 and time < 7) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={-0.1},
    tol=0.03,
    active=time > 4 + 0.03 and time < 7) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal value2(
    actual=dut.value,
    y0={0.2},
    tol=0.03,
    active=time > 10 + 0.03 and time < 13) "Closed form of value"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal margin2(
    actual=dut.margin,
    y0={0.2},
    tol=0.03,
    active=time > 10 + 0.03 and time < 13) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed and value2.passed and margin2.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=13, Tolerance=1e-8),
    Documentation(info="<html>
<p>0.5 s late, bound 0.4 s.</p>
<p>MC/DC role: pairs with <code>TimeLag</code>: Violated as soon as the lag passes 0.4 s</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.time-lag/margin",
      "control-tracking-response-check.time-lag/value",
      "control-tracking-response-check.time-lag/verdict"}));
end TimeLagExceeded;
