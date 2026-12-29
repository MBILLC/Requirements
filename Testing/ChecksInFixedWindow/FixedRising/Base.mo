within Testing.ChecksInFixedWindow.FixedRising;
model Base "Exactly 2 rising edges required; three rising edges in the first phase, one in the second"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 6, 8, 11}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal check_(
    y0=false,
    t={0.5, 0.7, 2, 2.5, 3, 3.5, 4, 4.5, 7, 7.5, 9, 9.5, 11.5}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.FixedRising dut(
    condition=condition_.y,
    check=check_.y,
    nRising=2,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 4, 8, 11},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 3, 4, 8, 9},
    y0={-2, -1, 0, -1, -2, -1},
    slope={0, 0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckInteger countRisingCheck(
    actual=dut.countRising,
    t={0, 2, 3, 4, 8, 9},
    expected={0, 1, 2, 3, 0, 1}) "Output countRising against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and countRisingCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Exactly 2 rising edges required; three rising edges in the first phase, one in the second.</p>
<p>MC/DC role: reached and then exceeded (first phase), not reached (second phase)</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-fixed-rising.count-rising/definition",
      "fixed-fixed-rising.margin/definition",
      "fixed-fixed-rising.verdict/definition"}));
end Base;
