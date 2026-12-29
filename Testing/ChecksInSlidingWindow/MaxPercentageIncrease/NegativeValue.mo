within Testing.ChecksInSlidingWindow.MaxPercentageIncrease;
model NegativeValue "A negative u rises towards 0"
  extends Base(
    u_(t={0, 2, 7},
        y0={-4, -3, -1},
        slope={0, 0, 0}),
    marginCheck(t={0, 2, 6, 7, 11},
                 y0={50, 25, 50, -16.666666666666668, 50},
                 slope={0, 0, 0, 0, 0}),
    percentageIncreaseCheck(t={0, 2, 6, 7, 11},
                             y0={0, 25, 0, 66.66666666666667, 0},
                             slope={0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A negative u rises towards 0.</p>
<p>MC/DC role: pairs with <code>Base</code> for the sign of the reference value: its magnitude is the base</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-percentage-increase.margin/definition",
      "sliding-max-percentage-increase.output/definition",
      "sliding-max-percentage-increase.percentage-increase/definition"}));
end NegativeValue;
