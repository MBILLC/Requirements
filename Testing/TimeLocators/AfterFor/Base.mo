within Testing.TimeLocators.AfterFor;
model Base "Two separate pulses"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u_(
    y0=false,
    t={2, 3, 5, 6}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.TimeLocators.AfterFor dut(
    u=u_.y,
    duration=1.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 2, 3.5, 5, 6.5},
    expected={false, true, false, true, false}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Two separate pulses.</p>
<p>MC/DC role: the duration runs out before the next rising edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-for.output/definition"}));
end Base;
