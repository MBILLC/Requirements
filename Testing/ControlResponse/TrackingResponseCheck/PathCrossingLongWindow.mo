within Testing.ControlResponse.TrackingResponseCheck;
model PathCrossingLongWindow "The same with a window that holds both branches"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 2},
    y0={0, 0, 2},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0, 2, 3},
    y0={0, 0, 2},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 3, 4, 5, 7},
    y0={0, 0, 4, 4, 2, 2},
    slope={0, 2, 0, -2, 0, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r2_(
    t={0, 3, 4, 5, 7},
    y0={0, 0, 2, 2, -2},
    slope={0, 2, 0, -2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    n=2,
    u={u1_.y, u2_.y},
    r={r1_.y, r2_.y},
    metric=Requirements.Types.TrackingMetric.PathError,
    bound=0.5,
    speedMin=0.5,
    samplePeriod=0.01,
    lookBack=4,
    lookAhead=4) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 5, 11},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.0},
    tol=0.03,
    active=time > 11 + 0.03 and time < 12) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={0.5},
    tol=0.03,
    active=time > 11 + 0.03 and time < 12) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same with a window that holds both branches.</p>
<p>MC/DC role: pairs with <code>PathCrossing</code>: the response is on the path of another time; documented limit of a long window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/margin",
      "control-tracking-response-check.path-error/value",
      "control-tracking-response-check.path-error/verdict"}));
end PathCrossingLongWindow;
