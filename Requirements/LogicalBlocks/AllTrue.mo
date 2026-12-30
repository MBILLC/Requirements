within Requirements.LogicalBlocks;
block AllTrue
  "Output y is true if all inputs are true (\"and\" of all inputs)"
  extends Requirements.Interfaces.PartialBooleanVISO;

equation
  y = Requirements.LogicalFunctions.forall(u);

  annotation (defaultComponentName="allTrue1", Icon(graphics={Text(
          extent={{-40,15},{40,-15}},
          lineColor={0,0,0},
          textString="and")}),
    Documentation(info="<html>
<p>
Output y is <b>true</b> if all inputs are <b>true</b>, otherwise
output y is <b>false</b>.
</p>

<p>
The input connector is a vector of Boolean input signals.
When a connection line is drawn, the dimension of the input
vector is enlarged by one and the connection is automatically
connected to this new free index (thanks to the
connectorSizing annotation).
</p>

<p>
If no connection to the input connector \"u\" is present,
the output is set to: y=true.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.AllTrue\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/AllTrue1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/AllTrue2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
This block is similar to block <a href=\"modelica://Modelica.Blocks.MathBoolean.And\">And</a>, but has a slightly different icon, the internal function call is inlined (so it is a bit more efficient), and y = true instead of false, if there are no connections.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "cc135901e2abebef0990d8762a68d834549466578edd5faaf8c13f82072f4b68",
      effects = {
        __CMP_Effect(id = "logical-all-true.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-all-true.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the truth table of the conjunction",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nu = 0, 1, 3",
            evidence = "report sec 3.1; 3 tests in Testing.LogicalBlocks.AllTrue")})}));
end AllTrue;
