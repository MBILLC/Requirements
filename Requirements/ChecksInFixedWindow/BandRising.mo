within Requirements.ChecksInFixedWindow;
block BandRising
  "In every true condition phase, a minimum number of check rising edges must occur and the number of check rising edges is bounded"
  extends Requirements.Interfaces.PartialCheck;
  import Requirements.Types.Property;

  parameter Integer nRisingMin(min=0)=1
    "Minimum number of check rising edges";
  parameter Integer nRisingMax(min=0)=2
    "Maximum number of check rising edges";
  Modelica.Blocks.Interfaces.IntegerOutput countRising
    "Number of check rising edges in the current (or last) true condition phase"
    annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
initial equation
  countRising = 0;
  y = if not condition then Property.Undefined elseif nRisingMin==0 and nRisingMax>=0 then Property.Satisfied else Property.Undecided;
equation
  assert(nRisingMin <= nRisingMax, "nRisingMin > nRisingMax");
  when condition then
     countRising = if edge(check) then 1 else 0;
     y = if countRising >= nRisingMin and countRising <= nRisingMax then Property.Satisfied elseif countRising > nRisingMax then Property.Violated else Property.Undecided;
  elsewhen condition and check then
     countRising = pre(countRising) + 1;
     y = if countRising >= nRisingMin and countRising <= nRisingMax then Property.Satisfied elseif countRising > nRisingMax then Property.Violated else Property.Undecided;
  elsewhen not condition then
     countRising = pre(countRising);
     y = if countRising >= nRisingMin and countRising <= nRisingMax then Property.Satisfied else Property.Violated;
  end when;
  robustness = min(countRising - nRisingMin, nRisingMax - countRising);

  annotation (defaultComponentName="minRising1",
       Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{
            200,100}}),  graphics={
        Rectangle(
          extent={{-160,60},{-75,10}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-160,45},{-75,20}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%nRisingMin"),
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
          extent={{-162,90},{18,65}},
          lineColor={95,95,95},
          textString="<= #edges <="),
        Rectangle(
          extent={{-66,60},{19,10}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Text(
          extent={{-65,45},{20,20}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%nRisingMax")}),
                                  Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>BandRising</b>(condition=..., check=..., nRisingMin=1, nRisingMax=2).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
a minimum number of <b>nRisingMin</b> edges of the Boolean input <b>check</b> 
must occur and a maximum number of <b>nRisingMax</b> edges is allowed. The default for nRisingMin=1 (so at least one rising edge), whereas
the default for nRisingMax=2 (so at most two rising edges). If condition = true and
nRisingMin = 0, then Property output <b>y</b> is initialized to Satisfied, to Undecided if condition = true and
nRisingMin &gt; 0, and to Undefined (not applicable) if condition = false.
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
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.BandRising\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>min(countRising - nRisingMin, nRisingMax - countRising)</code> with output <b>countRising</b> the number of rising edges of the phase so far</em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{
            200,100}}), graphics),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "711526187f771634d696cc44872d1110ac75597e5c41cb8974c552ad34d748c7",
      effects = {
        __CMP_Effect(id = "fixed-band-rising.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-band-rising.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nRisingMin = 0, 1, 2; nRisingMax = 0, 2, 3; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 14 tests in Testing.ChecksInFixedWindow.BandRising")}),
        __CMP_Effect(id = "fixed-band-rising.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-band-rising.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: nRisingMin = 0, 1, 2; nRisingMax = 0, 2, 3; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 13 tests in Testing.ChecksInFixedWindow.BandRising"),
          __CMP_Claim(id = "fixed-band-rising.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.BandRising.NoMargin")}),
        __CMP_Effect(id = "fixed-band-rising.count-rising", provides = {"countRising"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-band-rising.count-rising/definition",
            referent = "closed-form",
            statement = "The output countRising equals the value computed outside the library from the definition, at every check instant. Definition: the number of rising edges in the phase: one at its first instant counts, one at the instant of its end does not",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: nRisingMin = 0, 1, 2; nRisingMax = 0, 2, 3; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 14 tests in Testing.ChecksInFixedWindow.BandRising")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end BandRising;
