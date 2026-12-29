within Testing.ChecksInFixedWindow.BandDuration;
model CheckOverlapsEnd "Check is still true when the phase ends and stays true into the next one"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={1, 4, 6, 10}),
    check_(t={2.5, 9}),
    yCheck(t={0, 1, 4, 6, 8},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 2.5, 4, 6, 8.6, 9},
                 y0={-2, -2, -0.5, -2, 0.6, 0.2},
                 slope={0, 1, 0, 1, -1, 0}),
    durationCheck(t={0, 2.5, 4, 6, 9},
                   y0={0, 0, 1.5, 0, 3},
                   slope={0, 1, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is still true when the phase ends and stays true into the next one.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>startCheck</code> at the end of the phase: the time up to the end counts, and the time between the phases does not</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end CheckOverlapsEnd;
