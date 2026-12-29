within Testing.ChecksInFixedWindow.WhenChanging;
model BandAtStart "The uncertainty interval contains 0 at the first decision"
  extends Base(
    useUncertainty=true,
    condition_(y0=true,
                t={3, 5, 7, 9}),
    rhoLow_(t={0, 4, 6, 8, 10},
             y0={-0.5, -1.5, -4, 0, 1},
             slope={0, 0, 0, 0, 0}),
    yCheck(t={0, 3, 5, 9}),
    marginCheck(t={0, 3, 5, 7, 9},
                 y0={0, 0.5, -0.5, -3, 0.5},
                 slope={0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The uncertainty interval contains 0 at the first decision.</p>
<p>MC/DC role: pairs with <code>LowAtLimit</code> for <code>rhoLow &lt; 0</code> at initialization: the band is reported at once</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-when-changing.in-band/definition",
      "fixed-when-changing.margin/definition",
      "fixed-when-changing.verdict/definition"}));
end BandAtStart;
