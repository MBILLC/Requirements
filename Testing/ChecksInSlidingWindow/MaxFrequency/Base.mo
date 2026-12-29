within Testing.ChecksInSlidingWindow.MaxFrequency;
model Base "Six changes in 4 s, at most 0.4 Hz"
  extends Modelica.Icons.Example;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={1, 1.5, 2, 2.5, 3, 3.5, 9, 9.5}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInSlidingWindow.MaxFrequency dut(
    check=check_.y,
    window=4,
    freqHzMeanMax=0.4,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 3, 5.5},
    expected={true, false, true}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 1.5, 2, 2.5, 3, 3.5, 5, 5.5, 6, 6.5, 7, 9.5, 13},
    y0={0.4, 0.275, 0.15, 0.025, -0.1, -0.225, -0.1, 0.025, 0.15, 0.275, 0.4, 0.275, 0.4},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal freqHzMeanCheck(
    actual=dut.freqHzMean,
    t={0, 1.5, 2, 2.5, 3, 3.5, 5, 5.5, 6, 6.5, 7, 9.5, 13},
    y0={0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.5, 0.375, 0.25, 0.125, 0, 0.125, 0},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "Output freqHzMean against its definition"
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
<p>Six changes in 4 s, at most 0.4 Hz.</p>
<p>MC/DC role: 0 to 6 changes in the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-frequency.freq-hz-mean/definition",
      "sliding-max-frequency.margin/definition",
      "sliding-max-frequency.output/definition"}));
end Base;
