within Testing.ControlResponse.TrackingResponseCheck;
model OrientationError "The tool is turned by 0.1 rad against its reference, bound 0.15"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0},
    y0={0},
    slope={0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal u3_(
    t={0},
    y0={0},
    slope={0}) "The response"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Testing.Utilities.RealSignal r2_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
  Testing.Utilities.RealSignal r3_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-90},{-60,-70}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    n=3,
    u={u1_.y, u2_.y, u3_.y},
    r={r1_.y, r2_.y, r3_.y},
    metric=Requirements.Types.TrackingMetric.OrientationError,
    bound=0.15,
    speedMin=0.5,
    samplePeriod=0.01,
    T=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.3*time + 0.1) - skew({1, 2, 2}/3)*sin(0.3*time + 0.1),
    TRef=outerProduct({1, 2, 2}/3, {1, 2, 2}/3) + (identity(3) - outerProduct({1, 2, 2}/3, {1, 2, 2}/3))*cos(0.3*time) - skew({1, 2, 2}/3)*sin(0.3*time)) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 4},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.1},
    tol=1e-6,
    active=time > 4 + 0.03 and time < 7) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={0.05},
    tol=1e-06,
    active=time > 4 + 0.03 and time < 7) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The tool is turned by 0.1 rad against its reference, bound 0.15.</p>
<p>MC/DC role: pairs with <code>OrientationErrorExceeded</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.orientation-error/margin",
      "control-tracking-response-check.orientation-error/value",
      "control-tracking-response-check.orientation-error/verdict"}));
end OrientationError;
