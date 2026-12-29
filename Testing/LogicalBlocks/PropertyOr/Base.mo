within Testing.LogicalBlocks.PropertyOr;
model Base "All 16 combinations of two inputs"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal u1(
    t={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.2, 2.4, 2.6, 2.8, 3},
    c={P.Violated, P.Violated, P.Violated, P.Violated, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Undefined, P.Undefined, P.Undefined, P.Undefined}) "Input 1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.PropertySignal u2(
    t={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.2, 2.4, 2.6, 2.8, 3},
    c={P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined}) "Input 2"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.LogicalBlocks.PropertyOr dut(
    nu=2,
    u={u1.y, u2.y}) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 0.2, 0.4, 0.6, 0.8, 1.2, 1.4, 1.6, 2.4, 2.6, 2.8, 3},
    expected={P.Violated, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Undefined}) "The output against the truth table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=3.2, Tolerance=1e-8),
    Documentation(info="<html>
<p>All 16 combinations of two inputs.</p>
<p>MC/DC role: every row of the truth table</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-or.verdict/definition"}));
end Base;
