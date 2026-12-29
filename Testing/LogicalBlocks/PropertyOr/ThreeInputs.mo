within Testing.LogicalBlocks.PropertyOr;
model ThreeInputs "All 64 combinations of three inputs"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal u1(
    t={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.2, 2.4, 2.6, 2.8, 3, 3.2, 3.4, 3.6, 3.8, 4, 4.2, 4.4, 4.6, 4.8, 5, 5.2, 5.4, 5.6, 5.8, 6, 6.2, 6.4, 6.6, 6.8, 7, 7.2, 7.4, 7.6, 7.8, 8, 8.2, 8.4, 8.6, 8.8, 9, 9.2, 9.4, 9.6, 9.8, 10, 10.2, 10.4, 10.6, 10.8, 11, 11.2, 11.4, 11.6, 11.8, 12, 12.2, 12.4, 12.6},
    c={P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Violated, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Undefined}) "Input 1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.PropertySignal u2(
    t={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.2, 2.4, 2.6, 2.8, 3, 3.2, 3.4, 3.6, 3.8, 4, 4.2, 4.4, 4.6, 4.8, 5, 5.2, 5.4, 5.6, 5.8, 6, 6.2, 6.4, 6.6, 6.8, 7, 7.2, 7.4, 7.6, 7.8, 8, 8.2, 8.4, 8.6, 8.8, 9, 9.2, 9.4, 9.6, 9.8, 10, 10.2, 10.4, 10.6, 10.8, 11, 11.2, 11.4, 11.6, 11.8, 12, 12.2, 12.4, 12.6},
    c={P.Violated, P.Violated, P.Violated, P.Violated, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Violated, P.Violated, P.Violated, P.Violated, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Violated, P.Violated, P.Violated, P.Violated, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Undefined, P.Undefined, P.Undefined, P.Undefined, P.Violated, P.Violated, P.Violated, P.Violated, P.Undecided, P.Undecided, P.Undecided, P.Undecided, P.Satisfied, P.Satisfied, P.Satisfied, P.Satisfied, P.Undefined, P.Undefined, P.Undefined, P.Undefined}) "Input 2"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.PropertySignal u3(
    t={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.2, 2.4, 2.6, 2.8, 3, 3.2, 3.4, 3.6, 3.8, 4, 4.2, 4.4, 4.6, 4.8, 5, 5.2, 5.4, 5.6, 5.8, 6, 6.2, 6.4, 6.6, 6.8, 7, 7.2, 7.4, 7.6, 7.8, 8, 8.2, 8.4, 8.6, 8.8, 9, 9.2, 9.4, 9.6, 9.8, 10, 10.2, 10.4, 10.6, 10.8, 11, 11.2, 11.4, 11.6, 11.8, 12, 12.2, 12.4, 12.6},
    c={P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated, P.Undecided, P.Satisfied, P.Undefined}) "Input 3"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.LogicalBlocks.PropertyOr dut(
    nu=3,
    u={u1.y, u2.y, u3.y}) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 0.2, 0.4, 0.6, 0.8, 1.2, 1.4, 1.6, 2.4, 2.6, 2.8, 3, 3.2, 3.6, 3.8, 4.4, 4.6, 4.8, 5.6, 6, 6.2, 6.4, 9.6, 9.8, 10, 10.2, 10.4, 10.8, 11, 11.2, 12, 12.2, 12.4, 12.6},
    expected={P.Violated, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied, P.Undefined}) "The output against the truth table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12.8, Tolerance=1e-8),
    Documentation(info="<html>
<p>All 64 combinations of three inputs.</p>
<p>MC/DC role: pairs with <code>Base</code>: the fold over more than two inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-or.verdict/definition"}));
end ThreeInputs;
