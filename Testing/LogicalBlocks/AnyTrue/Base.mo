within Testing.LogicalBlocks.AnyTrue;
model Base "All eight combinations of three inputs"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u1(
    y0=false,
    t={1, 2, 3, 4, 5, 6, 7}) "Input 1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal u2(
    y0=false,
    t={2, 4, 6}) "Input 2"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.BooleanSignal u3(
    y0=false,
    t={4}) "Input 3"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.LogicalBlocks.AnyTrue dut(
    nu=3,
    u={u1.y, u2.y, u3.y}) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 1},
    expected={false, true}) "The output against the truth table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>All eight combinations of three inputs.</p>
<p>MC/DC role: every row of the truth table</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-any-true.output/definition"}));
end Base;
