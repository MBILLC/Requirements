within Testing.ChecksInSlidingWindow.MaxPercentageIncrease;
model NoMargin "No margin output"
  extends Base(
    computeMargin=false);
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>No margin output.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>computeMargin</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-max-percentage-increase.margin/absent-without-option",
      "sliding-max-percentage-increase.output/definition",
      "sliding-max-percentage-increase.percentage-increase/definition"}));
end NoMargin;
