within Testing.ChecksInSlidingWindow.MaxRisingFrequency;
model AtLimit "Three rising edges in 4 s are exactly the limit of 0.5 Hz"
  extends Base(
    dut(freqHzMeanMax=0.5),
    yCheck(t={0},
            expected={true}),
    marginCheck(y0={0.5, 0.25, 0, 0.25, 0.5}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Three rising edges in 4 s are exactly the limit of 0.5 Hz.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>freqHzMean &lt;= freqHzMeanMax</code>: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-rising-frequency.freq-hz-mean/definition",
      "sliding-max-rising-frequency.margin/definition",
      "sliding-max-rising-frequency.output/definition"}));
end AtLimit;
