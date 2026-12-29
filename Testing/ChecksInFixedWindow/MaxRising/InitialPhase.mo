within Testing.ChecksInFixedWindow.MaxRising;
model InitialPhase "The condition is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={5}),
    check_(t={1, 2, 3, 4}),
    yCheck(t={0, 5},
            expected={P.Satisfied, P.Undefined}),
    marginCheck(t={0, 1, 3},
                 y0={2, 1, 0},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 1, 3},
                      expected={0, 1, 2}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>condition</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising.count-rising/definition",
      "fixed-max-rising.margin/definition",
      "fixed-max-rising.verdict/definition"}));
end InitialPhase;
