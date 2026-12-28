within Requirements.Internal;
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
