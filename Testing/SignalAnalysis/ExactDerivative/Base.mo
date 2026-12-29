within Testing.SignalAnalysis.ExactDerivative;
model Base "The derivative of a sine"
  extends Modelica.Icons.Example;
  Requirements.SignalAnalysis.ExactDerivative dut(
    u=sin(2*time)) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal yCheck(
    actual=dut.y,
    expected=2*cos(2*time)) "The output against the closed form"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The derivative of a sine.</p>
<p>MC/DC role: the only equation</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-exact-derivative.output/definition"}));
end Base;
