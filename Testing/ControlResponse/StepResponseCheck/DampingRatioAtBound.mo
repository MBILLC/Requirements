within Testing.ControlResponse.StepResponseCheck;
model DampingRatioAtBound "After a disturbance two swings of exactly 0.5 and a small third one: the damping ratio is exactly its bound of 0"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.5, 2, 2.5},
    y0={1, 1.5, 0.5, 1.25, 1},
    slope={0, 0, 0, 0, 0}) "The response"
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
    metric=Requirements.Types.StepMetric.DampingRatio,
    bound=0,
    T_window=4) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 5},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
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
<p>After a disturbance two swings of exactly 0.5 and a small third one: the damping ratio is exactly its bound of 0.</p>
<p>MC/DC role: pairs with <code>DampingRatioMissed</code> for the bound itself: nothing is broken when the second swing has closed, so the verdict waits for the close, and the bound is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.damping-ratio/value",
      "fixed-step-response-check.damping-ratio/verdict"}));
end DampingRatioAtBound;
