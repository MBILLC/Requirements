within Testing.ControlResponse.TrackingResponseCheck;
model Staircase "A setpoint in steps every 0.1 s, bridged by a detection window of 0.1 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.3, 2.3},
    y0={0, 0, 0, 2},
    slope={0, 0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9},
    y0={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.TrackingError,
    bound=0.9,
    speedMin=0.5,
    samplePeriod=0.01,
    detectionWindow=0.1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 2},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.8},
    tol=0.03,
    active=time > 2.0 + 0.03 and time < 4) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={0.1},
    tol=0.03,
    active=time > 2.0 + 0.03 and time < 4) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=4, Tolerance=1e-8),
    Documentation(info="<html>
<p>A setpoint in steps every 0.1 s, bridged by a detection window of 0.1 s.</p>
<p>MC/DC role: pairs with <code>StaircaseNoWindow</code> for <code>detectionWindow</code>: one movement, decided when no step has come for 0.1 s</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.tracking-error/margin",
      "control-tracking-response-check.tracking-error/value",
      "control-tracking-response-check.tracking-error/verdict"}));
end Staircase;
