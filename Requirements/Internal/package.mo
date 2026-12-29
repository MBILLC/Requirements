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
</html>"));
end Internal;
