within Testing.LogicalBlocks.PropertyAnd;
model OneInput "One input: the output is the input"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal u1(
    t={0, 0.2, 0.4, 0.6},
    c={P.Violated, P.Undecided, P.Satisfied, P.Undefined}) "Input 1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.PropertyAnd dut(
    nu=1,
    u={u1.y}) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 0.2, 0.4, 0.6},
    expected={P.Violated, P.Undecided, P.Satisfied, P.Undefined}) "The output against the truth table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=0.8, Tolerance=1e-8),
    Documentation(info="<html>
<p>One input: the output is the input.</p>
<p>MC/DC role: pairs with <code>Base</code> for the number of inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-and.verdict/definition"}));
end OneInput;
