within Requirements.Internal;
function getElements "Extract the elements from a log line"
  extends Modelica.Icons.Function;
  import Modelica.Utilities.Strings.*;
  input String line "Line of the log file without its leading verdict";
  input Boolean violated "=true, if violated requirement";
  output String checkedComponentName "Full path name of checked component";
  output String requirementName "Last name of requirement model";
  output String requirementText "Text of requirement";
  output String firstFailureTime
    "Time instant of first failure (if violated=true; otherwise dummy";
  output String attempts "Number of phases in which the property was applicable";
protected
   String line2 "Remainder of line after the elements extracted so far";
   String reqFullName "Full path name of the requirement, as logged";
   Integer startIndex "Index of the first \".\" in reqFullName (0 if none), then the start of requirementName";
   Integer len "Length of reqFullName";
algorithm
   (checkedComponentName, line2) :=removeFirstElement(line);
   (reqFullName, line2) := removeFirstElement(line2);
   if violated then
      (firstFailureTime, line2) :=removeFirstElement(line2);
   else
      firstFailureTime:="???";
   end if;
   (attempts, line2) :=removeFirstElement(line2);
   requirementText :=line2;

   // Remove first two names from reqFullName
   /*
   requirementName := reqFullName;
   startIndex :=find(reqFullName, ".");
   len :=length(reqFullName);
   if startIndex > 0 and startIndex < len then
      startIndex := find(reqFullName, ".", startIndex+1);
      if startIndex > 0 then
         startIndex :=startIndex + 1;
         if startIndex <= len then
            requirementName := substring(reqFullName, startIndex, len);
         end if;
      end if;
    end if;
    */
   // Remove first name from reqFullName
   requirementName := reqFullName;
   startIndex :=find(reqFullName, ".");
   len :=length(reqFullName);
   if startIndex > 0 and startIndex < len then
      startIndex :=startIndex + 1;
      if startIndex <= len then
         requirementName := substring(reqFullName, startIndex, len);
      end if;
    end if;
  annotation (Documentation(info="<html>
<p>
Extracts the fields of one verdict line of the log file, after its leading verdict has been removed by
<a href=\"modelica://Requirements.Internal.removeFirstElement\">removeFirstElement</a>. The line is
<code>&lt;checkedComponentName&gt;,&lt;requirement&gt;,&lt;firstFailureTime&gt;,&lt;attempts&gt;,&lt;text&gt;</code> for a
violated requirement (<code>violated = true</code>) and
<code>&lt;checkedComponentName&gt;,&lt;requirement&gt;,&lt;attempts&gt;,&lt;text&gt;</code> otherwise (the format written by
<a href=\"modelica://Requirements.Internal.printViolationsToLogFile\">printViolationsToLogFile</a>). For a
requirement that is not violated, <code>firstFailureTime</code> is returned as <code>\"???\"</code>. The
requirement text is the rest of the line, so it may contain commas. <code>requirementName</code> is the logged
full path name without its first name (the root model), as
<a href=\"modelica://Requirements.Internal.removeFirstName\">removeFirstName</a> would give it. All outputs are
strings, printed as they are by
<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a>, the only caller.
</p>
</html>"));
end getElements;
