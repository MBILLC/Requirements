within Requirements.LinearAnalysis;
impure function readModeColumn "One column of a mode table (MA-HS-CSV: mode, f, zeta, meff_x, ...) by its header name"
  extends Modelica.Icons.Function;
  input String filePath "The file's path -- a modelica:// URI resolved by the caller with loadResource, in a parameter of its own (as for readStateMatrix)";
  input Integer nModes "The number of modes: the table's rows read (the caller states it, as nx for readStateMatrix)";
  input String name "The column's header name: f [Hz], zeta [1], meff_x, meff_y, meff_z [1]";
  output Real values[nModes] "The column, one value per mode";
protected
  String header "The header row of the table";
  String line "The current row of the table";
  Integer col "Index of the column name in the header";
  Integer i "Start index of the current field in line";
  Integer next "Index of the next comma in line (0: none)";
  Integer field "Number of the current field in line";
  Boolean found "= true, when the field of column col has been read";
  Boolean endOfFile "= true, if the requested line is beyond the end of the file";
algorithm
  (header, endOfFile) := Modelica.Utilities.Streams.readLine(filePath, 1);
  assert(not endOfFile, "readModeColumn: " + filePath + " is empty");
  col := columnIndex(header, name);
  assert(col > 0, "readModeColumn: " + filePath + " has no column " + name + " (header: " + header + ")");
  for k in 1:nModes loop
    (line, endOfFile) := Modelica.Utilities.Streams.readLine(filePath, k + 1);
    assert(not endOfFile, "readModeColumn: " + filePath + " has fewer than " + String(nModes) + " modes");
    i := 1;
    field := 1;
    found := false;
    while not found loop
      next := Modelica.Utilities.Strings.find(line, ",", i);
      if field == col then
        values[k] := Modelica.Utilities.Strings.scanReal(
          Modelica.Utilities.Strings.substring(line, i, if next == 0 then Modelica.Utilities.Strings.length(line) else next - 1));
        found := true;
      else
        assert(next > 0, "readModeColumn: row " + String(k) + " of " + filePath + " has no field " + String(col));
        i := next + 1;
        field := field + 1;
      end if;
    end while;
  end for;
  Modelica.Utilities.Streams.close(filePath);
  annotation(Documentation(info="<html>
<p>One column of a <b>mode table</b> read at initialization: an MA-HS-CSV file whose first column is the mode's
number and whose other columns include <code>f</code> (the natural frequency [Hz]) and, optionally,
<code>zeta</code> (the damping ratio) and the effective-mass fractions <code>meff_x</code>, <code>meff_y</code>,
<code>meff_z</code> -- the table a finite-element modal run or an experimental modal analysis gives, and the
format of Chaperone's mode traces. The header row names the columns; each later row is one mode. Read in plain
Modelica (<code>Streams.readLine</code>, <code>Strings.scanReal</code>), so it needs no external code. Use
<a href=\"modelica://Requirements.LinearAnalysis.hasModeColumn\">hasModeColumn</a> to ask whether an optional
column is there.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end readModeColumn;
