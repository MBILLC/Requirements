within Testing.SignalAnalysis.StepResponse;
model Negative "The mirrored response to a step of -1"
  extends Base(
    u_(y0={0, 0, 0.2, -1, -1.4, -0.8, -1.1, -1},
        slope={0, 1, -1.5, -1, 0.75, -0.75, 0.25, 0}),
    r_(y0={0, -1}),
    yInfCheck(y0={-1}),
    deltaYCheck(y0={-1}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The mirrored response to a step of -1.</p>
<p>MC/DC role: pairs with <code>Base</code> for the sign of the change: the same metrics, the levels mirrored</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Negative;
