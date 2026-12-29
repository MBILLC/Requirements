within Testing.ChecksInFixedWindow.MaxRising;
model Zero "No rising edge allowed"
  import P = Requirements.Types.Property;
  extends Base(
    dut(nRisingMax=0),
    yCheck(t={0, 1, 2, 6, 8, 9, 11},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(y0={0, -1, -2, -3, 0, -1, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>No rising edge allowed.</p>
<p>MC/DC role: pairs with <code>Base</code>: the first edge violates</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Zero;
