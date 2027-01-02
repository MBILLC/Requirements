within Testing.ControlResponse.StepResponseCheck;
model RisesAtOnceDelayTime "The response rises by 0.6 at the very step of a disturbance: a delay time does not apply to a disturbance, so it is Undefined with a value of 0"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 2.5, 3, 3.25, 3.5},
    y0={1, 1.6, 1, 0.7, 1, 1.05, 1},
    slope={0, -0.6, -0.6, 0.6, 0.2, -0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    target=Requirements.Types.StepTarget.Reference,
    yRef=1,
    metric=Requirements.Types.StepMetric.DelayTime,
    bound=0.5,
    boundIsPercent=false,
    T_window=4) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal valueCheck(
    actual=dut.value,
    y0={0.0},
    tol=0.02,
    active=time > 5 + 0.02) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and valueCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rises by 0.6 at the very step of a disturbance: a delay time does not apply to a disturbance, so it is Undefined with a value of 0.</p>
<p>MC/DC role: pairs with <code>FallsAtOnceDelayTime</code>, its mirror image: the same verdict and value</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.delay-time/value",
      "fixed-step-response-check.delay-time/verdict"}));
end RisesAtOnceDelayTime;
