within Testing.TimeLocators.AfterUntil;
model SameInstantPreU1 "Both inputs rise at t = 2, and u1 passes through pre()"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u1_(
    y0=false,
    t={2, 3, 5, 6}) "Stimulus of u1"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal u2_(
    y0=false,
    t={2, 3, 8, 9}) "Stimulus of u2"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Modelica.Blocks.Logical.Pre last(
    u=u1_.y) "Makes this edge the later one, at the same instant"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.TimeLocators.AfterUntil dut(
    u1=last.y,
    u2=u2_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 2, 8},
    expected={false, true, false}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Both inputs rise at t = 2, and u1 passes through pre().</p>
<p>MC/DC role: the documented way out of the refusal: u1 acts last at that instant</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-until.output/definition"}));
end SameInstantPreU1;
