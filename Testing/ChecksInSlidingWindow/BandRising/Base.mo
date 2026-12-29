within Testing.ChecksInSlidingWindow.BandRising;
model Base "1 to 2 rising edges in 4 s; three come, then one"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={1, 1.5, 2, 2.5, 3, 3.5, 9, 9.5}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInSlidingWindow.BandRising dut(
    check=check_.y,
    window=4,
    nRisingMin=1,
    nRisingMax=2,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 5, 7, 9, 13},
    expected={P.Undecided, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 1, 3, 5, 7, 9, 13},
    y0={-1, 0, -1, 0, -1, 0, -1},
    slope={0, 0, 0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckInteger nRisingCheck(
    actual=dut.nRising,
    t={0, 1, 2, 3, 5, 6, 7, 9, 13},
    expected={0, 1, 2, 3, 2, 1, 0, 1, 0}) "Output nRising against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and nRisingCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>1 to 2 rising edges in 4 s; three come, then one.</p>
<p>MC/DC role: inside the band, above it, inside it again, below it</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-rising.margin/definition",
      "sliding-band-rising.n-rising/definition",
      "sliding-band-rising.verdict/definition"}));
end Base;
