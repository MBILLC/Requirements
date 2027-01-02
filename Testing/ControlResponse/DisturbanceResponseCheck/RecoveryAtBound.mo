within Testing.ControlResponse.DisturbanceResponseCheck;
model RecoveryAtBound "Outside at the sample exactly 2 s after the disturbance, on the reference one sample later"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 2, 4},
    y0={1, 0.5, 1},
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
    metric=Requirements.Types.DisturbanceMetric.RecoveryTime,
    bound=2,
    T_window=8,
    band=0.1,
    threshold=0.5,
    samplePeriod=1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 4.5},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>Outside at the sample exactly 2 s after the disturbance, on the reference one sample later.</p>
<p>MC/DC role: pairs with <code>OnBandEdge</code>: the crossing lies between the samples, 2.8 s after the disturbance and beyond the bound of 2 s</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.recovery-time/verdict"}));
end RecoveryAtBound;
