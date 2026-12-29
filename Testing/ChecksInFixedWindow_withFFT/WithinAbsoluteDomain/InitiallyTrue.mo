within Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain;
model InitiallyTrue "The condition is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={0.5, 3, 3.5}),
    yCheck(t={0, 1, 4},
            expected={P.Undecided, P.Satisfied, P.Violated}));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for the first edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-absolute-domain.margin/definition",
      "spectrum-within-absolute-domain.verdict/definition"}));
end InitiallyTrue;
