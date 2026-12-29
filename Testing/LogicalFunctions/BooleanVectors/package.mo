within Testing.LogicalFunctions;
package BooleanVectors "Tests of Requirements.LogicalFunctions"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalFunctions\">Requirements.LogicalFunctions</a>. <code>card</code>, <code>exists</code>, <code>forall</code>, <code>oneTrue</code>, <code>first</code>, <code>last</code> and <code>implies</code>. Referent: the truth tables; for the empty vector card = 0, exists = false, forall = true.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>result</td><td>each input value</td><td><code>Table</code></td><td><code>Table</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end BooleanVectors;
