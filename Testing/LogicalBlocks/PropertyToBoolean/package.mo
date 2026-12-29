within Testing.LogicalBlocks;
package PropertyToBoolean "Tests of Requirements.LogicalBlocks.PropertyToBoolean"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalBlocks.PropertyToBoolean\">Requirements.LogicalBlocks.PropertyToBoolean</a>. Referent: Satisfied is true, Violated is false, the other two are what the parameters say.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>y</td><td>undecided</td><td><code>Undecided</code></td><td><code>Base</code></td></tr>
<tr><td>y</td><td>undefined</td><td><code>Undefined</code></td><td><code>Base</code></td></tr>
<tr><td>y</td><td>u == Satisfied</td><td><code>Base</code>, t = 2.5</td><td><code>Base</code>, t = 0.5</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end PropertyToBoolean;
