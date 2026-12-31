within Testing.ControlResponse.StepResponse;
model Negative "The mirrored response to a step of -1"
  extends Base(
    u_(y0={0, 0, 0.2, -1, -1.4, -0.8, -1.1, -1},
        slope={0, 1, -1.5, -1, 0.75, -0.75, 0.25, 0}),
    r_(y0={0, -1}),
    yInfCheck(y0={-1}),
    deltaYCheck(y0={-1}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The mirrored response to a step of -1.</p>
<p>MC/DC role: pairs with <code>Base</code> for the sign of the change: the same metrics, the levels mirrored</p>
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
end Negative;
