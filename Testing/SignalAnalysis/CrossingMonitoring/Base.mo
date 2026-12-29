within Testing.SignalAnalysis.CrossingMonitoring;
model Base "The input crosses 0 upwards and downwards"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 2, 4, 8},
    y0={-1, -1, 1, -3},
    slope={0, 1, -1, 1}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.SignalAnalysis.CrossingMonitoring dut(
    u=u_.y,
    threshold=0) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckBoolean yCheck(
    actual=dut.y,
    t={0, 3, 5, 11},
    expected={false, true, false, true}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The input crosses 0 upwards and downwards.</p>
<p>MC/DC role: both crossings</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-crossing-monitoring.output/definition"}));
end Base;
