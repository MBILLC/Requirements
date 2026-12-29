within Testing.ChecksInFixedWindow.WithinBand;
model Base "A band of -1 to 1; u inside, on both limits, above and below"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 7, 8.5, 9, 9.5}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 3, 4, 5, 6, 8, 9, 10},
    y0={5, 0, 1, -1.5, -1, 1.5, 0.5, -1.2, 0.8, -3},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.WithinBand dut(
    condition=condition_.y,
    u=u_.y,
    u_min=-1,
    u_max=1,
    delayTime=0,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 4, 5, 6, 7, 8.5, 9, 9.5, 10},
    expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Violated, P.Undefined, P.Satisfied, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 3, 4, 5, 6, 7, 8.5, 9, 9.5, 10},
    y0={1, 0, -0.5, 0, -0.5, 0.5, 1, -0.2, 1, 0.2, -2},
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
<p>A band of -1 to 1; u inside, on both limits, above and below.</p>
<p>MC/DC role: both limits, each crossed while the other holds</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-within-band.margin/definition",
      "fixed-within-band.verdict/definition"}));
end Base;
