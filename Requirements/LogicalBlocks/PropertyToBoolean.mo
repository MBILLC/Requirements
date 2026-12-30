within Requirements.LogicalBlocks;
block PropertyToBoolean
  "Convert  Property (Violated, Undecided, Satisfied, Undefined) to Boolean (false, true)"
  import Requirements.Types.Property;
  parameter Boolean undecided=false "Boolean value of Property.Undecided"
                                          annotation(choices(checkBox=true));
  parameter Boolean undefined=false "Boolean value of Property.Undefined (not applicable)"
                                          annotation(choices(checkBox=true));
  Requirements.Interfaces.PropertyInput u "Property input signal"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
    Modelica.Blocks.Interfaces.BooleanOutput y "Boolean output signal"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  y = if u == Property.Satisfied then true else
     (if u == Property.Undecided then undecided else
     (if u == Property.Undefined then undefined else false));

  annotation (defaultComponentName="PtoB1",Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics), Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1}), graphics={
       Rectangle(
          extent={{-100,50},{100,-50}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-90,10},{90,-40}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-90,40},{90,15}},
          lineColor={95,95,95},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="undecided"),
        Text(
          extent={{-90,0},{90,-30}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="%undecided"),            Text(
          extent={{-150,60},{150,100}},
          lineColor={175,175,175},
          textString="%name")}),
    Documentation(info="<html>
<p>
The Property input u is converted to a Boolean output y according to the following table
(note, <b>undecided</b> and <b>undefined</b> are parameters that define, how a Property.Undecided
and a Property.Undefined value shall be mapped to a Boolean; both default to false):
</p>

<blockquote>
<p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Property u = </th>
    <th>Boolean y =</th></tr>

<tr><td align=\"center\">Violated</td>
    <td align=\"center\">false</td> </tr>

<tr><td align=\"center\">Undecided</td>
    <td align=\"center\">undecided</td> </tr>

<tr><td align=\"center\">Satisfied</td>
    <td align=\"center\">true</td> </tr>

<tr><td align=\"center\">Undefined</td>
    <td align=\"center\">undefined</td> </tr>
</table>
</p></blockquote>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.Conversions\">Conversions</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "29f03fec97cf144ce48a8983e78fabe1c718c77ecbd77055a8e2620d798d3066",
      effects = {
        __CMP_Effect(id = "logical-property-to-boolean.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-property-to-boolean.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: Satisfied is true, Violated is false, the other two are what the parameters say",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: undecided = true, false; undefined = true, false",
            evidence = "report sec 3.1; 3 tests in Testing.LogicalBlocks.PropertyToBoolean")})}));
end PropertyToBoolean;
