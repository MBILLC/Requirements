within Testing.ChecksInFixedWindow.BandDuration;
model FallsAtMaximum "Check is true for exactly the maximum, 1.5 s"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={2, 3.5, 9, 9.5}),
    dut(durationMin=0.5,
         durationMax=1.5),
    yCheck(t={0, 1, 2.5, 8, 9.5},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 2, 3, 3.5, 8, 9, 9.5},
                 y0={-0.5, -0.5, 0.5, 0, -0.5, -0.5, 0},
                 slope={0, 1, -1, 0, 0, 1, 0}),
    durationCheck(t={0, 2, 3.5, 8, 9, 9.5},
                   y0={0, 0, 1.5, 0, 0, 0.5},
                   slope={0, 1, 0, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true for exactly the maximum, 1.5 s.</p>
<p>MC/DC role: pairs with <code>Exceeded</code> for <code>actualDuration &lt;= durationMax</code>: the maximum itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end FallsAtMaximum;
