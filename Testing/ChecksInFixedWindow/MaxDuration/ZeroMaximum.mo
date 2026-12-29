within Testing.ChecksInFixedWindow.MaxDuration;
model ZeroMaximum "A maximum of 0"
  import P = Requirements.Types.Property;
  extends Base(
    dut(durationMax=0),
    yCheck(t={0, 1, 2, 8, 9},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Violated}),
    marginCheck(y0={0, 0, -1, -1, -2.5, 0, 0, -0.5}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A maximum of 0.</p>
<p>MC/DC role: pairs with <code>Base</code>: any true instant of check violates</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-duration.duration/definition",
      "fixed-max-duration.margin/definition",
      "fixed-max-duration.verdict/definition"}));
end ZeroMaximum;
