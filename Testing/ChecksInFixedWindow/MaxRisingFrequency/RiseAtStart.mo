within Testing.ChecksInFixedWindow.MaxRisingFrequency;
model RiseAtStart "Check rises at the instant at which each phase begins, and 0.5 s later"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={1, 6, 8, 11}),
    check_(t={1, 1.2, 1.5, 3, 8, 9, 10}),
    yCheck(t={0, 1, 1.5, 6, 8, 11},
            expected={P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Satisfied, P.Undefined}),
    marginCheck(t={0, 1.5, 6, 10, 11},
                 y0={1, -1, 1, 0.5, 1}),
    freqHzCheck(t={0, 1.5, 6, 10, 11},
                 y0={0, 2, 0, 0.5, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check rises at the instant at which each phase begins, and 0.5 s later.</p>
<p>MC/DC role: pairs with <code>CheckTrueAtStart</code> for <code>computeFrequency</code>: a rising edge at the start is the first edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising-frequency.freq-hz/definition",
      "fixed-max-rising-frequency.margin/definition",
      "fixed-max-rising-frequency.verdict/definition"}));
end RiseAtStart;
