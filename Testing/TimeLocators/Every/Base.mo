within Testing.TimeLocators.Every;
model Base "1.5 s of every 4 s"
  extends Modelica.Icons.Example;
  Requirements.TimeLocators.Every dut(
    interval=4,
    duration=1.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 1.5, 4, 5.5, 8, 9.5},
    expected={true, false, true, false, true, false}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>1.5 s of every 4 s.</p>
<p>MC/DC role: start and end of three intervals</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-every.output/definition"}));
end Base;
