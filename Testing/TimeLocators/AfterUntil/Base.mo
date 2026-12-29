within Testing.TimeLocators.AfterUntil;
model Base "Both inputs rise in turn"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u1_(
    y0=false,
    t={2, 3, 6, 7}) "Stimulus of u1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal u2_(
    y0=false,
    t={1, 1.5, 4, 5, 9, 10}) "Stimulus of u2"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.TimeLocators.AfterUntil dut(
    u1=u1_.y,
    u2=u2_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 2, 4, 6, 9},
    expected={false, true, false, true, false}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Both inputs rise in turn.</p>
<p>MC/DC role: an edge of u2 before the first one of u1, and two phases</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-until.output/definition"}));
end Base;
