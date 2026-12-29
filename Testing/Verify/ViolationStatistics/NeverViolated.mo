within Testing.Verify.ViolationStatistics;
model NeverViolated "The property is decided and never violated"
  import P = Requirements.Types.Property;
  extends Base(
    p_(t={0, 1},
        c={P.Undefined, P.Satisfied}),
    m_(t={0, 1, 3},
        y0={-1, 3, 1},
        slope={0, -1, 0.5}),
    nCheck(t={0},
            expected={0}),
    totalCheck(t={0},
                y0={0},
                slope={0}),
    currentCheck(t={0},
                  y0={0},
                  slope={0}),
    longestCheck(t={0},
                  y0={0},
                  slope={0}),
    fractionCheck(y0={0/6.95},
                   active=time > 7.9),
    startCheck(y0={0},
                active=time > 7.9),
    worstCheck(y0={1.00025},
                active=time > 7.9),
    episodeCheck(y0={0},
                  active=time > 7.9));
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The property is decided and never violated.</p>
<p>MC/DC role: pairs with <code>Base</code>: no episode, the closest call as worst margin</p>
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
end NeverViolated;
