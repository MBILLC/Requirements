within Testing.ControlResponse.TrackingResponseCheck;
model EndSettlingTwoD "The response rests 0.15 away from the end point in both components"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 4},
    y0={0, 0, 3.75},
    slope={0, 1.25, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0, 1, 4},
    y0={0, 0, 4.95},
    slope={0, 1.65, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 4},
    y0={0, 0, 3.6},
    slope={0, 1.2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r2_(
    t={0, 1, 4},
    y0={0, 0, 4.8},
    slope={0, 1.6, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    n=2,
    u={u1_.y, u2_.y},
    r={r1_.y, r2_.y},
    metric=Requirements.Types.TrackingMetric.EndSettlingTime,
    bound=1,
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 4, 5},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={2.0},
    tol=0.03,
    active=time > 6 + 0.03 and time < 8) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={-1.0},
    tol=0.03,
    active=time > 6 + 0.03 and time < 8) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rests 0.15 away from the end point in both components.</p>
<p>MC/DC role: pairs with <code>EndSettling</code> for <code>n = 2</code>: the distance of 0.212 is outside of the band of 0.2</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.end-settling-time/margin",
      "control-tracking-response-check.end-settling-time/value",
      "control-tracking-response-check.end-settling-time/verdict"}));
end EndSettlingTwoD;
