within Testing.ControlResponse.DisturbanceResponseCheck;
model EventFromStart "The Boolean is true from the start and becomes true again at 6 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.4, 2.2, 2.5, 3.1, 3.2},
    y0={1, 1, 0.2, 1, 1.3, 1, 0.98},
    slope={0, -2, 1, 1, -0.5, -0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal event_(
    y0=true,
    t={3, 6}) "The event"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1,
    metric=Requirements.Types.DisturbanceMetric.PeakDeviation,
    bound=1,
    T_window=4,
    band=0.1,
    samplePeriod=0.01,
    useEvent=true,
    event=event_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 6, 10},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.02},
    tol=0.025,
    active=time > 10 + 0.02 and time < 12) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={0.98},
    tol=0.025,
    active=time > 10 + 0.02 and time < 12) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The Boolean is true from the start and becomes true again at 6 s.</p>
<p>MC/DC role: pairs with <code>Event</code> for the edge: a Boolean that is true at the start is no event</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.peak-deviation/margin",
      "control-disturbance-response-check.peak-deviation/value",
      "control-disturbance-response-check.peak-deviation/verdict"}));
end EventFromStart;
