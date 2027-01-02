within Testing.ControlResponse.PathDistance;
model CircleWithLag "Both axes follow a unit circle at 1 rad/s with a lag of 0.5 s"
  extends Modelica.Icons.Example;
  Modelica.Blocks.Continuous.FirstOrder lx_(
    T=0.5,
    initType=Modelica.Blocks.Types.Init.InitialState,
    u=cos(time)) "The x axis"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Modelica.Blocks.Continuous.FirstOrder ly_(
    T=0.5,
    initType=Modelica.Blocks.Types.Init.InitialState,
    u=sin(time)) "The y axis"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(
    n=2,
    u={lx_.y, ly_.y},
    r={cos(time), sin(time)},
    lookBack=1,
    lookAhead=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal distance(
    actual=dut.distance,
    y0={1 - 1/sqrt(1.25)},
    tol=2e-5,
    active=time > 9) "Closed form of distance"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckBoolean validCheck(
    actual=dut.valid,
    t={0, 0.5},
    expected={false, true}) "Output valid"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = distance.passed and validCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Both axes follow a unit circle at 1 rad/s with a lag of 0.5 s.</p>
<p>MC/DC role: pairs with <code>Base</code> for a smaller circle: the distance is 1 - 1/sqrt(1 + 0.25)</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-path-distance.distance/definition",
      "control-path-distance.valid/definition"}));
end CircleWithLag;
