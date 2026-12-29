within Testing.Verify.ViolationStatistics;
model MergeGap "Violations less than 0.3 s apart are one episode"
  extends Base(
    dut(mergeGap=0.3),
    nCheck(t={0, 2, 6, 11},
            expected={0, 1, 2, 3}),
    longestCheck(t={0, 2, 3, 3.2, 4, 8, 8.5},
                  y0={0, 0, 1, 1.2, 2, 2, 2.5},
                  slope={0, 1, 0, 1, 0, 1, 0}));
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>Violations less than 0.3 s apart are one episode.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>time - tEpisodeEnd &lt;= mergeGap</code></p>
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
end MergeGap;
