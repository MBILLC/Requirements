within Testing.ControlResponse.StepResponseCheck;
model ClosedByNextStep "Without a window length the next step closes the window: the verdict lasts one sample, then the new window is Undecided"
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
    bound=50) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1},
    expected={P.Undefined, P.Undecided}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  discrete Integer nSatisfied(start=0, fixed=true) "Number of times the verdict became Satisfied";
  discrete Integer nViolated(start=0, fixed=true) "Number of times the verdict became Violated";
  Boolean passed = yCheck.passed and nSatisfied == 1 and nViolated == 0 "= true, if every check of this test passed";
equation
  when dut.y == P.Satisfied then
    nSatisfied = pre(nSatisfied) + 1;
  end when;
  when dut.y == P.Violated then
    nViolated = pre(nViolated) + 1;
  end when;
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>Without a window length the next step closes the window: the verdict lasts one sample, then the new window is Undecided.</p>
<p>MC/DC role: pairs with <code>Base</code> for the end of the window; the decision is counted, because it lasts one sample only</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/verdict"}));
end ClosedByNextStep;
