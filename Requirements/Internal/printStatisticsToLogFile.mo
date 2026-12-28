within Requirements.Internal;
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
