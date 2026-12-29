within Testing.ChecksInFixedWindow.BandDuration;
model ExceededThenAgain "Check falls and rises again after the maximum was exceeded"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={1.5, 3, 4, 5, 9, 9.6}),
    dut(durationMin=0.4,
         durationMax=1),
    yCheck(t={0, 1, 1.9, 2.5, 8, 9.4},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 1.5, 2.2, 3, 4, 5, 8, 9, 9.6},
                 y0={-0.4, -0.4, 0.3, -0.5, -0.5, -1.5, -0.4, -0.4, 0.2},
                 slope={0, 1, -1, 0, -1, 0, 0, 1, 0}),
    durationCheck(t={0, 1.5, 3, 4, 5, 8, 9, 9.6},
                   y0={0, 0, 1.5, 1.5, 2.5, 0, 0, 0.6}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check falls and rises again after the maximum was exceeded.</p>
<p>MC/DC role: pairs with <code>Exceeded</code> for the rising edge of check after the violation: the duration stays above the maximum, so the verdict must stay Violated</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end ExceededThenAgain;
