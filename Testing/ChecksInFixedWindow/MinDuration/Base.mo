within Testing.ChecksInFixedWindow.MinDuration;
model Base "Two phases: the minimum is reached over two true phases of check, then missed"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 6, 8, 11}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={2, 3, 4, 5.5, 9, 9.5}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.MinDuration dut(
    condition=condition_.y,
    check=check_.y,
    durationMin=2,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 5, 8, 11},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 3, 4, 5.5, 8, 9, 9.5},
    y0={-2, -2, -1, -1, 0.5, -2, -2, -1.5},
    slope={0, 1, 0, 1, 0, 0, 1, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal durationCheck(
    actual=dut.duration,
    t={0, 2, 3, 4, 5.5, 8, 9, 9.5},
    y0={0, 0, 1, 1, 2.5, 0, 0, 0.5},
    slope={0, 1, 0, 1, 0, 0, 1, 0}) "Output duration against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and durationCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Two phases: the minimum is reached over two true phases of check, then missed.</p>
<p>MC/DC role: both outcomes of every run-time condition: reached (first phase), not reached at the end (second phase)</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-min-duration.duration/definition",
      "fixed-min-duration.margin/definition",
      "fixed-min-duration.verdict/definition"}));
end Base;
