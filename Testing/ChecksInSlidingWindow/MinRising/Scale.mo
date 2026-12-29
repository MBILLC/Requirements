within Testing.ChecksInSlidingWindow.MinRising;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={-2, 0, 2, 4, 2, 0, -2, 0, -2}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-min-rising.margin/definition",
      "sliding-min-rising.n-rising/definition",
      "sliding-min-rising.verdict/definition"}));
end Scale;
