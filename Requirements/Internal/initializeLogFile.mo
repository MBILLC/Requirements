within Requirements.Internal;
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
