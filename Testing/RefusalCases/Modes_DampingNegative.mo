within Testing.RefusalCases;
model Modes_DampingNegative "Must be refused by Requirements.LinearAnalysis.eigenvaluesOfModes"
  extends Testing.LinearAnalysis.ModeTableCheck.Base(dut(zeta={-0.1, 0.3}));
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.LinearAnalysis.eigenvaluesOfModes</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Modes_DampingNegative;
