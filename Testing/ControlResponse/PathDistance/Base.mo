within Testing.ControlResponse.PathDistance;
model Base "A point on a circle of 101 mm, 8.07 degrees behind a reference on a circle of 100 mm"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(
    n=2,
    u={0.1*1.01*cos(time - acos(1/1.01)), 0.1*1.01*sin(time - acos(1/1.01))},
    r={0.1*1*cos(time - 0), 0.1*1*sin(time - 0)},
    lookBack=0.5,
    lookAhead=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal distance(
    actual=dut.distance,
    y0={0.001},
    tol=2e-6,
    active=time > 1.1) "Closed form of distance"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckBoolean validCheck(
    actual=dut.valid,
    t={0, 0.5},
    expected={false, true}) "Output valid"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = distance.passed and validCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=4, Tolerance=1e-8),
    Documentation(info="<html>
<p>A point on a circle of 101 mm, 8.07 degrees behind a reference on a circle of 100 mm.</p>
<p>MC/DC role: the distance is 1 mm, although the error has no component across the path: 101 mm * cos(8.07 degrees) = 100 mm</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-path-distance.distance/definition",
      "control-path-distance.valid/definition"}));
end Base;
