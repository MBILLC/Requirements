within Testing.ChecksInFixedWindow.MinDuration;
model ZeroMinimum "A minimum of 0 is met at once"
  import P = Requirements.Types.Property;
  extends Base(
    dut(durationMin=0),
    yCheck(t={0, 1},
            expected={P.Undefined, P.Satisfied}),
    marginCheck(y0={0, 0, 1, 1, 2.5, 0, 0, 0.5}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A minimum of 0 is met at once.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>actualDuration &gt;= durationMin</code> at the start of a phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-min-duration.duration/definition",
      "fixed-min-duration.margin/definition",
      "fixed-min-duration.verdict/definition"}));
end ZeroMinimum;
