within Testing.RefusalCases;
model ReadModeColumn_Empty "Must be refused by Requirements.LinearAnalysis.readModeColumn"
  parameter Real v[1] = Requirements.LinearAnalysis.readModeColumn(Modelica.Utilities.Files.loadResource("modelica://Testing/Resources/Data/Empty.csv"), 1, "f") "Column";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.LinearAnalysis.readModeColumn</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ReadModeColumn_Empty;
