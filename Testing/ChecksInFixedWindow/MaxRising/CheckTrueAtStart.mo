within Testing.ChecksInFixedWindow.MaxRising;
model CheckTrueAtStart "Check is already true when each phase begins"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={2, 6, 8, 11}),
    check_(y0=true,
            t={4, 5, 7}),
    yCheck(t={0, 2, 6, 8, 11},
            expected={P.Undefined, P.Satisfied, P.Undefined, P.Satisfied, P.Undefined}),
    marginCheck(t={0, 5, 8},
                 y0={2, 1, 2},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 5, 8},
                      expected={0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is already true when each phase begins.</p>
<p>MC/DC role: pairs with <code>Base</code> for a check that is true at the start of a phase: that is no rising edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising.count-rising/definition",
      "fixed-max-rising.margin/definition",
      "fixed-max-rising.verdict/definition"}));
end CheckTrueAtStart;
