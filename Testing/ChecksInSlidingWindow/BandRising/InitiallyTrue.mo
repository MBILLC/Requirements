within Testing.ChecksInSlidingWindow.BandRising;
model InitiallyTrue "Check is true from the start: that is not a rising edge"
  import P = Requirements.Types.Property;
  extends Base(
    check_(y0=true,
            t={0.5, 6, 6.5}),
    yCheck(t={0, 4, 6, 10},
            expected={P.Undecided, P.Violated, P.Satisfied, P.Violated}),
    marginCheck(t={0, 6, 10},
                 y0={-1, 0, -1},
                 slope={0, 0, 0}),
    nRisingCheck(t={0, 6, 10},
                  expected={0, 1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is true from the start: that is not a rising edge.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>check</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-band-rising.margin/definition",
      "sliding-band-rising.n-rising/definition",
      "sliding-band-rising.verdict/definition"}));
end InitiallyTrue;
