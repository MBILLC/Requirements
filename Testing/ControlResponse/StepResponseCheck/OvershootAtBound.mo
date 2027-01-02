within Testing.ControlResponse.StepResponseCheck;
model OvershootAtBound "The overshoot is exactly the bound at 2.5 s and beyond it at 3.5 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 2, 3},
    y0={0, 1.5, 2},
    slope={0, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The stepping signal"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=1,
    T_window=8,
    metric=Requirements.Types.StepMetric.Overshoot,
    bound=0.5,
    boundIsPercent=false) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 3.5},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The overshoot is exactly the bound at 2.5 s and beyond it at 3.5 s.</p>
<p>MC/DC role: pairs with <code>OvershootAbsolute</code> for <code>rho &lt; 0</code>: a value exactly on the bound decides nothing yet, the next sample exceeds it</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/verdict"}));
end OvershootAtBound;
