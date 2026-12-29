within Testing.ChecksInFixedWindow.FixedRising;
model Zero "No rising edge required"
  import P = Requirements.Types.Property;
  extends Base(
    dut(nRising=0),
    yCheck(t={0, 1, 2, 8, 9},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Satisfied, P.Violated}),
    marginCheck(y0={0, -1, -2, -3, 0, -1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>No rising edge required.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>nRising == 0</code> at the start of a phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-fixed-rising.count-rising/definition",
      "fixed-fixed-rising.margin/definition",
      "fixed-fixed-rising.verdict/definition"}));
end Zero;
