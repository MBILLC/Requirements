within Requirements.TimeLocators;
block Until "Output is true, until first rising edge of input"
  input Boolean u "Boolean input" annotation(Dialog);
  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true, after first rising edge of u"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));

initial equation
  y = not u;
equation
  when u then
    y = false;
  end when;

  annotation (defaultComponentName="until1",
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
          textString="until",
          horizontalAlignment=TextAlignment.Left),
        Text(
          extent={{-190,0},{190,-30}},
          lineColor={0,0,0},
          textString="%u"),
        Line(
          points={{54,21},{91,21},{91,39},{101,39},{101,21},{138,21}},
          color={95,95,95},
          smooth=Smooth.None),
        Line(
          points={{52,40},{93,40},{93,24},{137,24}},
          color={255,0,0},
          smooth=Smooth.None)}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
condition = <b>Until</b>(u=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Until the first rising edge of Boolean input u, output y = true. Afterwards, y = false.
If input u = true at initialization, y = false always.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.Until\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Until1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Until2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "35f0f4d8d4b9982da494c623cad3bb667494ca984da09038a0da9b4a290ea918",
      effects = {
        __CMP_Effect(id = "locator-until.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "locator-until.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: true up to the first instant at which u has been true",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.7; 2 tests in Testing.TimeLocators.Until")})}));
end Until;
