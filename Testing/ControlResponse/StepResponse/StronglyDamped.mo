within Testing.ControlResponse.StepResponse;
model StronglyDamped "The second extremum is a quarter of the first: damping ratio 0.40"
  extends Base(
    u_(y0={0, 0, -0.2, 1, 1.4, 0.9, 1.1, 1},
        slope={0, -1, 1.5, 1, -0.625, 0.5, -0.25, 0}),
    a2Check(y0={0.1}),
    zetaCheck(y0={0.4037127519434207}),
    nExtremaCheck(t={0, 3, 3.4, 5}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The second extremum is a quarter of the first: damping ratio 0.40.</p>
<p>MC/DC role: pairs with <code>Base</code>: at 0.22 a wrong term in the formula stays within the tolerance</p>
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
end StronglyDamped;
