within Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain;
model LimitStartsAbove "The limit starts at 1 Hz: the mean value at 0 Hz is not checked"
  extends Base(
    dut(maxAmplitude=[1, 1.5; 10, 1.5]));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The limit starts at 1 Hz: the mean value at 0 Hz is not checked.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>max(0, maxAmplitude[1, 1])</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-absolute-domain.margin/definition",
      "spectrum-within-absolute-domain.verdict/definition"}));
end LimitStartsAbove;
