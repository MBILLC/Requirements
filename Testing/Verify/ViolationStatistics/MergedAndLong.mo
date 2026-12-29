within Testing.Verify.ViolationStatistics;
model MergedAndLong "Merged episodes count when they are long enough together"
  extends Base(
    dut(minDuration=1.8,
         mergeGap=0.3),
    nCheck(t={0, 3.8, 7.8},
            expected={0, 1, 2}),
    longestCheck(t={0, 3.8, 4, 8, 8.5},
                  y0={0, 1.8, 2, 2, 2.5}));
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>Merged episodes count when they are long enough together.</p>
<p>MC/DC role: pairs with <code>MinDuration</code> for the gap</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end MergedAndLong;
