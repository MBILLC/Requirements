within Testing.SignalAnalysis.ApproximateDerivativeWithWindow;
model Base "A zigzag, window 0.5 s"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 4, 6},
    y0={0, 0, 3, -1},
    slope={0, 1, -2, 0}) "Stimulus of u"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.SignalAnalysis.ApproximateDerivativeWithWindow dut(
    u=u_.y,
    dt=0.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal yCheck(
    actual=dut.y,
    t={0, 1, 1.5, 4, 4.5, 6, 6.5},
    y0={0, 0, 1, 1, -2, -2, 0},
    slope={0, 2, 0, -6, 0, 4, 0},
    tol=1e-4) "The output against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Modelica.Blocks.Continuous.FirstOrder anyState(
    u=0,
    T=1,
    initType=Modelica.Blocks.Types.Init.InitialState,
    y_start=1) "Not part of the check: a continuous state, needed for delay() on Modelon Impact"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A zigzag, window 0.5 s.</p>
<p>MC/DC role: the derivative is exact where the slope is constant over the window; <code>anyState</code> takes no part in the check: without a continuous state in the model, Modelon Impact's <code>delay()</code> returns its value up to one output interval late</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-approximate-derivative-with-window.output/definition"}));
end Base;
