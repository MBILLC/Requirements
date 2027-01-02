within Testing.RefusalCases;
model TrackingCheck_SpeedError "Must be refused by Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck"
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(u={time}, r={time}, speedMin=0.1, bound=1, metric=Requirements.Types.TrackingMetric.SpeedError) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TrackingCheck_SpeedError;
