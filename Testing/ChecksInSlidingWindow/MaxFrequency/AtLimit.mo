within Testing.ChecksInSlidingWindow.MaxFrequency;
model AtLimit "Six changes in 4 s are exactly the limit of 0.625 Hz"
  extends Base(
    dut(freqHzMeanMax=0.625),
    yCheck(t={0},
            expected={true}),
    marginCheck(y0={0.625, 0.5, 0.375, 0.25, 0.125, 0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.5, 0.625}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Six changes in 4 s are exactly the limit of 0.625 Hz.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>freqHzMean &lt;= freqHzMeanMax</code>: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-frequency.freq-hz-mean/definition",
      "sliding-max-frequency.margin/definition",
      "sliding-max-frequency.output/definition"}));
end AtLimit;
