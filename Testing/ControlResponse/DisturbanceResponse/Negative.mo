within Testing.ControlResponse.DisturbanceResponse;
model Negative "The mirrored response to a step of -2"
  extends Base(
    u_(y0={1, 1, 1.8, 1, 0.7, 1, 1.02},
        slope={0, 2, -1, -1, 0.5, 0.2, 0}),
    d_(y0={0, -2}),
    stepSizeCheck(y0={-2}),
    deviationCheck(y0={0.02}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The mirrored response to a step of -2.</p>
<p>MC/DC role: pairs with <code>Base</code> for the side of the first excursion: the same metrics</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response.active/definition",
      "control-disturbance-response.cut-short/definition",
      "control-disturbance-response.deviation/definition",
      "control-disturbance-response.n-events/definition",
      "control-disturbance-response.outside-at-start/definition",
      "control-disturbance-response.peak-deviation/definition",
      "control-disturbance-response.peak-per-unit/definition",
      "control-disturbance-response.recovery-time/definition",
      "control-disturbance-response.residual-deviation/definition",
      "control-disturbance-response.return-overshoot/definition",
      "control-disturbance-response.step-size/definition",
      "control-disturbance-response.t-event/definition"}));
end Negative;
