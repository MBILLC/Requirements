within Testing.ChecksInFixedWindow.MinDuration;
model FallsAtLimit "The instant at which check falls is the instant at which the duration reaches the limit"
  extends Base(
    dut(durationMin=1),
    yCheck(t={0, 1, 3, 8, 11}),
    marginCheck(y0={-1, -1, 0, 0, 1.5, -1, -1, -0.5}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The instant at which check falls is the instant at which the duration reaches the limit.</p>
<p>MC/DC role: coincidence of <code>duration &gt;= durationMin</code> with the falling edge of check: the duration must stop growing</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-min-duration.duration/definition",
      "fixed-min-duration.margin/definition",
      "fixed-min-duration.verdict/definition"}));
end FallsAtLimit;
