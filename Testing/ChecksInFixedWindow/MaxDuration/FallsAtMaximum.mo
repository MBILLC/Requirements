within Testing.ChecksInFixedWindow.MaxDuration;
model FallsAtMaximum "Check is true for exactly the maximum, 1.5 s"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={2, 3.5, 9, 9.5}),
    dut(durationMax=1.5),
    yCheck(t={0, 1},
            expected={P.Undefined, P.Satisfied}),
    marginCheck(t={0, 2, 3.5, 8, 9, 9.5},
                 y0={1.5, 1.5, 0, 1.5, 1.5, 1},
                 slope={0, -1, 0, 0, -1, 0}),
    durationCheck(t={0, 2, 3.5, 8, 9, 9.5},
                   y0={0, 0, 1.5, 0, 0, 0.5},
                   slope={0, 1, 0, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true for exactly the maximum, 1.5 s.</p>
<p>MC/DC role: pairs with <code>ExceededThenAgain</code> for <code>actualDuration &lt;= durationMax</code>: the maximum itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-duration.duration/definition",
      "fixed-max-duration.margin/definition",
      "fixed-max-duration.verdict/definition"}));
end FallsAtMaximum;
