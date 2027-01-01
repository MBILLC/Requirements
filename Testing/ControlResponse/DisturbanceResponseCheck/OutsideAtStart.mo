within Testing.ControlResponse.DisturbanceResponseCheck;
model OutsideAtStart "A P loop (gain 4) rests at 0.8 for the reference 1; a load of 2 takes it to 0.4"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.8},
    y0={0.8, 0.8, 0.4},
    slope={0, -0.5, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1},
    y0={0, 2},
    slope={0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1,
    d=d_.y,
    metric=Requirements.Types.DisturbanceMetric.PeakDeviation,
    bound=0.25,
    T_window=4,
    band=0.1,
    threshold=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 1.1},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.6},
    tol=0.025,
    active=time > 5 + 0.02 and time < 12) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={-0.35},
    tol=0.025,
    active=time > 5 + 0.02 and time < 12) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckBoolean startCheck(
    actual=dut.outsideAtStart,
    t={0, 1},
    expected={false, true}) "The flag"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed and startCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>A P loop (gain 4) rests at 0.8 for the reference 1; a load of 2 takes it to 0.4.</p>
<p>MC/DC role: pairs with <code>Base</code> for the band at the start: judged, and flagged</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.peak-deviation/margin",
      "control-disturbance-response-check.peak-deviation/outside-at-start",
      "control-disturbance-response-check.peak-deviation/value",
      "control-disturbance-response-check.peak-deviation/verdict"}));
end OutsideAtStart;
