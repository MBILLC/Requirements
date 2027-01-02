within Testing.RefusalCases;
model OrientationError_Reference "Must be refused by Requirements.ControlResponse.ReferenceTracking.OrientationError"
  Requirements.ControlResponse.ReferenceTracking.OrientationError dut(T=identity(3), TRef={{1 + time, 0, 0}, {0, 1, 0}, {0, 0, 1}}) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.OrientationError</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end OrientationError_Reference;
