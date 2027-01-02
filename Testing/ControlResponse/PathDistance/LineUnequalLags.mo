within Testing.ControlResponse.PathDistance;
model LineUnequalLags "A line at 45 degrees at the speed 2, the axes late by 0.5 s and 0.2 s"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(
    n=2,
    u={sqrt(2)*(time - 0.5), sqrt(2)*(time - 0.2)},
    r={sqrt(2)*time, sqrt(2)*time},
    lookBack=1,
    lookAhead=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal distance(
    actual=dut.distance,
    y0={0.3},
    tol=1e-6,
    active=time > 1.2) "Closed form of distance"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckBoolean validCheck(
    actual=dut.valid,
    t={0, 0.5},
    expected={false, true}) "Output valid"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = distance.passed and validCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=4, Tolerance=1e-8),
    Documentation(info="<html>
<p>A line at 45 degrees at the speed 2, the axes late by 0.5 s and 0.2 s.</p>
<p>MC/DC role: pairs with <code>Base</code> for a straight path: the distance is 2*(0.5 - 0.2)/2</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-path-distance.distance/definition",
      "control-path-distance.valid/definition"}));
end LineUnequalLags;
