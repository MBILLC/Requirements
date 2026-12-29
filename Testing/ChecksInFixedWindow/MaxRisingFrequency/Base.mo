within Testing.ChecksInFixedWindow.MaxRisingFrequency;
model Base "Rising edges 2 s, then 0.5 s, then 1.6 s apart, at most 1 Hz"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 8, 9, 11}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={0.5, 0.7, 1.5, 2, 3.5, 3.7, 4, 5, 5.6, 6, 8.5, 8.7, 9.5, 10}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.MaxRisingFrequency dut(
    condition=condition_.y,
    check=check_.y,
    freqHzMax=1,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 4, 5.6, 8, 9, 11},
    expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Satisfied, P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 3.5, 4, 5.6, 8},
    y0={1, 0.5, -1, 0.375, 1},
    slope={0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal freqHzCheck(
    actual=dut.freqHz,
    t={0, 3.5, 4, 5.6, 8},
    y0={0, 0.5, 2, 0.625, 0},
    slope={0, 0, 0, 0, 0}) "Output freqHz against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and freqHzCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Rising edges 2 s, then 0.5 s, then 1.6 s apart, at most 1 Hz.</p>
<p>MC/DC role: kept, exceeded and kept again inside one phase; the edges outside the phases must not count</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising-frequency.freq-hz/definition",
      "fixed-max-rising-frequency.margin/definition",
      "fixed-max-rising-frequency.verdict/definition"}));
end Base;
