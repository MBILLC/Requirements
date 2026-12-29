within Testing.LogicalBlocks.BooleanToProperty;
model Base "Both values"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.BooleanSignal u_(
    y0=false,
    t={2, 3, 5, 6}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.BooleanToProperty dut(
    u=u_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 2, 3, 5, 6},
    expected={P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Violated}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Both values.</p>
<p>MC/DC role: both values of <code>u</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-boolean-to-property.verdict/definition"}));
end Base;
