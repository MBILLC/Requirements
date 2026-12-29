within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model Base "Short and long true phases, and a gap longer than the window"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={1, 2, 2.5, 3.2, 5, 8.5, 14, 15}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInSlidingWindow.BandAccumulatedDuration dut(
    check=check_.y,
    window=4,
    lowerLimit=0.4,
    upperLimit=3.2,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.4, 8.2, 9.3, 12.1, 14.4},
    expected={P.Undecided, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 1, 2, 2.5, 3.2, 6, 6.1, 6.5, 7.2, 8.5, 9, 10.7, 12.5, 14, 15},
    y0={-0.4, -0.4, 0.6, 0.6, 1.3, 1.3, 1.4, 1, 1, -0.3, -0.3, 1.4, -0.4, -0.4, 0.6},
    slope={0, 1, 0, 1, 0, 1, -1, 0, -1, 0, 1, -1, 0, 1, 0},
    tol=1e-6) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal accumulatedDurationCheck(
    actual=dut.accumulatedDuration,
    t={0, 1, 2, 2.5, 3.2, 6, 6.5, 7.2, 8.5, 9, 12.5, 14, 15},
    y0={0, 0, 1, 1, 1.7, 1.7, 2.2, 2.2, 3.5, 3.5, 0, 0, 1},
    slope={0, 1, 0, 1, 0, 1, 0, 1, 0, -1, 0, 1, 0},
    tol=1e-6) "Output accumulatedDuration against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and accumulatedDurationCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Short and long true phases, and a gap longer than the window.</p>
<p>MC/DC role: each phase enters the window, is cut by its start, and leaves it</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end Base;
