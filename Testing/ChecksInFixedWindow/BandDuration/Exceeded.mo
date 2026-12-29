within Testing.ChecksInFixedWindow.BandDuration;
model Exceeded "The maximum is exceeded while check is true"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={1.5, 5.5, 9, 9.5}),
    dut(durationMin=1,
         durationMax=2),
    yCheck(t={0, 1, 2.5, 3.5, 8, 11},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Violated}),
    marginCheck(t={0, 1.5, 3, 5.5, 8, 9, 9.5},
                 y0={-1, -1, 0.5, -2, -1, -1, -0.5},
                 slope={0, 1, -1, 0, 0, 1, 0}),
    durationCheck(t={0, 1.5, 5.5, 8, 9, 9.5},
                   y0={0, 0, 4, 0, 0, 0.5},
                   slope={0, 1, 0, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The maximum is exceeded while check is true.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>duration &gt; durationMax</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end Exceeded;
