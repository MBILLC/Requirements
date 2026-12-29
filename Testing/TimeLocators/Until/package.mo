within Testing.TimeLocators;
package Until "Tests of Requirements.TimeLocators.Until"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.TimeLocators.Until\">Requirements.TimeLocators.Until</a>. Referent: true up to the first instant at which u has been true.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>initial y</td><td>u</td><td><code>InitiallyTrue</code></td><td><code>Base</code></td></tr>
<tr><td>y</td><td>u rises</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 1</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Until;
