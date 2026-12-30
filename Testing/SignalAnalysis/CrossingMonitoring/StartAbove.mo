within Testing.SignalAnalysis.CrossingMonitoring;
model StartAbove "The input starts above the threshold, falls below it and rises again"
  extends Base(
    u_(y0={1, 1, -1, 3},
        slope={0, -1, 1, 1}),
    yCheck(t={0, 5},
            expected={false, true}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The input starts above the threshold, falls below it and rises again.</p>
<p>MC/DC role: pairs with <code>Base</code> for the initial value: above the threshold is no crossing</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-crossing-monitoring.output/definition"}));
end StartAbove;
