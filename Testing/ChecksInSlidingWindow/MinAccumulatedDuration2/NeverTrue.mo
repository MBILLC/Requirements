within Testing.ChecksInSlidingWindow.MinAccumulatedDuration2;
model NeverTrue "Check is never true"
  extends Base(
    check_(t=fill(0.0, 0)),
    yCheck(t={0},
            expected={false}),
    marginCheck(t={0},
                 y0={-1.3},
                 slope={0}),
    accumulatedDurationCheck(t={0},
                              y0={0},
                              slope={0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is never true.</p>
<p>MC/DC role: pairs with <code>AlwaysTrue</code>: duration 0, so the verdict changes only when the first window is complete</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-min-accumulated-duration2.accumulated-duration/definition",
      "sliding-min-accumulated-duration2.margin/definition",
      "sliding-min-accumulated-duration2.output/definition"}));
end NeverTrue;
