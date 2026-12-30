within Testing.ChecksInFixedWindow.NoRising;
model BothInitiallyTrue "The condition and check are true from the start: check has no rising edge yet"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={5, 7, 10}),
    check_(y0=true,
            t={1, 2, 3}),
    yCheck(t={0, 2, 7, 10},
            expected={P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 2, 7},
                 y0={0, -1, 0},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 2, 7},
                      expected={0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition and check are true from the start: check has no rising edge yet.</p>
<p>MC/DC role: pairs with <code>RiseAtStart</code>: a check that is true at t = 0 has not risen</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-no-rising.count-rising/definition",
      "fixed-no-rising.margin/definition",
      "fixed-no-rising.verdict/definition"}));
end BothInitiallyTrue;
