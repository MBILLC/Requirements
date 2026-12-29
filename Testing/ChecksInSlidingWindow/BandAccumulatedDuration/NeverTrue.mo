within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model NeverTrue "Check is never true"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t=fill(0.0, 0)),
    yCheck(t={0, 4},
            expected={P.Undecided, P.Violated}),
    marginCheck(t={0},
                 y0={-0.4},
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
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end NeverTrue;
