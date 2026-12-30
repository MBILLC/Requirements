within Testing.SignalAnalysis.CrossingMonitoring;
model StartAtThreshold "The input starts exactly at the threshold"
  extends Base(
    u_(t={0, 2, 6},
        y0={0, 2, -2},
        slope={0, -1, 1}),
    yCheck(t={0, 4, 8},
            expected={true, false, true}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The input starts exactly at the threshold.</p>
<p>MC/DC role: pairs with <code>StartAbove</code> for the band of the initial equation</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-crossing-monitoring.output/definition"}));
end StartAtThreshold;
