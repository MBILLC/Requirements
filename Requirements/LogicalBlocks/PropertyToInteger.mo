within Requirements.LogicalBlocks;
block PropertyToInteger
  "Convert Property (Violated, Undecided, Satisfied, Undefined) to Integer (1,2,3,4)"
  import Requirements.Types.Property;
  extends Interfaces.PartialConversion;
  Requirements.Interfaces.PropertyInput u "Property input signal"
    annotation (Placement(transformation(extent={{-90,-20},{-50,20}})));
    Modelica.Blocks.Interfaces.IntegerOutput y
    "Integer output signal (values 1,2,3,4)"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));
equation
  y = Integer(u);
  annotation (defaultComponentName="PtoI1",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}},
        grid={1,1}),     graphics={Text(
          extent={{-48,48},{0,-0}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          fontSize=10,
          textString="P"), Text(
          extent={{0,0},{48,-48}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          fontSize=10,
          textString="I")}), Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1})),
    Documentation(info="<html>
<p>
The Property input u is converted to an Integer output y according to the following table:
</p>

<blockquote>
<p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Property u = </th>
    <th>Integer y =</th></tr>

<tr><td align=\"center\">Violated</td>
    <td align=\"center\">1</td> </tr>

<tr><td align=\"center\">Undecided</td>
    <td align=\"center\">2</td> </tr>

<tr><td align=\"center\">Satisfied</td>
    <td align=\"center\">3</td> </tr>

<tr><td align=\"center\">Undefined</td>
    <td align=\"center\">4</td> </tr>
</table>
</p></blockquote>

<p>
The output is the ordinal number <code>Integer(u)</code> of the enumeration value, which is, for example,
convenient to plot a Property signal. The inverse conversion is
<a href=\"modelica://Requirements.LogicalBlocks.IntegerToProperty\">IntegerToProperty</a>;
the function version is <a href=\"modelica://Requirements.LogicalFunctions.PropertyToInteger\">LogicalFunctions.PropertyToInteger</a>.
</p>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.Conversions\">Conversions</a>.
</p>
</html>"));
end PropertyToInteger;
