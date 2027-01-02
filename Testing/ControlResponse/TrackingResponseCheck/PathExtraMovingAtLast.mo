within Testing.ControlResponse.TrackingResponseCheck;
model PathExtraMovingAtLast "Boolean phase, beside the path only from the last sample within T_path"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u1_(
    t={0, 1, 5},
    y0={0, 0, 4},
    slope={0, 1, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u2_(
    t={0, 6},
    y0={0, 1},
    slope={0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 5},
    y0={0, 0, 4},
    slope={0, 1, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal r2_(
    t={0},
    y0={0},
    slope={0}) "The reference"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Testing.Utilities.BooleanSignal moving_(
    y0=false,
    t={1, 5}) "The phase in which the reference moves"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    n=2,
    u={u1_.y, u2_.y},
    r={r1_.y, r2_.y},
    metric=Requirements.Types.TrackingMetric.PathError,
    bound=0.5,
    samplePeriod=1,
    useMoving=true,
    moving=moving_.y,
    lookBack=1,
    lookAhead=1,
    T_path=2,
    speedMin=0) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 2.5, 7.5},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={1.0},
    tol=0.03,
    active=time > 7.5 + 0.03 and time < 13) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={-0.5},
    tol=0.03,
    active=time > 7.5 + 0.03 and time < 13) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=13, Tolerance=1e-8),
    Documentation(info="<html>
<p>Boolean phase, beside the path only from the last sample within T_path.</p>
<p>MC/DC role: pairs with <code>PathExtraMovingAfterLast</code>: T_path counts from the last sample of the phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.path-error/margin",
      "control-tracking-response-check.path-error/value",
      "control-tracking-response-check.path-error/verdict"}));
end PathExtraMovingAtLast;
