within Testing.ChecksInFixedWindow.During;
model BandAtStart "The uncertainty interval contains 0 at the first decision"
  import P = Requirements.Types.Property;
  extends Base(
    useUncertainty=true,
    condition_(y0=true,
                t={1, 2.5, 9}),
    rhoLow_(t={0, 4, 6, 8, 10},
             y0={-0.5, -1.5, -4, 0, 1},
             slope={0, 0, 0, 0, 0}),
    yCheck(t={0, 1, 2.5, 4, 8, 9},
            expected={P.Satisfied, P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Undefined}),
    inBandCheck(t={0, 1, 2.5, 6},
                 expected={true, false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The uncertainty interval contains 0 at the first decision.</p>
<p>MC/DC role: pairs with <code>LowAtLimit</code> for <code>rhoLow &lt; 0</code> at initialization: the band is reported at once</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-during.in-band/definition",
      "fixed-during.margin/definition",
      "fixed-during.verdict/definition"}));
end BandAtStart;
