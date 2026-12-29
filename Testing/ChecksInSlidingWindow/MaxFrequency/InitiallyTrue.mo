within Testing.ChecksInSlidingWindow.MaxFrequency;
model InitiallyTrue "Check is true from the start: that is not a rising edge"
  extends Base(
    check_(y0=true,
            t={0.5, 6, 6.5}),
    yCheck(t={0},
            expected={true}),
    marginCheck(t={0, 6.5, 10},
                 y0={0.4, 0.275, 0.4},
                 slope={0, 0, 0}),
    freqHzMeanCheck(t={0, 6.5, 10},
                     y0={0, 0.125, 0},
                     slope={0, 0, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true from the start: that is not a rising edge.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>check</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-frequency.freq-hz-mean/definition",
      "sliding-max-frequency.margin/definition",
      "sliding-max-frequency.output/definition"}));
end InitiallyTrue;
