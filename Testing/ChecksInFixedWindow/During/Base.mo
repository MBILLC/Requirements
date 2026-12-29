within Testing.ChecksInFixedWindow.During;
model Base "The robustness rho is given; no uncertainty band"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  parameter Boolean useUncertainty = false "= true: the band inputs are used and inBand exists; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 3, 3.5, 7, 8.5, 11}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal check_(
    y0=true,
    t={4, 8}) "Stimulus of check"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.RealSignal rho_(
    t={0, 2, 4, 6, 8, 10},
    y0={3, 0.5, -0.5, -3, 0.5, 2},
    slope={0, 0, 0, 0, 0, 0}) "Stimulus of rho"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.RealSignal rhoLow_(
    t={0, 2, 4, 6, 8, 10},
    y0={2, -0.5, -1.5, -4, 0, 1},
    slope={0, 0, 0, 0, 0, 0}) "Stimulus of rhoLow"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Testing.Utilities.RealSignal rhoHigh_(
    t={0, 2, 4, 6, 8, 10},
    y0={4, 1.5, 0, -2, 1, 3},
    slope={0, 0, 0, 0, 0, 0}) "Stimulus of rhoHigh"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
  Requirements.ChecksInFixedWindow.During dut(
    condition=condition_.y,
    check=check_.y,
    rho=rho_.y,
    rhoLow=rhoLow_.y,
    rhoHigh=rhoHigh_.y,
    scale=1,
    computeMargin=computeMargin,
    useUncertainty=useUncertainty) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 3.5, 4, 7, 8.5, 11},
    expected={P.Undefined, P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Satisfied, P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 2, 4, 6, 8, 10},
    y0={3, 0.5, -0.5, -3, 0.5, 2},
    slope={0, 0, 0, 0, 0, 0}) "The margin against its definition"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckBoolean inBandCheck(
    enable=useUncertainty,
    actual=inBand,
    t={0, 2, 3, 3.5, 6},
    expected={false, true, false, true, false}) "The band against its definition"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Modelica.Blocks.Interfaces.BooleanOutput inBand "The band; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}})));
  Boolean passed = yCheck.passed and marginCheck.passed and inBandCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  connect(dut.inBand, inBand) annotation (Line(points={{1,60},{46,60},{46,-50},{110,-50}}, color={255,0,255}));
  if not useUncertainty then
    inBand = false;
  end if;
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The robustness rho is given; no uncertainty band.</p>
<p>MC/DC role: all four combinations of <code>condition</code> and <code>check</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-during.margin/definition",
      "fixed-during.verdict/definition"}));
end Base;
