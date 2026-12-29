within Testing.ChecksInSlidingWindow.MaxRisingFrequency;
model NeverRising "No rising edge at all"
  extends Base(
    check_(t=fill(0.0, 0)),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0},
                 y0={0.4},
                 slope={0}),
    freqHzMeanCheck(t={0},
                     y0={0},
                     slope={0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>No rising edge at all.</p>
<p>MC/DC role: pairs with <code>Base</code>: the count is 0 throughout, and only the end of the first window can change the verdict</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-rising-frequency.freq-hz-mean/definition",
      "sliding-max-rising-frequency.margin/definition",
      "sliding-max-rising-frequency.output/definition"}));
end NeverRising;
