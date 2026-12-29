within Testing.ChecksInFixedWindow.MaxDuration;
model ExceededThenAgain "Check rises again after the maximum was exceeded"
  extends Base(
    dut(durationMax=0.6),
    yCheck(t={0, 1, 2.6, 8}),
    marginCheck(y0={0.6, 0.6, -0.4, -0.4, -1.9, 0.6, 0.6, 0.1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check rises again after the maximum was exceeded.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>duration &gt; durationMax</code> at a falling and a rising edge of check: the verdict must stay Violated until the phase ends</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-duration.duration/definition",
      "fixed-max-duration.margin/definition",
      "fixed-max-duration.verdict/definition"}));
end ExceededThenAgain;
