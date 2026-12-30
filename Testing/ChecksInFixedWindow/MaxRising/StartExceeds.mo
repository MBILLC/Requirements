within Testing.ChecksInFixedWindow.MaxRising;
model StartExceeds "A rising edge at the start of a phase already exceeds the limit of 0"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={1, 1.5, 3, 3.5, 4, 4.5, 8, 9}),
    dut(nRisingMax=0),
    yCheck(t={0, 1, 6, 8, 11},
            expected={P.Undefined, P.Violated, P.Undefined, P.Violated, P.Undefined}),
    marginCheck(t={0, 1, 3, 4, 8},
                 y0={0, -1, -2, -3, -1},
                 slope={0, 0, 0, 0, 0}),
    countRisingCheck(t={0, 1, 3, 4, 8},
                      expected={0, 1, 2, 3, 1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A rising edge at the start of a phase already exceeds the limit of 0.</p>
<p>MC/DC role: pairs with <code>RiseAtStart</code>: violated from the first instant of the phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising.count-rising/definition",
      "fixed-max-rising.margin/definition",
      "fixed-max-rising.verdict/definition"}));
end StartExceeds;
