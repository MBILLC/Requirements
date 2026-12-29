within Testing.ChecksInFixedWindow.StableSignal;
model Base "A ramp makes the signal unstable for a while; a second phase stays quiet"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 11, 12}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal u_(
    t={0, 2, 4, 8, 9},
    y0={0, 0, 2, 2, 1},
    slope={0, 1, 0, -1, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow.StableSignal dut(
    condition=condition_.y,
    u=u_.y,
    window=2,
    upperLimit=0.7,
    h=0,
    delayTime=0,
    Td=1e-3) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3, 3.4, 4.6, 11, 12, 14},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal rateCheck(
    actual=dut.rateAverage,
    t={0, 3, 4, 6, 8, 9, 10, 11},
    y0={0, 0.5, 1, 0, 0, 0.5, 0.5, 0},
    slope={0, 0.5, -0.5, 0, 0.5, 0, -0.5, 0},
    tol=2e-3) "The average rate"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    t={0, 3, 4, 6, 8, 9, 10, 11},
    y0={0.7, 0.2, -0.3, 0.7, 0.7, 0.2, 0.2, 0.7},
    slope={0, -0.5, 0.5, 0, -0.5, 0, 0.5, 0},
    tol=2e-3) "The margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and rateCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A ramp makes the signal unstable for a while; a second phase stays quiet.</p>
<p>MC/DC role: not active, window not filled, stable, unstable, stable again</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-stable-signal.margin/definition",
      "fixed-stable-signal.rate-average/definition",
      "fixed-stable-signal.verdict/definition"}));
end Base;
