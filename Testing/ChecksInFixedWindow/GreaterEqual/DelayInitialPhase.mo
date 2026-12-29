within Testing.ChecksInFixedWindow.GreaterEqual;
model DelayInitialPhase "The delay counts from the start of the run"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={4}),
    dut(delayTime=1.5),
    yCheck(t={0, 1.5, 3, 4},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Undefined}),
    marginCheck(t={0, 1.5, 2, 3, 4},
                 y0={0, 1, 0, -2, 0},
                 slope={0, 0, 0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The delay counts from the start of the run.</p>
<p>MC/DC role: pairs with <code>InitialPhase</code> for the delay at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-greater-equal.margin/definition",
      "fixed-greater-equal.verdict/definition"}));
end DelayInitialPhase;
