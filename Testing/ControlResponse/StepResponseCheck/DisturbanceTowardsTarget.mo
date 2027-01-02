within Testing.ControlResponse.StepResponseCheck;
model DisturbanceTowardsTarget "A load that moves the response from 0.8 to 0.9: the largest deviation is the one before the load, 0.2"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.8},
    y0={0.8, 0.8, 0.9},
    slope={0, 0.125, 0}) "The response moves towards the target"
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
    yRef=1,
    bound=0.15,
    boundIsPercent=false) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1},
    expected={P.Undefined, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal valueCheck(
    actual=dut.value,
    y0={0.2},
    tol=0.02,
    active=time > 5 + 0.02) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and valueCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>A load that moves the response from 0.8 to 0.9: the largest deviation is the one before the load, 0.2.</p>
<p>MC/DC role: pairs with <code>DisturbanceWithOffset</code> for the side of the largest deviation: it counts from the step on</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/value",
      "fixed-step-response-check.overshoot/verdict"}));
end DisturbanceTowardsTarget;
