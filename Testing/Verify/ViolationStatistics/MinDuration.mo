within Testing.Verify.ViolationStatistics;
model MinDuration "Episodes shorter than 0.9 s are not counted"
  extends Base(
    dut(minDuration=0.9),
    nCheck(t={0, 2.9, 6.9, 11.9},
            expected={0, 1, 2, 3}),
    longestCheck(t={0, 2.9, 3, 7, 8.5},
                  y0={0, 0.9, 1, 1, 2.5}));
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>Episodes shorter than 0.9 s are not counted.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>episodeDuration &gt;= minDuration</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"verify-violation-statistics.current-duration/definition",
      "verify-violation-statistics.episode-worst-margin/definition",
      "verify-violation-statistics.longest-duration/definition",
      "verify-violation-statistics.n-violations/definition",
      "verify-violation-statistics.t-longest-start/definition",
      "verify-violation-statistics.total-duration/definition",
      "verify-violation-statistics.violated-fraction/definition",
      "verify-violation-statistics.worst-margin/definition"}));
end MinDuration;
