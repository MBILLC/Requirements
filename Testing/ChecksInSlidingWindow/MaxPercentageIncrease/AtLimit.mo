within Testing.ChecksInSlidingWindow.MaxPercentageIncrease;
model AtLimit "A step of exactly the limit, 25 %"
  extends Base(
    u_(t={0, 2},
        y0={4, 5},
        slope={0, 0}),
    dut(upperPercentageLimit=25),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0, 2, 6},
                 y0={25, 0, 25},
                 slope={0, 0, 0}),
    percentageIncreaseCheck(t={0, 2, 6},
                             y0={0, 25, 0},
                             slope={0, 0, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A step of exactly the limit, 25 %.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>percentageIncrease &lt;= upperPercentageLimit</code>: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-percentage-increase.margin/definition",
      "sliding-max-percentage-increase.output/definition",
      "sliding-max-percentage-increase.percentage-increase/definition"}));
end AtLimit;
