within Requirements.Internal;
impure function printViolationsToLogFile
  "Print information about one requirement to log file"
   extends Modelica.Icons.Function;
   import Modelica.Utilities.Streams.print;
   input String logFile "Name of log file";
   input String checkedComponentName "Full path name of checked component";
   input String requirementName "Full path name of requirement model";
   input String requirementText "Text of requirement";
   input Boolean atLeastOneFailure
    "= true, if requirement is violated (at least one failure)";
   input Boolean untested
    "= true, if requirement is untested, otherwise requirement is tested and satisfied";
  input SI.Time firstFailureTime
    "Time instant of first failure (if atLeastOneFailure=true)";
   input Integer attempts = 1
    "Number of phases in which the property was applicable (not Undefined)";
   output Real ok "Dummy variable needed for sorting";
protected
   String text = Modelica.Utilities.Strings.replace(requirementText,"\n"," ") "requirementText on one line (line breaks replaced by blanks)";
   String key = "," + checkedComponentName + "," + requirementName + "," "Part of the log line that identifies the requirement";
   Integer nLines = Modelica.Utilities.Streams.countLines(logFile) "Number of lines in the log file before this call";
   Boolean logged = false "= true, if the log file already contains the verdict line of this requirement";
   String line "Line of the log file being searched";
algorithm
   // A tool may evaluate the when-equation that calls this function more than once at the
   // same event instant (Modelon Impact does): write the requirement's line only once.
   for i in 2:nLines loop
      if not logged then
         line := Modelica.Utilities.Streams.readLine(logFile, i);
         // A Statistics line of the same requirement carries the same key; it is not the verdict line.
         logged := Modelica.Utilities.Strings.find(line, key) > 0 and Modelica.Utilities.Strings.find(line, "Statistics,") <> 1;
      end if;
   end for;
   if nLines > 0 then
      Modelica.Utilities.Streams.close(logFile);
   end if;
   ok := 1.0;
   if logged then
      return;
   end if;

   // One line per requirement: <verdict>,<observation>,<requirement>[,<first failure time>],<attempts>,<text>
   if atLeastOneFailure then
      print("Violated," + checkedComponentName +
            "," + requirementName +
            "," + String(firstFailureTime) +
            "," + String(attempts) +
            "," + text,
            logFile);

   elseif untested then
      print("Untested," + checkedComponentName +
            "," + requirementName +
            "," + String(attempts) +
            "," + text,
            logFile);
   else
      print("Satisfied," + checkedComponentName +
            "," + requirementName +
            "," + String(attempts) +
            "," + text,
            logFile);
   end if;
   ok := 1.0;
annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Appends the verdict line of one requirement to the log file. It is called at the end of the run (at
<code>terminal()</code>, or at <code>evaluationTime</code> of the inner PrintViolations) by every requirement
block, <a href=\"modelica://Requirements.Interfaces.PartialRequirement\">Interfaces.PartialRequirement</a>. The line is
</p>
<pre>
Violated,&lt;checkedComponentName&gt;,&lt;requirementName&gt;,&lt;firstFailureTime&gt;,&lt;attempts&gt;,&lt;text&gt;
Untested,&lt;checkedComponentName&gt;,&lt;requirementName&gt;,&lt;attempts&gt;,&lt;text&gt;
Satisfied,&lt;checkedComponentName&gt;,&lt;requirementName&gt;,&lt;attempts&gt;,&lt;text&gt;
</pre>
<p>
depending on <code>atLeastOneFailure</code> and <code>untested</code>; line breaks in the requirement text are
replaced by blanks, so that each requirement takes exactly one line. Before writing, the log file is searched
from line 2 for a line that contains <code>,&lt;checkedComponentName&gt;,&lt;requirementName&gt;,</code> and does
not start with <code>Statistics,</code>: if there is one, nothing is written, because a tool may evaluate the
calling when-equation more than once at the same event instant (Modelon Impact does). The output <code>ok</code>
is always 1; it orders the write before the summary of
<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a> through the
<a href=\"modelica://Requirements.Internal.SortingPort\">SortingPort</a>.
</p>
</html>"));
end printViolationsToLogFile;
