within Testing.ChecksInFixedWindow.BandDuration;
model ZeroMinimumInitialPhase "A minimum of 0 in a phase that runs from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={5}),
    check_(y0=true,
            t={1.5, 3}),
    dut(durationMin=0),
    yCheck(t={0, 4.7},
            expected={P.Satisfied, P.Violated}),
    marginCheck(t={0, 1.5, 3, 3.1, 5},
                 y0={0, 1.5, 1.5, 1.6, -0.3},
                 slope={1, 0, 1, -1, 0}),
    durationCheck(t={0, 1.5, 3, 5},
                   y0={0, 1.5, 1.5, 3.5},
                   slope={1, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A minimum of 0 in a phase that runs from the start.</p>
<p>MC/DC role: pairs with <code>InitialPhase</code> for <code>actualDuration &gt;= durationMin</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end ZeroMinimumInitialPhase;
