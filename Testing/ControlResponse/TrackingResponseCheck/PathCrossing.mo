within Testing.ControlResponse.TrackingResponseCheck;
model PathCrossing "Where the path crosses itself the response takes the branch that belongs to a later time"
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
    lookBack=0.5,
    lookAhead=0.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 2.8},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>Where the path crosses itself the response takes the branch that belongs to a later time.</p>
<p>MC/DC role: pairs with <code>PathCrossingLongWindow</code> for the window: a short one sees it</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/verdict"}));
end PathCrossing;
