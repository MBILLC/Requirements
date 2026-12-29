within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model ExceededInFirstWindow "The upper limit is exceeded before the first window is complete"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={0.2, 9}),
    yCheck(t={0, 0.6, 3.4, 9.8, 12.6},
            expected={P.Undecided, P.Satisfied, P.Violated, P.Satisfied, P.Violated}),
    marginCheck(t={0, 0.2, 2, 4.2, 9, 11.2, 13},
                 y0={-0.4, -0.4, 1.4, -0.8, -0.8, 1.4, -0.4},
                 slope={0, 1, -1, 0, 1, -1, 0}),
    accumulatedDurationCheck(t={0, 0.2, 4.2, 9, 13},
                              y0={0, 0, 4, 4, 0},
                              slope={0, 1, 0, -1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>The upper limit is exceeded before the first window is complete.</p>
<p>MC/DC role: pairs with <code>NeverTrue</code> for <code>duration &lt;= upperLimit</code> while the first window is incomplete: Violated at once, not Undecided</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end ExceededInFirstWindow;
