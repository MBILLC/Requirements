within Testing.ChecksInFixedWindow.MaxRisingFrequency;
model CheckTrueAtStart "Check is already true when each phase begins"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={2, 6, 8, 11}),
    check_(y0=true,
            t={3, 3.3, 4, 4.5, 5, 7}),
    yCheck(t={0, 2, 6, 8, 11},
            expected={P.Undefined, P.Satisfied, P.Undefined, P.Satisfied, P.Undefined}),
    marginCheck(t={0, 4.5, 6},
                 y0={1, 0.16666666666666666, 1},
                 slope={0, 0, 0}),
    freqHzCheck(t={0, 4.5, 6},
                 y0={0, 0.8333333333333334, 0},
                 slope={0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is already true when each phase begins.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>computeFrequency</code>: a check that is true at the start gives no first edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising-frequency.freq-hz/definition",
      "fixed-max-rising-frequency.margin/definition",
      "fixed-max-rising-frequency.verdict/definition"}));
end CheckTrueAtStart;
