within Testing.LogicalBlocks.DelayedRising;
model Base "A long and a short pulse"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u_(
    y0=false,
    t={2, 6, 8, 9}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.DelayedRising dut(
    u=u_.y,
    duration=1.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 3.5, 6},
    expected={false, true, false}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A long and a short pulse.</p>
<p>MC/DC role: the duration runs out in the first pulse, not in the second</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-delayed-rising.output/definition"}));
end Base;
