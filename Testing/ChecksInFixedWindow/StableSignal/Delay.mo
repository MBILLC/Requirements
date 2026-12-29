within Testing.ChecksInFixedWindow.StableSignal;
model Delay "The averaging starts 2 s after the condition"
  import P = Requirements.Types.Property;
  extends Base(
    dut(delayTime=2),
    yCheck(t={0, 3, 5, 11, 14},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undefined, P.Undecided}),
    rateCheck(t={0, 5, 6, 8, 9, 10, 11},
               y0={0, 0.5, 0, 0, 0.5, 0.5, 0},
               slope={0, -0.5, 0, 0.5, 0, -0.5, 0}),
    marginCheck(t={0, 5, 6, 8, 9, 10, 11},
                 y0={0.7, 0.2, 0.7, 0.7, 0.2, 0.2, 0.7},
                 slope={0, 0.5, 0, -0.5, 0, 0.5, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>The averaging starts 2 s after the condition.</p>
<p>MC/DC role: pairs with <code>Base</code> for the delayed condition: Undefined during the delay</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-stable-signal.margin/definition",
      "fixed-stable-signal.rate-average/definition",
      "fixed-stable-signal.verdict/definition"}));
end Delay;
