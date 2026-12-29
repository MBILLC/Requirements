within Testing.SignalAnalysis.TimeMonitoring;
model Base "Two true phases"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u_(
    y0=false,
    t={2, 5, 7, 8}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.SignalAnalysis.TimeMonitoring dut(
    u=u_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal yCheck(
    actual=dut.y,
    t={0, 2, 5, 7, 8},
    y0={0, 0, 0, 0, 0},
    slope={0, 1, 0, 1, 0}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Two true phases.</p>
<p>MC/DC role: u true and false</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-time-monitoring.output/definition"}));
end Base;
