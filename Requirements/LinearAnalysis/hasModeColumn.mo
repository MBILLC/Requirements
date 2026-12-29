within Requirements.LinearAnalysis;
impure function hasModeColumn "Whether a mode table has a column of this name"
  extends Modelica.Icons.Function;
  input String filePath "The file's path (loadResource of the URI)";
  input String name "The column's header name";
  output Boolean has "= true, if the header row contains the column name";
protected
  String header "The header row of the table";
  Boolean endOfFile "= true, if the file is empty";
algorithm
  (header, endOfFile) := Modelica.Utilities.Streams.readLine(filePath, 1);
  has := not endOfFile and columnIndex(header, name) > 0;
  Modelica.Utilities.Streams.close(filePath);
  annotation(Documentation(info="<html>
<p>Returns <code>true</code> if the first (header) row of the comma-separated mode table <code>filePath</code>
contains the column name <code>name</code>, and <code>false</code> if it does not or if the file is empty. The
header is read with <code>Modelica.Utilities.Streams.readLine</code> and searched with
<a href=\"modelica://Requirements.LinearAnalysis.columnIndex\">columnIndex</a>; the file is closed afterwards. Use it to decide whether an optional column such as
<code>zeta</code> or <code>meff_z</code> can be read with <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>, for example to set parameter
<code>damped</code> of <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a> or <a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
end hasModeColumn;
