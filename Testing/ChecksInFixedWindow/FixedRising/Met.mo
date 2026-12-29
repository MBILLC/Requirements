within Testing.ChecksInFixedWindow.FixedRising;
model Met "Exactly 3 rising edges required"
  import P = Requirements.Types.Property;
  extends Base(
    dut(nRising=3),
    yCheck(t={0, 1, 4, 8, 11},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    marginCheck(y0={-3, -2, -1, 0, -3, -2}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Exactly 3 rising edges required.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>countRising == nRising</code> at the end of the phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-fixed-rising.count-rising/definition",
      "fixed-fixed-rising.margin/definition",
      "fixed-fixed-rising.verdict/definition"}));
end Met;
