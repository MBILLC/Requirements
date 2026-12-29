within Testing.ChecksInFixedWindow.WithinBand;
model Delay "The check applies 1.5 s after each rising edge of the condition"
  import P = Requirements.Types.Property;
  extends Base(
    dut(delayTime=1.5),
    yCheck(t={0, 2.5, 3, 4, 5, 6, 7, 11},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Violated}),
    marginCheck(t={0, 2.5, 3, 4, 5, 6, 7, 11},
                 y0={1, 0, -0.5, 0, -0.5, 0.5, 1, -2},
                 slope={0, 0, 0, 0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The check applies 1.5 s after each rising edge of the condition.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>time &gt;= startTime + delayTime</code>; the second phase is shorter than the delay</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-within-band.margin/definition",
      "fixed-within-band.verdict/definition"}));
end Delay;
