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
</html>"));
end MergeGap;
