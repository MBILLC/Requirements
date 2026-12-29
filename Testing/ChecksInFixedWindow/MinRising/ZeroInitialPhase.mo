within Testing.ChecksInFixedWindow.MinRising;
model ZeroInitialPhase "A limit of 0 in a phase that runs from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={5}),
    check_(t={1, 2, 3, 4}),
    dut(nRisingMin=0),
    yCheck(t={0},
            expected={P.Satisfied}),
    marginCheck(t={0, 1, 3},
                 y0={0, 1, 2},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 1, 3},
                      expected={0, 1, 2}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A limit of 0 in a phase that runs from the start.</p>
<p>MC/DC role: pairs with <code>InitialPhase</code> for <code>nRisingMin == 0</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-min-rising.count-rising/definition",
      "fixed-min-rising.margin/definition",
      "fixed-min-rising.verdict/definition"}));
end ZeroInitialPhase;
