within Testing.ChecksInFixedWindow.GreaterEqual;
model InitialPhase "The condition is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={4}),
    yCheck(t={0, 1, 3, 4},
            expected={P.Violated, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(t={0, 1, 2, 3, 4},
                 y0={-1, 1, 0, -2, 0},
                 slope={0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for the condition at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-greater-equal.margin/definition",
      "fixed-greater-equal.verdict/definition"}));
end InitialPhase;
