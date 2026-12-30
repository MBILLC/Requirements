within Testing.RefusalCases;
model ReadModeColumn_TooFewRows "Must be refused by Requirements.LinearAnalysis.readModeColumn"
  parameter Real v[3] = Requirements.LinearAnalysis.readModeColumn(Modelica.Utilities.Files.loadResource("modelica://Testing/Resources/Data/Modes.csv"), 3, "f") "Column";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.LinearAnalysis.readModeColumn</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ReadModeColumn_TooFewRows;
