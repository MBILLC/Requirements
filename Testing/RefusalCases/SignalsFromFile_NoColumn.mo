within Testing.RefusalCases;
model SignalsFromFile_NoColumn "Must be refused by Requirements.Sources.PartialSignalsFromFile"
  block Reader
    extends Requirements.Sources.PartialSignalsFromFile(realNames={"missing"});
    Real y = Requirements.Internal.CSV.getReal(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
  end Reader;
  Reader dut(fileName="modelica://Testing/Resources/Data/Signals.csv") "Reader";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.Sources.PartialSignalsFromFile</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end SignalsFromFile_NoColumn;
