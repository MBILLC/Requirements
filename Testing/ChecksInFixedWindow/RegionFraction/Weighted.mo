within Testing.ChecksInFixedWindow.RegionFraction;
model Weighted "Places of unequal weight"
  import P = Requirements.Types.Property;
  extends Base(
    dut(weight={1, 2, 5, 2},
         fractionMin=0.3,
         fractionMax=0.8),
    yCheck(t={0, 1, 3, 5, 8, 9, 11},
            expected={P.Undefined, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(t={0, 2, 3, 5, 7, 8, 9, 10},
                 y0={-0.3, -0.2, 0, -0.2, -0.1, 0.1, -0.1, -0.3},
                 slope={0, 0, 0, 0, 0, 0, 0, 0}),
    fractionCheck(y0={0, 0.1, 0.3, 0.8, 1, 0.9, 0.7, 0.2, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Places of unequal weight.</p>
<p>MC/DC role: pairs with <code>BothLimits</code>: the weights decide, not the number of places</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-region-fraction.fraction/definition",
      "fixed-region-fraction.margin/definition",
      "fixed-region-fraction.verdict/definition"}));
end Weighted;
