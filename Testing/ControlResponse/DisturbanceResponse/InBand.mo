within Testing.ControlResponse.DisturbanceResponse;
model InBand "The response stays within the band"
  extends Base(
    u_(t={0, 1, 1.4, 1.8, 2.2, 2.6},
        y0={1, 1, 0.95, 1, 1.05, 1},
        slope={0, -0.125, 0.125, 0.125, -0.125, 0}),
    peakDeviationCheck(y0={0.05}),
    recoveryTimeCheck(y0={0}),
    residualDeviationCheck(y0={0}),
    returnOvershootCheck(y0={0}),
    peakPerUnitCheck(y0={0.025}),
    deviationCheck(y0={0}),
    duringPeakDeviation(y0={0.05}),
    duringRecoveryTime(y0={0}),
    duringResidualDeviation(y0={0.044},
                             active=time > 2.22 and time < 2.28),
    duringReturnOvershoot(y0={0}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response stays within the band.</p>
<p>MC/DC role: pairs with <code>Base</code> for the first excursion: no side is known, so there is no return overshoot, and the recovery time is 0</p>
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
end InBand;
