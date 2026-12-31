within Testing.ControlResponse.StepResponse;
model Levels "Levels of 25 % and 75 %, absolute band of 0.15"
  extends Base(
    dut(band=0.15,
         level1=0.25,
         level2=0.75,
         bandIsFraction=false),
    tLevel1Check(y0={1.5}),
    tLevel2Check(y0={1.833333}),
    riseTimeCheck(y0={0.333333}),
    settlingTimeCheck(y0={2.266667}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>Levels of 25 % and 75 %, absolute band of 0.15.</p>
<p>MC/DC role: pairs with <code>Base</code> for the levels and <code>bandIsFraction</code></p>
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
end Levels;
