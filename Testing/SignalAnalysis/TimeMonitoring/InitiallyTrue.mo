within Testing.SignalAnalysis.TimeMonitoring;
model InitiallyTrue "The input is true from the start"
  extends Base(
    u_(y0=true,
        t={3, 6}),
    yCheck(t={0, 3, 6},
            y0={0, 0, 0},
            slope={1, 0, 1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The input is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for u at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-time-monitoring.output/definition"}));
end InitiallyTrue;
