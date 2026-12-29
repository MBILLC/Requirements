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
</html>"));
end AnyTrue;
