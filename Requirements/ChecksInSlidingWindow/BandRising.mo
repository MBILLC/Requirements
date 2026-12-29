within Requirements.ChecksInSlidingWindow;
block BandRising
  "In every sliding time window, a minimum number of check rising edges must occur and the number of check rising edges is bounded"

  import Requirements.Types.Property;
  import Requirements.Internal.SlidingWindow;
  extends Interfaces.PartialCheckInSlidingWindowWithPropertyOutput;

   parameter Integer nRisingMin(min=0)=1
    "Minimum number of check rising edges in a sliding time window";
   parameter Integer nRisingMax(min=0)=2
    "Maximum number of check rising edges in a sliding time window";

  Modelica.Blocks.Interfaces.IntegerOutput nRising
    "Number of check rising edges in the sliding time window"
   annotation (Placement(transformation(extent={{200,-70},{220,-50}})));

protected
  SlidingWindow.Buffer buffer "Buffer for sliding window";
  discrete SI.Time t_first "Instant at which the first sliding time window is complete (start time + window)";
  discrete SI.Time t_next
    "Next time instant where a rising edge of check is leaving the sliding time window";
  Boolean first "= true, until the first sliding time window is complete (verdict Undecided instead of Violated)";
  Boolean checkRising "= true at a rising edge of check";

initial equation
  buffer = if check then SlidingWindow.push(SlidingWindow.init(window,time), time) else
              SlidingWindow.init(window,time);
  t_next = if check then time + window else time - 1.0;
  nRising = if check then 1 else 0;
  y = if nRising >= nRisingMin and nRising <= nRisingMax  then
         Property.Satisfied else Property.Undecided;
  first = true;
  pre(check) = check;

equation
  assert(nRisingMin <= nRisingMax, "nRisingMin > nRisingMax");

  when initial() then
     t_first = time + window;
  end when;

  when time >= t_first then
     first = false;
  end when;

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
     t_next := SlidingWindow.nextLeaving(buffer, time);
     y := if nRising >= nRisingMin and nRising <= nRisingMax then Property.Satisfied else
         (if first and nRising <= nRisingMax then Property.Undecided else Property.Violated);
  end when;
equation
  robustness = min(nRising - nRisingMin, nRisingMax - nRising);

  annotation(defaultComponentName="bandRising1", Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>BandRising</b>(check=..., window=..., nRisingMin=1, nRisingMax=2).y;
</p></blockquote>

<h4>Description</h4>

<p>
In any (sliding) time window of length <b>window</b>, the number
or rising edges of the Boolean input <b>check</b> (= nRising)
must be &ge; parameter <b>nRisingMin</b> and &le; parameter <b>nRisingMax</b>.
Whenever this property is fulfilled, Property output y = Satisfied.
If this property is not fulfilled at the end of a sliding time window,
Property output y = Violated (exception: before the end of the first time window,
y = Undecided provided nRising &le; nRisingMax):
</p>

<blockquote><pre>
y =  if nRising &ge; nRisingMin and nRising &le; nRisingMax then Satisfied else
    (if first and nRising &le; nRisingMax then Undecided else Violated);
</pre></blockquote>


<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>


<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.BandRising\">example</a> calling the block as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>min(nRising - nRisingMin, nRisingMax - nRising)</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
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
          textString="%nRisingMin ... %nRisingMax"),
        Text(
          extent={{-180,90},{0,65}},
          lineColor={95,95,95},
          textString="#edges")}));
end BandRising;
