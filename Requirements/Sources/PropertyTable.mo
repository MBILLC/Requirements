within Requirements.Sources;
block PropertyTable
  "Output y is a Property signal computed by constant interpolation in a table matrix with [time, property] values"
  parameter Real table[:, 2]=fill(
        0,
        0,
        2)
    "Table matrix (first column time; second column y as Integer: =1 (Violated), =2 (Undecided), =3 (Satisfied), =4 (Undefined))";

  Requirements.Interfaces.PropertyOutput y
    "Constantly interpolated table value"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Sources.IntegerTable integerTable(table=table)
    "Table of Integer property values, held constant between the time points"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  LogicalBlocks.IntegerToProperty ItoP "Transform Integer to Property"
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
equation
  connect(integerTable.y, ItoP.u) annotation (Line(
      points={{11,0},{23,0}},
      color={255,127,0},
      smooth=Smooth.None));
  connect(ItoP.y, y) annotation (Line(
      points={{36,0},{110,0}},
      color={255,0,128},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics),
                               Icon(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}), graphics={
                                           Rectangle(
            extent={{-100,-100},{100,100}},
            lineColor={255,0,128},
            fillColor={255,255,255},
            fillPattern=FillPattern.Solid), Text(
            extent={{-150,150},{150,110}},
            textString="%name",
            lineColor={0,0,255}),
        Line(points={{-80,64},{-80,-84}}, color={192,192,192}),
        Polygon(
          points={{-80,86},{-88,64},{-72,64},{-80,86}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,-74},{82,-74}}, color={192,192,192}),
        Polygon(
          points={{90,-74},{68,-66},{68,-82},{90,-74}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-46,68},{4,-52}},
          lineColor={255,255,255},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-46,-52},{-46,68},{54,68},{54,-52},{-46,-52},{-46,-22},{54,
              -22},{54,8},{-46,8},{-46,38},{54,38},{54,68},{4,68},{4,-53}},
            color={0,0,0})}),
  Documentation(info="<html>
<p>
Output <code>y</code> is a time-varying <a href=\"modelica://Requirements.Types.Property\">Property</a>
signal defined by the matrix parameter <b>table</b>: the first column holds the time points (strictly
increasing), the second column the value of the property from that time point on, as Integer:
1 = Violated, 2 = Undecided, 3 = Satisfied, 4 = Undefined. For example
<code>table = [0,1; 3,2; 6,3]</code> gives Violated until 3 s, Undecided until 6 s and Satisfied afterwards.
</p>
<p>
The table is evaluated by <a href=\"modelica://Modelica.Blocks.Sources.IntegerTable\">Modelica.Blocks.Sources.IntegerTable</a>
(constant between the time points, the first and last value held outside the table range, with its
default settings), and its Integer output is converted to a Property by
<a href=\"modelica://Requirements.LogicalBlocks.IntegerToProperty\">LogicalBlocks.IntegerToProperty</a>, which
asserts that every value is 1, 2, 3 or 4. The default table is empty, so <code>table</code> must be set
(IntegerTable asserts that table values are provided).
</p>
<p>
The block generates property signals for testing logical blocks and requirements, for example in
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyNot\">Examples.Elementary.LogicalBlocks.PropertyNot</a>,
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyAnd\">PropertyAnd</a> and
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyOr\">PropertyOr</a>. A constant
property is generated with <a href=\"modelica://Requirements.Sources.PropertyConstant\">PropertyConstant</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "609e241276ceb28521f835ee7ddd4f4626d7580ea1250dc4db2b1cf86d704d26",
      effects = {
        __CMP_Effect(id = "source-property-table.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "source-property-table.output/definition",
            referent = "closed-form",
            statement = "The output y equals the given constant, expression or table at every check instant",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: y = one value or expression of time",
            evidence = "report sec 3.7; Testing.Sources.ConstantsAndTables.Constants")})}));
end PropertyTable;
