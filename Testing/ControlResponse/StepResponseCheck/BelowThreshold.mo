within Testing.ControlResponse.StepResponseCheck;
model BelowThreshold "Steps of 1 are ignored with a threshold of 1.5"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.2, 2, 2.4, 3.2, 3.6, 4},
    y0={0, 0, -0.2, 1, 1.4, 0.8, 1.1, 1},
    slope={0, -1, 1.5, 1, -0.75, 0.75, -0.25, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 6},
    y0={0, 1, 2},
    slope={0, 0, 0}) "The stepping signal"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    metric=Requirements.Types.StepMetric.Overshoot,
    bound=50,
    threshold=1.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>Steps of 1 are ignored with a threshold of 1.5.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>threshold</code>: no step, so Undefined</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/verdict"}));
end BelowThreshold;
