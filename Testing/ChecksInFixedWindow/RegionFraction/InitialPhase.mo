within Testing.ChecksInFixedWindow.RegionFraction;
model InitialPhase "The condition is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={6}),
    dut(fractionMin=0.3,
         fractionMax=0.8),
    yCheck(t={0, 3, 5, 6},
            expected={P.Violated, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(t={0, 2, 3, 4, 5, 7, 8, 9, 10},
                 y0={-0.3, -0.05, 0.2, 0.05, -0.2, 0.05, 0.2, -0.05, -0.3},
                 slope={0, 0, 0, 0, 0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true from the start.</p>
<p>MC/DC role: pairs with <code>BothLimits</code> for the condition at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-region-fraction.fraction/definition",
      "fixed-region-fraction.margin/definition",
      "fixed-region-fraction.verdict/definition"}));
end InitialPhase;
