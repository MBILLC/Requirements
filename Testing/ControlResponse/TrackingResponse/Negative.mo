within Testing.ControlResponse.TrackingResponse;
model Negative "The mirrored ramp and response"
  extends Base(
    u_(y0={0, 0, -1, -6.4, -5.9, -6, -6, 0},
        slope={0, -1, -2, 1, -1, 0, 2, 0}),
    r_(y0={0, 0, -6},
        slope={0, -2, 0}));
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The mirrored ramp and response.</p>
<p>MC/DC role: pairs with <code>Base</code> for the direction: the same metrics</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.error/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.lag/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.rms-tracking-error/definition",
      "control-tracking-response.t-end/definition",
      "control-tracking-response.t-start/definition",
      "control-tracking-response.time-lag/definition",
      "control-tracking-response.tracking-error/definition"}));
end Negative;
