within Testing.ControlResponse.StepResponseCheck;
model AlmostAtRestDampingRatio "The response rests 0.001 below its reference; a disturbance takes it 0.6 down at the very step, then it swings back by 0.3 and 0.05"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 2.5, 3, 3.25, 3.5},
    y0={0.999, 0.4, 1, 1.3, 1, 0.95, 1},
    slope={0, 0.6, 0.6, -0.6, -0.2, 0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.StepResponse.StepResponseCheck dut(
    u=u_.y,
    r=r_.y,
    samplePeriod=0.01,
    target=Requirements.Types.StepTarget.Reference,
    yRef=1,
    metric=Requirements.Types.StepMetric.DampingRatio,
    bound=0.3,
    T_window=4) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 3},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rests 0.001 below its reference; a disturbance takes it 0.6 down at the very step, then it swings back by 0.3 and 0.05.</p>
<p>MC/DC role: pairs with <code>DampingRatioMissed</code> for a start that is not exactly at rest: the first swing counts, and the damping ratio of 0.215 misses its bound of 0.3; without that swing it would be 0.495</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.damping-ratio/verdict"}));
end AlmostAtRestDampingRatio;
