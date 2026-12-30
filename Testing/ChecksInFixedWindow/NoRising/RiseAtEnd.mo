within Testing.ChecksInFixedWindow.NoRising;
model RiseAtEnd "Check rises at the instant at which each phase ends"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={2, 3, 6, 7, 11}),
    yCheck(t={0, 1, 2, 8, 11},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 2, 8},
                 y0={0, -1, 0},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 2, 8},
                      expected={0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check rises at the instant at which each phase ends.</p>
<p>MC/DC role: pairs with <code>RiseAtStart</code>: a rising edge at the end does not count</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-no-rising.count-rising/definition",
      "fixed-no-rising.margin/definition",
      "fixed-no-rising.verdict/definition"}));
end RiseAtEnd;
