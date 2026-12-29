within Testing.LogicalBlocks;
package FallingEdgeTerminate "Tests of Requirements.LogicalBlocks.FallingEdgeTerminate"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">Requirements.LogicalBlocks.FallingEdgeTerminate</a>. Referent: the run ends at the falling edge, or the stated delay after it. The verdict is false again from 0.3 s after the instant at which the run must end, so it is only true at the end of a run that was terminated in time.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>terminate at the edge</td><td>delay &lt;= 0</td><td><code>Base</code></td><td><code>Delayed</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end FallingEdgeTerminate;
