within Testing.ChecksInFixedWindow.MinRising;
model Zero "No rising edge required"
  import P = Requirements.Types.Property;
  extends Base(
    dut(nRisingMin=0),
    yCheck(t={0, 1},
            expected={P.Undefined, P.Satisfied}),
    marginCheck(y0={0, 1, 2, 3, 0, 1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>No rising edge required.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>nRisingMin == 0</code> at the start of a phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-min-rising.count-rising/definition",
      "fixed-min-rising.margin/definition",
      "fixed-min-rising.verdict/definition"}));
end Zero;
