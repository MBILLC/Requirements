within Requirements.Internal;
function removeFirstElement
  "Remove first part of one line of the log file (until \",\")"
   extends Modelica.Icons.Function;
   import Modelica.Utilities.Strings.*;
   input String line "One line of log file";
   output String element "Removed element (without ',')";
   output String updatedLine
    "= line where part upto first \",\" is removed (if \",\" not present, updatedLine=\"\")";
protected
   Integer startIndex "Index of the first \",\" in line (0 if none)";
   Integer endIndex "Length of line";
algorithm
   startIndex :=find(line, ",");
   if startIndex == 0 then
      element :=line;
      updatedLine :="";
   else
     if startIndex == 1 then
        element:="";
     else
        element := substring(line,1,startIndex-1);
     end if;

     endIndex :=length(line);
     if endIndex > startIndex then
        updatedLine :=substring(line, startIndex + 1,  endIndex);
     else
        updatedLine :="";
     end if;
   end if;
  annotation (Documentation(info="<html>
<p>
Splits one line of the comma-separated log file at its first comma: <code>element</code> is the text before
the comma (empty if the line starts with a comma), <code>updatedLine</code> the text after it (empty if the
comma is the last character). Example: <code>removeFirstElement(\"Violated,a,b\")</code> returns
<code>(\"Violated\", \"a,b\")</code>. If the line contains no comma, <code>element</code> is the whole line and
<code>updatedLine</code> is empty. Fields are not unquoted, so an element must not contain a comma.
</p>
<p>
Called repeatedly to read the fields of the log file written by
<a href=\"modelica://Requirements.Internal.printViolationsToLogFile\">printViolationsToLogFile</a> and
<a href=\"modelica://Requirements.Internal.printStatisticsToLogFile\">printStatisticsToLogFile</a>, by
<a href=\"modelica://Requirements.Internal.getElements\">getElements</a> and
<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a>.
</p>
</html>"));
end removeFirstElement;
