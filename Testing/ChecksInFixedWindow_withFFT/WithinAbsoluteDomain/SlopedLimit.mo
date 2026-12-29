within Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain;
model SlopedLimit "A limit that falls from 2 at 2 Hz to 0.1 at 6 Hz is exceeded there"
  import P = Requirements.Types.Property;
  extends Base(
    dut(maxAmplitude=[0, 2; 2, 2; 6, 0.1; 10, 0.1]),
    yCheck(t={0, 1, 2},
            expected={P.Undefined, P.Undecided, P.Violated}),
    marginCheck(y0={-0.05}));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>A limit that falls from 2 at 2 Hz to 0.1 at 6 Hz is exceeded there.</p>
<p>MC/DC role: pairs with <code>Base</code> for the interpolation between the points</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-absolute-domain.margin/definition",
      "spectrum-within-absolute-domain.verdict/definition"}));
end SlopedLimit;
