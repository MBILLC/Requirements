within Testing.ControlResponse.DisturbanceResponseCheck;
model DisturbanceEverySample "Two disturbances at two samples in a row"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 2},
    y0={1, 0},
    slope={0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1, 2},
    y0={0, 1, 2},
    slope={0, 0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1,
    d=d_.y,
    metric=Requirements.Types.DisturbanceMetric.PeakDeviation,
    bound=0.5,
    T_window=8,
    band=0.1,
    threshold=0.5,
    samplePeriod=1) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1.5, 2.5, 3.5},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Two disturbances at two samples in a row.</p>
<p>MC/DC role: pairs with <code>CutShort</code>: each window gets its own decision, the second at the sample after the one that closed the first</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.peak-deviation/verdict"}));
end DisturbanceEverySample;
