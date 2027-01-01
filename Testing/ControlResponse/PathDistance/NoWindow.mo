within Testing.ControlResponse.PathDistance;
model NoWindow "A window of 0 before and after"
  extends Modelica.Icons.Example;
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(
    n=2,
    u={time - 0.3, 0.4},
    r={time, 0},
    lookBack=0,
    lookAhead=0,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal distance(
    actual=dut.distance,
    y0={0.5},
    tol=1e-9,
    active=time > 0.1) "Closed form of distance"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckBoolean validCheck(
    actual=dut.valid,
    t={0},
    expected={true}) "Output valid"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = distance.passed and validCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=3, Tolerance=1e-8),
    Documentation(info="<html>
<p>A window of 0 before and after.</p>
<p>MC/DC role: pairs with <code>LineUnequalLags</code> for the window: the distance to the reference itself</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-path-distance.distance/definition",
      "control-path-distance.valid/definition"}));
end NoWindow;
