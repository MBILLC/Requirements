within Testing.ControlResponse.DisturbanceResponse;
model CoarseSamples "A return along a straight line, sampled every 0.4 s: the edge of the band lies between two samples"
  extends Base(
    u_(t={0, 1.3, 5.3},
        y0={1, 0.2, 1},
        slope={0, 0.2, 0}),
    d_(t={0, 1.3}),
    dut(T_window=4.4,
         samplePeriod=0.4),
    peakDeviationCheck(y0={0.78},
                        active=time > 5.8 + 0.02),
    recoveryTimeCheck(y0={3.4},
                       active=time > 5.8 + 0.02),
    residualDeviationCheck(y0={0},
                            active=time > 5.8 + 0.02),
    returnOvershootCheck(y0={0},
                          active=time > 5.8 + 0.02),
    peakPerUnitCheck(y0={0.39},
                      active=time > 5.8 + 0.02),
    stepSizeCheck(active=time > 5.8 + 0.02),
    deviationCheck(y0={0},
                    active=time > 5.8 + 0.02),
    tEventCheck(y0={1.4},
                 active=time > 5.8 + 0.02),
    duringPeakDeviation(y0={0.78}),
    duringRecoveryTime(y0={1.2},
                        active=time > 2.7 and time < 2.9),
    duringResidualDeviation(y0={0.54},
                             active=time > 2.7 and time < 2.9),
    duringReturnOvershoot(y0={0}),
    nEventsCheck(t={0, 1.4}),
    activeCheck(t={0, 1.4, 5.8}));
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>A return along a straight line, sampled every 0.4 s: the edge of the band lies between two samples.</p>
<p>MC/DC role: pairs with <code>Base</code>: without the interpolation the recovery time would be 0.2 s short</p>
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
end CoarseSamples;
