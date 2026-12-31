within Requirements.ChecksInFixedWindow;
block FixedRising
  "In every true condition phase, a defined number of check rising edges must occur"
  extends Requirements.Interfaces.PartialCheck;
  import Requirements.Types.Property;

  parameter Integer nRising(min=0)=1 "Number of required check rising edges";
  Modelica.Blocks.Interfaces.IntegerOutput countRising
    "Number of check rising edges in the current (or last) true condition phase"
    annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
initial equation
  countRising = 0;
  y = if not condition then Property.Undefined elseif nRising == 0 then Property.Satisfied else Property.Undecided;
equation
  when condition then
     countRising = if edge(check) then 1 else 0;
     y = if countRising == nRising then Property.Satisfied else
         (if countRising < nRising then Property.Undecided else Property.Violated);
  elsewhen condition and check then
     countRising = pre(countRising) + 1;
     y = if countRising == nRising then Property.Satisfied else
         (if countRising < nRising then Property.Undecided else Property.Violated);
  elsewhen not condition then
     countRising = pre(countRising);
     y = if countRising == nRising then Property.Satisfied else Property.Violated;
  end when;
  robustness = -abs(countRising - nRising);

  annotation (defaultComponentName="fixedRising1",
       Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},
            {200,100}}), graphics={
        Rectangle(
          extent={{-160,60},{20,10}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-160,45},{20,15}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%nRising"),
        Line(
          points={{-168,18},{-168,18},{-168,64},{26,64},{26,22},{26,22}},
          color={255,0,0},
          smooth=Smooth.None),
        Line(
          points={{-192,18},{-168,18}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{26,22},{50,22}},
          color={0,0,0},
          smooth=Smooth.None),
        Text(
          extent={{-160,90},{20,65}},
          lineColor={95,95,95},
          textString="#edges ==")}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>FixedRising</b>(condition=..., check=..., nRising=1).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
a number of <b>nRising</b> edges of the Boolean input <b>check</b> 
must occur. The default for nRising=1 (so exactly one rising edge).
Property output <b>y</b> is initialized to Undefined (not applicable) if condition=false, and to Undecided if condition=true.
When condition becomes true (so entering a duration), property output y = Undecided,
as long as the number of rising edges &lt; nRising. If condition is true and
the number of rising edges == nRising, output y = Satisfied. If 
the number of rising edges &gt; nRising or the number of rising
edges &ne; nRising at the end of a true condition phase, 
y = Violated.
</p>

<p>
A rising edge of <code>check</code> at the instant at which <code>condition</code> becomes true belongs to the phase and counts.
A <code>check</code> that is already true at that instant has no rising edge there.
A rising edge at the instant at which <code>condition</code> becomes false does not count: the phase is over.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.FixedRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/FixedRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/FixedRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>-abs(countRising - nRising)</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
The margin of an exact count is 0 when satisfied and negative otherwise: it carries the sign, not headroom.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "5fe0b6210885492fd6732da6dbe21844aa56374534c4a9adc9fcb11d6177265d",
      effects = {
        __CMP_Effect(id = "fixed-fixed-rising.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-fixed-rising.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nRising = 0, 2, 3; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 13 tests in Testing.ChecksInFixedWindow.FixedRising")}),
        __CMP_Effect(id = "fixed-fixed-rising.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-fixed-rising.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: nRising = 0, 2, 3; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 12 tests in Testing.ChecksInFixedWindow.FixedRising"),
          __CMP_Claim(id = "fixed-fixed-rising.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.FixedRising.NoMargin")}),
        __CMP_Effect(id = "fixed-fixed-rising.count-rising", provides = {"countRising"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-fixed-rising.count-rising/definition",
            referent = "closed-form",
            statement = "The output countRising equals the value computed outside the library from the definition, at every check instant. Definition: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nRising = 0, 2, 3; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 13 tests in Testing.ChecksInFixedWindow.FixedRising")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end FixedRising;
