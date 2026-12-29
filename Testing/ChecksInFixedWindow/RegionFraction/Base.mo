within Testing.ChecksInFixedWindow.RegionFraction;
model Base "No limit set: always satisfied, margin 1"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 11}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal check1(
    y0=false,
    t={2, 7}) "State at place 1"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.BooleanSignal check2(
    y0=false,
    t={3, 8}) "State at place 2"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.BooleanSignal check3(
    y0=false,
    t={4, 9}) "State at place 3"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Testing.Utilities.BooleanSignal check4(
    y0=false,
    t={5, 10}) "State at place 4"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
  Requirements.ChecksInFixedWindow.RegionFraction dut(
    n=4,
    condition=condition_.y,
    checks={check1.y, check2.y, check3.y, check4.y},
    weight={1, 1, 1, 1},
    fractionMin=0,
    fractionMax=1,
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 11},
    expected={P.Undefined, P.Satisfied, P.Undefined}) "The verdict"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0},
    y0={1},
    slope={0}) "The margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal fractionCheck(
    actual=dut.fraction,
    t={0, 2, 3, 4, 5, 7, 8, 9, 10},
    y0={0, 0.25, 0.5, 0.75, 1, 0.75, 0.5, 0.25, 0},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0}) "The fraction"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and marginCheck.passed and fractionCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>No limit set: always satisfied, margin 1.</p>
<p>MC/DC role: both limits at their default: neither enters the margin</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-region-fraction.fraction/definition",
      "fixed-region-fraction.margin/definition",
      "fixed-region-fraction.verdict/definition"}));
end Base;
