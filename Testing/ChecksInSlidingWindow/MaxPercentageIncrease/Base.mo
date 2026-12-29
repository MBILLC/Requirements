within Testing.ChecksInSlidingWindow.MaxPercentageIncrease;
model Base "Steps of +25 %, +60 % and down again"
  extends Modelica.Icons.Example;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.RealSignal u_(
    t={0, 2, 7, 12},
    y0={4, 5, 8, 2},
    slope={0, 0, 0, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInSlidingWindow.MaxPercentageIncrease dut(
    u=u_.y,
    window=4,
    upperPercentageLimit=50,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 7, 11},
    expected={true, false, true}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 6, 7, 11, 12},
    y0={50, 25, 50, -10, 50, 125},
    slope={0, 0, 0, 0, 0, 0},
    tol=1e-4) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal percentageIncreaseCheck(
    actual=dut.percentageIncrease,
    t={0, 2, 6, 7, 11, 12},
    y0={0, 25, 0, 60, 0, -75},
    slope={0, 0, 0, 0, 0, 0},
    tol=1e-4) "Output percentageIncrease against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and percentageIncreaseCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Steps of +25 %, +60 % and down again.</p>
<p>MC/DC role: the limit is kept by the first step and exceeded by the second</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-percentage-increase.margin/definition",
      "sliding-max-percentage-increase.output/definition",
      "sliding-max-percentage-increase.percentage-increase/definition"}));
end Base;
