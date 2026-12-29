within Testing.ChecksInFixedWindow.FixedRising;
model ZeroInitialPhase "A limit of 0 in a phase that runs from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={5}),
    check_(t={1, 2, 3, 4}),
    dut(nRising=0),
    yCheck(t={0, 1},
            expected={P.Satisfied, P.Violated}),
    marginCheck(t={0, 1, 3},
                 y0={0, -1, -2},
                 slope={0, 0, 0}),
    countRisingCheck(t={0, 1, 3},
                      expected={0, 1, 2}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A limit of 0 in a phase that runs from the start.</p>
<p>MC/DC role: pairs with <code>InitialPhase</code> for <code>nRising == 0</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-fixed-rising.count-rising/definition",
      "fixed-fixed-rising.margin/definition",
      "fixed-fixed-rising.verdict/definition"}));
end ZeroInitialPhase;
