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
</html>"));
end Ahead;
