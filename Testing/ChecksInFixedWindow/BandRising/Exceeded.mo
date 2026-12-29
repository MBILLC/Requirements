within Testing.ChecksInFixedWindow.BandRising;
model Exceeded "1 to 2 rising edges required"
  import P = Requirements.Types.Property;
  extends Base(
    dut(nRisingMin=1,
         nRisingMax=2),
    yCheck(t={0, 1, 2, 4, 8, 9},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated, P.Undecided, P.Satisfied}),
    marginCheck(t={0, 2, 4, 9},
                 y0={-1, 0, -1, 0},
                 slope={0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>1 to 2 rising edges required.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>countRising &lt;= nRisingMax</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-rising.count-rising/definition",
      "fixed-band-rising.margin/definition",
      "fixed-band-rising.verdict/definition"}));
end Exceeded;
