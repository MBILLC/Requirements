within Testing.ChecksInFixedWindow.StableSignal;
model AtLimit "A constant signal under a limit of zero: the average rate is exactly the limit"
  import P = Requirements.Types.Property;
  extends Base(
    u_(t={0},
        y0={1},
        slope={0}),
    dut(upperLimit=0,
         h=0.4),
    yCheck(t={0, 1, 3, 11, 12, 14},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undefined, P.Undecided, P.Satisfied}),
    rateCheck(t={0},
               y0={0},
               slope={0}),
    marginCheck(t={0},
                 y0={0},
                 slope={0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>A constant signal under a limit of zero: the average rate is exactly the limit.</p>
<p>MC/DC role: pairs with <code>UnstableAtOnce</code> for <code>rateAverage &gt; upperLimit</code>: the limit itself is allowed; the hysteresis would keep a wrong verdict</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-stable-signal.margin/definition",
      "fixed-stable-signal.rate-average/definition",
      "fixed-stable-signal.verdict/definition"}));
end AtLimit;
