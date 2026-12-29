within Testing.ChecksInFixedWindow.During;
model InitialPhase "The condition is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    useUncertainty=true,
    condition_(y0=true,
                t={1, 2.5, 9}),
    yCheck(t={0, 1, 2.5, 4, 8, 9},
            expected={P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Undefined}),
    inBandCheck(t={0, 2.5, 6},
                 expected={false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true from the start.</p>
<p>MC/DC role: pairs with <code>Uncertainty</code> for <code>condition</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-during.in-band/definition",
      "fixed-during.margin/definition",
      "fixed-during.verdict/definition"}));
end InitialPhase;
