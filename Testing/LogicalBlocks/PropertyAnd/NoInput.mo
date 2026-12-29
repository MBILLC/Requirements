within Testing.LogicalBlocks.PropertyAnd;
model NoInput "No input: the neutral element Undefined"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.LogicalBlocks.PropertyAnd dut(
    nu=0) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Undefined}) "The output against the truth table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=2, Tolerance=1e-8),
    Documentation(info="<html>
<p>No input: the neutral element Undefined.</p>
<p>MC/DC role: pairs with <code>Base</code> for the number of inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-and.verdict/definition"}));
end NoInput;
