within Testing.ChecksInFixedWindow.RegionFraction;
model Scale "Margin in units of a scale of 0.5"
  import P = Requirements.Types.Property;
  extends Base(
    dut(fractionMin=0.3,
         fractionMax=0.8,
         scale=0.5),
    yCheck(t={0, 1, 3, 5, 7, 9, 11},
            expected={P.Undefined, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(t={0, 2, 3, 4, 5, 7, 8, 9, 10},
                 y0={-0.6, -0.1, 0.4, 0.1, -0.4, 0.1, 0.4, -0.1, -0.6},
                 slope={0, 0, 0, 0, 0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>BothLimits</code>: the margin doubles</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-region-fraction.fraction/definition",
      "fixed-region-fraction.margin/definition",
      "fixed-region-fraction.verdict/definition"}));
end Scale;
