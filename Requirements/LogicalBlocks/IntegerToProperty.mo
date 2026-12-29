within Requirements.LogicalBlocks;
block IntegerToProperty
  "Convert Integer (1,2,3,4) to Property (Violated, Undecided, Satisfied, Undefined)"
  import Requirements.Types.Property;
  extends Interfaces.PartialConversion;
  Modelica.Blocks.Interfaces.IntegerInput u
    "Integer input signal (with only values 1,2,3,4)"
    annotation (Placement(transformation(extent={{-90,-20},{-50,20}})));
  Requirements.Interfaces.PropertyOutput y "Property output signal"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));
equation
  assert(u>=1 and u<=4, "Integer input u (=" + String(u) + ") cannot be converted to Property output (u = 1, 2, 3 or 4 required)");
  y = if u == 4 then Property.Undefined else (if u == 3 then Property.Satisfied else
      (if u == 2 then Property.Undecided else Property.Violated));
  annotation (defaultComponentName="ItoP1",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}},
        grid={1,1}),     graphics={Text(
          extent={{-48,48},{0,-0}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          fontSize=10,
          textString="I"), Text(
          extent={{0,0},{48,-48}},
          lineColor={0,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          fontSize=10,
          textString="P")}), Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1})),
    Documentation(info="<html>
<p>
The Integer input u is converted to a Property output y according to the following table:
</p>

<blockquote>
<p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Integer u = </th>
    <th>Property y =</th></tr>

<tr><td align=\"center\">1</td>
    <td align=\"center\">Violated</td> </tr>

<tr><td align=\"center\">2</td>
    <td align=\"center\">Undecided</td> </tr>

<tr><td align=\"center\">3</td>
    <td align=\"center\">Satisfied</td> </tr>

<tr><td align=\"center\">4</td>
    <td align=\"center\">Undefined</td> </tr>
</table>
</p></blockquote>

<p>
An assert is triggered if the input is not 1, 2, 3 or 4.
The inverse conversion is <a href=\"modelica://Requirements.LogicalBlocks.PropertyToInteger\">PropertyToInteger</a>;
the function version is <a href=\"modelica://Requirements.LogicalFunctions.IntegerToProperty\">LogicalFunctions.IntegerToProperty</a>.
</p>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.Conversions\">Conversions</a>.
</p>
</html>"));
end IntegerToProperty;
