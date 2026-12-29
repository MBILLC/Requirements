within Testing.ChecksInSlidingWindow.MaxFrequency;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={0.8, 0.55, 0.3, 0.05, -0.2, -0.45, -0.2, 0.05, 0.3, 0.55, 0.8, 0.55, 0.8}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-frequency.freq-hz-mean/definition",
      "sliding-max-frequency.margin/definition",
      "sliding-max-frequency.output/definition"}));
end Scale;
