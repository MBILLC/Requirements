within Testing.LogicalFunctions;
package Bands "Tests of Requirements.LogicalFunctions"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalFunctions\">Requirements.LogicalFunctions</a>. <code>bandAnd</code> and <code>bandOr</code>. Referent: the documented rule, evaluated outside the library: a conjunction that is Violated is in band when no violated element is certain, one that is Satisfied when some satisfied element is in band; the disjunction likewise.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>in band</td><td>p[i] == Violated and not b[i]</td><td><code>Table</code></td><td><code>Table</code></td></tr>
<tr><td>in band</td><td>p[i] == Satisfied and b[i]</td><td><code>Table</code></td><td><code>Table</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Bands;
