within Testing.ChecksInFixedWindow.BandDuration;
model FallsAtLimit "The instant at which check falls is the instant at which the duration reaches the limit"
  extends Base(
    check_(t={2, 3, 9, 9.5}),
    dut(durationMin=1,
         durationMax=1.8),
    yCheck(t={0, 1, 3, 8, 11}),
    marginCheck(t={0, 2, 3, 8, 9, 9.5},
                 y0={-1, -1, 0, -1, -1, -0.5},
                 slope={0, 1, 0, 0, 1, 0}),
    durationCheck(t={0, 2, 3, 8, 9, 9.5},
                   y0={0, 0, 1, 0, 0, 0.5},
                   slope={0, 1, 0, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The instant at which check falls is the instant at which the duration reaches the limit.</p>
<p>MC/DC role: coincidence of <code>duration &gt;= durationMin</code> with the falling edge of check: the duration must stop growing, and the phase ends inside the band</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end FallsAtLimit;
