within Testing.TimeLocators.After;
model Base "The input rises twice"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u_(
    y0=false,
    t={2, 3, 5, 6}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.TimeLocators.After dut(
    u=u_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 2},
    expected={false, true}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The input rises twice.</p>
<p>MC/DC role: before and after the first rising edge; the falling edge and the second rise change nothing</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after.output/definition"}));
end Base;
