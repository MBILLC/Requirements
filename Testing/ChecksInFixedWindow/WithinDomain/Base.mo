within Testing.ChecksInFixedWindow.WithinDomain;
model Base "The point moves through a rectangle of 4 by 2 along its axis"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  parameter Boolean computeMargin = true "= true: the margin output exists and is checked; = false: it must not exist" annotation (Evaluate=true);
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 7, 9, 13}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal x_(
    t={0, 4, 12},
    y0={0, 4, -4},
    slope={1, -1, 1}) "x of the point; y is 0"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.WithinDomain dut(
    condition=condition_.y,
    point={x_.y, 0},
    polygon=[-2, -1; 2, -1; 2, 1; -2, 1],
    scale=1,
    computeMargin=computeMargin) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 2, 6, 7, 9, 10, 13},
    expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal distanceCheck(
    actual=dut.distance,
    t={0, 1, 4, 7, 9, 12},
    y0={1, 1, -2, 1, 1, -2},
    slope={0, -1, 1, 0, -1, 1}) "The signed distance"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal marginCheck(
    enable=computeMargin,
    actual=margin,
    t={0, 1, 4, 7, 9, 12},
    y0={1, 1, -2, 1, 1, -2},
    slope={0, -1, 1, 0, -1, 1}) "The margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Requirements.Interfaces.MarginOutput margin "The margin; bound here only when the block does not provide it"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Boolean passed = yCheck.passed and distanceCheck.passed and marginCheck.passed "= true, if every check of this test passed";
equation
  connect(dut.margin, margin) annotation (Line(points={{1,60},{40,60},{40,-80},{110,-80}}, color={0,0,127}));
  if not computeMargin then
    // One equation too many, and no translation, if the block still had a margin output
    margin = 0;
  end if;
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>The point moves through a rectangle of 4 by 2 along its axis.</p>
<p>MC/DC role: inside and outside, with the condition true and false</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-within-domain.distance/definition",
      "fixed-within-domain.margin/definition",
      "fixed-within-domain.verdict/definition"}));
end Base;
