within Requirements.LogicalBlocks;
block PropertyNot "4-valued logic 'not' of Property input u: y = not4(u)"
  import Requirements.Types.Property;

  Requirements.Interfaces.PropertyInput u "Property input signal" annotation (Placement(transformation(extent={{-90,-20},{-50,20}})));

  Requirements.Interfaces.PropertyOutput y
    "Property output signal y = not u"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));
equation
  y = Requirements.LogicalFunctions.not4(u);

  annotation (defaultComponentName="not1", Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics={
        Rectangle(
          extent={{-50,50},{50,-50}},
          lineColor={0,0,0},
          lineThickness=5,
          fillColor={255,170,213},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised), Text(
          extent={{-150,100},{150,60}},
          lineColor={175,175,175},
          textString="%name"),                           Text(
          extent={{-50,15},{50,-15}},
          lineColor={0,0,0},
          textString="not")}),
        Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1})),
    Documentation(info="<html>
<p>
Property output y is the 4-valued logic <b>not</b> of the property input u:
</p>

<blockquote><pre>
y = <b>not</b> u
</pre></blockquote>

<p>
The \"not\" of a property value u is the four-valued
<a href=\"modelica://Requirements.LogicalFunctions.not4\">not4</a>, defined according to the following table
(Undecided and Undefined are fixed: a property that is not decided, or not applicable, stays so under negation):
</p>

<blockquote>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\"> u </td>
    <td valign=\"top\"><b>not</b> u</td></tr>

<tr><td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\">Satisfied </td></tr>

<tr><td valign=\"top\"><b>Undecided</b> </td>
    <td valign=\"top\">Undecided</td></tr>

<tr><td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\">Violated</td></tr>

<tr><td valign=\"top\"><b>Undefined</b></td>
    <td valign=\"top\">Undefined</td></tr>
</table>
</blockquote>

<p>
Violated, Undecided, Satisfied and Undefined are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyNot\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyNot1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyNot2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "a2e6333a43b28e509a936c06c36bffb97cd91a9fd938266f9fd979db022d91b5",
      effects = {
        __CMP_Effect(id = "logical-property-not.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-property-not.verdict/definition",
            referent = "published-analytical",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the published table; Undecided and Undefined are fixed points",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.1; Testing.LogicalBlocks.PropertyNot.Base")})}));
end PropertyNot;
