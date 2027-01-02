within Testing.ControlResponse.TrackingResponseCheck;
model TimeLagSlowPart "A movement with a slow part below speedMin, signalled by a Boolean"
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
    speedMin=0.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 5},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.5},
    tol=0.03,
    active=time > 5 + 0.03 and time < 7) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={0.1},
    tol=0.03,
    active=time > 5 + 0.03 and time < 7) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>A movement with a slow part below speedMin, signalled by a Boolean.</p>
<p>MC/DC role: pairs with <code>TimeLagSlowPartCounts</code> for <code>speedMin</code>: the slow part has no time lag</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.time-lag/margin",
      "control-tracking-response-check.time-lag/value",
      "control-tracking-response-check.time-lag/verdict"}));
end TimeLagSlowPart;
