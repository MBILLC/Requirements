within Requirements.ChecksInFixedWindow;
block MaxRisingFrequency
  "In every true condition phase, the frequency of the check rising edges is limited"
  extends Requirements.Interfaces.PartialCheck;
  import Requirements.Types.Property;

  parameter SI.Frequency freqHzMax(min=0.0)
    "Maximum frequency of rising edges in true condition phase";
  Modelica.Blocks.Interfaces.RealOutput freqHz(final quantity="Frequency",final unit="Hz")
    "Check rising edge frequency in true condition phase, otherwise zero"
    annotation (Placement(transformation(extent={{200,-70},{220,-50}})));

protected
  constant Real eps = 100*Modelica.Constants.eps
    "Small number to guard against division of zero";
  discrete SI.Time timeOfLastRising
    "Time instance of last rising edge";
  discrete SI.Time T
    "Duration between actual time and last rising";
  Boolean computeFrequency
    "= true, if frequency can be computed at the next rising";

initial equation
  pre(check) = false;
  computeFrequency = false;
  timeOfLastRising = time;
  T = 0;
  freqHz = 0;
  y = if condition then Property.Satisfied else Property.Undefined;

equation
  when condition then
     // Start of true condition phase
     computeFrequency = edge(check);
     timeOfLastRising = time;
     T = 0;
     freqHz = 0;
     y = Property.Satisfied;

  elsewhen condition and check then
     // Check rising edge in a true-condition phase
     computeFrequency = true;
     timeOfLastRising = time;
     T = time - pre(timeOfLastRising);
     freqHz = if pre(computeFrequency) and T >= eps then 1/T else 0.0;
     y = if freqHz <= freqHzMax then Property.Satisfied else Property.Violated;

  elsewhen not condition then
     // True condition phase is left
     computeFrequency = false;
     timeOfLastRising = time;
     T = 0;
     freqHz = 0;
     y = Property.Undefined;
  end when;
  robustness = freqHzMax - freqHz;

  annotation (defaultComponentName="maxFrequency1",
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
          textString="%freqHzMax Hz"),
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
        Line(
          points={{-166,70},{-132,70},{-132,88},{-86,88},{-86,70},{-42,70},{-42,88},{10,
              88}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-132,94},{-132,70}},
          color={255,0,0},
          smooth=Smooth.None),
        Line(
          points={{-42,94},{-42,70}},
          color={255,0,0},
          smooth=Smooth.None)}), Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>MaxRisingFrequency</b>(condition=..., check=..., freqHzMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the frequency of the rising edges of Boolean input <b>check</b> 
is limited by <b>freqHzMax</b>. Therefore, in every true condition phase the
constraint shall hold:
</p>

<blockquote><pre>
1/T &le; freqHzMax
</pre></blockquote>

<p>
where T is the time duration between two rising edges of check.
The frequency 1/T is also provided as additional output
signal <b>freqHz</b>. Once the frequency cannot be computed
(outside of the true condition phase, or before the second
rising edge of check in a true condition phase), it is set to freqHz = 0.
If the frequency is not larger as freqHzMax, property output
<b>y</b> is set to Satisfied. If the limit is violated,
y = Violated. While condition is false, y = Undefined (not applicable).
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MaxRisingFrequency\">example</a>
where the check signal has first a frequency of 2 Hz, then of 4 Hz, and then again of 2 Hz and the maximum allowed frequency is 3 Hz: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRisingFrequency1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRisingFrequency2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>freqHzMax - freqHz</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"));
end MaxRisingFrequency;
