within Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion;
model FewHarmonics "Only the second harmonic is taken into account: no distortion"
  extends Base(
    dut(n_harmonics=2),
    marginCheck(y0={0.3}));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>Only the second harmonic is taken into account: no distortion.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>n_harmonics</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-max-total-harmonic-distortion.margin/definition",
      "spectrum-max-total-harmonic-distortion.verdict/definition"}));
end FewHarmonics;
