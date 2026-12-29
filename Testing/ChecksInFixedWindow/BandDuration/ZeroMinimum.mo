within Testing.ChecksInFixedWindow.BandDuration;
model ZeroMinimum "A minimum of 0 is met at once"
  import P = Requirements.Types.Property;
  extends Base(
    dut(durationMin=0),
    yCheck(t={0, 1},
            expected={P.Undefined, P.Satisfied}),
    marginCheck(t={0, 2, 3, 4, 4.6, 5.5, 8, 9, 9.5},
                 y0={0, 0, 1, 1, 1.6, 0.7, 0, 0, 0.5},
                 slope={0, 1, 0, 1, -1, 0, 0, 1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A minimum of 0 is met at once.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>actualDuration &gt;= durationMin</code> at the start of a phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-duration.duration/definition",
      "fixed-band-duration.margin/definition",
      "fixed-band-duration.verdict/definition"}));
end ZeroMinimum;
