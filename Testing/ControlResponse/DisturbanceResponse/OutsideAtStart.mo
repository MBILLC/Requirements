within Testing.ControlResponse.DisturbanceResponse;
model OutsideAtStart "The response rests 0.2 below its reference, falls to 0.4 and passes the reference on its return"
  extends Base(
    u_(t={0, 1, 1.4, 2, 3, 4},
        y0={0.8, 0.8, 0.4, 1, 1.2, 1},
        slope={0, -1, 1, 0.2, -0.2, 0}),
    peakDeviationCheck(y0={0.6}),
    recoveryTimeCheck(y0={2.5}),
    residualDeviationCheck(y0={0}),
    returnOvershootCheck(y0={0.2}),
    peakPerUnitCheck(y0={0.3}),
    deviationCheck(y0={0}),
    duringPeakDeviation(y0={0.6}),
    duringRecoveryTime(y0={0.85},
                        active=time > 1.8 and time < 1.9),
    duringResidualDeviation(y0={0.19},
                             active=time > 3.02 and time < 3.08),
    duringReturnOvershoot(y0={0.09}),
    outsideAtStartCheck(t={0, 1},
                         expected={false, true}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response rests 0.2 below its reference, falls to 0.4 and passes the reference on its return.</p>
<p>MC/DC role: pairs with <code>Base</code> for the band before the disturbance: the side of the first excursion is the one at the start</p>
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
end OutsideAtStart;
