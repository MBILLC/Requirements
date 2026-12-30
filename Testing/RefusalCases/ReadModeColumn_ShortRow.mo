within Testing.RefusalCases;
model ReadModeColumn_ShortRow "Must be refused by Requirements.LinearAnalysis.readModeColumn"
  parameter Real v[2] = Requirements.LinearAnalysis.readModeColumn(Modelica.Utilities.Files.loadResource("modelica://Testing/Resources/Data/ModesShortRow.csv"), 2, "meff_x") "Column";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.LinearAnalysis.readModeColumn</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ReadModeColumn_ShortRow;
