within Requirements.LogicalBlocks;
block AnyTrue
  "Output y is true if at least on input is true (\"or\" of all inputs)"
  extends Requirements.Interfaces.PartialBooleanVISO;

equation
  y = Requirements.LogicalFunctions.exists(u);

  annotation (defaultComponentName="anyTrue1", Icon(graphics={Text(
          extent={{-40,15},{40,-15}},
          lineColor={0,0,0},
          textString="or")}),
    Documentation(info="<html>
<p>
Output y is <b>true</b> if at least one input is <b>true</b>, otherwise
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
the output is set to: y=false.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks\">example</a>: 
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
This block is similar to block <a href=\"modelica://Modelica.Blocks.MathBoolean.Or\">Or</a>, but has a slightly different icon and the internal function call is inlined (so it is a bit more efficient).
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "7542affa8d5fe5f9513b9c00ef3f0130e11cbd8b4048b66d43e9fb3fe33823bb",
      effects = {
        __CMP_Effect(id = "logical-any-true.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-any-true.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the truth table of the disjunction",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nu = 0, 1, 3",
            evidence = "report sec 3.1; 3 tests in Testing.LogicalBlocks.AnyTrue")})}));
end AnyTrue;
