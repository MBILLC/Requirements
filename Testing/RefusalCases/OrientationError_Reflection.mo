within Testing.RefusalCases;
model OrientationError_Reflection "Must be refused by Requirements.ControlResponse.ReferenceTracking.OrientationError"
  Requirements.ControlResponse.ReferenceTracking.OrientationError dut(T={{1, 0, 0}, {0, 1, 0}, {0, 0, if time < 0.5 then 1 else -1}}, TRef=identity(3)) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.OrientationError</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end OrientationError_Reflection;
