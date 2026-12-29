within Testing.SignalAnalysis.CrossingMonitoring;
model Threshold "A threshold of -2"
  extends Base(
    u_(y0={-3, -3, -1, -5}),
    dut(threshold=-2));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A threshold of -2.</p>
<p>MC/DC role: pairs with <code>Base</code> for the threshold</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-crossing-monitoring.output/definition"}));
end Threshold;
