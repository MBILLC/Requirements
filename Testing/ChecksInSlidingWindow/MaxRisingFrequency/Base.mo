within Testing.ChecksInSlidingWindow.MaxRisingFrequency;
model Base "Three rising edges in 4 s, at most 0.4 Hz"
  extends Modelica.Icons.Example;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={1, 1.5, 2, 2.5, 3, 3.5, 9, 9.5}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInSlidingWindow.MaxRisingFrequency dut(
    check=check_.y,
    window=4,
    freqHzMeanMax=0.4,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 3, 5},
    expected={true, false, true}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 3, 5, 6},
    y0={0.4, 0.15, -0.1, 0.15, 0.4},
    slope={0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal freqHzMeanCheck(
    actual=dut.freqHzMean,
    t={0, 2, 3, 5, 6},
    y0={0, 0.25, 0.5, 0.25, 0},
    slope={0, 0, 0, 0, 0}) "Output freqHzMean against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and freqHzMeanCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Three rising edges in 4 s, at most 0.4 Hz.</p>
<p>MC/DC role: 0, 1, 2 and 3 edges in the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-rising-frequency.freq-hz-mean/definition",
      "sliding-max-rising-frequency.margin/definition",
      "sliding-max-rising-frequency.output/definition"}));
end Base;
