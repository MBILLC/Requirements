within Testing.ChecksInFixedWindow.RegionFraction;
model LowerLimit "At least 30 % of the region"
  import P = Requirements.Types.Property;
  extends Base(
    dut(fractionMin=0.3),
    yCheck(t={0, 1, 3, 9, 11},
            expected={P.Undefined, P.Violated, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(t={0, 2, 3, 4, 5, 7, 8, 9, 10},
                 y0={-0.3, -0.05, 0.2, 0.45, 0.7, 0.45, 0.2, -0.05, -0.3},
                 slope={0, 0, 0, 0, 0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>At least 30 % of the region.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>fractionMin &gt; 0</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-region-fraction.fraction/definition",
      "fixed-region-fraction.margin/definition",
      "fixed-region-fraction.verdict/definition"}));
end LowerLimit;
