within Testing.ChecksInFixedWindow.GreaterEqual;
model Delay "The check applies 1.5 s after each rising edge of the condition"
  import P = Requirements.Types.Property;
  extends Base(
    dut(delayTime=1.5),
    yCheck(t={0, 2.5, 3, 5, 6, 7, 11},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Undefined, P.Violated}),
    marginCheck(t={0, 3, 5, 6, 7, 11},
                 y0={0, -2, 1, -1, 0, -5},
                 slope={0, 0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The check applies 1.5 s after each rising edge of the condition.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>time &gt;= startTime + delayTime</code>; the second phase is shorter than the delay</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-greater-equal.margin/definition",
      "fixed-greater-equal.verdict/definition"}));
end Delay;
