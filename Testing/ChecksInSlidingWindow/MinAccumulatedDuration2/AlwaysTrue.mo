within Testing.ChecksInSlidingWindow.MinAccumulatedDuration2;
model AlwaysTrue "Check is always true"
  extends Base(
    check_(y0=true,
            t=fill(0.0, 0)),
    yCheck(t={0, 1.3},
            expected={false, true}),
    marginCheck(t={0, 4},
                 y0={-1.3, 2.7},
                 slope={1, 0}),
    accumulatedDurationCheck(t={0, 4},
                              y0={0, 4},
                              slope={1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is always true.</p>
<p>MC/DC role: pairs with <code>NeverTrue</code>: the duration is limited by the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-min-accumulated-duration2.accumulated-duration/definition",
      "sliding-min-accumulated-duration2.margin/definition",
      "sliding-min-accumulated-duration2.output/definition"}));
end AlwaysTrue;
