within Testing.ControlResponse.TrackingResponseCheck;
model PathExtraLastBeforeNext "Beside the path only at the sample before the next movement"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 5, 7, 11},
    y0={0, 0, 4, 4, 8},
    slope={0, 1, 0, 1, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0, 6, 7},
    y0={0, 1, 0},
    slope={0, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 5, 7, 11},
    y0={0, 0, 4, 4, 8},
    slope={0, 1, 0, 1, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r2_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    n=2,
    u={u1_.y, u2_.y},
    r={r1_.y, r2_.y},
    metric=Requirements.Types.TrackingMetric.PathError,
    bound=0.5,
    speedMin=0.25,
    samplePeriod=1,
    lookBack=1,
    lookAhead=1,
    T_path=5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 2.5, 7.5, 9.5, 17.5},
    expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={1.0},
    tol=0.03,
    active=time > 7.5 + 0.03 and time < 9.5) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={-0.5},
    tol=0.03,
    active=time > 7.5 + 0.03 and time < 9.5) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal value2(
    actual=dut.value,
    y0={0.0},
    tol=0.03,
    active=time > 17.5 + 0.03 and time < 19) "Closed form of value"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal margin2(
    actual=dut.margin,
    y0={0.5},
    tol=0.03,
    active=time > 17.5 + 0.03 and time < 19) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed and value2.passed and margin2.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=19, Tolerance=1e-8),
    Documentation(info="<html>
<p>Beside the path only at the sample before the next movement.</p>
<p>MC/DC role: pairs with <code>PathExtraFirstOfNext</code>: this sample counts for the first movement only</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/margin",
      "control-tracking-response-check.path-error/value",
      "control-tracking-response-check.path-error/verdict"}));
end PathExtraLastBeforeNext;
