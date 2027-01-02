within Testing.ControlResponse.StepResponse;
model RestsOnLevel "The response rests exactly on the lower level, 25 %, before it goes on"
  extends Base(
    u_(t={0, 1.5, 2, 3},
        y0={0, 0.25, 0.25, 1},
        slope={0, 0, 0.75, 0}),
    dut(level1=0.25,
         level2=0.75),
    overshootCheck(y0={0}),
    undershootCheck(y0={0}),
    tPeakCheck(y0={1}),
    tLevel1Check(y0={1.5}),
    tHalfCheck(y0={2.333333}),
    tLevel2Check(y0={2.666667}),
    riseTimeCheck(y0={1.166667}),
    delayTimeCheck(y0={1.333333}),
    settlingTimeCheck(y0={1.933333}),
    a1Check(y0={0}),
    a2Check(y0={0}),
    a3Check(y0={0}),
    zetaCheck(y0={1}),
    decayRatioCheck(y0={0}),
    nExtremaCheck(t={0},
                   expected={0}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rests exactly on the lower level, 25 %, before it goes on.</p>
<p>MC/DC role: pairs with <code>Levels</code> for <code>u &gt;= level1</code>: the level counts as reached at the start of the rest</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-step-response.a1/definition",
      "signal-step-response.a2/definition",
      "signal-step-response.a3/definition",
      "signal-step-response.active/definition",
      "signal-step-response.decay-ratio/definition",
      "signal-step-response.delay-time/definition",
      "signal-step-response.delta-y/definition",
      "signal-step-response.disturbance/definition",
      "signal-step-response.error/definition",
      "signal-step-response.n-extrema/definition",
      "signal-step-response.n-steps/definition",
      "signal-step-response.overshoot/definition",
      "signal-step-response.rise-time/definition",
      "signal-step-response.settling-time/definition",
      "signal-step-response.t-half/definition",
      "signal-step-response.t-level1/definition",
      "signal-step-response.t-level2/definition",
      "signal-step-response.t-peak/definition",
      "signal-step-response.undershoot/definition",
      "signal-step-response.y-inf/definition",
      "signal-step-response.y0/definition",
      "signal-step-response.zeta/definition"}));
end RestsOnLevel;
