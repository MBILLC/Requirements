within Testing.ChecksInFixedWindow.MaxDuration;
model NeverTrue "Check is never true"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t=fill(0.0, 0)),
    yCheck(t={0, 1},
            expected={P.Undefined, P.Satisfied}),
    marginCheck(t={0},
                 y0={2},
                 slope={0}),
    durationCheck(t={0},
                   y0={0},
                   slope={0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is never true.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>check</code>: duration 0</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-duration.duration/definition",
      "fixed-max-duration.margin/definition",
      "fixed-max-duration.verdict/definition"}));
end NeverTrue;
