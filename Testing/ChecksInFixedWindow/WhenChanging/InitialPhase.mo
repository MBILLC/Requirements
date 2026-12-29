within Testing.ChecksInFixedWindow.WhenChanging;
model InitialPhase "The condition is true at initialization: no decision before the first change"
  extends Base(
    useUncertainty=true,
    condition_(y0=true,
                t={3, 5, 7, 9}),
    yCheck(t={0, 3, 5, 9}),
    marginCheck(t={0, 3, 5, 7, 9},
                 y0={0, 0.5, -0.5, -3, 0.5},
                 slope={0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true at initialization: no decision before the first change.</p>
<p>MC/DC role: pairs with <code>Uncertainty</code>: the initial value of the condition must not matter</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-when-changing.in-band/definition",
      "fixed-when-changing.margin/definition",
      "fixed-when-changing.verdict/definition"}));
end InitialPhase;
