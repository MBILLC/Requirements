within Testing.ChecksInSlidingWindow.MaxAccumulatedDuration;
model InitiallyTrue "Check is true from the start"
  extends Base(
    check_(y0=true,
            t={2.7, 9, 10}),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0, 2.7, 4, 6.7, 9, 10, 13, 14},
                 y0={3.3, 0.6, 0.6, 3.3, 3.3, 2.3, 2.3, 3.3},
                 slope={-1, 0, 1, 0, -1, 0, 1, 0}),
    accumulatedDurationCheck(t={0, 2.7, 4, 6.7, 9, 10, 13, 14},
                              y0={0, 2.7, 2.7, 0, 0, 1, 1, 0},
                              slope={1, 0, -1, 0, 1, 0, -1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>check</code> at initialization: the true phase starts with the run</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-accumulated-duration.accumulated-duration/definition",
      "sliding-max-accumulated-duration.margin/definition",
      "sliding-max-accumulated-duration.output/definition"}));
end InitiallyTrue;
