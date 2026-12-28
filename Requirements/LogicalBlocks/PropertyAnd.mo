within Requirements.LogicalBlocks;
block PropertyAnd
  "4-valued logic 'and' of Property input u: y = and4All(u) = u[1] and u[2] and ... and u[nu]"
  extends Requirements.Interfaces.PartialPropertyVISO;
  import Requirements.Types.Property;
equation
  y = Requirements.LogicalFunctions.and4All(u);
  annotation (defaultComponentName="and1", Icon(graphics={Text(
          extent={{-40,15},{40,-15}},
          lineColor={0,0,0},
          textString="and")}),
    Documentation(info="<html>
<p>
Property output y is the 4-valued logic <b>and</b> of the elements
of the property input vector u, <a href=\"modelica://Requirements.LogicalFunctions.and4All\">and4All</a>(u):
</p>

<blockquote><pre>
y = u[1] <b>and</b> u[2] <b>and</b> ... <b/>and</b> u[size(u,1)]
</pre></blockquote>

<p>
The \"and\" of two property values u[1] and u[2] is defined according to the following table
(the extended temporal logic of EDF's ReqSysPro / CRML; Undefined, not applicable, is the neutral element):
</p>

<blockquote>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\">u[1] <b>and</b> u[2]</td>
    <td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"><b>Undefined</b></td></tr>

<tr><td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Violated </td></tr>

<tr><td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Undecided </td></tr>

<tr><td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Satisfied </td>
    <td valign=\"top\"> Satisfied </td></tr>

<tr><td valign=\"top\"><b>Undefined</b></td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Satisfied </td>
    <td valign=\"top\"> Undefined </td></tr>
</table>
</blockquote>

<p>
Violated, Undecided, Satisfied and Undefined are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>. The algebra is not a lattice
(absorption and distributivity fail with Undefined): a diagram of these blocks must be evaluated
as drawn, never simplified.
</p>

<p>
The input connector <b>u</b> is a vector of Property input signals.
When a connection line is drawn, the dimension of the input
vector is enlarged by one and the connection is automatically
connected to this new free index (thanks to the
connectorSizing annotation).
</p>

<p>
If no connection to the input connector <b>u</b> is present,
the output is y = Undefined, the neutral element (before version 0.8.0 it was Satisfied).
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyAnd\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyAnd1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyAnd2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
end PropertyAnd;
