within Testing.ChecksInFixedWindow.BandDuration;
model NeverTrue "Check is never true"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t=fill(0.0, 0)),
    yCheck(t={0, 1, 6, 8, 11},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Violated}),
    marginCheck(t={0},
                 y0={-2},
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
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end NeverTrue;
