within Testing.ControlResponse.StepResponseCheck;
model DisturbanceMovingReference "The same load step while the setpoint rises by 0.01 per second: a slow change of the setpoint is no step"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.8},
    y0={0.8, 0.8, 0.4},
    slope={0, -0.5, 0}) "A P loop with a standing offset of 0.2, pushed further away by a load"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 2},
    slope={0, 0}) "The load"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    target=Requirements.Types.StepTarget.Reference,
    metric=Requirements.Types.StepMetric.Overshoot,
    T_window=4,
    yRef=1 + 0.01*(time - 1),
    bound=0.25,
    boundIsPercent=false) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 1.1},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same load step while the setpoint rises by 0.01 per second: a slow change of the setpoint is no step.</p>
<p>MC/DC role: pairs with <code>SetpointStepWithReference</code> for the size of the change of <code>yRef</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/verdict"}));
end DisturbanceMovingReference;
