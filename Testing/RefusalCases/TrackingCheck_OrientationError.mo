within Testing.RefusalCases;
model TrackingCheck_OrientationError "Must be refused by Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck"
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(n=2, u={time, 0}, r={time, 0}, T=identity(3), TRef=identity(3), speedMin=0.1, bound=1, metric=Requirements.Types.TrackingMetric.OrientationError) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TrackingCheck_OrientationError;
