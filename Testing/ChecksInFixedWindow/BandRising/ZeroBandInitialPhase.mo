within Testing.ChecksInFixedWindow.BandRising;
model ZeroBandInitialPhase "Both limits are 0 in a phase that runs from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={5}),
    check_(t={1, 2, 3, 4}),
    dut(nRisingMin=0,
         nRisingMax=0),
    yCheck(t={0, 1},
            expected={P.Satisfied, P.Violated}),
    marginCheck(t={0, 1, 3},
                 y0={0, -1, -2},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 1, 3},
                      expected={0, 1, 2}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Both limits are 0 in a phase that runs from the start.</p>
<p>MC/DC role: pairs with <code>ZeroInitialPhase</code>: satisfied up to the first rising edge, then violated</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-band-rising.count-rising/definition",
      "fixed-band-rising.margin/definition",
      "fixed-band-rising.verdict/definition"}));
end ZeroBandInitialPhase;
