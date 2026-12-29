within Testing.ChecksInFixedWindow.MaxRisingFrequency;
model InitialPhase "The condition is true from the start"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(y0=true,
                t={6}),
    check_(t={1, 2, 2.8, 3, 3.4, 4, 5.5, 5.8}),
    yCheck(t={0, 3.4, 5.5, 6},
            expected={P.Satisfied, P.Violated, P.Satisfied, P.Undefined}),
    marginCheck(t={0, 2.8, 3.4, 5.5, 6},
                 y0={1, 0.4444444444444444, -0.6666666666666666, 0.5238095238095238, 1}),
    freqHzCheck(t={0, 2.8, 3.4, 5.5, 6},
                 y0={0, 0.5555555555555556, 1.6666666666666667, 0.47619047619047616, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The condition is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>condition</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising-frequency.freq-hz/definition",
      "fixed-max-rising-frequency.margin/definition",
      "fixed-max-rising-frequency.verdict/definition"}));
end InitialPhase;
