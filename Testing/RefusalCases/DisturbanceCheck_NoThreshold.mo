within Testing.RefusalCases;
model DisturbanceCheck_NoThreshold "Must be refused by Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse"
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(u=0, yRef=0, d=if time < 0.5 then 0 else 1, bound=1, T_window=0.2, band=0.1) "Block under test";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end DisturbanceCheck_NoThreshold;
