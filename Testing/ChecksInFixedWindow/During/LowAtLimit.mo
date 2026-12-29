within Testing.ChecksInFixedWindow.During;
model LowAtLimit "The lower end of the uncertainty interval is exactly 0 at the first decision"
  import P = Requirements.Types.Property;
  extends Base(
    useUncertainty=true,
    condition_(y0=true,
                t={1, 2.5, 9}),
    rhoLow_(y0={0, -0.5, -1.5, -4, 0, 1}),
    yCheck(t={0, 1, 2.5, 4, 8, 9},
            expected={P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Undefined}),
    inBandCheck(t={0, 2.5, 6},
                 expected={false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The lower end of the uncertainty interval is exactly 0 at the first decision.</p>
<p>MC/DC role: pairs with <code>InitialPhase</code> for <code>rhoLow &lt; 0</code>: a lower end at the limit cannot flip the verdict</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-during.in-band/definition",
      "fixed-during.margin/definition",
      "fixed-during.verdict/definition"}));
end LowAtLimit;
