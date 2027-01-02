within Testing.ControlResponse.TrackingResponseCheck;
model TimeLagSlowPartCounts "The same movement with a speedMin below its slow part"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.5, 3.5, 5},
    y0={0, 0, 0, 4, 4},
    slope={0, 0, 2, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 3, 5},
    y0={0, 0, 4, 4.1},
    slope={0, 2, 0.05, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.BooleanSignal moving_(
    y0=false,
    t={1, 5}) "The phase in which the reference moves"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.TimeLag,
    bound=0.6,
    samplePeriod=0.01,
    useMoving=true,
    moving=moving_.y,
    speedMin=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same movement with a speedMin below its slow part.</p>
<p>MC/DC role: pairs with <code>TimeLagSlowPart</code>: the error of 0.1 is 2 s at the speed of 0.05</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.time-lag/verdict"}));
end TimeLagSlowPartCounts;
