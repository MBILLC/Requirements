within Testing.ControlResponse.TrackingResponseCheck;
model PathNextMovement "The next movement starts 0.2 s after the first, before lookAhead = 0.5 s has passed"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 2, 2.2, 3.2},
    y0={0, 0, 2, 2, 4},
    slope={0, 2, 0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0, 2, 2.1},
    y0={0.3, 0.3, 0},
    slope={0, -3, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 2, 2.2, 3.2},
    y0={0, 0, 2, 2, 4},
    slope={0, 2, 0, 2, 0}) "The reference"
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
    bound=0.2,
    speedMin=0.5,
    samplePeriod=0.01,
    lookBack=0.5,
    lookAhead=0.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 2.7, 3.7},
    expected={P.Undefined, P.Violated, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The next movement starts 0.2 s after the first, before lookAhead = 0.5 s has passed.</p>
<p>MC/DC role: pairs with <code>PathErrorExceeded</code>: each movement keeps its own verdict</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/verdict"}));
end PathNextMovement;
