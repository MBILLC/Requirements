within Testing.SignalAnalysis.TriggeredIntegrator;
model InitiallyActive "Active from the start"
  extends Base(
    active_(y0=true,
             t={5, 8, 10}),
    yCheck(t={0, 2, 4, 5, 8, 10},
            y0={0, 2, 8, 7, 0, 4},
            slope={1, 3, -1, 0, 2, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Active from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for active at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-triggered-integrator.output/definition"}));
end InitiallyActive;
