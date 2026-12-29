within Testing.ChecksInFixedWindow.WhenFalling;
model LowAtLimit "The lower end of the uncertainty interval is exactly 0 at the first decision"
  import P = Requirements.Types.Property;
  extends Base(
    useUncertainty=true,
    condition_(y0=false,
                t={2, 3, 6, 7}),
    rhoLow_(y0={0, -0.5, -1.5, -4, 0, 1}),
    yCheck(t={0, 7},
            expected={P.Satisfied, P.Violated}),
    marginCheck(t={0, 3, 7},
                 y0={3, 0.5, -3},
                 slope={0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The lower end of the uncertainty interval is exactly 0 at the first decision.</p>
<p>MC/DC role: pairs with <code>InitiallyFalse</code> for <code>rhoLow &lt; 0</code>: a lower end at the limit cannot flip the verdict</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-when-falling.in-band/definition",
      "fixed-when-falling.margin/definition",
      "fixed-when-falling.verdict/definition"}));
end LowAtLimit;
