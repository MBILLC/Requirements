within Testing.SignalAnalysis.ApproximateDerivativeWithWindow;
model LongWindow "The same with a window of 2 s"
  extends Base(
    dut(dt=2),
    yCheck(t={0, 1, 3, 4, 6, 8},
            y0={0, 0, 1, 1, -2, 0},
            slope={0, 0.5, 0, -1.5, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same with a window of 2 s.</p>
<p>MC/DC role: pairs with <code>Base</code> for dt; <code>anyState</code> takes no part in the check: without a continuous state in the model, Modelon Impact's <code>delay()</code> returns its value up to one output interval late</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-approximate-derivative-with-window.output/definition"}));
end LongWindow;
