within Requirements.LogicalBlocks;
block WithinBand
  "Output y is true if input u is within a lower and upper threshold"
  parameter Real u_max = 1 "Upper threshold";
  parameter Real u_min = -u_max "Lower threshold";

  Modelica.Blocks.Interfaces.RealInput u "Connector of Real input signal"
    annotation (Placement(transformation(extent={{-240,-20},{-200,20}},
          rotation=0), iconTransformation(extent={{-240,-20},{-200,20}})));
  Modelica.Blocks.Interfaces.BooleanOutput y
    "Connector of Boolean output signal" annotation (Placement(transformation(
          extent={{200,-10},{220,10}}, rotation=0), iconTransformation(extent={{
            200,-10},{220,10}})));

equation
  assert(u_min <= u_max, "u_min <= u_max required");
  y = u >= u_min and u <= u_max;

  annotation (defaultComponentName="band1",Icon(coordinateSystem(preserveAspectRatio=false,extent={{-200,
            -100},{200,100}}),
                         graphics={
        Rectangle(
          extent={{-200,102},{200,-100}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
                                   Line(
          points={{-178,-31},{-158,-44},{-178,-57}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-178,-67},{-158,-54}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5),          Line(
          points={{-160,65},{-180,52},{-160,39}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-180,42},{-160,29}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5),
        Rectangle(
          extent={{-140,90},{190,5}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{-140,-5},{190,-90}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-200,110},{200,150}},
          lineColor={175,175,175},
          textString="%name"),
        Text(
          extent={{-140,90},{190,5}},
          lineColor={0,0,0},
          fontSize=8,
          textString="%u_max"),
        Text(
          extent={{-140,-90},{190,-5}},
          lineColor={0,0,0},
          fontSize=8,
          textString="%u_min")}),           Documentation(info="<html>
<p>
The output y is <b>true</b> if the Real input u is greater or equal u_min
and less or equal u_max. Otherwise the output is <b>false</b>:
</p>
<pre>
   y = u &ge; u_min <b>and</b> u &le; u_max
</pre>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.ThresholdComparisons\">ThresholdComparisons</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "cdefd4f203af8ac52f34d1f29fa1eb04762e05dafd3a80737308db0aa6706dab",
      effects = {
        __CMP_Effect(id = "logical-within-band.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-within-band.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: u_min <= u <= u_max on steps inside, at and outside the limits",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: u_min = -2, -1.5; u_max = 1, 2",
            evidence = "report sec 3.7; 2 tests in Testing.LogicalBlocks.WithinBand")})}));
end WithinBand;
