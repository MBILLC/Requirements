within Testing.ChecksInSlidingWindow.MaxIncrease;
model Base "A ramp of 1 for 3 s, a rest, a fall"
  extends Modelica.Icons.Example;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.RealSignal u_(
    t={0, 2, 5, 11, 14},
    y0={1, 1, 4, 4, 1},
    slope={0, 1, 0, -1, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInSlidingWindow.MaxIncrease dut(
    u=u_.y,
    window=4,
    upperLimit=2.4,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 4.4, 6.6},
    expected={true, false, true}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 5, 6, 9, 11, 14, 15},
    y0={2.4, 2.4, -0.6, -0.6, 2.4, 2.4, 5.4, 5.4},
    slope={0, -1, 0, 1, 0, 1, 0, -1},
    tol=1e-4) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal increaseCheck(
    actual=dut.increase,
    t={0, 2, 5, 6, 9, 11, 14, 15},
    y0={0, 0, 3, 3, 0, 0, -3, -3},
    slope={0, 1, 0, -1, 0, -1, 0, 1},
    tol=1e-4) "Output increase against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and increaseCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A ramp of 1 for 3 s, a rest, a fall.</p>
<p>MC/DC role: the increase passes the limit upwards and downwards; a decrease never violates</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-increase.increase/definition",
      "sliding-max-increase.margin/definition",
      "sliding-max-increase.output/definition"}));
end Base;
