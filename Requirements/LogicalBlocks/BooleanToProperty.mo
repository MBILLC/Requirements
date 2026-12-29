within Requirements.LogicalBlocks;
block BooleanToProperty
  "Convert Boolean (false,true) to Property (Violated, Satisfied)"
  import Requirements.Types.Property;
  extends Interfaces.PartialConversion;
  Modelica.Blocks.Interfaces.BooleanInput u "Boolean input signal"
    annotation (Placement(transformation(extent={{-90,-20},{-50,20}})));
  Requirements.Interfaces.PropertyOutput y "Property output signal"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));
equation
  y = if u then Property.Satisfied else Property.Violated;

  annotation (defaultComponentName="BtoP1",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}},
        grid={1,1}),     graphics={Text(
          extent={{-48,48},{0,-0}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="B",
          fontSize=10),    Text(
          extent={{0,0},{48,-48}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="P",
          fontSize=10)}),    Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics),
    Documentation(info="<html>
<p>
The Boolean input u is converted to a Property output y according to the following table:
</p>

<blockquote>
<p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Boolean u = </th>
    <th>Property y =</th></tr>

<tr><td align=\"center\">true</td>
    <td align=\"center\">Satisfied</td> </tr>

<tr><td align=\"center\">false</td>
    <td align=\"center\">Violated</td> </tr>
</table>
</p></blockquote>

<p>
The block never outputs Undecided or Undefined. It is the block version of function
<a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">LogicalFunctions.BooleanToProperty</a>
and is typically used to feed a Boolean condition (for example the output of a
<a href=\"modelica://Requirements.LogicalBlocks.GreaterThreshold\">threshold comparison</a>) into blocks
with a Property input, such as <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a>.
</p>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.Conversions\">Conversions</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "0272a277b28fc193b8d4b56e1fcc05bd0d2729df62c8c8ec89bcff219658aa9a",
      effects = {
        __CMP_Effect(id = "logical-boolean-to-property.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-boolean-to-property.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: false is Violated, true is Satisfied",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.1; Testing.LogicalBlocks.BooleanToProperty.Base")})}));
end BooleanToProperty;
