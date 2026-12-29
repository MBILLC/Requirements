within Testing.ChecksInFixedWindow.During;
model DefaultRho "Without rho the margin is +1 or -1"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 3, 3.5, 7, 8.5, 11}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal check_(
    y0=true,
    t={4, 8}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.During dut(
    condition=condition_.y,
    check=check_.y,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 3.5, 4, 7, 8.5, 11},
    expected={P.Undefined, P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Satisfied, P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 4, 8},
    y0={1, -1, 1},
    slope={0, 0, 0}) "The margin against its definition"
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
<p>Without rho the margin is +1 or -1.</p>
<p>MC/DC role: default of <code>rho</code>: <code>if check then 1 else -1</code>, both branches</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-during.margin/definition",
      "fixed-during.verdict/definition"}));
end DefaultRho;
