within Testing.SignalAnalysis.TriggeredIntegrator;
model Base "Two active phases"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 2, 4, 7},
    y0={1, 3, -1, 2},
    slope={0, 0, 0, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.BooleanSignal active_(
    y0=false,
    t={1, 5, 8, 10}) "Stimulus of active"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.SignalAnalysis.TriggeredIntegrator dut(
    u=u_.y,
    active=active_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal yCheck(
    actual=dut.y,
    t={0, 1, 2, 4, 5, 8, 10},
    y0={0, 0, 1, 7, 6, 0, 4},
    slope={0, 1, 3, -1, 0, 2, 0}) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Two active phases.</p>
<p>MC/DC role: active true and false, reset at the second rising edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-triggered-integrator.output/definition"}));
end Base;
