within Testing.LogicalBlocks.AnyTrue;
model OneInput "One input: the output is the input"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u1(
    y0=false,
    t={1, 2, 3, 4, 5, 6, 7}) "Input 1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.AnyTrue dut(
    nu=1,
    u={u1.y}) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 1, 2, 3, 4, 5, 6, 7},
    expected={false, true, false, true, false, true, false, true}) "The output against the truth table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>One input: the output is the input.</p>
<p>MC/DC role: pairs with <code>Base</code> for the number of inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-any-true.output/definition"}));
end OneInput;
