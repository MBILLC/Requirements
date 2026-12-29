within Testing.ChecksInSlidingWindow.MinAccumulatedDuration2;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={-2.6, -2.6, -0.6, -0.6, 0.8, 0.8, 1.8, 1.8, 4.4, 4.4, -2.6, -2.6, -0.6},
                 slope={0, 2, 0, 2, 0, 2, 0, 2, 0, -2, 0, 2, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-min-accumulated-duration2.accumulated-duration/definition",
      "sliding-min-accumulated-duration2.margin/definition",
      "sliding-min-accumulated-duration2.output/definition"}));
end Scale;
