within Testing.RefusalCases;
model RegionFraction_Weights "Must be refused by Requirements.ChecksInFixedWindow.RegionFraction"
  extends Testing.ChecksInFixedWindow.RegionFraction.Base(dut(weight=zeros(dut.n)));
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.ChecksInFixedWindow.RegionFraction</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end RegionFraction_Weights;
