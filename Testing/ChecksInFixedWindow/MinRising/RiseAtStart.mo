within Testing.ChecksInFixedWindow.MinRising;
model RiseAtStart "Check rises at the instant at which each phase begins"
  extends Base(
    check_(t={1, 1.5, 3, 3.5, 4, 4.5, 8, 9}),
    marginCheck(t={0, 1, 3, 4, 8},
                 y0={-2, -1, 0, 1, -1},
                 slope={0, 0, 0, 0, 0}),
    countRisingCheck(t={0, 1, 3, 4, 8},
                      expected={0, 1, 2, 3, 1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check rises at the instant at which each phase begins.</p>
<p>MC/DC role: pairs with <code>CheckTrueAtStart</code> for <code>edge(check)</code> at the start of a phase: this rising edge counts</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-min-rising.count-rising/definition",
      "fixed-min-rising.margin/definition",
      "fixed-min-rising.verdict/definition"}));
end RiseAtStart;
