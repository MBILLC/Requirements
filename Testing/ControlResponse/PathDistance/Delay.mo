within Testing.ControlResponse.PathDistance;
model Delay "The reference rests and the point moves away: the output is the distance 0.5 s ago"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(
    n=2,
    u={time, 0},
    r={0, 0},
    lookBack=0.5,
    lookAhead=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal distance(
    actual=dut.distance,
    y0={-0.5},
    tol=0.011,
    active=time > 0.6,
    slope={1}) "Closed form of distance"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckBoolean validCheck(
    actual=dut.valid,
    t={0, 0.5},
    expected={false, true}) "Output valid"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = distance.passed and validCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=3, Tolerance=1e-8),
    Documentation(info="<html>
<p>The reference rests and the point moves away: the output is the distance 0.5 s ago.</p>
<p>MC/DC role: pairs with <code>AtRest</code> for the delay, rounded up to whole samples</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-path-distance.distance/definition",
      "control-path-distance.valid/definition"}));
end Delay;
