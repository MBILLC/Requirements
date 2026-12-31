within Requirements.SignalAnalysis;
block MovingAverage "Output is the continuous moving average of the input"
 extends Requirements.Interfaces.PartialTriggeredMovingWindow;
protected
  Real uFilt "Moving average of u over the window T";
initial equation
  uFilt = u;
equation
  der(uFilt) = (u - delay(u,T))/T;

  y = if active then uFilt else 0;

  annotation (defaultComponentName="movAv1",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),
                         graphics={      Line(points={{-74,80},{-74,8}},
          color={135,135,135}),Polygon(
          points={{-74,80},{-82,58},{-66,58},{-74,80}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Polygon(
          points={{80,16},{58,24},{58,8},{80,16}},
          lineColor={135,135,135},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),Line(points={{-82,16},{70,16}},
          color={135,135,135}),
        Polygon(
          points={{-9,16},{-9,73},{-3.5,70},{2,66},{6,63},{11,61},{14,60},{17,60},
              {20,61.5},{23,63.5},{24.5,65},{26,66.5},{28,67.5},{28,16},{-9,16}},
          lineColor={135,135,135},
          fillColor={255,255,255},
          fillPattern=FillPattern.Backward),
                                    Line(
          points={{-61,46},{-39,80},{-11,76},{15,56},{29,70},{55,76},{63,66},{63,
              64}},
          color={135,135,135},
          smooth=Smooth.Bezier),
        Text(
          extent={{28,60},{71,30}},
          lineColor={102,102,102},
          horizontalAlignment=TextAlignment.Right,
          textString="/ T"),
        Line(points={{28,92},{28,16}}, color={255,0,0})}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
u_filt = <b>MovingAverage</b>(u=..., active=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
Real output <b>y</b> is the moving average over the input <b>u</b> as long as 
Boolean input <b>active</b> is true. If active = true, the output is computed as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/SignalAnalysis/MovingAverageFormula.png\">
</blockquote></p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.MovingAverage\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/MovingAverage1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/MovingAverage2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "22b936ae19bf5054b380ad6910bce4b814e3da67cf872fe85087069c6082d5b9",
      effects = {
        __CMP_Effect(id = "signal-moving-average.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-moving-average.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the exact average of a piecewise constant u over the last 2 s, with u = u(0) before the start",
            tolerance = "1e-3 absolute, checked in every establishing test",
            domain = "as run: T = 2",
            evidence = "report sec 3.7; 2 tests in Testing.SignalAnalysis.MovingAverage")})}));
end MovingAverage;
