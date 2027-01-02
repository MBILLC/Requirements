within Testing.ControlResponse.DisturbanceResponse;
model RisesAtOnce "The response rises by 0.6 at the very step of the disturbance, then it swings about its reference"
  extends Base(
    u_(t={0, 1, 2, 2.5, 3, 3.25, 3.5},
        y0={1, 1.6, 1, 0.7, 1, 1.05, 1},
        slope={0, -0.6, -0.6, 0.6, 0.2, -0.2, 0}),
    peakDeviationCheck(y0={0.6}),
    recoveryTimeCheck(y0={1.833333}),
    residualDeviationCheck(y0={0}),
    peakPerUnitCheck(y0={0.3}),
    deviationCheck(y0={0}),
    duringPeakDeviation(y0={0.6},
                         active=time > 1.05 and time < 5),
    duringRecoveryTime(y0={0.833333},
                        active=time > 1.9 and time < 2.1),
    duringResidualDeviation(y0={0.21}),
    duringReturnOvershoot(y0={0.27}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rises by 0.6 at the very step of the disturbance, then it swings about its reference.</p>
<p>MC/DC role: pairs with <code>FallsAtOnce</code>, its mirror image: the first excursion is the one at the step</p>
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
end RisesAtOnce;
