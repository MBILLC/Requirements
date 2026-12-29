within Testing.LogicalBlocks.LessEqualThreshold;
model Base "Steps below, at and above a threshold of 2"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 3, 4, 5, 6, 7},
    y0={0, 1, 2, 3, 1.5, -1.5, -2, -3},
    slope={0, 0, 0, 0, 0, 0, 0, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.LessEqualThreshold dut(
    u=u_.y,
    threshold=2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 3, 4},
    expected={true, false, true}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Steps below, at and above a threshold of 2.</p>
<p>MC/DC role: both outcomes and the equality</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-less-equal-threshold.output/definition"}));
end Base;
