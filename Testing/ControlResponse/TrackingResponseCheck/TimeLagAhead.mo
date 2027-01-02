within Testing.ControlResponse.TrackingResponseCheck;
model TimeLagAhead "The response is 0.5 s ahead of the reference, bound 0.4 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 0.5, 3.5},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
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
    t={0, 1},
    expected={P.Undefined, P.Violated}) "The verdict against its definition"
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
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response is 0.5 s ahead of the reference, bound 0.4 s.</p>
<p>MC/DC role: pairs with <code>TimeLagExceeded</code> for the sign: too early counts like too late</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.time-lag/margin",
      "control-tracking-response-check.time-lag/value",
      "control-tracking-response-check.time-lag/verdict"}));
end TimeLagAhead;
