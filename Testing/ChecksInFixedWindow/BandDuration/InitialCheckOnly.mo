within Testing.ChecksInFixedWindow.BandDuration;
model InitialCheckOnly "Check is true from the start, the condition only later"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={2, 7}),
    check_(y0=true,
            t={5}),
    yCheck(t={0, 2, 4},
            expected={P.Undefined, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 2, 4.6, 5},
                 y0={-2, -2, 0.6, 0.2},
                 slope={0, 1, -1, 0}),
    durationCheck(t={0, 2, 5},
                   y0={0, 0, 3},
                   slope={0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true from the start, the condition only later.</p>
<p>MC/DC role: pairs with <code>InitialPhase</code> for <code>condition</code> at initialization; check is already true when the phase begins, so there is no rising edge and the duration must count from the start of the phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end InitialCheckOnly;
