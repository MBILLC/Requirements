within Requirements.Internal;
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
