within Requirements.LinearAnalysis;
function columnIndex "The 1-based index of a name in a comma-separated header (quotes and blanks ignored: a name holds neither), 0 when it is not there"
  extends Modelica.Icons.Function;
  input String header "Comma-separated header row";
  input String name "Column name to search for";
  output Integer index "1-based index of name in header (0: not found)";
protected
  Integer i "Start index of the current cell in header";
  Integer next "Index of the next comma in header (0: none)";
  Integer field "Number of the current cell";
  String cell "The current cell with blanks and quotes removed";
algorithm
  index := 0;
  i := 1;
  field := 1;
  while index == 0 and i <= Modelica.Utilities.Strings.length(header) + 1 loop
    next := Modelica.Utilities.Strings.find(header, ",", i);
    cell := Modelica.Utilities.Strings.substring(header, i, if next == 0 then Modelica.Utilities.Strings.length(header) else next - 1);
    cell := Modelica.Utilities.Strings.replace(Modelica.Utilities.Strings.replace(cell, " ", ""), "\"", "");
    if cell == name then
      index := field;
    end if;
    if next == 0 then
      i := Modelica.Utilities.Strings.length(header) + 2;
    else
      i := next + 1;
      field := field + 1;
    end if;
  end while;
  annotation(Documentation(info="<html>
<p>Returns the 1-based position of <code>name</code> among the comma-separated cells of <code>header</code>, or 0
if no cell matches. Before the comparison, blanks and double quotes are removed from each cell, so
<code>\"f\"</code>, <code> f </code> and <code>f</code> all match the name <code>f</code> (a column name must
therefore contain neither). The first matching cell is returned. Used by <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a> and
<a href=\"modelica://Requirements.LinearAnalysis.hasModeColumn\">hasModeColumn</a> to locate a column of a mode table.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
end columnIndex;
