within Testing.ChecksInFixedWindow.WhenFalling;
model InitiallyFalse "The condition is false at initialization: that counts as a decision"
  import P = Requirements.Types.Property;
  extends Base(
    useUncertainty=true,
    condition_(y0=false,
                t={2, 3, 6, 7}),
    yCheck(t={0, 7},
            expected={P.Satisfied, P.Violated}),
    marginCheck(t={0, 3, 7},
                 y0={3, 0.5, -3},
                 slope={0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is false at initialization: that counts as a decision.</p>
<p>MC/DC role: pairs with <code>Uncertainty</code> for <code>not condition</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-when-falling.in-band/definition",
      "fixed-when-falling.margin/definition",
      "fixed-when-falling.verdict/definition"}));
end InitiallyFalse;
