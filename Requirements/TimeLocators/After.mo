within Requirements.TimeLocators;
block After "Output is true, after first rising edge of input"
  input Boolean u "Boolean input" annotation(Dialog);
  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true, after first rising edge of u"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
initial equation
  y = u;
equation
  when u then
    y = true;
  end when;

  annotation (defaultComponentName="after1",
       Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1})), Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics={
        Rectangle(
          extent={{-200,50},{200,-50}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-190,15},{190,-40}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-200,100},{200,60}},
          lineColor={175,175,175},
          textString="%name"),
        Text(
          extent={{-190,40},{20,15}},
          lineColor={95,95,95},
          textString="after (flat)",
          horizontalAlignment=TextAlignment.Left),
        Text(
          extent={{-190,0},{190,-30}},
          lineColor={0,0,0},
          textString="%u"),
        Line(
          points={{44,21},{81,21},{81,39},{91,39},{91,21},{128,21}},
          color={95,95,95},
          smooth=Smooth.None),
        Line(
          points={{45,23},{77,23},{77,39},{126,39}},
          color={255,0,0},
          smooth=Smooth.None)}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
condition = <b>After</b>(u=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
At the first rising edge of Boolean input u, output y = true (and remains true).
If input u = true at initialization, y = true always.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.After\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/After1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/After2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "44b83274ef19a002dd7f3f4625abfa0d6d6555ac896eb753b4853ffa53e5182a",
      effects = {
        __CMP_Effect(id = "locator-after.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "locator-after.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: true from the first instant at which u has been true",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.7; 2 tests in Testing.TimeLocators.After")})}));
end After;
