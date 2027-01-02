within Testing.ControlResponse.PathDistance;
model FirstSamples "The reference rests at 1, the point 0.6 before it; looked at before the window of 1.5 s has filled"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(
    n=2,
    u={0.4, 0},
    r={1, 0},
    lookBack=1,
    lookAhead=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal distance(
    actual=dut.distance,
    y0={0.6},
    tol=1e-9,
    active=time > 0.55) "Closed form of distance"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckBoolean validCheck(
    actual=dut.valid,
    t={0, 0.5},
    expected={false, true}) "Output valid"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = distance.passed and validCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=3, Tolerance=1e-8),
    Documentation(info="<html>
<p>The reference rests at 1, the point 0.6 before it; looked at before the window of 1.5 s has filled.</p>
<p>MC/DC role: pairs with <code>AtRest</code> for the samples before the start: the path begins at the first value of the reference, not at 0</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-path-distance.distance/definition",
      "control-path-distance.valid/definition"}));
end FirstSamples;
