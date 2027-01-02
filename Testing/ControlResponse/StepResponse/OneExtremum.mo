within Testing.ControlResponse.StepResponse;
model OneExtremum "One extremum of 0.4 only: the damping ratio follows from the overshoot"
  extends Base(
    u_(t={0, 1, 2, 2.4, 2.8},
        y0={0, 0, 1, 1.4, 1},
        slope={0, 1, 1, -1, 0}),
    undershootCheck(y0={0}),
    tLevel1Check(y0={1.1}),
    tHalfCheck(y0={1.5}),
    tLevel2Check(y0={1.9}),
    riseTimeCheck(y0={0.8}),
    delayTimeCheck(y0={0.5}),
    settlingTimeCheck(y0={1.75}),
    a2Check(y0={0}),
    a3Check(y0={0}),
    zetaCheck(y0={0.27999799333504155}),
    decayRatioCheck(y0={0}),
    nExtremaCheck(t={0, 5},
                   expected={0, 1}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>One extremum of 0.4 only: the damping ratio follows from the overshoot.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>nExtrema &gt;= 2</code></p>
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
end OneExtremum;
