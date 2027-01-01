within Testing.ControlResponse.DisturbanceResponseCheck;
model ResidualAtClose "The deviation grows beyond the bound only at the sample that closes the window"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 2, 9},
    y0={1, 0.5, 0.25},
    slope={0, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1},
    y0={0, 1},
    slope={0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1,
    d=d_.y,
    metric=Requirements.Types.DisturbanceMetric.ResidualDeviation,
    bound=0.5,
    T_window=8,
    band=0.1,
    threshold=0.5,
    samplePeriod=1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 9.5},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal value1(
    actual=dut.value,
    y0={0.75},
    tol=0.025,
    active=time > 9.5 + 0.02 and time < 12) "Closed form of value"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal margin1(
    actual=dut.margin,
    y0={-0.25},
    tol=0.025,
    active=time > 9.5 + 0.02 and time < 12) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = yCheck.passed and value1.passed and margin1.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The deviation grows beyond the bound only at the sample that closes the window.</p>
<p>MC/DC role: pairs with <code>PeakAtClose</code> for the metric: the residual deviation is the one at that sample</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.residual-deviation/margin",
      "control-disturbance-response-check.residual-deviation/value",
      "control-disturbance-response-check.residual-deviation/verdict"}));
end ResidualAtClose;
