within Testing.RefusalCases;
model TrackingCheck_TimeLag "Must be refused by Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck"
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(u={time}, r={time}, useMoving=true, moving=true, speedMin=0, bound=1, metric=Requirements.Types.TrackingMetric.TimeLag) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TrackingCheck_TimeLag;
