within Requirements;
package Internal "Library of internal components (should not be directly used)"
   import SI = Modelica.Units.SI;
   extends Modelica.Icons.InternalPackage;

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
</html>"),
__CMP_Evidence(schema = "0.3", updated = "2026-12-31T06:47:28Z",
      semanticHash = "8e0603a00d5edbb6570e6ab4b5bf730a51ad7465c47b454cc8bd599c8f5a8afb",
      effects = {
        __CMP_Effect(id = "log-functions.lines", provides = {"printViolationsToLogFile",
          "printStatisticsToLogFile"},
          covers = {"initializeLogFile",
            "printViolationsToLogFile",
            "printStatisticsToLogFile"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "log-functions.lines/definition",
            referent = "closed-form",
            statement = "Seen through Verify.PrintViolations: the log file is emptied at the start and then holds one line per requirement in the documented format",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: arguments = the requirements of these tests",
            evidence = "report sec 3.8; 5 tests in Testing.Verify.Requirement")})},
      explained = {__CMP_Explained(name = "getFirstName", reason = "gives the default file names; no verdict uses it"),
        __CMP_Explained(name = "removeFirstName", reason = "shortens names for the output window and the file names; no verdict uses it"),
        __CMP_Explained(name = "printViolationsToOutput", reason = "prints to the output window only; no result uses it"),
        __CMP_Explained(name = "getElements", reason = "splits a log line for the HTML report; no verdict uses it"),
        __CMP_Explained(name = "removeFirstElement", reason = "splits a log line for the HTML report; no verdict uses it")}));
end Internal;
