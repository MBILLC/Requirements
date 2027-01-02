within Testing.ControlResponse.TrackingResponseCheck;
model PathExtraStaircaseSettle "The same, beside the path all the time; the first 0.93 s do not count, and the last step comes 0.9 s after the first"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9},
    y0={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0},
    y0={0.3},
    slope={0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9},
    y0={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The reference"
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
    T_path=0.05,
    settleTime=0.93,
    detectionWindow=0.1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=4, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same, beside the path all the time; the first 0.93 s do not count, and the last step comes 0.9 s after the first.</p>
<p>MC/DC role: pairs with <code>PathExtraStaircase</code> for <code>settleTime</code>: samples after the last step alone do not make a judged movement</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/verdict"}));
end PathExtraStaircaseSettle;
