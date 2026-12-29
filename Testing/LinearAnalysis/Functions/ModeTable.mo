within Testing.LinearAnalysis.Functions;
model ModeTable "Columns of a mode table"
  extends Modelica.Icons.Example;
  parameter String file = Modelica.Utilities.Files.loadResource("modelica://Testing/Resources/Data/Modes.csv") "Table with the columns mode, f, zeta, meff_x";
  parameter Real f[2] = Requirements.LinearAnalysis.readModeColumn(file, 2, "f") "Column f";
  parameter Real m[2] = Requirements.LinearAnalysis.readModeColumn(file, 2, "meff_x") "The last column";
  parameter Boolean hasZeta = Requirements.LinearAnalysis.hasModeColumn(file, "zeta") "The column exists";
  parameter Boolean hasOther = Requirements.LinearAnalysis.hasModeColumn(file, "meff_z") "The column does not exist";
  Integer nFail = (if abs(f[1] - (1.5)) <= 1e-9*max(1, abs(1.5)) then 0 else 1)
    + (if abs(f[2] - (4)) <= 1e-9*max(1, abs(4)) then 0 else 1)
    + (if abs(m[1] - (0.625)) <= 1e-9*max(1, abs(0.625)) then 0 else 1)
    + (if abs(m[2] - (0.25)) <= 1e-9*max(1, abs(0.25)) then 0 else 1)
    + (if hasZeta then 0 else 1)
    + (if not hasOther then 0 else 1)
    + (if Requirements.LinearAnalysis.columnIndex("mode,f, zeta ", "zeta") == 3 then 0 else 1)
    + (if Requirements.LinearAnalysis.columnIndex("mode,f", "g") == 0 then 0 else 1)
    + (if Requirements.LinearAnalysis.columnIndex("\"mode\",f", "mode") == 1 then 0 else 1) "Number of deviations";
  Boolean passed = nFail == 0 "= true, if every value agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Columns of a mode table.</p>
<p>MC/DC role: a column found and not found, the last column, a quoted name</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"mode-functions.tables/definition"}));
end ModeTable;
