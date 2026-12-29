within Testing.ChecksInSlidingWindow.MaxAccumulatedDuration;
model AtLimit "A true phase of exactly the limit, 1.5 s"
  extends Base(
    check_(t={1, 2.5}),
    dut(upperLimit=1.5),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0, 1, 2.5, 5, 6.5},
                 y0={1.5, 1.5, 0, 0, 1.5},
                 slope={0, -1, 0, 1, 0}),
    accumulatedDurationCheck(t={0, 1, 2.5, 5, 6.5},
                              y0={0, 0, 1.5, 1.5, 0},
                              slope={0, 1, 0, -1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A true phase of exactly the limit, 1.5 s.</p>
<p>MC/DC role: pairs with <code>Base</code> for the relation with the limit: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-accumulated-duration.accumulated-duration/definition",
      "sliding-max-accumulated-duration.margin/definition",
      "sliding-max-accumulated-duration.output/definition"}));
end AtLimit;
