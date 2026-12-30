within Testing.TimeLocators;
package AfterUntil "Tests of Requirements.TimeLocators.AfterUntil"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.TimeLocators.AfterUntil\">Requirements.TimeLocators.AfterUntil</a>. Referent: true when the last rising edge of u1 is later than the last one of u2. Rising edges at the same instant are refused: refusal case <code>AfterUntil_SameInstant</code>.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>initial y</td><td>u1</td><td><code>InitiallyTrue</code></td><td><code>Base</code></td></tr>
<tr><td>y</td><td>u1 rises</td><td><code>Base</code>, t = 2</td><td><code>Base</code>, t = 1</td></tr>
<tr><td>y</td><td>u2 rises</td><td><code>Base</code>, t = 4</td><td><code>Base</code>, t = 3</td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end AfterUntil;
