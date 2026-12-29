within Testing.LinearAnalysis.ModeTableCheck;
model TimeConstant "Every time constant is at most 1 s"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LinearAnalysis.ModeTableCheck dut(
    nModes=2,
    f={1, 3},
    zeta={0.1, 0.3},
    metric=Requirements.Types.EigenMetric.TimeConstant,
    bound=1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={1 - 10/(2*Modelica.Constants.pi)},
    tol=1e-9) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Every time constant is at most 1 s.</p>
<p>MC/DC role: the predicate of the time constant on a table</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"linear-mode-table-check.time-constant/margin",
      "linear-mode-table-check.time-constant/verdict",
      "mode-functions.predicates/definition"}));
end TimeConstant;
