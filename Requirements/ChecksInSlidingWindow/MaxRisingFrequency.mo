within Requirements.ChecksInSlidingWindow;
block MaxRisingFrequency
  "In every sliding time window, the mean frequency of the check rising edges is limited"
  import Requirements.Internal.SlidingWindow;
  extends Interfaces.PartialCheckInSlidingWindowWithBooleanOutput;

  parameter SI.Frequency freqHzMeanMax(min=0.0)
    "Maximum allowed mean frequency of rising edges in sliding time window";
  Modelica.Blocks.Interfaces.RealOutput freqHzMean(final quantity="Frequency",final unit="Hz")
    "Mean frequency of the rising edges in sliding time window"
    annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
protected
  function meanFrequency "Return mean frequency"
     input Integer nRising "Number of rising edges in the last window";
    input SI.Time window "Length of sliding time window";
    output SI.Frequency freqHzMean
      "Mean frequency in sliding time window";
  algorithm
     freqHzMean :=if nRising > 1 then 1/(window/(nRising - 1)) else 0;
  end meanFrequency;

  SlidingWindow.Buffer buffer "Buffer for sliding window";
  constant Real eps = 100*Modelica.Constants.eps
    "Small number to guard against division of zero";
  SI.Time t_next
    "Next time instant where a rising edge of check is leaving the sliding time window";
  Integer nRising "Number of rising edges of check in the sliding time window";
  Boolean checkRising "= true at a rising edge of check";

initial equation
  pre(check) = check;
  nRising = 0;
  buffer = SlidingWindow.init(window,time);
  freqHzMean = 0;
  t_next = time - window;
  y = true;

equation
  checkRising = edge(check);
algorithm
  when {checkRising, time >= pre(t_next)} then
     buffer := if checkRising then
        SlidingWindow.push(
          Requirements.Internal.SlidingWindow.Buffer(
            T=pre(buffer.T),
            t0=pre(buffer.t0),
            t=pre(buffer.t),
            b=pre(buffer.b),
            first=pre(buffer.first),
            last=pre(buffer.last),
            nElem=pre(buffer.nElem)),
          time)
      else
        SlidingWindow.removeOldest(
          Requirements.Internal.SlidingWindow.Buffer(
            T=pre(buffer.T),
            t0=pre(buffer.t0),
            t=pre(buffer.t),
            b=pre(buffer.b),
            first=pre(buffer.first),
            last=pre(buffer.last),
            nElem=pre(buffer.nElem)),
          time);
     nRising := SlidingWindow.numberOfValues(buffer);
     freqHzMean := meanFrequency(nRising, window);
     t_next := SlidingWindow.nextLeaving(buffer, time);
     y := freqHzMean <= freqHzMeanMax;
  end when;
equation
  robustness = freqHzMeanMax - freqHzMean;


annotation (defaultComponentName="maxRisingFrequency1",Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
freqLimited = <b>MaxRisingFrequency</b>(check=..., window=..., freqHzMeanMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In any (sliding) time window of length <b>window</b>,
the mean frequency of the rising edges of Boolean input <b>check</b>
is limited by <b>freqHzMeanMax</b>. Therefore, in any sliding window the
following constraint shall hold:
</p>

<blockquote><pre>
if nRising > 1 then
  freqHzMean = 1/(window/(nRising-1));
else
  freqHzMean = 0
end if;

freqHzMean &le; freqHzMax
</pre></blockquote>

<p>
where nRising is the number of rising edges of check in the last time window
of length window. The mean frequency over the sliding time window
is also provided as additional output
signal <b>freqHzMean</b>.
If the mean frequency is not larger as freqHzMeanMax, output
<b>y</b> is set to true, otherwise to y = false.
</p>


<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxRisingFrequency\">example</a> calling the block as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxRisingFrequency1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxRisingFrequency2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>freqHzMeanMax - freqHzMean</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
Before the end of the first window the margin is provisional; a consumer takes the worst value over the decided points only. The sliding buffer holds 20 elements, so a margin over a busier window is approximate, as the property is.</p>
</html>"),   Icon(graphics={
        Text(
          extent={{-180,45},{0,15}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%freqHzMeanMax Hz"),
        Line(
          points={{-184,72},{-150,72},{-150,90},{-104,90},{-104,72},{-60,72},{-60,
              90},{-8,90}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-60,96},{-60,72}},
          color={255,0,0},
          smooth=Smooth.None),
        Line(
          points={{-150,96},{-150,72}},
          color={255,0,0},
          smooth=Smooth.None)}),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "cc48496190bf51705a0022c2655bb5d2dd4ccfe9344a2eb76bd44184f12cccad",
      effects = {
        __CMP_Effect(id = "sliding-max-rising-frequency.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-rising-frequency.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: (n - 1)/window with n the number of rising edges in (t - window, t], 0 for n < 2",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: window = 4; freqHzMeanMax = 0.4, 0.5; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 6 tests in Testing.ChecksInSlidingWindow.MaxRisingFrequency")}),
        __CMP_Effect(id = "sliding-max-rising-frequency.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-rising-frequency.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: (n - 1)/window with n the number of rising edges in (t - window, t], 0 for n < 2",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: window = 4; freqHzMeanMax = 0.4, 0.5; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.3; 5 tests in Testing.ChecksInSlidingWindow.MaxRisingFrequency"),
          __CMP_Claim(id = "sliding-max-rising-frequency.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.3; Testing.ChecksInSlidingWindow.MaxRisingFrequency.NoMargin")}),
        __CMP_Effect(id = "sliding-max-rising-frequency.freq-hz-mean", provides = {"freqHzMean"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-rising-frequency.freq-hz-mean/definition",
            referent = "closed-form",
            statement = "The output freqHzMean equals the value computed outside the library from the definition, at every check instant. Definition: (n - 1)/window with n the number of rising edges in (t - window, t], 0 for n < 2",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: window = 4; freqHzMeanMax = 0.4, 0.5; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 6 tests in Testing.ChecksInSlidingWindow.MaxRisingFrequency")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "the ring buffer holds 20 changes: with more changes in one window the result covers only the newest ones"}));
end MaxRisingFrequency;
