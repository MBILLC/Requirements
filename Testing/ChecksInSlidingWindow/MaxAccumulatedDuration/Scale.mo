within Testing.ChecksInSlidingWindow.MaxAccumulatedDuration;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={6.6, 6.6, 4.6, 4.6, 3.2, 3.2, 2.2, 2.2, -0.4, -0.4, 6.6, 6.6, 4.6},
                 slope={0, -2, 0, -2, 0, -2, 0, -2, 0, 2, 0, -2, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-accumulated-duration.accumulated-duration/definition",
      "sliding-max-accumulated-duration.margin/definition",
      "sliding-max-accumulated-duration.output/definition"}));
end Scale;
