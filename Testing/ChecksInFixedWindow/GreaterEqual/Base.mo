within Testing.ChecksInFixedWindow.GreaterEqual;
model Base "u_max above, equal to and below u_min"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 7, 8.5, 9, 9.5}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u_max_(
    t={0, 2, 3, 5, 10},
    y0={5, 3, 1, 4, 0},
    slope={0, 0, 0, 0, 0}) "Stimulus of u_max"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal u_min_(
    t={0, 1, 2, 6},
    y0={6, 4, 3, 5},
    slope={0, 0, 0, 0}) "Stimulus of u_min"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.ChecksInFixedWindow.GreaterEqual dut(
    condition=condition_.y,
    u_max=u_max_.y,
    u_min=u_min_.y,
    delayTime=0,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 5, 6, 7, 8.5, 9, 9.5},
    expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Undefined, P.Violated, P.Undefined, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 1, 2, 3, 5, 6, 7, 8.5, 9, 9.5, 10},
    y0={0, 1, 0, -2, 1, -1, 0, -1, 0, -1, -5},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>u_max above, equal to and below u_min.</p>
<p>MC/DC role: both outcomes and the equality</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-greater-equal.margin/definition",
      "fixed-greater-equal.verdict/definition"}));
end Base;
