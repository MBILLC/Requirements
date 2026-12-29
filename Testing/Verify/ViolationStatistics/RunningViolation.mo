within Testing.Verify.ViolationStatistics;
model RunningViolation "The run ends during the third episode"
  extends Base(
    nCheck(t={0, 2, 3.2, 6},
            expected={0, 1, 2, 3}),
    totalCheck(t={0, 2, 3, 3.2, 4, 6},
                y0={0, 0, 1, 1, 1.8, 1.8},
                slope={0, 1, 0, 1, 0, 1}),
    currentCheck(t={0, 2, 3, 3.2, 4, 6},
                  y0={0, 0, 0, 0, 0, 0},
                  slope={0, 1, 0, 1, 0, 1}),
    longestCheck(t={0, 2, 3, 7},
                  y0={0, 0, 1, 1},
                  slope={0, 1, 0, 1}),
    fractionCheck(y0={3.75/6.95},
                   active=time > 7.9),
    startCheck(active=time > 7.9),
    worstCheck(active=time > 7.9),
    episodeCheck(y0={-0.9998},
                  active=time > 7.9));
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The run ends during the third episode.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>violated</code> at the end: the running episode is included</p>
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
end RunningViolation;
