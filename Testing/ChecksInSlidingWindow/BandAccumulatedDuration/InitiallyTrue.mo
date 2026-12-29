within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model InitiallyTrue "Check is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    check_(y0=true,
            t={2.7, 9, 10}),
    yCheck(t={0, 0.4, 6.3, 9.4, 13.6},
            expected={P.Undecided, P.Satisfied, P.Violated, P.Satisfied, P.Violated}),
    marginCheck(t={0, 1.8, 2.7, 4, 4.9, 6.7, 9, 10, 13, 14},
                 y0={-0.4, 1.4, 0.5, 0.5, 1.4, -0.4, -0.4, 0.6, 0.6, -0.4},
                 slope={1, -1, 0, 1, -1, 0, 1, 0, -1, 0}),
    accumulatedDurationCheck(t={0, 2.7, 4, 6.7, 9, 10, 13, 14},
                              y0={0, 2.7, 2.7, 0, 0, 1, 1, 0},
                              slope={1, 0, -1, 0, 1, 0, -1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>check</code> at initialization: the true phase starts with the run</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end InitiallyTrue;
