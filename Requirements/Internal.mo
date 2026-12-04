within Requirements;
package Internal "Library of internal components (should not be directly used)"
   import SI = Modelica.Units.SI;
   extends Modelica.Icons.InternalPackage;
  connector SortingPort
    "Connector used to force a particular ordering of equations and to pass information about satisfied requirements"

     Real dummy1 "Potential set by PrintViolations to the result of the log-file initialization (orders it first)" annotation(HideResult=true);
     Real dummy2 "Potential set to 0 by PrintViolations (balances the two flow variables)" annotation(HideResult=true);
     flow Real status "Return 0 (Violated), 1 (Untested), ... 2 (Satisfied)" annotation(HideResult=true);
     flow Real one "Return 1 (to calculate number of requirement blocks"  annotation(HideResult=true);
    annotation (Documentation(info="<html>
<p>
Connector that links every requirement block to the inner
<a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a>. It is not drawn in a
diagram: each requirement (<a href=\"modelica://Requirements.Interfaces.PartialRequirement\">Interfaces.PartialRequirement</a>)
and each <a href=\"modelica://Requirements.Internal.StatisticsLogger\">StatisticsLogger</a> contains a small
<code>Dummy</code> model whose sortingPort is connected to <code>printViolations.sortingPort</code> through the
<code>outer printViolations</code>.
</p>
<p>
The two flow variables are summed by the connection: <code>one</code> is set by each requirement to the
result <code>ok</code> of writing its log line (1 once written) and <code>status</code> to its status
(0 = violated, 1 = untested, 2 = satisfied). PrintViolations therefore sees, with a negative sign, the number
of requirements and the sum of their statuses, from which it computes its output <code>satisfaction</code> in
percent, and the summary it prints at the end depends on every requirement's <code>ok</code>, so that a tool
sorts the summary after all log lines are written. A StatisticsLogger adds 0 to both sums. The potentials
<code>dummy1</code> (the result of initializing the log file) and <code>dummy2</code> (0) are set by
PrintViolations only; they make the connector balanced.
</p>
</html>"));
  end SortingPort;

  impure function initializeLogFile
    "Initialize log file (remove existing file and add a blank line; remove the html report of an earlier run)"
     extends Modelica.Icons.Function;
     input String logFile "Name of log file";
     input Real dummyInput "Dummy input (time) that makes the call depend on the calling when-equation";
     input String htmlFile = "" "Html report of an earlier run, removed so that it marks this run's summary as printed once it exists (\"\" = none)";
     output Real dummy "Dummy value to control sorting of equations";
  algorithm
     // Remove files, if they exist
     Modelica.Utilities.Files.removeFile(logFile);
     if htmlFile <> "" then
        Modelica.Utilities.Files.removeFile(htmlFile);
     end if;

     // Generate log file and store an empty line
     Modelica.Utilities.Streams.print(" ", logFile);
     dummy :=1.0;
  annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Called once, at initialization, by <a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a>
(<code>ok = initializeLogFile(logFile, time, htmlFile)</code>). It removes the log file <code>logFile</code> of an
earlier run, if it exists, and creates a new one containing a single blank line; the requirement blocks append
one line each to it at the end of the run (<a href=\"modelica://Requirements.Internal.printViolationsToLogFile\">printViolationsToLogFile</a>,
<a href=\"modelica://Requirements.Internal.printStatisticsToLogFile\">printStatisticsToLogFile</a>), and readers start at
line 2. If <code>htmlFile</code> is not empty, the HTML report of an earlier run is removed as well: its existence
then marks that the summary of this run has been printed
(<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a>).
</p>
<p>
The output <code>dummy</code> is always 1; it is passed on through the sorting port so that the log file is
initialized before anything is written to it. The input <code>dummyInput</code> is not used.
</p>
</html>"));
  end initializeLogFile;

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

  impure function printViolationsToOutput
    "Print violated, untested and satisfied requirements to output window"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Streams.*;
     import Modelica.Utilities.Strings.*;
     import Requirements.Internal.*;

     input String logFile "Name of log file where the data is present";
     input String htmlFile
      "Name of html file where log shall be written in a nicely formatted form";
     input String rootName "Name of root model (used to print heading)";
     input Real ok
      "Only provided to guarantee that printViolationsToOutput is called after logFile was generated";
     input Real satisfaction
      "Satisfaction of all requirements in % (0% ... 100%)";
    input SI.Time satisfactionTime
      "Input satisfaction is with respect to satisfactionTime";
     input Boolean printViolated = true
      "= true, if violated requirements shall be printed";
     input Boolean printUntested = true
      "= true, if untested requirements shall be printed";
     input Boolean printSatisfied = true
      "= true, if satisfied requirements shall be printed";
  protected
     Integer nLines(min=1) = countLines(logFile) "Number of lines in the log file (the first one is blank)";
     String violated[ nLines-1]=fill("", nLines-1) "Log lines of the violated requirements (without the leading verdict)";
     String untested[ nLines-1]=fill("", nLines-1) "Log lines of the untested requirements (without the leading verdict)";
     String satisfied[nLines-1]=fill("", nLines-1) "Log lines of the satisfied requirements (without the leading verdict)";
     String statistics[nLines-1]=fill("", nLines-1) "Statistics lines of the log file (without the leading keyword)";
     String sN "Number of violation episodes, as logged";
     String sTotal "Total violated time [s]";
     String sFraction "Violated fraction of the applicable time, as logged";
     String sLongest "Duration of the longest violation episode [s]";
     String sLongestFrom "Start of the longest violation episode [s]";
     String sWorst "Worst margin (empty if not logged)";
     String sWorstAt "Instant of the worst margin [s] (empty if not logged)";
     String sPercent "Violated fraction in percent";
     Integer nStatistics=0 "Number of Statistics lines";
     String line "Current line of the log file, or its remainder";
     String element "First element of the current line (the verdict or Statistics)";
     String instance "Full path name of the checked component (observation)";
     String reqName "Name of the requirement (without the root model name)";
     String reqTime "Instant of the first violation [s], as logged";
     String reqText "Text of the requirement";
     String attempts "Number of attempts (applicable phases), as logged";
     Integer nViolated=0 "Number of violated requirements";
     Integer nUntested=0 "Number of untested requirements";
     Integer nSatisfied=0 "Number of satisfied requirements";
     Integer nRequirements "Number of requirements (violated, untested and satisfied)";
     String  fullHtmlFile=Modelica.Utilities.Files.fullPathName(htmlFile) "Absolute path of htmlFile, printed for the user";
  algorithm
     // A tool may evaluate the when-equation that calls this function more than once at the
     // same event instant (Modelon Impact does). The html report is removed at initialization
     // (initializeLogFile), so its existence means this run's summary is already printed.
     if Modelica.Utilities.Files.exist(htmlFile) then
        return;
     end if;

     // Parse file
     for i in  2:nLines loop
        // Read next line
        line := readLine(logFile, i);

        // Extract type of requirement
        (element, line) := removeFirstElement(line);
        if element=="Violated" then
           nViolated := nViolated + 1;
           violated[nViolated] :=line;
        elseif element=="Untested" then
           nUntested := nUntested + 1;
           untested[nUntested] :=line;
        elseif element=="Satisfied" then
           nSatisfied := nSatisfied + 1;
           satisfied[nSatisfied] :=line;
        elseif element=="Statistics" then
           nStatistics := nStatistics + 1;
           statistics[nStatistics] :=line;
        end if;
     end for;
     close(logFile);
     nRequirements :=nViolated + nUntested + nSatisfied;

     // Remove html file, if it exists
     print("... HTML log: " + fullHtmlFile);
     Modelica.Utilities.Files.removeFile(htmlFile);

     // Print html heading
  print("<!DOCTYPE html>
<html lang=\"en\">
<head>
  <meta content=\"text/html; charset=utf-8\" http-equiv=\"content-type\">
  <title>Requirements log</title>
  <style type=\"text/css\">
    *     {font-size: 11pt; font-family: Arial,sans-serif; }
    table {margin: 14px 0 14px 40px; border: 0px solid rgb(200, 200, 200); border-collapse: collapse; page-break-inside: avoid; }
    td, th{border: 1px solid rgb(200, 200, 200); vertical-align: top; padding: 4px; line-height: 1.2;}
    h1    {font-size: 12pt; color:darkgreen;}
    h2    {margin: 15px 0 10px 20px;}
    p     {margin-left: 40px;}
  </style>
</head><body>",   htmlFile);

     // Print heading
     print("\n-------- " + String(satisfaction,format="3.1f") +
           " % of " + rootName + " requirements are satisfied at time = " +
           String(satisfactionTime) + " s -------------");
     print("\n<h1>" + String(satisfaction,format="3.1f") +
           " % of " + rootName + " requirements are satisfied at time = " +
           String(satisfactionTime) + " s</h1>", htmlFile);

     // Print file to output window
     if printViolated then
        print("Requirements violated ("       + String(nViolated) + " of "
                                              + String(nRequirements) + "):");
        print("\n<h2>Requirements violated (" + String(nViolated) + " of "
                                              + String(nRequirements) + ")</h2>", htmlFile);
        if nViolated == 0 then
           print("   None");
           print("\n<p>None</p>", htmlFile);
        else
           print("\n<table>\n" +
                 "<tr style=\"background-color:rgb(230, 230, 230);\">\n" +
                 "    <td>Observation</td>\n" +
                 "    <td>Requirement</td>\n" +
                 "    <td align=\"right\">First violation at</td>\n"+
                 "    <td align=\"right\">Attempts</td>\n"+
                 "    <td>Description</td>\n" +
                 "    </tr>", htmlFile);

           for i in 1:nViolated loop
              (instance,reqName,reqText,reqTime,attempts) :=getElements(violated[i], true);
              print("<tr><td>" + instance + "</td>\n" +
                    "    <td>" + reqName  + "</td>\n" +
                    "    <td align=\"right\">" + reqTime + " s</td>\n" +
                    "    <td align=\"right\">" + attempts + "</td>\n" +
                    "    <td>" + reqText  + "</td>\n" +
                    "    </tr>", htmlFile);
              if reqText<>"" then
                 reqText :=": " + reqText;
              end if;
              print("   " + instance + " (" + reqName + " first violation at " + reqTime + " s, " + attempts + " attempts)" + reqText);
           end for;
           print("</table>", htmlFile);
        end if;
        print("");
     end if;

     if printUntested then
        print("Requirements untested ("       + String(nUntested) + " of "
                                              + String(nRequirements) + "):");
        print("\n<h2>Requirements untested (" + String(nUntested) + " of "
                                              + String(nRequirements) + ")</h2>", htmlFile);

        if nUntested == 0 then
           print("   None");
           print("\n<p>None</p>", htmlFile);
        else
           print("\n<table>\n" +
                 "<tr style=\"background-color:rgb(230, 230, 230);\">\n" +
                 "    <td>Observation</td>\n" +
                 "    <td>Requirement</td>\n" +
                 "    <td align=\"right\">Attempts</td>\n" +
                 "    <td>Description</td>\n" +
                 "    </tr>", htmlFile);

           for i in 1:nUntested loop
              (instance,reqName,reqText,reqTime,attempts) :=getElements(untested[i], false);
              print("<tr><td>" + instance + "</td>\n" +
                    "    <td>" + reqName  + "</td>\n" +
                    "    <td align=\"right\">" + attempts + "</td>\n" +
                    "    <td>" + reqText  + "</td>\n" +
                    "    </tr>", htmlFile);

              if reqText<>"" then
                 reqText :=": " + reqText;
              end if;
              print("   " + instance + " (" + reqName + ", " + attempts + " attempts)" + reqText);
           end for;
           print("</table>", htmlFile);
        end if;
        print("");
     end if;

     if printSatisfied then
        print("Requirements satisfied ("       + String(nSatisfied) + " of "
                                               + String(nRequirements) + "):");
        print("\n<h2>Requirements satisfied (" + String(nSatisfied) + " of "
                                               + String(nRequirements) + ")</h2>", htmlFile);

        if nSatisfied == 0 then
           print("   None");
           print("\n<p>None</p>", htmlFile);
        else
           print("\n<table>\n" +
                 "<tr style=\"background-color:rgb(230, 230, 230);\">\n" +
                 "    <td>Observation</td>\n" +
                 "    <td>Requirement</td>\n" +
                 "    <td align=\"right\">Attempts</td>\n" +
                 "    <td>Description</td>\n" +
                 "    </tr>", htmlFile);

           for i in 1:nSatisfied loop
              (instance,reqName,reqText,reqTime,attempts) :=getElements(satisfied[i], false);
              print("<tr><td>" + instance + "</td>\n" +
                    "    <td>" + reqName  + "</td>\n" +
                    "    <td align=\"right\">" + attempts + "</td>\n" +
                    "    <td>" + reqText  + "</td>\n" +
                    "    </tr>", htmlFile);
              if reqText<>"" then
                 reqText :=": " + reqText;
              end if;
              print("   " + instance + " (" + reqName + ", " + attempts + " attempts)" + reqText);
           end for;
           print("</table>", htmlFile);
        end if;
     end if;

     // Violation statistics of the requirements that compute them (Verify.ViolationStatistics)
     if nStatistics > 0 then
        print("");
        print("Violation statistics (" + String(nStatistics) + " of " + String(nRequirements) + " requirements):");
        print("\n<h2>Violation statistics (" + String(nStatistics) + " of " + String(nRequirements) + " requirements)</h2>", htmlFile);
        print("\n<table>\n" +
              "<tr style=\"background-color:rgb(230, 230, 230);\">\n" +
              "    <td>Observation</td>\n" +
              "    <td>Requirement</td>\n" +
              "    <td align=\"right\">Violations</td>\n" +
              "    <td align=\"right\">Violated in total</td>\n" +
              "    <td align=\"right\">Of the applicable time</td>\n" +
              "    <td align=\"right\">Longest violation</td>\n" +
              "    <td align=\"right\">Longest from</td>\n" +
              "    <td align=\"right\">Worst margin</td>\n" +
              "    <td align=\"right\">Worst at</td>\n" +
              "    </tr>", htmlFile);
        for i in 1:nStatistics loop
           (instance, line) := removeFirstElement(statistics[i]);
           (reqName, line) := removeFirstElement(line);
           reqName := removeFirstName(reqName);
           (sN, line) := removeFirstElement(line);
           (sTotal, line) := removeFirstElement(line);
           (sFraction, line) := removeFirstElement(line);
           (sLongest, line) := removeFirstElement(line);
           (sLongestFrom, line) := removeFirstElement(line);
           (sWorst, line) := removeFirstElement(line);
           (sWorstAt, line) := removeFirstElement(line);
           sPercent := String(100*scanReal(sFraction), format="3.1f");
           // The log keeps 10 significant digits for a reader that compares; the summary prints 6.
           sTotal := String(scanReal(sTotal), significantDigits=6);
           sLongest := String(scanReal(sLongest), significantDigits=6);
           sLongestFrom := String(scanReal(sLongestFrom), significantDigits=6);
           if sWorst <> "" then
              sWorst := String(scanReal(sWorst), significantDigits=6);
              sWorstAt := String(scanReal(sWorstAt), significantDigits=6);
           end if;
           print("<tr><td>" + instance + "</td>\n" +
                 "    <td>" + reqName + "</td>\n" +
                 "    <td align=\"right\">" + sN + "</td>\n" +
                 "    <td align=\"right\">" + sTotal + " s</td>\n" +
                 "    <td align=\"right\">" + sPercent + " %</td>\n" +
                 "    <td align=\"right\">" + sLongest + " s</td>\n" +
                 "    <td align=\"right\">" + sLongestFrom + " s</td>\n" +
                 "    <td align=\"right\">" + sWorst + "</td>\n" +
                 "    <td align=\"right\">" + (if sWorstAt == "" then "" else sWorstAt + " s") + "</td>\n" +
                 "    </tr>", htmlFile);
           print("   " + instance + " (" + reqName + "): " + sN + " violations, " + sTotal +
                 " s violated in total (" + sPercent + " % of the applicable time), longest " + sLongest +
                 " s from " + sLongestFrom + " s" +
                 (if sWorst == "" then "" else ", worst margin " + sWorst + " at " + sWorstAt + " s"));
        end for;
        print("</table>", htmlFile);
     end if;

     print("");

     // Close html file
     print("</body></html>", htmlFile);

  annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Reads the log file written by the requirement blocks and prints the summary of the run, both to the output
window (plain text) and to <code>htmlFile</code> (an HTML report with one table per section). It is called
once, at the end of the run, by <a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a>,
whose <code>sortingPort.one</code> is passed as input <code>ok</code> so that the call is sorted after every
requirement has written its line.
</p>
<p>
The lines from line 2 on are classified by their first element (<code>Violated</code>, <code>Untested</code>,
<code>Satisfied</code>, <code>Statistics</code>, see
<a href=\"modelica://Requirements.Internal.printViolationsToLogFile\">printViolationsToLogFile</a> and
<a href=\"modelica://Requirements.Internal.printStatisticsToLogFile\">printStatisticsToLogFile</a>) and split
with <a href=\"modelica://Requirements.Internal.getElements\">getElements</a> and
<a href=\"modelica://Requirements.Internal.removeFirstElement\">removeFirstElement</a>. The summary starts with a
heading giving <code>satisfaction</code> in percent at <code>satisfactionTime</code>, followed by the sections
of violated (with the instant of the first violation), untested and satisfied requirements, each listing the
observation, the requirement, the number of attempts and the requirement text; a section is printed only if
the corresponding input <code>printViolated</code>, <code>printUntested</code> or <code>printSatisfied</code>
is true. If the log file holds Statistics lines (requirements with violation statistics,
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>), a section with
the number of violations, the total and longest violated time, the violated fraction and the worst margin
follows; the values are printed with 6 significant digits.
</p>
<p>
If <code>htmlFile</code> exists already, the function returns at once: the report is removed at
initialization (<a href=\"modelica://Requirements.Internal.initializeLogFile\">initializeLogFile</a>), so its
existence means that this run's summary has been printed, by an earlier evaluation of the calling
when-equation at the same event instant.
</p>
</html>"));
  end printViolationsToOutput;

  function removeFirstName "Remove first name of a Modelica path name"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Strings.*;
     input String path "Modelica path name, e.g. \"Root.a.b\"";
     output String tail
      "= path where part upto first \".\" is removed (if \".\" not present, tail=path)";
  protected
     Integer startIndex "Index of the first \".\" in path (0 if none)";
     Integer endIndex "Length of path";
  algorithm
     startIndex :=find(path, ".");
     endIndex :=length(path);
     if startIndex == 0 or endIndex <= startIndex then
        tail :=path;
     else
        tail :=substring(path, startIndex + 1,  endIndex);
     end if;
    annotation (Documentation(info="<html>
<p>
Returns the Modelica path name <code>path</code> without its first name and the following dot:
<code>removeFirstName(\"Root.a.b\") = \"a.b\"</code>. If <code>path</code> contains no dot, or the first
dot is its last character, <code>path</code> is returned unchanged. The counterpart is
<a href=\"modelica://Requirements.Internal.getFirstName\">getFirstName</a>.
</p>
<p>
The first name of an instance path is the name of the simulated root model. The function removes it from
the requirement names in the summary of
<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a>, and
the FFT blocks of <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>
use it to build the names of their result files from their instance name.
</p>
</html>"));
  end removeFirstName;

  function getFirstName "Get first name of a Modelica path name"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Strings.*;
     input String path "Modelica path name, e.g. \"Root.a.b\"";
     output String head
      "= path upto but not including the first \".\" (if \".\" not present, head=path)";
  protected
     Integer startIndex "Index of the first \".\" in path (0 if none)";
  algorithm
     startIndex :=find(path, ".");
     if startIndex == 0 then
        head :=path;
     elseif startIndex == 1 then
        head := "";
     else
        head :=substring(path, 1,  startIndex-1);
     end if;
    annotation (Documentation(info="<html>
<p>
Returns the first name of the Modelica path name <code>path</code>, the part before the first dot:
<code>getFirstName(\"Root.a.b\") = \"Root\"</code>. If <code>path</code> contains no dot, <code>path</code> is
returned; if it starts with a dot, the empty string. The counterpart is
<a href=\"modelica://Requirements.Internal.removeFirstName\">removeFirstName</a>.
</p>
<p>
Applied to <code>getInstanceName()</code>, it gives the name of the simulated root model.
<a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a> uses it for the default
names of the log file and the HTML report (<code>&lt;root name&gt;_log.txt</code>, <code>&lt;root name&gt;_log.html</code>)
and for the heading of the summary; the FFT blocks of
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a> use it for the
name of their result directory.
</p>
</html>"));
  end getFirstName;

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

  block ContinuousWorst
    "Worst margin over the decided phases and over the current violation episode, at the local extrema of the margin (used by Verify.ViolationStatistics)"
    extends Modelica.Blocks.Math.ContinuousSignalExtrema;
    input Boolean decided "= true while the property is Satisfied or Violated"
      annotation(Dialog);
    input Boolean violated "= true while the property is Violated"
      annotation(Dialog);
    input Integer episode "Number of violation episodes started; a change starts a new episode"
      annotation(Dialog);
    Modelica.Blocks.Interfaces.RealOutput worst(unit="1")
      "Least margin over the decided phases (0 before the property is first decided)"
      annotation (Placement(transformation(extent={{100,10},{120,30}})));
    Modelica.Blocks.Interfaces.RealOutput tWorst(unit="s")
      "Instant of worst"
      annotation (Placement(transformation(extent={{100,-30},{120,-10}})));
    Modelica.Blocks.Interfaces.RealOutput episodeWorst(unit="1")
      "Least margin of the current (or last) violation episode (0 before the first episode)"
      annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
    Modelica.Blocks.Interfaces.RealOutput tEpisodeWorst(unit="s")
      "Instant of episodeWorst"
      annotation (Placement(transformation(extent={{100,-110},{120,-90}})));
  protected
    discrete Real held "Least decided margin at the events so far";
    discrete Real tHeld "Instant of held";
    discrete Boolean found "= true once the property has been decided";
    discrete Real epHeld "Least margin of the current episode at the events so far";
    discrete Real tEpHeld "Instant of epHeld";
    discrete Boolean epFound "= true once the current episode has a value";
  initial equation
    found = decided;
    held = u;
    tHeld = time;
    epFound = violated;
    epHeld = u;
    tEpHeld = time;
  algorithm
    // The extrema of the margin come from the inherited derivative filter: u <= x after a maximum,
    // u >= x after a minimum. The property's own edges are events already; pre(u) there is the
    // value just before the event, which belongs to the phase that ends.
    when {u <= x, u >= x, decided, not decided, violated, not violated, change(episode)} then
      if pre(decided) and (not found or pre(u) < held) then
        held := pre(u);
        tHeld := time;
        found := true;
      end if;
      if decided and (not found or u < held) then
        held := u;
        tHeld := time;
        found := true;
      end if;
      if change(episode) then
        epFound := false;
      elseif pre(violated) and (not epFound or pre(u) < epHeld) then
        epHeld := pre(u);
        tEpHeld := time;
        epFound := true;
      end if;
      if violated and (not epFound or u < epHeld) then
        epHeld := u;
        tEpHeld := time;
        epFound := true;
      end if;
    end when;
  equation
    // Between events the running value takes part as well, so that a run ending on a descent
    // reports its last value without terminal() (which Modelon Impact evaluates to false).
    worst = if found then (if decided then noEvent(min(held, u)) else held) else (if decided then u else 0);
    tWorst = if found then (if decided and noEvent(u < held) then time else tHeld) else (if decided then time else 0);
    episodeWorst = if epFound then (if violated then noEvent(min(epHeld, u)) else epHeld) else (if violated then u else 0);
    tEpisodeWorst = if epFound then (if violated and noEvent(u < epHeld) then time else tEpHeld) else (if violated then time else 0);
    annotation (Documentation(info="<html>
<p>
The worst margin for <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> with
<code>method = Continuous</code>. It extends
<a href=\"modelica://Modelica.Blocks.Math.ContinuousSignalExtrema\">Modelica.Blocks.Math.ContinuousSignalExtrema</a> and
reuses its derivative filter (time constant <code>T</code>, set by ViolationStatistics, default 0.01 s instead of
the base block's 1 &micro;s, see there): a state event at every local extremum of the margin <code>u</code>, without sampling. At
these events, and at every change of the property, it keeps the least margin over the phases in which the property is
decided (<code>worst</code>, <code>tWorst</code>) and over the current violation episode (<code>episodeWorst</code>,
<code>tEpisodeWorst</code>, reset when <code>episode</code> changes). The inherited <code>y_min</code> / <code>y_max</code>
are those of the raw margin, provisional values included.
</p>
<p>
Unlike the base block, the outputs include the running value between events, so the last value of a run that ends on a
descent counts without <code>terminal()</code>.
</p>
</html>"));
  end ContinuousWorst;

  block RatchetWorst
    "Worst margin over the decided phases and over the current violation episode, at every new low by more than resolution (used by Verify.ViolationStatistics)"
    extends Modelica.Blocks.Icons.Block;
    parameter Real resolution(min=Modelica.Constants.small) = 0.01
      "Resolution of the worst margin, in margin units (tolerances)";
    Modelica.Blocks.Interfaces.RealInput u "Margin"
      annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
    input Boolean decided "= true while the property is Satisfied or Violated"
      annotation(Dialog);
    input Boolean violated "= true while the property is Violated"
      annotation(Dialog);
    input Integer episode "Number of violation episodes started; a change starts a new episode"
      annotation(Dialog);
    Modelica.Blocks.Interfaces.RealOutput worst(unit="1")
      "Least margin over the decided phases (0 before the property is first decided)"
      annotation (Placement(transformation(extent={{100,50},{120,70}})));
    Modelica.Blocks.Interfaces.RealOutput tWorst(unit="s")
      "Instant of worst"
      annotation (Placement(transformation(extent={{100,10},{120,30}})));
    Modelica.Blocks.Interfaces.RealOutput episodeWorst(unit="1")
      "Least margin of the current (or last) violation episode (0 before the first episode)"
      annotation (Placement(transformation(extent={{100,-30},{120,-10}})));
    Modelica.Blocks.Interfaces.RealOutput tEpisodeWorst(unit="s")
      "Instant of episodeWorst"
      annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
  protected
    discrete Real held "Least decided margin at the events so far";
    discrete Real tHeld "Instant of held";
    discrete Boolean found "= true once the property has been decided";
    discrete Real epHeld "Least margin of the current episode at the events so far";
    discrete Real tEpHeld "Instant of epHeld";
    discrete Boolean epFound "= true once the current episode has a value";
  initial equation
    found = decided;
    held = u;
    tHeld = time;
    epFound = violated;
    epHeld = u;
    tEpHeld = time;
  algorithm
    // A new low: the margin fell a resolution below the least value (over the run, and in the episode). The
    // relations are in the when-condition of this algorithm, which reads held and epHeld as kept before the event.
    when {decided and found and u < held - resolution, violated and epFound and u < epHeld - resolution,
          decided, not decided, violated, not violated, change(episode)} then
      if pre(decided) and (not found or pre(u) < held) then
        held := pre(u);
        tHeld := time;
        found := true;
      end if;
      if decided and (not found or u < held) then
        held := u;
        tHeld := time;
        found := true;
      end if;
      if change(episode) then
        epFound := false;
      elseif pre(violated) and (not epFound or pre(u) < epHeld) then
        epHeld := pre(u);
        tEpHeld := time;
        epFound := true;
      end if;
      if violated and (not epFound or u < epHeld) then
        epHeld := u;
        tEpHeld := time;
        epFound := true;
      end if;
    end when;
  equation
    worst = if found then (if decided then noEvent(min(held, u)) else held) else (if decided then u else 0);
    tWorst = if found then (if decided and noEvent(u < held) then time else tHeld) else (if decided then time else 0);
    episodeWorst = if epFound then (if violated then noEvent(min(epHeld, u)) else epHeld) else (if violated then u else 0);
    tEpisodeWorst = if epFound then (if violated and noEvent(u < epHeld) then time else tEpHeld) else (if violated then time else 0);
    annotation (Documentation(info="<html>
<p>
The worst margin for <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> with
<code>method = Ratchet</code>: a state event only when the margin falls more than <code>resolution</code> below the least
value found so far (over the decided phases, and over the current violation episode). The value kept is within
<code>resolution</code> of the true minimum; the number of events is bounded by the depth of the descent divided by
<code>resolution</code>, however often the margin oscillates. The outputs include the running value between events,
as in <a href=\"modelica://Requirements.Internal.ContinuousWorst\">ContinuousWorst</a>.
</p>
</html>"));
  end RatchetWorst;

  block StatisticsLogger
    "Writes the violation statistics of one requirement to the log file of the inner printViolations (used by Verify.ViolationStatistics)"
    extends Modelica.Blocks.Icons.Block;
    parameter String requirementName "Full path name of the requirement the statistics belong to";
    parameter Boolean hasMargin "= true, if worst and tWorst are logged";
    parameter SI.Time minDuration "The statistics' minDuration, logged with them";
    parameter SI.Time mergeGap "The statistics' mergeGap, logged with them";
    input Integer nViolations "Number of violation episodes" annotation(Dialog);
    input SI.Time totalDuration "Time violated, in total" annotation(Dialog);
    input Real violatedFraction "Fraction of the applicable time violated" annotation(Dialog);
    input SI.Time longestDuration "Duration of the longest violation episode" annotation(Dialog);
    input SI.Time tLongestStart "Start of the longest violation episode" annotation(Dialog);
    input Real worst "Worst margin (logged if hasMargin)" annotation(Dialog);
    input SI.Time tWorst "Instant of the worst margin (logged if hasMargin)" annotation(Dialog);
  protected
    outer Requirements.Verify.PrintViolations printViolations "Log file, evaluation instant and sorting port of the model";
    outer Requirements.Interfaces.ObservationID observationID "Name of the checked component, logged with the statistics";
    model Dummy "Passes ok and status to printViolations through a sorting port"
      input Real one=0.0 "Contribution to the requirement count";
      input Real status=0.0 "Contribution to the status sum";
      Requirements.Internal.SortingPort sortingPort "Port connected to printViolations.sortingPort";
    equation
      sortingPort.one = one;
      sortingPort.status = status;
    end Dummy;
    Real ok "= 1 once the line is written; orders the write before the summary";
    // Contributes 0 to the requirement count and to the status sum, but makes the summary depend on ok.
    Dummy dummy(one=ok - 1, status=0) "Connects ok to printViolations (equation sorting), adding 0 to count and status";
  initial equation
    pre(ok) = 1.0;
  equation
    connect(dummy.sortingPort, printViolations.sortingPort);
    when (if printViolations.useEvaluationTime then time >= printViolations.evaluationTime
          else terminal()) then
      ok = Requirements.Internal.printStatisticsToLogFile(
          printViolations.logFile,
          observationID.name,
          requirementName,
          nViolations,
          totalDuration,
          violatedFraction,
          longestDuration,
          tLongestStart,
          hasMargin,
          worst,
          tWorst,
          minDuration,
          mergeGap);
    end when;
    annotation (Documentation(info="<html>
<p>
Writes one <code>Statistics</code> line per requirement to the log file of the inner
<a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a>, at the same instant the verdicts are
written, and orders the write before the summary through the sorting port (it adds 0 to the requirement count).
</p>
<p>
The instant is <code>terminal()</code>, or <code>evaluationTime</code> when <code>useEvaluationTime</code> is set in
PrintViolations. The line is written by
<a href=\"modelica://Requirements.Internal.printStatisticsToLogFile\">printStatisticsToLogFile</a> with the name of
the outer <a href=\"modelica://Requirements.Interfaces.ObservationID\">ObservationID</a> as the checked component,
<code>requirementName</code>, the statistics inputs, and <code>minDuration</code> and <code>mergeGap</code>, so that a reader of
the log can recompute the statistics; <code>worst</code> and <code>tWorst</code> are logged only if <code>hasMargin</code>.
The block is instantiated by <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>
when <code>logStatistics = true</code> (which the requirement blocks set when <code>computeStatistics = true</code>);
all its inputs and parameters are bound there.
</p>
</html>"));
  end StatisticsLogger;

  impure function printStatisticsToLogFile
    "Print the violation statistics of one requirement to the log file"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Streams.print;
     input String logFile "Name of log file";
     input String checkedComponentName "Full path name of checked component";
     input String requirementName "Full path name of requirement model";
     input Integer nViolations "Number of violation episodes";
     input SI.Time totalDuration "Total time violated";
     input Real violatedFraction "Fraction of the applicable time violated";
     input SI.Time longestDuration "Longest violation episode";
     input SI.Time tLongestStart "Start of the longest violation episode";
     input Boolean hasMargin "= true, if worst and tWorst are logged";
     input Real worst "Worst margin";
     input SI.Time tWorst "Instant of the worst margin";
     input SI.Time minDuration = 0 "minDuration of the statistics (logged, so that a reader can recompute them)";
     input SI.Time mergeGap = 0 "mergeGap of the statistics (logged, so that a reader can recompute them)";
     output Real ok "Dummy variable needed for sorting";
  protected
     String key = "Statistics," + checkedComponentName + "," + requirementName + "," "Start of the Statistics line of this requirement";
     Integer nLines = Modelica.Utilities.Streams.countLines(logFile) "Number of lines in the log file before this call";
     Boolean logged = false "= true, if the log file already contains the Statistics line of this requirement";
  algorithm
     // Written once, also when the tool evaluates the calling when-equation twice (see printViolationsToLogFile).
     for i in 2:nLines loop
        if not logged then
           logged := Modelica.Utilities.Strings.find(Modelica.Utilities.Streams.readLine(logFile, i), key) == 1;
        end if;
     end for;
     if nLines > 0 then
        Modelica.Utilities.Streams.close(logFile);
     end if;
     ok := 1.0;
     if logged then
        return;
     end if;
     // Statistics,<observation>,<requirement>,<n>,<total>,<fraction>,<longest>,<longest from>,<worst>,<worst at>,<minDuration>,<mergeGap>
     print(key + String(nViolations) +
           "," + String(totalDuration, significantDigits=10) +
           "," + String(violatedFraction, significantDigits=10) +
           "," + String(longestDuration, significantDigits=10) +
           "," + String(tLongestStart, significantDigits=10) +
           "," + (if hasMargin then String(worst, significantDigits=10) else "") +
           "," + (if hasMargin then String(tWorst, significantDigits=10) else "") +
           "," + String(minDuration, significantDigits=10) +
           "," + String(mergeGap, significantDigits=10),
           logFile);
  annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Appends the violation statistics of one requirement to the log file as one line
</p>
<pre>
Statistics,&lt;observation&gt;,&lt;requirement&gt;,&lt;n&gt;,&lt;total&gt;,&lt;fraction&gt;,&lt;longest&gt;,&lt;longest from&gt;,&lt;worst&gt;,&lt;worst at&gt;,&lt;minDuration&gt;,&lt;mergeGap&gt;
</pre>
<p>
with the Real values written with 10 significant digits, and the worst margin and its instant left empty if
<code>hasMargin = false</code>. If a line starting with the same <code>Statistics,&lt;observation&gt;,&lt;requirement&gt;,</code>
is already in the file (from line 2 on), nothing is written: a tool may evaluate the calling when-equation
more than once at the same event instant (see
<a href=\"modelica://Requirements.Internal.printViolationsToLogFile\">printViolationsToLogFile</a>). The output
<code>ok</code> is always 1 and orders the write before the summary.
</p>
<p>
Called by <a href=\"modelica://Requirements.Internal.StatisticsLogger\">StatisticsLogger</a>. The line is read by
<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a>, which prints the
section \"Violation statistics\" of the summary from it.
</p>
</html>"));
  end printStatisticsToLogFile;

  package SlidingWindow "Ring buffer of the Boolean value changes in a sliding time window, and the functions operating on it (used by ChecksInSlidingWindow)"
     extends Modelica.Icons.Package;
     constant Integer nBuffer = 20 "Length of buffer";
     record Buffer "Memory of sliding window"
      extends Modelica.Icons.Record;
      SI.Time T "Length of sliding window";
      SI.Time t0 "Time instant where sliding time window starts";
      SI.Time t[nBuffer] "Time instants";
        Boolean b[nBuffer] "Values at corresponding time instants";
        Integer first "Index of first element in buffer";
        Integer last "Index of last element in buffer";
        Integer nElem "Number of elements in the buffer";
       annotation (Documentation(info="<html>
<p>
The memory of a sliding time window of length <code>T</code>: a ring buffer of at most
<a href=\"modelica://Requirements.Internal.SlidingWindow\">nBuffer</a> pairs (<code>t[i]</code>, <code>b[i]</code>),
each the instant at which a Boolean signal changed and its value from then on. <code>first</code> is the index of
the newest element, <code>last</code> the index of the oldest one, <code>nElem</code> the number of elements
(<code>first = last = 0</code> when the buffer is empty); the indices wrap around from nBuffer to 1.
<code>t0</code> is the instant at which the window started (the start of the simulation), so that the time
before it is not counted. The record is created with <a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>,
updated with <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>, and read with the other
functions of <a href=\"modelica://Requirements.Internal.SlidingWindow\">SlidingWindow</a>; its fields should not be
written directly.
</p>
</html>"));
     end Buffer;

     function init "Initialize a sliding window buffer"
        extends Modelica.Icons.Function;
      input SI.Time T "Length of window";
      input SI.Time t0 "Initial time instant";
        output Buffer buffer = Buffer(T=T, t0=t0, t=fill(0, nBuffer), b=fill(false, nBuffer), first=0, last=0, nElem=0) "Initialized buffer";
     algorithm
       annotation (Documentation(info="<html>
<p>
Returns an empty <a href=\"modelica://Requirements.Internal.SlidingWindow.Buffer\">Buffer</a> for a sliding time
window of length <code>T</code> that starts at <code>t0</code>: all times 0, all values false,
<code>first = last = nElem = 0</code>. The checks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> call it at initialization:
the duration checks (e.g. <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinDuration\">MinDuration</a>) as
<code>buffer = push(init(window, time), time, check)</code>, so that the first element is the value of the
checked signal at the start time; the counting checks (e.g.
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>) push the start time only if
the signal is true then.
</p>
</html>"));
     end init;

     impure function push
      "Store an element on the sliding window buffer and remove elements that are older as the window length"
        extends Modelica.Icons.Function;
        import Modelica.Utilities.Streams.print;
        input Buffer buffer "Memory of sliding window";
        input Real t "Time instant of v to be stored in buffer";
        input Boolean b=false
        "Value b at time instant t to be stored in buffer";
        output Buffer newBuffer "Updated memory of sliding window";
    protected
        constant Real eps = 1000*Modelica.Constants.eps "Relative tolerance of the window length";
      SI.Time tOld=t - (1 - eps)*buffer.T "Elements at or before this instant have left the window";
        Integer first = buffer.first "Index of the newest element";
        Integer last = buffer.last "Index of the oldest element";
        Integer nElem = buffer.nElem "Number of elements";
        Boolean finished=false "= true, if the removal of old elements has stopped in the upper part of the ring";
        Integer i = 0 "Index of the element being checked";
     algorithm
        // Remove old values from buffer
        if nElem > 0 then
          if last > first then
             i :=last;
             while i <= nBuffer loop
                if buffer.t[i] <= tOld then
                   i :=i + 1;
                   nElem :=nElem - 1;
                else
                   finished :=true;
                   break;
                end if;
             end while;
             last :=if i > nBuffer then 1 else i;
           end if;

          if not finished then
             i :=last;
             while i <= first loop
                if buffer.t[i] <= tOld then
                   i :=i + 1;
                   nElem :=nElem - 1;
                 else
                   break;
                 end if;
              end while;
          end if;

          if nElem > 0 then
             last :=i;
          else
             first :=0;
             last :=0;
          end if;
        end if;

        // Buffer too small: print warning and drop the oldest element to make room for the new one
        newBuffer :=buffer;
        if nElem >= nBuffer then
           print("... warning: buffer of sliding window too small at time = " +String(t) + " s (results will be for smaller sliding time window)");
           newBuffer.t0 :=buffer.t[last];
           last :=if last + 1 <= nBuffer then last + 1 else 1;
           nElem :=nElem - 1;
        end if;

        // Store time and value in buffer
        if nElem > 0 then
           first :=if first + 1 <= nBuffer then first + 1 else 1;
        else
           first :=1;
           last :=1;
        end if;
        nElem :=nElem + 1;
        newBuffer.first :=first;
        newBuffer.last :=last;
        newBuffer.nElem :=nElem;
        newBuffer.t[first] :=t;
        newBuffer.b[first] :=b;
        annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Stores the pair (<code>t</code>, <code>b</code>) as the newest element of the buffer and returns the updated
buffer. First, all elements that have left the window are removed, those with
<code>buffer.t[i] &le; t - (1 - eps)*T</code> (eps = 1000*Modelica.Constants.eps, so that an element exactly one
window length old is removed despite rounding), as in
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>. Then the new element is
written at the index after the newest one, wrapping around from nBuffer to 1.
</p>
<p>
If the buffer is full (<code>nElem &ge; nBuffer</code> after the removal), the warning
\"buffer of sliding window too small\" is printed and the oldest element is dropped to make room, so that the
buffer keeps at most nBuffer elements; <code>t0</code> is set to the time of the dropped element, so the
duration functions count from there and the results hold for a shorter window. The function is impure because
of this print. It is called by the blocks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>: by the duration checks
(MinDuration, MaxAccumulatedDuration, ...) at every change of the checked Boolean signal, with its new value, so
consecutive elements alternate between true and false (which
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> assume); by the
counting checks (MinRising, MaxFrequency, ...) at every rising edge, with the default <code>b = false</code>, where
only the number of elements matters.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: a full buffer drops its oldest element before the new one is stored
(before, the new element overwrote the oldest one without moving <code>last</code>, and <code>nElem</code> grew
beyond nBuffer); tested by <a href=\"modelica://Requirements.Internal.TestSlidingWindow.testFullBuffer\">TestSlidingWindow.testFullBuffer</a>.</p>
</html>"));
     end push;

     function removeOldest
      "Remove all elements from the buffer that are about to leave the sliding time window"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        input Real t "Actual time instant";
        output Buffer newBuffer "Updated memory of sliding window";
    protected
        constant Real eps = 1000*Modelica.Constants.eps "Relative tolerance of the window length";
      SI.Time tOld=t - (1 - eps)*buffer.T "Elements at or before this instant have left the window";
        Integer first = buffer.first "Index of the newest element";
        Integer last = buffer.last "Index of the oldest element";
        Integer nElem = buffer.nElem "Number of elements";
        Boolean finished=false "= true, if the removal of old elements has stopped in the upper part of the ring";
        Integer i = 0 "Index of the element being checked";
     algorithm
        // Remove old values from buffer
        if nElem > 0 then
          if last > first then
             i :=last;
             while i <= nBuffer loop
                if buffer.t[i] <= tOld then
                   i :=i + 1;
                   nElem :=nElem - 1;
                else
                   finished :=true;
                   break;
                end if;
             end while;
             last :=if i > nBuffer then 1 else i;
          end if;

          if not finished then
             i :=last;
             while i <= first loop
                if buffer.t[i] <= tOld then
                   i :=i + 1;
                   nElem :=nElem - 1;
                 else
                   break;
                 end if;
              end while;
          end if;

          if nElem > 0 then
             last :=i;
          else
             first :=0;
             last :=0;
          end if;
       end if;

       newBuffer :=buffer;
       newBuffer.first :=first;
       newBuffer.last :=last;
       newBuffer.nElem :=nElem;
       annotation (Documentation(info="<html>
<p>
Removes from the buffer all elements, starting with the oldest one, whose time is at or before
<code>t - (1 - eps)*T</code> (eps = 1000*Modelica.Constants.eps), i.e. that have left the sliding time window
at the instant <code>t</code>, and returns the updated buffer; an emptied buffer gets <code>first = last = 0</code>.
Unlike <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> it stores no new element. The
counting blocks of <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>
(<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>, MaxRising, BandRising,
MaxFrequency, MaxRisingFrequency) call it at the time event
<a href=\"modelica://Requirements.Internal.SlidingWindow.nextLeaving\">nextLeaving</a> announces, when the oldest
element leaves the window, and then count the remaining elements with
<a href=\"modelica://Requirements.Internal.SlidingWindow.numberOfValues\">numberOfValues</a>.
</p>
</html>"));
     end removeOldest;

     function nextLeaving
      "Return time instant when the oldest element is leaving the buffer"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        input Real t "Actual time instant";
      output SI.Time t_next
        "Next time instant where the oldest value (t,b) in the buffer is leaving the time window";
     algorithm
        t_next :=if buffer.nElem > 0 then buffer.t[buffer.last] + buffer.T else
                                          t - buffer.T - buffer.T;
        annotation(Inline=true, Documentation(info="<html>
<p>
Returns the instant at which the oldest element of the buffer leaves the sliding time window,
<code>buffer.t[buffer.last] + T</code>. If the buffer is empty, it returns <code>t - 2*T</code>, an instant in
the past, so that the condition <code>time &gt;= pre(t_next)</code> of the caller does not become true again
until the next element is stored. The counting checks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> (e.g.
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>) store it as
<code>t_next</code> after every update and call
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a> at that instant.
</p>
</html>"));
     end nextLeaving;

     function firstValue "Returns the newest value"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        output Boolean b "Newest value";
     algorithm
        assert(buffer.nElem > 0, "No value in buffer");
        b := buffer.b[buffer.first];
       annotation (Documentation(info="<html>
<p>
Returns the Boolean value of the newest element of the buffer (index <code>first</code>), the value the
signal has had since its last change. It asserts that the buffer is not empty. The time of this element is
<code><a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>(buffer, 1)</code>; the oldest
value is returned by <a href=\"modelica://Requirements.Internal.SlidingWindow.lastValue\">lastValue</a>. Used by
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> to decide
whether the phase that is still running counts.
</p>
</html>"));
     end firstValue;

     function lastValue "Returns the oldest value"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        output Boolean b "Oldest value";
     algorithm
        assert(buffer.nElem > 0, "No value in buffer");
        b := buffer.b[buffer.last];
       annotation (Documentation(info="<html>
<p>
Returns the Boolean value of the oldest element of the buffer (index <code>last</code>), the value of the
signal at the oldest change still in the sliding window. It asserts that the buffer is not empty. The time
of this element is <code><a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>(buffer, nElem)</code>;
the newest value is returned by <a href=\"modelica://Requirements.Internal.SlidingWindow.firstValue\">firstValue</a>.
Used by <a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a>: if the oldest
value is false, the signal was true before it, from the start of the window on.
</p>
</html>"));
     end lastValue;

     function indexValue "Returns the value at buffer index"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        input Integer index(min=1)
        "Index of time value (index >= 1; index=1: first)";
        output Boolean b "Value at buffer index";
    protected
        Integer first = buffer.first "Index of the newest element in the ring";
        Integer nElem = buffer.nElem "Number of elements";
     algorithm
        assert(index >= 1 and index <= nElem, "Index not in range 1 ... buffer.nElem");

        if first >= index then
           b :=buffer.b[first - index + 1];
        else
           b :=buffer.b[nBuffer - (index - first) + 1];
        end if;
       annotation (Documentation(info="<html>
<p>
Returns the Boolean value of the element at position <code>index</code> of the buffer, counted from the newest
element: <code>index = 1</code> is the newest element (as <a href=\"modelica://Requirements.Internal.SlidingWindow.firstValue\">firstValue</a>),
<code>index = nElem</code> the oldest one (as <a href=\"modelica://Requirements.Internal.SlidingWindow.lastValue\">lastValue</a>).
The position is mapped to the index in the ring, wrapping around below 1 to nBuffer. It asserts
<code>1 &le; index &le; nElem</code>. The time of the same element is returned by
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>. Used by
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> to assert
that the values alternate.
</p>
</html>"));
     end indexValue;

     function indexTime "Returns the time value at buffer index"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        input Integer index(min=1)
        "Index of time value (index >= 1; index=1: first)";
      output SI.Time t "Time value at index of buffer";
    protected
        Integer first = buffer.first "Index of the newest element in the ring";
        Integer nElem = buffer.nElem "Number of elements";
     algorithm
        assert(index >= 1 and index <= nElem, "Index not in range 1 ... buffer.nElem");

        if first >= index then
           t :=buffer.t[first - index + 1];
        else
           t :=buffer.t[nBuffer - (index - first) + 1];
        end if;
       annotation (Documentation(info="<html>
<p>
Returns the time instant of the element at position <code>index</code> of the buffer, counted from the newest
element: <code>index = 1</code> is the newest element, <code>index = nElem</code> the oldest one. The position
is mapped to the index in the ring, wrapping around below 1 to nBuffer. It asserts
<code>1 &le; index &le; nElem</code>. The value of the same element is returned by
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexValue\">indexValue</a>. Used by
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> to read the
instants at which the signal changed.
</p>
</html>"));
     end indexTime;

     function numberOfValues "Returns the number of values in the buffer"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
        output Integer result "Number of values in the buffer";
     algorithm
        result :=buffer.nElem;
        annotation(Inline=true, Documentation(info="<html>
<p>
Returns the number of elements currently stored in the buffer, <code>buffer.nElem</code> (0 for an empty
buffer, at most <a href=\"modelica://Requirements.Internal.SlidingWindow\">nBuffer</a>; when the buffer is
full, <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> drops the oldest element). The counting checks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> (e.g.
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxFrequency\">MaxFrequency</a>) push one element per
rising edge and remove the elements that leave the window, so this is the number of rising edges in the
sliding time window.
</p>
</html>"));
     end numberOfValues;

     function maxDuration
      "Returns the maximum duration where buffer value is true in the sliding time window"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
      input SI.Time t "Actual time instant";
        input Boolean b = false
        "Actual value at t (used if no element is in the buffer)";
      output SI.Time duration
        "Maximum duration where buffer value is true in window";
    protected
      SI.Time T=buffer.T "Length of the sliding time window";
      SI.Time t1 "End of the true phase being evaluated (the newer instant)";
      SI.Time t2 "Start of the true phase being evaluated (the older instant)";
        Integer nElem = buffer.nElem "Number of elements";
        Integer iStart "Position of the first element that starts a closed true phase";
     algorithm
        if nElem < 1 then
           duration :=if b then min(T, t-buffer.t0) else 0;
           return;
        end if;

        if firstValue(buffer) then
           t1 :=indexTime(buffer, 1);
           duration :=max(0, min(t - t1, T));
           iStart :=3;
        else
           duration :=0;
           iStart :=2;
        end if;

        for i in iStart:2:nElem loop
           assert( not indexValue(buffer,i - 1) and indexValue(buffer,i), "Values in buffer not correct");
           t1 :=indexTime(buffer, i - 1);
           t2 :=indexTime(buffer, i);
           if t1 <= t - T then
              return;
           end if;
           if t2 > t - T then
              duration := max(duration, t1-t2);
           else
              duration := max(duration, t1-(t-T));
              return;
           end if;
        end for;

        if not lastValue(buffer) then
           t1 :=indexTime(buffer, nElem);
           t2 :=max(buffer.t0, t - T);
           if t1 > t2 then
              duration :=max(duration, t1 - t2);
           end if;
        end if;
       annotation (Documentation(info="<html>
<p>
Returns the longest duration, within the sliding time window <code>[t - T, t]</code>, of a phase in which the
Boolean signal stored in the buffer was true. The buffer must hold the instants at which the signal changed,
with alternating values (as stored by the duration checks with
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a>); this is asserted.
</p>
<p>
The phases are evaluated from the newest to the oldest one: a running true phase (newest value true) counts
from its start to <code>t</code>; every closed true phase from its start to its end, clipped to the window; and
if the oldest value is false, the signal was true before it, from <code>max(t0, t - T)</code> on. An empty buffer
means that the signal has not changed in the window: then the duration is <code>min(T, t - t0)</code> if the
current value <code>b</code> is true, else 0. Phases are not merged, and every duration is at most <code>T</code>.
</p>
<p>
Used by <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinDuration\">ChecksInSlidingWindow.MinDuration</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxDuration\">MaxDuration</a> and
<a href=\"modelica://Requirements.ChecksInSlidingWindow.BandDuration\">BandDuration</a>; tested by
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testMaxDuration\">TestSlidingWindow.testMaxDuration</a>.
The sum of the durations instead of their maximum is
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a>.
</p>
</html>"));
     end maxDuration;

     function accumulatedDuration
      "Returns the accumulated duration where buffer value is true in the sliding time window"
        extends Modelica.Icons.Function;
        input Buffer buffer "Memory of sliding window";
      input SI.Time t "Actual time instant";
        input Boolean b = false
        "Actual value at t (used if no element is in the buffer)";
      output SI.Time duration
        "Accumulated duration where buffer value is true in window";
    protected
      SI.Time T=buffer.T "Length of the sliding time window";
      SI.Time t1 "End of the true phase being evaluated (the newer instant)";
      SI.Time t2 "Start of the true phase being evaluated (the older instant)";
        Integer nElem = buffer.nElem "Number of elements";
        Integer iStart "Position of the first element that starts a closed true phase";
     algorithm
        if nElem < 1 then
           duration :=if b then min(T, t-buffer.t0) else 0;
           return;
        end if;

        if firstValue(buffer) then
           t1 :=indexTime(buffer, 1);
           duration :=max(0, min(t - t1, T));
           iStart :=3;
        else
           duration :=0;
           iStart :=2;
        end if;

        for i in iStart:2:nElem loop
           assert( not indexValue(buffer,i - 1) and indexValue(buffer,i), "Values in buffer not correct");
           t1 :=indexTime(buffer, i - 1);
           t2 :=indexTime(buffer, i);
           if t1 <= t - T then
              return;
           end if;
           if t2 > t - T then
              duration := duration + (t1-t2);
           else
              duration := duration + (t1-(t-T));
              return;
           end if;
        end for;

        if not lastValue(buffer) then
           t1 :=indexTime(buffer, nElem);
           t2 :=max(buffer.t0, t - T);
           if t1 > t2 then
              duration := duration + (t1 - t2);
           end if;
        end if;
       annotation (Documentation(info="<html>
<p>
Returns the total duration, within the sliding time window <code>[t - T, t]</code>, of all phases in which the
Boolean signal stored in the buffer was true. The buffer must hold the instants at which the signal changed,
with alternating values (as stored by the duration checks with
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a>); this is asserted.
</p>
<p>
The algorithm is that of <a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a>,
with the durations of the true phases added instead of their maximum taken: a running true phase counts from
its start to <code>t</code>, every closed true phase clipped to the window, and, if the oldest value is false,
the true phase before it from <code>max(t0, t - T)</code> on. For an empty buffer the result is
<code>min(T, t - t0)</code> if the current value <code>b</code> is true, else 0.
</p>
<p>
Used by <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration\">ChecksInSlidingWindow.MinAccumulatedDuration</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxAccumulatedDuration\">MaxAccumulatedDuration</a> and
<a href=\"modelica://Requirements.ChecksInSlidingWindow.BandAccumulatedDuration\">BandAccumulatedDuration</a>; tested by
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testAccumulatedDuration\">TestSlidingWindow.testAccumulatedDuration</a>.
</p>
</html>"));
     end accumulatedDuration;
    annotation (Documentation(info="<html>
<p>
Implementation of the sliding time windows of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>. A Boolean signal is
represented by the instants at which it changed, stored in a ring buffer, the record
<a href=\"modelica://Requirements.Internal.SlidingWindow.Buffer\">Buffer</a>, together with the window length
<code>T</code>. The functions create the buffer (<a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>),
store a change (<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a>), remove the elements that
left the window (<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.nextLeaving\">nextLeaving</a>), read elements
(<a href=\"modelica://Requirements.Internal.SlidingWindow.firstValue\">firstValue</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.lastValue\">lastValue</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexValue\">indexValue</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.numberOfValues\">numberOfValues</a>) and evaluate the window
(<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a>).
</p>
<p>
The size of the buffer is fixed by the constant <code>nBuffer = 20</code>: at most 20 changes (or rising edges)
can be held in one window. If more occur, <code>push</code> prints a warning and the result of the check may not
be correct (as stated in the documentation of the <a href=\"modelica://Requirements\">Requirements</a> package). The functions are tested by
<a href=\"modelica://Requirements.Internal.TestSlidingWindow\">TestSlidingWindow</a>.
</p>
</html>"));
  end SlidingWindow;

  package TestSlidingWindow "Test functions of package SlidingWindow (assert the durations of hand-computed cases)"
     extends Modelica.Icons.Package;

    impure function testMaxDuration "Test SlidingWindow.maxDuration on seven cases with known results"
       extends Modelica.Icons.Function;
       import Modelica.Utilities.Streams.print;

    protected
       SlidingWindow.Buffer buffer "Sliding window buffer of the current case";
      SI.Time duration "Duration computed by the function under test";
       constant Real eps = 1e-10 "Tolerance of the comparison with the expected duration";
    algorithm
       buffer :=SlidingWindow.init(4, 0);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       buffer :=SlidingWindow.push(buffer, 2.1, false);
       buffer :=SlidingWindow.push(buffer, 3.2, true);
       buffer :=SlidingWindow.push(buffer, 4.5, false);
       buffer :=SlidingWindow.push(buffer, 5.3, true);
       buffer :=SlidingWindow.push(buffer, 6.4, false);
       buffer :=SlidingWindow.removeOldest(buffer, 6.5);
       duration :=SlidingWindow.maxDuration(buffer, 6.7);
       print("1: duration = " + String(duration) + " (should be 1.3 s)");
       assert( abs(duration - 1.3)<=eps, "1: Wrong duration");

       buffer :=SlidingWindow.init(4, 0);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       buffer :=SlidingWindow.push(buffer, 3.2, false);
       buffer :=SlidingWindow.push(buffer, 4.5, true);
       buffer :=SlidingWindow.push(buffer, 5.3, false);
       buffer :=SlidingWindow.push(buffer, 5.5, true);
       buffer :=SlidingWindow.removeOldest(buffer, 5.6);

       duration :=SlidingWindow.maxDuration(buffer, 5.7);
       print("2: duration = " + String(duration) + " (should be 1.5 s)");
       assert( abs(duration - 1.5)<=eps, "2: Wrong duration");

       duration :=SlidingWindow.maxDuration(buffer, 9.7);
       print("3: duration = " + String(duration) + " (should be 4 s)");
       assert( abs(duration - 4)<=eps, "3: Wrong duration");

       buffer :=SlidingWindow.init(2, 0);
       buffer :=SlidingWindow.push(buffer, 0.0, false);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       duration :=SlidingWindow.maxDuration(buffer, 1.0, true);
       print("4: duration = " + String(duration) + " (should be 0 s)");
       assert( abs(duration)<=eps, "4: Wrong duration");

       buffer :=SlidingWindow.init(2, 0);
       buffer :=SlidingWindow.push(buffer, 0.0, false);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       buffer :=SlidingWindow.push(buffer, 3.0, false);
       buffer :=SlidingWindow.removeOldest(buffer, 4.0);

       duration :=SlidingWindow.maxDuration(buffer, 4.0, false);
       print("5: duration = " + String(duration) + " (should be 1 s)");
       assert( abs(duration - 1.0)<=eps, "5: Wrong duration");

       duration :=SlidingWindow.maxDuration(buffer, 4.1, false);
       print("6: duration = " + String(duration) + " (should be 0.9 s)");
       assert( abs(duration - 0.9)<=eps, "6: Wrong duration");

       buffer :=SlidingWindow.init(2, 0);
       buffer :=SlidingWindow.push(buffer, 0.0, false);
       buffer :=SlidingWindow.push(buffer, 1.0, true);

       duration :=SlidingWindow.maxDuration(buffer, 2.5, true);
       print("7: duration = " + String(duration) + " (should be 1.5 s)");
       assert( abs(duration - 1.5)<=eps, "7: Wrong duration");
    annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Tests <a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">SlidingWindow.maxDuration</a>,
the function the MinDuration check uses. Seven cases are built with
<a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>, with window lengths of
4 s and 2 s: several true phases in the window, a running true phase, a window longer than every phase
(the result is clipped to <code>T</code>), a change at the current instant, and the oldest element leaving the
window. For each case the computed duration is printed with the expected value and asserted to be within
<code>eps = 1e-10</code> of it; a failing case stops with the message \"&lt;case&gt;: Wrong duration\".
</p>
<p>
The function has no inputs or outputs; call it from the command line or a script of the tool, e.g.
<code>Requirements.Internal.TestSlidingWindow.testMaxDuration()</code>. The function is impure because
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and print are.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: renamed from testMinDuration (it tests maxDuration) and declared impure.</p>
</html>"));
    end testMaxDuration;

    impure function testAccumulatedDuration "Test SlidingWindow.accumulatedDuration on seven cases with known results"
       extends Modelica.Icons.Function;
       import Modelica.Utilities.Streams.print;

    protected
       SlidingWindow.Buffer buffer "Sliding window buffer of the current case";
      SI.Time duration "Duration computed by the function under test";
       constant Real eps = 1e-10 "Tolerance of the comparison with the expected duration";
    algorithm
       buffer :=SlidingWindow.init(4, 0);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       buffer :=SlidingWindow.push(buffer, 2.1, false);
       buffer :=SlidingWindow.push(buffer, 3.2, true);
       buffer :=SlidingWindow.push(buffer, 4.5, false);
       buffer :=SlidingWindow.push(buffer, 5.3, true);
       buffer :=SlidingWindow.push(buffer, 6.4, false);
       buffer :=SlidingWindow.removeOldest(buffer, 6.5);

       // 6.4-5.3 + 4.5-3.2
       duration :=SlidingWindow.accumulatedDuration(buffer, 6.7);
       print("1: duration = " + String(duration) + " (should be 2.4 s)");
       assert( abs(duration - 2.4)<=eps, "1: Wrong duration");

       buffer :=SlidingWindow.init(4, 0);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       buffer :=SlidingWindow.push(buffer, 3.2, false);
       buffer :=SlidingWindow.push(buffer, 4.5, true);
       buffer :=SlidingWindow.push(buffer, 5.3, false);
       buffer :=SlidingWindow.push(buffer, 5.5, true);
       buffer :=SlidingWindow.removeOldest(buffer, 5.6);

       // 5.7-5.5 + 5.3-4.5 + 3.2-1.7
       duration :=SlidingWindow.accumulatedDuration(buffer, 5.7);
       print("2: duration = " + String(duration) + " (should be 2.5 s)");
       assert( abs(duration - 2.5)<=eps, "2: Wrong duration");

       duration :=SlidingWindow.accumulatedDuration(buffer, 9.7);
       print("3: duration = " + String(duration) + " (should be 4 s)");
       assert( abs(duration - 4)<=eps, "3: Wrong duration");

       buffer :=SlidingWindow.init(2, 0);
       buffer :=SlidingWindow.push(buffer, 0.0, false);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       duration :=SlidingWindow.accumulatedDuration(buffer, 1.0, true);
       print("4: duration = " + String(duration) + " (should be 0 s)");
       assert( abs(duration)<=eps, "4: Wrong duration");

       buffer :=SlidingWindow.init(2, 0);
       buffer :=SlidingWindow.push(buffer, 0.0, false);
       buffer :=SlidingWindow.push(buffer, 1.0, true);
       buffer :=SlidingWindow.push(buffer, 3.0, false);
       buffer :=SlidingWindow.removeOldest(buffer, 4.0);

       duration :=SlidingWindow.accumulatedDuration(buffer, 4.0, false);
       print("5: duration = " + String(duration) + " (should be 1 s)");
       assert( abs(duration - 1.0)<=eps, "5: Wrong duration");

       duration :=SlidingWindow.accumulatedDuration(buffer, 4.1, false);
       print("6: duration = " + String(duration) + " (should be 0.9 s)");
       assert( abs(duration - 0.9)<=eps, "6: Wrong duration");

       buffer :=SlidingWindow.init(2, 0);
       buffer :=SlidingWindow.push(buffer, 0.0, false);
       buffer :=SlidingWindow.push(buffer, 1.0, true);

       duration :=SlidingWindow.accumulatedDuration(buffer, 2.5, true);
       print("7: duration = " + String(duration) + " (should be 1.5 s)");
       assert( abs(duration - 1.5)<=eps, "7: Wrong duration");
    annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Tests <a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">SlidingWindow.accumulatedDuration</a>
on the same seven buffers as <a href=\"modelica://Requirements.Internal.TestSlidingWindow.testMaxDuration\">testMaxDuration</a>,
built with <a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>; the expected values are
the sums of the true phases in the window (e.g. 6.4 - 5.3 + 4.5 - 3.2 = 2.4 s in the first case). For each case
the computed duration is printed with the expected value and asserted to be within <code>eps = 1e-10</code> of it;
a failing case stops with the message \"&lt;case&gt;: Wrong duration\".
</p>
<p>
The function has no inputs or outputs; call it from the command line or a script of the tool, e.g.
<code>Requirements.Internal.TestSlidingWindow.testAccumulatedDuration()</code>. The function is impure because
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and print are.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: declared impure.</p>
</html>"));
    end testAccumulatedDuration;

    impure function testFullBuffer "Test SlidingWindow.push on a buffer that overflows"
       extends Modelica.Icons.Function;
       import Modelica.Utilities.Streams.print;

    protected
       constant Integer nBuffer = SlidingWindow.nBuffer "Length of the buffer";
       SlidingWindow.Buffer buffer "Sliding window buffer";
      SI.Time duration "Duration computed by maxDuration";
       constant Real eps = 1e-10 "Tolerance of the comparison with the expected duration";
    algorithm
       // nBuffer + 5 alternating changes at t = 1, 2, ..., all within a window of 100 s
       buffer :=SlidingWindow.init(100, 0);
       for k in 1:nBuffer + 5 loop
          buffer :=SlidingWindow.push(buffer, k, mod(k, 2) == 1);
       end for;
       print("nElem = " + String(SlidingWindow.numberOfValues(buffer)) + " (should be " + String(nBuffer) + ")");
       assert(SlidingWindow.numberOfValues(buffer) == nBuffer, "Full buffer: wrong number of elements");
       assert(SlidingWindow.indexTime(buffer, 1) == nBuffer + 5, "Full buffer: wrong newest element");
       assert(SlidingWindow.indexTime(buffer, nBuffer) == 6, "Full buffer: wrong oldest element");
       duration :=SlidingWindow.maxDuration(buffer, nBuffer + 5.5, true);
       print("duration = " + String(duration) + " (should be 1 s)");
       assert(abs(duration - 1)<=eps, "Full buffer: wrong duration");
    annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Tests <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">SlidingWindow.push</a> on a buffer that
overflows: nBuffer + 5 alternating changes at t = 1, 2, ... s are pushed in a window of 100 s. The buffer must
then hold nBuffer elements, the newest at t = nBuffer + 5 s and the oldest at t = 6 s, and
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> must give 1 s. The
warning \"buffer of sliding window too small\" is printed five times. The function has no inputs or outputs; call
it with <code>Requirements.Internal.TestSlidingWindow.testFullBuffer()</code>.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: added.</p>
</html>"));
    end testFullBuffer;
    annotation (Documentation(info="<html>
<p>
Test functions of the sliding-window buffer <a href=\"modelica://Requirements.Internal.SlidingWindow\">SlidingWindow</a>:
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testMaxDuration\">testMaxDuration</a> tests
<code>maxDuration</code> and <a href=\"modelica://Requirements.Internal.TestSlidingWindow.testAccumulatedDuration\">testAccumulatedDuration</a>
tests <code>accumulatedDuration</code>, each on seven buffers whose durations are computed by hand, and
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testFullBuffer\">testFullBuffer</a> tests
<code>push</code> on a buffer that overflows. Each function prints the computed and the expected values and stops
with an assertion at the first wrong one.
They are not models and are not run by the examples of the library; call them from the command line or a script of
the tool after a change to SlidingWindow.
</p>
</html>"));
  end TestSlidingWindow;

  package CSV "MA-HS-CSV file reader: the external object and its access functions (used by Sources.PartialSignalsFromFile)"
    extends Modelica.Icons.InternalPackage;

    class File "MA-HS-CSV file read into memory once; the requested columns by name and type"
      extends ExternalObject;

      function constructor "Open the file, resolve the requested column names against its header, convert the columns"
        extends Modelica.Icons.Function;
        input String fileName "Absolute path of the MA-HS-CSV file";
        input String realNames[:] "Header names of the columns read as Real";
        input String booleanNames[:] "Header names of the columns read as Boolean";
        input String integerNames[:] "Header names of the columns read as Integer";
        input Boolean extrapolateHold "= true: hold the first/last row outside the file's time range; = false: error";
        input Boolean rowEvents "= true: an event at every row's time, not only where a Boolean or Integer column changes";
        output File file "The file, held in memory";
        external "C" file = RequirementsCsv_open(fileName, realNames, size(realNames, 1), booleanNames, size(booleanNames, 1), integerNames, size(integerNames, 1), extrapolateHold, rowEvents)
          annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
        annotation (Documentation(info="<html>
<p>
Reads the MA-HS-CSV file <code>fileName</code> completely into memory, resolves the names in
<code>realNames</code>, <code>booleanNames</code> and <code>integerNames</code> against its header row and converts
those columns to Real, Boolean and Integer values; the other columns are skipped. Called when the parameter
<code>file</code> of <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>
is evaluated (at initialization). It raises an error (ModelicaError) if the file cannot be opened or read, is
empty, has a column name twice in its header, if a requested name is not in the header or names the time column,
or if a field cannot be converted to the requested type. <code>extrapolateHold</code> and <code>rowEvents</code> are
stored with the file and used by <a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a> and
<a href=\"modelica://Requirements.Internal.CSV.nextTimeEvent\">nextTimeEvent</a>.
</p>
</html>"));
      end constructor;

      function destructor "Release the file's memory"
        extends Modelica.Icons.Function;
        input File file "The file to release";
        external "C" RequirementsCsv_close(file)
          annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
        annotation (Documentation(info="<html>
<p>
Frees the memory of the file read by the <a href=\"modelica://Requirements.Internal.CSV.File.constructor\">constructor</a>.
It is called by the simulation tool when the external object <code>file</code> of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> is no longer
needed, at the end of the simulation; it is never called from Modelica code. The file must not be accessed
afterwards.
</p>
</html>"));
      end destructor;
      annotation(Documentation(info="<html>
<p>External object holding one MA-HS-CSV file: read completely in the constructor, columns not requested are skipped. See
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> for the format and the value semantics.</p>
<p>The object is created as the parameter <code>file</code> of PartialSignalsFromFile,
<code>File(fileNameResolved, realNames, booleanNames, integerNames, extrapolateHold, rowEvents)</code>, and passed to the
access functions <a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a>,
<a href=\"modelica://Requirements.Internal.CSV.getBoolean\">getBoolean</a>,
<a href=\"modelica://Requirements.Internal.CSV.getInteger\">getInteger</a> and
<a href=\"modelica://Requirements.Internal.CSV.nextTimeEvent\">nextTimeEvent</a>; a column is addressed by its index in the
name list of its type. As an <code>ExternalObject</code>, the class contains only its constructor and destructor.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end File;

    pure function nextTimeEvent "Smallest event time of the file strictly after t (a huge value when there is none)"
      extends Modelica.Icons.Function;
      input File file "The file";
      input Real t "Current time";
      output Real tEvent "Next event time > t";
      external "C" tEvent = RequirementsCsv_nextTimeEvent(file, t)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation(Documentation(info="<html>
<p>An event of the file is an instant at which a requested Boolean or Integer column changes, or at which any requested column changes inside a group of rows with the same time; when the file was opened with <code>rowEvents</code>, also every row's time.</p>
<p>The function returns the first such instant strictly after <code>t</code>, or the largest double value
(<code>DBL_MAX</code>) when there is none. <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>
calls it at initialization and at every event of the file, <code>nextTimeEvent = nextTimeEvent(file, time)</code>; the
next event is then detected as the state event <code>clock &gt;= pre(nextTimeEvent)</code>. The pair
(<code>nextTimeEvent</code>, <code>pre(nextTimeEvent)</code>) is passed to the value functions as the event bracket.</p>
</html>"));
    end nextTimeEvent;

    pure function getReal "Value of the i-th Real column at time t (linear between rows; the event bracket picks the side of an event)"
      extends Modelica.Icons.Function;
      input File file "The file";
      input Integer column "Index into the realNames the file was opened with";
      input Real t "Current time";
      input Real nextTimeEvent "The block's nextTimeEvent";
      input Real preNextTimeEvent "pre(nextTimeEvent)";
      output Real y "Value of the column at time t";
      external "C" y = RequirementsCsv_getReal(file, column, t, nextTimeEvent, preNextTimeEvent)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation(derivative(noDerivative=nextTimeEvent, noDerivative=preNextTimeEvent) = getRealDer,
        Documentation(info="<html>
<p>The <code>derivative</code> annotation names <a href=\"modelica://Requirements.Internal.CSV.getRealDer\">getRealDer</a>
(the slope of the linear segment), as <code>Modelica.Blocks.Sources.CombiTimeTable</code> does for its table
function, so <code>der(reader.x)</code> &mdash; a <code>SignalAnalysis.ExactDerivative</code> on a reader output &mdash; translates.</p>
<p>The column is addressed by its index <code>column</code> (1-based, an index into <code>realNames</code>; an index out of
range is an error). The value is interpolated linearly between the rows around <code>t</code>. At the time of a group of rows with the same
time (an event of the file), the event bracket decides the side: before the block's when-clause has updated
<code>nextTimeEvent</code> at the event instant (<code>nextTimeEvent == preNextTimeEvent</code>) the value of the group's first
row is returned, afterwards that of its last row. Outside the file's time range the first or last row is held, or an error is
raised if the file was opened with <code>extrapolateHold = false</code>. An extending block of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> uses it in the
declaration equation of each Real output.</p>
</html>"));
    end getReal;

    pure function getRealDer "Time derivative of the i-th Real column at time t (the slope of the linear segment, the last segment's at the last row; zero outside the file's range)"
      extends Modelica.Icons.Function;
      input File file "The file";
      input Integer column "Index into the realNames the file was opened with";
      input Real t "Current time";
      input Real nextTimeEvent "The block's nextTimeEvent";
      input Real preNextTimeEvent "pre(nextTimeEvent)";
      input Real der_t "der(t)";
      output Real der_y "Time derivative of the column at time t";
      external "C" der_y = RequirementsCsv_getRealDer(file, column, t, nextTimeEvent, preNextTimeEvent, der_t)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation(Documentation(info="<html>
<p>On the left side of an event (the bracket as in <code>getReal</code>) the slope of the segment ending at the event's first row;
otherwise the slope of the segment starting at the last row at or before <code>t</code>; at the file's last row the slope of the segment ending there (or at the first row of a final event group), so a derived signal keeps its value in the final stored row of a run that reads the file to its end; zero outside the file's range, where the first / last row is held.</p>
</html>"));
    end getRealDer;

    pure function getBoolean "Value of the i-th Boolean column at time t (piecewise constant)"
      extends Modelica.Icons.Function;
      input File file "The file";
      input Integer column "Index into the booleanNames the file was opened with";
      input Real t "Current time";
      input Real nextTimeEvent "The block's nextTimeEvent";
      input Real preNextTimeEvent "pre(nextTimeEvent)";
      output Boolean y "Value of the column at time t";
      external "C" y = RequirementsCsv_getBoolean(file, column, t, nextTimeEvent, preNextTimeEvent)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation(Documentation(info="<html>
<p>The value of the Boolean column <code>column</code> (an index into the <code>booleanNames</code> the file was opened
with) at time <code>t</code>: the value of the last row whose time is at or before <code>t</code>, constant between rows.
At an event of the file the bracket (<code>nextTimeEvent</code>, <code>preNextTimeEvent</code>) selects the side, as in
<a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a>: before the block's when-clause has fired the value of
the last row before the event, afterwards the new value. Outside the file's range the first or last row is held, or an
error is raised (<code>extrapolateHold = false</code>). An extending block of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> assigns each Boolean
output with it in <code>when {fileEvent, initial()}</code>, so that the output changes only at events.</p>
</html>"));
    end getBoolean;

    pure function getInteger "Value of the i-th Integer column at time t (piecewise constant)"
      extends Modelica.Icons.Function;
      input File file "The file";
      input Integer column "Index into the integerNames the file was opened with";
      input Real t "Current time";
      input Real nextTimeEvent "The block's nextTimeEvent";
      input Real preNextTimeEvent "pre(nextTimeEvent)";
      output Integer y "Value of the column at time t";
      external "C" y = RequirementsCsv_getInteger(file, column, t, nextTimeEvent, preNextTimeEvent)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation(Documentation(info="<html>
<p>The value of the Integer column <code>column</code> (an index into the <code>integerNames</code> the file was opened
with) at time <code>t</code>: the value of the last row whose time is at or before <code>t</code>, constant between rows.
At an event of the file the bracket (<code>nextTimeEvent</code>, <code>preNextTimeEvent</code>) selects the side, as in
<a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a>: before the block's when-clause has fired the value of
the last row before the event, afterwards the new value. Outside the file's range the first or last row is held, or an
error is raised (<code>extrapolateHold = false</code>). An extending block of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> assigns each Integer
output with it in <code>when {fileEvent, initial()}</code>, so that the output changes only at events.</p>
</html>"));
    end getInteger;
    annotation(Documentation(info="<html>
<p>The external object <code>File</code> and the functions
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> and the blocks extending it call.
The C implementation is header-only, <code>Resources/Include/RequirementsCsv.h</code> (C89, external linkage, no dependency beyond libc and
<code>ModelicaUtilities.h</code>), pulled in through the <code>Include</code> annotation of every function; <code>Resources/C-Sources/RequirementsCsv.c</code>
is the same code as a compilation unit for a <code>Library=</code> build. <code>Resources/C-Sources/test/</code> tests the C reader against an independent Python reader.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end CSV;
  annotation (Documentation(info="<html>
<p>
Internal components of the library. They are used by the public blocks and should not be used directly in a
model; their interfaces may change without notice.
</p>
<ul>
<li><b>Logging of verdicts</b>: the connector <a href=\"modelica://Requirements.Internal.SortingPort\">SortingPort</a>
    and the functions <a href=\"modelica://Requirements.Internal.initializeLogFile\">initializeLogFile</a>,
    <a href=\"modelica://Requirements.Internal.printViolationsToLogFile\">printViolationsToLogFile</a>,
    <a href=\"modelica://Requirements.Internal.printStatisticsToLogFile\">printStatisticsToLogFile</a> and
    <a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a> implement the log
    file and the summary of <a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a> and
    the requirement blocks; <a href=\"modelica://Requirements.Internal.getFirstName\">getFirstName</a>,
    <a href=\"modelica://Requirements.Internal.removeFirstName\">removeFirstName</a>,
    <a href=\"modelica://Requirements.Internal.removeFirstElement\">removeFirstElement</a> and
    <a href=\"modelica://Requirements.Internal.getElements\">getElements</a> split path names and log lines.</li>
<li><b>Violation statistics</b>: <a href=\"modelica://Requirements.Internal.ContinuousWorst\">ContinuousWorst</a>,
    <a href=\"modelica://Requirements.Internal.RatchetWorst\">RatchetWorst</a> and
    <a href=\"modelica://Requirements.Internal.StatisticsLogger\">StatisticsLogger</a>, the parts of
    <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>.</li>
<li><b>Sliding windows</b>: <a href=\"modelica://Requirements.Internal.SlidingWindow\">SlidingWindow</a>, the buffer
    of <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>, and its tests
    <a href=\"modelica://Requirements.Internal.TestSlidingWindow\">TestSlidingWindow</a>.</li>
<li><b>File reading</b>: <a href=\"modelica://Requirements.Internal.CSV\">CSV</a>, the MA-HS-CSV reader of
    <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>.</li>
</ul>
</html>"));
end Internal;
