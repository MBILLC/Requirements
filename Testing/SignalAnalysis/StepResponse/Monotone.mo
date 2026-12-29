within Testing.SignalAnalysis.StepResponse;
model Monotone "No extremum: the damping ratio is 1"
  extends Base(
    u_(t={0, 1, 2},
        y0={0, 0, 1},
        slope={0, 1, 0}),
    overshootCheck(y0={0}),
    undershootCheck(y0={0}),
    tPeakCheck(y0={1}),
    tLevel1Check(y0={1.1}),
    tHalfCheck(y0={1.5}),
    tLevel2Check(y0={1.9}),
    riseTimeCheck(y0={0.8}),
    delayTimeCheck(y0={0.5}),
    settlingTimeCheck(y0={0.95}),
    a1Check(y0={0}),
    a2Check(y0={0}),
    a3Check(y0={0}),
    zetaCheck(y0={1}),
    decayRatioCheck(y0={0}),
    nExtremaCheck(t={0},
                   expected={0}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>No extremum: the damping ratio is 1.</p>
<p>MC/DC role: pairs with <code>OneExtremum</code> for <code>nExtrema == 1</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Monotone;
