within Testing.ChecksInFixedWindow.BandRising;
model Zero "0 to 3 rising edges required"
  import P = Requirements.Types.Property;
  extends Base(
    dut(nRisingMin=0),
    yCheck(t={0, 1},
            expected={P.Undefined, P.Satisfied}),
    marginCheck(t={0, 2, 4, 9},
                 y0={0, 1, 0, 1},
                 slope={0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>0 to 3 rising edges required.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>nRisingMin == 0</code> at the start of a phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-rising.count-rising/definition",
      "fixed-band-rising.margin/definition",
      "fixed-band-rising.verdict/definition"}));
end Zero;
