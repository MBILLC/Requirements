within Testing.ChecksInSlidingWindow.MaxPercentageIncrease;
model ZeroReference "The value at the start of the window is 0"
  extends Base(
    u_(t={0, 2, 7},
        y0={0, 0, 1e-12},
        slope={0, 0, 0}),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0, 7, 11},
                 y0={50, 49, 50},
                 slope={0, 0, 0}),
    percentageIncreaseCheck(t={0, 7, 11},
                             y0={0, 1, 0},
                             slope={0, 0, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>The value at the start of the window is 0.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>max(|u|, u_small)</code>: u_small is the base, no division by zero</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-percentage-increase.margin/definition",
      "sliding-max-percentage-increase.output/definition",
      "sliding-max-percentage-increase.percentage-increase/definition"}));
end ZeroReference;
