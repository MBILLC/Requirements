within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model AtUpperLimit "A true phase of exactly the limit, 1.5 s"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={1, 2.5}),
    dut(lowerLimit=0.5,
         upperLimit=1.5),
    yCheck(t={0, 1.5, 6},
            expected={P.Undecided, P.Satisfied, P.Violated}),
    marginCheck(t={0, 1, 2, 2.5, 5, 5.5, 6.5},
                 y0={-0.5, -0.5, 0.5, 0, 0, 0.5, -0.5},
                 slope={0, 1, -1, 0, 1, -1, 0}),
    accumulatedDurationCheck(t={0, 1, 2.5, 5, 6.5},
                              y0={0, 0, 1.5, 1.5, 0},
                              slope={0, 1, 0, -1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A true phase of exactly the limit, 1.5 s.</p>
<p>MC/DC role: pairs with <code>Base</code> for the relation with the limit: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end AtUpperLimit;
