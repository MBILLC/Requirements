within Testing.ChecksInSlidingWindow.MaxIncrease;
model FirstWindow "The increase comes in the first window"
  extends Base(
    u_(t={0, 3},
        y0={1, 4},
        slope={1, 0}),
    yCheck(t={0, 2.4, 4.6}),
    marginCheck(t={0, 3, 4, 7},
                 y0={2.4, -0.6, -0.6, 2.4},
                 slope={-1, 0, 1, 0}),
    increaseCheck(t={0, 3, 4, 7},
                   y0={0, 3, 3, 0},
                   slope={1, 0, -1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>The increase comes in the first window.</p>
<p>MC/DC role: pairs with <code>Base</code>: before t = window the increase counts from the initial value</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-increase.increase/definition",
      "sliding-max-increase.margin/definition",
      "sliding-max-increase.output/definition"}));
end FirstWindow;
