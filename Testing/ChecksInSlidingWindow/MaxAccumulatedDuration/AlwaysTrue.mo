within Testing.ChecksInSlidingWindow.MaxAccumulatedDuration;
model AlwaysTrue "Check is always true"
  extends Base(
    check_(y0=true,
            t=fill(0.0, 0)),
    yCheck(t={0, 3.3},
            expected={true, false}),
    marginCheck(t={0, 4},
                 y0={3.3, -0.7},
                 slope={-1, 0}),
    accumulatedDurationCheck(t={0, 4},
                              y0={0, 4},
                              slope={1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is always true.</p>
<p>MC/DC role: pairs with <code>NeverTrue</code>: the duration is limited by the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end AlwaysTrue;
