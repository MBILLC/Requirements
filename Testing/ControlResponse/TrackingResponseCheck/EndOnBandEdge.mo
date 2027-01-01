within Testing.ControlResponse.TrackingResponseCheck;
model EndOnBandEdge "The response rests exactly on the edge of its band"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 5, 7},
    y0={0, 0, 4, 4.25},
    slope={0, 1, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 5},
    y0={0, 0, 4},
    slope={0, 1, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.EndSettlingTime,
    bound=2,
    speedMin=0.25,
    samplePeriod=1,
    T_end=4,
    band=0.25) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 6.5, 9.5},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.0},
    tol=0.03,
    active=time > 9.5 + 0.03 and time < 13) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={2.0},
    tol=0.03,
    active=time > 9.5 + 0.03 and time < 13) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=13, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rests exactly on the edge of its band.</p>
<p>MC/DC role: pairs with <code>EndSettlingNever</code> for <code>|u - r| &lt;= band</code>: the edge belongs to the band</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.end-settling-time/margin",
      "control-tracking-response-check.end-settling-time/value",
      "control-tracking-response-check.end-settling-time/verdict"}));
end EndOnBandEdge;
