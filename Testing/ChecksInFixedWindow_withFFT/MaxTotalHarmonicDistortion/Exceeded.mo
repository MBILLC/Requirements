within Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion;
model Exceeded "A distortion of 20 %, then 10 %, against a limit of 15 %"
  import P = Requirements.Types.Property;
  extends Base(
    dut(THDmax=0.15),
    yCheck(t={0, 1, 2, 4},
            expected={P.Undefined, P.Undecided, P.Violated, P.Satisfied}),
    marginCheck(y0={-0.05}));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>A distortion of 20 %, then 10 %, against a limit of 15 %.</p>
<p>MC/DC role: pairs with <code>Base</code> for the limit</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-max-total-harmonic-distortion.margin/definition",
      "spectrum-max-total-harmonic-distortion.verdict/definition"}));
end Exceeded;
