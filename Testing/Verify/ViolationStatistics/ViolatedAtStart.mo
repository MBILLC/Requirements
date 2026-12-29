within Testing.Verify.ViolationStatistics;
model ViolatedAtStart "The property is violated from the start"
  import P = Requirements.Types.Property;
  extends Base(
    p_(t={0, 1.5, 4, 5},
        c={P.Violated, P.Satisfied, P.Violated, P.Satisfied}),
    m_(t={0, 1.5, 4, 5},
        y0={-1, 1, -2, 1},
        slope={0, 0, 0, 0}),
    nCheck(t={0, 4},
            expected={1, 2}),
    totalCheck(t={0, 1.5, 4, 5},
                y0={0, 1.5, 1.5, 2.5},
                slope={1, 0, 1, 0}),
    currentCheck(t={0, 1.5, 4, 5},
                  y0={0, 0, 0, 0},
                  slope={1, 0, 1, 0}),
    longestCheck(t={0, 1.5},
                  y0={0, 1.5},
                  slope={1, 0}),
    fractionCheck(y0={2.5/7.95},
                   active=time > 7.9),
    startCheck(y0={0},
                active=time > 7.9),
    worstCheck(y0={-2},
                active=time > 7.9),
    episodeCheck(y0={-2},
                  active=time > 7.9));
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The property is violated from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>violated</code> at initialization</p>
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
end ViolatedAtStart;
