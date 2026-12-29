within Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain;
model LimitEndsBelow "The limit ends at 5 Hz: the line at 6 Hz is not checked"
  import P = Requirements.Types.Property;
  extends Base(
    dut(maxAmplitude=[0, 1.5; 5, 0.1]),
    yCheck(t={0, 1, 2},
            expected={P.Undefined, P.Undecided, P.Violated}),
    marginCheck(y0={(0.94 - 1)/1.5}));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The limit ends at 5 Hz: the line at 6 Hz is not checked.</p>
<p>MC/DC role: pairs with <code>SlopedLimit</code> for <code>min(f_max, maxAmplitude[end, 1])</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-absolute-domain.margin/definition",
      "spectrum-within-absolute-domain.verdict/definition"}));
end LimitEndsBelow;
