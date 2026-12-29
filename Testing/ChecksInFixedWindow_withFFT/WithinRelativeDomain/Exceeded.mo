within Testing.ChecksInFixedWindow_withFFT.WithinRelativeDomain;
model Exceeded "The lines may have 25 %: exceeded at 0 Hz, kept after the base amplitude has doubled"
  import P = Requirements.Types.Property;
  extends Base(
    dut(maxAmplitude=[0, 25; 1, 25; 2, 110; 3, 25; 10, 25]),
    yCheck(t={0, 1, 2, 4},
            expected={P.Undefined, P.Undecided, P.Violated, P.Satisfied}),
    marginCheck(y0={-0.05/1.1}));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The lines may have 25 %: exceeded at 0 Hz, kept after the base amplitude has doubled.</p>
<p>MC/DC role: pairs with <code>Base</code> for the limit</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-relative-domain.margin/definition",
      "spectrum-within-relative-domain.verdict/definition"}));
end Exceeded;
