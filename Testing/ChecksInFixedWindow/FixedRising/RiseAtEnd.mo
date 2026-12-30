within Testing.ChecksInFixedWindow.FixedRising;
model RiseAtEnd "Check rises at the instant at which each phase ends"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={2, 3, 6, 7, 11}),
    yCheck(t={0, 1, 6, 8, 11},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Violated}),
    marginCheck(t={0, 2, 8},
                 y0={-2, -1, -2},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 2, 8},
                      expected={0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check rises at the instant at which each phase ends.</p>
<p>MC/DC role: pairs with <code>RiseAtStart</code>: a rising edge at the end does not count</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-fixed-rising.count-rising/definition",
      "fixed-fixed-rising.margin/definition",
      "fixed-fixed-rising.verdict/definition"}));
end RiseAtEnd;
