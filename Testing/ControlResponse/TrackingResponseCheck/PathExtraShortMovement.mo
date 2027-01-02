within Testing.ControlResponse.TrackingResponseCheck;
model PathExtraShortMovement "Beside the path all the time; the first 3.5 s of a movement of 3 s do not count"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0},
    y0={0.3},
    slope={0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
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
    lookBack=1,
    lookAhead=0.2,
    T_path=1,
    settleTime=3.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>Beside the path all the time; the first 3.5 s of a movement of 3 s do not count.</p>
<p>MC/DC role: pairs with <code>PathExtra</code> for <code>settleTime</code>: T_path does not make a movement longer, it is not judged</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/verdict"}));
end PathExtraShortMovement;
