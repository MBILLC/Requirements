within Testing.SignalAnalysis.MovingAverage;
model AlwaysActive "Active from the start"
  extends Base(
    active_(y0=true,
             t=fill(0.0, 0)),
    yCheck(t={0, 2, 4, 6, 7, 9},
            y0={1, 1, 3, -1, -1, 2},
            slope={0, 1, -2, 0, 1.5, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Active from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for active</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-moving-average.output/definition"}));
end AlwaysActive;
