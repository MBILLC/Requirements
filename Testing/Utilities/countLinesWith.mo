within Testing.Utilities;
impure function countLinesWith "Number of lines of a text file that contain a string"
  extends Modelica.Icons.Function;
  input String fileName "The file";
  input String text "The string to search for";
  input Real dummy "Any variable of the calling when-equation (keeps the call in it)";
  output Integer n "Number of lines that contain text";
protected
  String line "The current line";
algorithm
  n := 0;
  for i in 1:Modelica.Utilities.Streams.countLines(fileName) loop
    line := Modelica.Utilities.Streams.readLine(fileName, i);
    if Modelica.Utilities.Strings.find(line, text) > 0 then
      n := n + 1;
    end if;
  end for;
  Modelica.Utilities.Streams.close(fileName);
  annotation (Documentation(info="<html>
<p>Used to check the log file that the requirement blocks write.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end countLinesWith;
