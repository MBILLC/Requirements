within Testing.LogicalFunctions;
package Margins "Tests of Requirements.LogicalFunctions"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.LogicalFunctions\">Requirements.LogicalFunctions</a>. <code>marginAnd</code> and <code>marginOr</code>. Referent: the least and the greatest margin of the elements that are not Undefined, 0 without one.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>element counted</td><td>p[i] &lt;&gt; Undefined</td><td><code>Table</code></td><td><code>Table</code></td></tr>
<tr><td>result</td><td>any</td><td><code>Table</code></td><td><code>Table</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Margins;
