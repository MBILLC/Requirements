within Testing.ChecksInFixedWindow.MaxRisingFrequency;
model AtLimit "Two rising edges 2 s apart are exactly the limit of 0.5 Hz"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={1, 8}),
    check_(t={1.5, 2, 3.5, 4}),
    dut(freqHzMax=0.5),
    yCheck(t={0, 1, 8},
            expected={P.Undefined, P.Satisfied, P.Undefined}),
    marginCheck(t={0, 3.5, 8},
                 y0={0.5, 0, 0.5},
                 slope={0, 0, 0}),
    freqHzCheck(t={0, 3.5, 8},
                 y0={0, 0.5, 0},
                 slope={0, 0, 0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Two rising edges 2 s apart are exactly the limit of 0.5 Hz.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>freqHz &lt;= freqHzMax</code>: the limit itself is allowed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising-frequency.freq-hz/definition",
      "fixed-max-rising-frequency.margin/definition",
      "fixed-max-rising-frequency.verdict/definition"}));
end AtLimit;
