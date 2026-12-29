within Testing.LogicalBlocks.IntegerToProperty;
model Base "All four codes"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Modelica.Blocks.Sources.IntegerTable u_(
    table=[0, 1; 1, 2; 2, 3; 3, 4; 4, 1]) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.IntegerToProperty dut(
    u=u_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 2, 3, 4},
    expected={P.Violated, P.Undecided, P.Satisfied, P.Undefined, P.Violated}) "The output against the table"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>All four codes.</p>
<p>MC/DC role: all four values; other codes are refused (see the refusal cases)</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-integer-to-property.verdict/definition"}));
end Base;
