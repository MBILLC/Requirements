within Testing.RefusalCases;
model TrackingResponse_Components "Must be refused by Requirements.ControlResponse.ReferenceTracking.TrackingResponse"
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(n=4, computePathError=false, u=fill(time, 4), r=fill(time, 4), speedMin=0.1, T_end=1) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.TrackingResponse</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end TrackingResponse_Components;
