within Testing.ChecksInSlidingWindow.BandAccumulatedDuration;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={-0.8, -0.8, 1.2, 1.2, 2.6, 2.6, 2.8, 2, 2, -0.6, -0.6, 2.8, -0.8, -0.8, 1.2},
                 slope={0, 2, 0, 2, 0, 2, -2, 0, -2, 0, 2, -2, 0, 2, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-accumulated-duration.accumulated-duration/definition",
      "sliding-band-accumulated-duration.margin/definition",
      "sliding-band-accumulated-duration.verdict/definition"}));
end Scale;
