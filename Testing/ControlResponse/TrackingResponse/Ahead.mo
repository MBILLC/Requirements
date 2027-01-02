within Testing.ControlResponse.TrackingResponse;
model Ahead "The response is 0.5 s ahead of the reference"
  extends Base(
    u_(t={0, 0.5, 3.5},
        y0={0, 0, 6},
        slope={0, 2, 0}),
    rmsTrackingErrorCheck(y0={0.9428090415820634}),
    endOvershootCheck(y0={0}),
    endSettlingTimeCheck(y0={0}),
    duringTrackingError(y0={1}),
    duringError(y0={0}),
    duringLag(y0={-0.5},
               active=time > 2.1 and time < 3.4),
    duringEndOvershoot(y0={0}),
    duringEndSettlingTime(y0={0}));
  annotation (experiment(StopTime=8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response is 0.5 s ahead of the reference.</p>
<p>MC/DC role: pairs with <code>Base</code> for the sign of the lag: the running lag is negative, the metric is its absolute value</p>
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
end Ahead;
