within Requirements.TimeLocators;
block AfterUntil
  "Output is true, after rising edge of input 1 until the rising edge of input 2"
  input Boolean u1 "Boolean input 1" annotation (Dialog);
  input Boolean u2 "Boolean input 2" annotation (Dialog);

  Modelica.Blocks.Interfaces.BooleanOutput y
    "= true, after rising edge of u1 until rising edge of u2"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
initial equation
  y = u1;
equation
  when u1 then
    assert(not edge(u2), "AfterUntil: u1 and u2 have a rising edge at the same instant, so the output is not defined.\n"
      + "Pass the signal that shall act last through pre(), for example with Modelica.Blocks.Logical.Pre.");
    y = true;
  elsewhen u2 then
    y = false;
  end when;
   annotation (defaultComponentName="afterUntil1",
      Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics),
                      Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics={
        Rectangle(
          extent={{-200,100},{200,-100}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-190,60},{190,5}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{-190,-30},{190,-90}},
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
          extent={{-190,45},{190,15}},
          lineColor={0,0,0},
          textString="%u1"),
        Text(
          extent={{-190,90},{20,65}},
          lineColor={95,95,95},
          textString="after (flat)",
          horizontalAlignment=TextAlignment.Left),
        Text(
          extent={{-190,-5},{20,-30}},
          lineColor={95,95,95},
          horizontalAlignment=TextAlignment.Left,
          textString="until"),
        Text(
          extent={{-190,-45},{190,-75}},
          lineColor={0,0,0},
          textString="%u2")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
condition = <b>AfterUntil</b>(u1=...,u2=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
At a rising edge of Boolean input u1, output y = true until the Boolean input u2 has a rising edge.
If input u1 = true at initialization, y = true.
</p>

<p>
The inputs must not have a rising edge at the same instant: the output is not defined then, and the simulation stops with an error.
If this can occur in a model, pass the signal that shall act last through <code>pre()</code>, for example with
<a href=\"modelica://Modelica.Blocks.Logical.Pre\">Modelica.Blocks.Logical.Pre</a>. The two edges then come one after the other at the same
instant, without a delay in time: with <code>u2</code> passed through <code>pre()</code> the output ends as false, with <code>u1</code> as true.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.AfterUntil\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterUntil1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterUntil2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "84cb81a0ef60e02b130edcff6111f87be553ed1f236253639cf6e6f4799a42df",
      effects = {
        __CMP_Effect(id = "locator-after-until.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "locator-after-until.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: true when the last rising edge of u1 is later than the last one of u2. Rising edges at the same instant are refused: refusal case AfterUntil_SameInstant",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: u2 = last.y; u1 = last.y",
            evidence = "report sec 3.7; 5 tests in Testing.TimeLocators.AfterUntil")})},
      limitations = {"both inputs must not rise at the same instant: the simulation stops with an error (refusal case AfterUntil_SameInstant)"}));
end AfterUntil;
