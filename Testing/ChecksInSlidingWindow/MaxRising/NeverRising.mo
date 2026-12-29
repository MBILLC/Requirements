within Testing.ChecksInSlidingWindow.MaxRising;
model NeverRising "No rising edge at all"
  extends Base(
    check_(t=fill(0.0, 0)),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0},
                 y0={2},
                 slope={0}),
    nRisingCheck(t={0},
                  expected={0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>No rising edge at all.</p>
<p>MC/DC role: pairs with <code>Base</code>: the count is 0 throughout, and only the end of the first window can change the verdict</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-rising.margin/definition",
      "sliding-max-rising.n-rising/definition",
      "sliding-max-rising.output/definition"}));
end NeverRising;
