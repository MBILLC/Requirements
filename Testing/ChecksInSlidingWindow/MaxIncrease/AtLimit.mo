within Testing.ChecksInSlidingWindow.MaxIncrease;
model AtLimit "A step of exactly the limit"
  extends Base(
    u_(t={0, 2},
        y0={1, 3},
        slope={0, 0}),
    dut(upperLimit=2),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0, 2, 6},
                 y0={2, 0, 2},
                 slope={0, 0, 0}),
    increaseCheck(t={0, 2, 6},
                   y0={0, 2, 0},
                   slope={0, 0, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A step of exactly the limit.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>increase &lt;= upperLimit</code>: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-increase.increase/definition",
      "sliding-max-increase.margin/definition",
      "sliding-max-increase.output/definition"}));
end AtLimit;
