within Requirements.Internal;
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
