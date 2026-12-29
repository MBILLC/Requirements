within Testing.ChecksInSlidingWindow.MaxPercentageIncrease;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={100, 50, 100, -20, 100, 250}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-percentage-increase.margin/definition",
      "sliding-max-percentage-increase.output/definition",
      "sliding-max-percentage-increase.percentage-increase/definition"}));
end Scale;
