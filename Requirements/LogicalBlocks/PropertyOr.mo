within Requirements.LogicalBlocks;
block PropertyOr
  "4-valued logic 'or' of Property input u: y = or4All(u) = u[1] or u[2] or ... or u[nu]"
  extends Requirements.Interfaces.PartialPropertyVISO;
  import Requirements.Types.Property;
equation
  y = Requirements.LogicalFunctions.or4All(u);
  annotation (defaultComponentName="or1", Icon(graphics={Text(
          extent={{-40,15},{40,-15}},
          lineColor={0,0,0},
          textString="or")}),
    Documentation(info="<html>
<p>
Property output y is the 4-valued logic <b>or</b> of the elements
of the property input vector u, <a href=\"modelica://Requirements.LogicalFunctions.or4All\">or4All</a>(u):
</p>

<blockquote><pre>
y = u[1] <b>or</b> u[2] <b>or</b> ... <b/>or</b> u[size(u,1)]
</pre></blockquote>

<p>
The \"or\" of two property values u[1] and u[2] is defined according to the following table
(the extended temporal logic of EDF's ReqSysPro / CRML; Undefined, not applicable, is the neutral element):
</p>

<blockquote>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\">u[1] <b>or</b> u[2]</td>
    <td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"><b>Undefined</b></td></tr>

<tr><td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"> Violated </td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Satisfied </td>
    <td valign=\"top\"> Violated </td></tr>

<tr><td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Undecided </td>
    <td valign=\"top\"> Satisfied </td>
    <td valign=\"top\"> Undecided </td></tr>

<tr><td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"> Satisfied </td>
    <td valign=\"top\"> Satisfied </td>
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
the output is y = Undefined, the neutral element (before version 0.8.0 it was Violated).
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyOr\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyOr1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyOr2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
    Diagram(graphics={
        Rectangle(
          extent={{-50,50},{50,-50}},
          lineColor={0,0,0},
          lineThickness=5,
          fillColor={255,170,213},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),           Text(
          extent={{-40,15},{40,-15}},
          lineColor={0,0,0},
          textString="or")}),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "df77a67cac9b44cf7802c7ecdeb103965071680e85376265800f5edd6feac30b",
      effects = {
        __CMP_Effect(id = "logical-property-or.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-property-or.verdict/definition",
            referent = "published-analytical",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the published four-valued disjunction (CRML/ETL): Undefined is neutral, then the greatest of Violated < Undecided < Satisfied",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nu = 0, 1, 2, 3",
            evidence = "report sec 3.1; 4 tests in Testing.LogicalBlocks.PropertyOr")})}));
end PropertyOr;
