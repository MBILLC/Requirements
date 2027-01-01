within Testing.RefusalCases;
model PathDistance_Components "Must be refused by Requirements.ControlResponse.ReferenceTracking.PathDistance"
  Requirements.ControlResponse.ReferenceTracking.PathDistance dut(n=4, u=fill(time, 4), r=fill(time, 4), lookBack=0.1, lookAhead=0.1) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.ReferenceTracking.PathDistance</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end PathDistance_Components;
