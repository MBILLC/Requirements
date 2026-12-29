within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model AlwaysTrue "Check is always true"
  import P = Requirements.Types.Property;
  extends Base(
    check_(y0=true,
            t=fill(0.0, 0)),
    yCheck(t={0, 0.4, 3.2},
            expected={P.Undecided, P.Satisfied, P.Violated}),
    marginCheck(t={0, 1.8, 4},
                 y0={-0.4, 1.4, -0.8},
                 slope={1, -1, 0}),
    accumulatedDurationCheck(t={0, 4},
                              y0={0, 4},
                              slope={1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is always true.</p>
<p>MC/DC role: pairs with <code>NeverTrue</code>: the duration is limited by the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end AlwaysTrue;
