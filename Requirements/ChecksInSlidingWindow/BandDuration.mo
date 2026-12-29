within Requirements.ChecksInSlidingWindow;
block BandDuration
  "In every sliding time window, the longest time duration where check was permanently true must be within a given band"
  import Requirements.Types.Property;
  import Requirements.Internal.SlidingWindow;
  extends Interfaces.PartialCheckInSlidingWindowWithPropertyOutput;

  parameter SI.Time lowerLimit(min=Modelica.Constants.eps)
    "In sliding time window, maxDuration(check=true) >= lowerLimit required";
  parameter SI.Time upperLimit(min=Modelica.Constants.eps)
    "In sliding time window, maxDuration(check=true) <= upperLimit required";

  Modelica.Blocks.Interfaces.RealOutput maxDuration(final unit="s")
    "Longest time duration in the sliding time window where check was permanently true"
   annotation (Placement(transformation(extent={{200,-70},{220,-50}})));

protected
  SlidingWindow.Buffer buffer "Buffer for sliding window";
  discrete SI.Time t_first "Instant at which the first sliding time window is complete (start time + window)";
  Boolean first "= true, until the first sliding time window is complete (verdict Undecided instead of Violated)";

initial equation
  buffer = SlidingWindow.push(SlidingWindow.init(window,time), time, check);
  first = true;
  pre(check) = check;

equation
  assert(lowerLimit < upperLimit, "lowerLimit < upperLimit required");
  assert(upperLimit < window, "upperLimit < window required");

  when initial() then
     t_first = time + window;
  end when;

  when time >= t_first then
     first = false;
  end when;

algorithm
  when change(check) then
    buffer := SlidingWindow.push(
      Requirements.Internal.SlidingWindow.Buffer(
        T=pre(buffer.T),
        t0=pre(buffer.t0),
        t=pre(buffer.t),
        b=pre(buffer.b),
        first=pre(buffer.first),
        last=pre(buffer.last),
        nElem=pre(buffer.nElem)),
      time,
      check);
  end when;
equation

  maxDuration = SlidingWindow.maxDuration(buffer, time, check);
  y = if maxDuration >= lowerLimit and maxDuration <= upperLimit then Property.Satisfied else
      (if first and maxDuration <= upperLimit then Property.Undecided else Property.Violated);
  robustness = min(maxDuration - lowerLimit, upperLimit - maxDuration);


annotation (defaultComponentName="bandDuration1", Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>BandDuration</b>(check=..., window=..., lowerLimit=..., upperLimit=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In any (sliding) time window of length <b>window</b>, the longest
time duration where the Boolean input <b>check</b> was permanently true (= maxDuration)
must be &ge; parameter <b>lowerLimit</b> and &le; parameter <b>upperLimit</b>.
Whenever this property is fulfilled, Property output y = Satisfied.
If this property is not fulfilled at the end of a sliding time window,
y = Violated (exception: before the end of the first time window,
y = Undecided provided maxDuration &le; lowerLimit):
</p>

<blockquote><pre>
y =  if maxDuration &ge; lowerLimit and maxDuration &le; upperLimit then Satisfied else
    (if first and maxDuration &le; upperLimit then Undecided else Violated);
</pre></blockquote>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>


<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.BandDuration\">example</a> calling the block as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>min(maxDuration - lowerLimit, upperLimit - maxDuration)</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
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
          textString="%lowerLimit ... %upperLimit"),
        Text(
          extent={{-154,90},{26,65}},
          lineColor={95,95,95},
          textString=">= .... <= [s]"),
        Line(points={{-194,72},{-182,72},{-182,90},{-168,90},{-168,72},{-158,
              72}}, color={255,0,0})}),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "d9f5e36c8f2a050dd0f9a205e860167b7320662821b7b15c48f930533fd0a16f",
      effects = {
        __CMP_Effect(id = "sliding-band-duration.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-band-duration.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants in [t - window, t] at which check is true, its longest interval",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: window = 4; lowerLimit = 0.4, 0.5, 1.5; upperLimit = 3, 1.5, 3.2; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 9 tests in Testing.ChecksInSlidingWindow.BandDuration")}),
        __CMP_Effect(id = "sliding-band-duration.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-band-duration.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants in [t - window, t] at which check is true, its longest interval",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: window = 4; lowerLimit = 0.4, 0.5, 1.5; upperLimit = 3, 1.5, 3.2; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.3; 8 tests in Testing.ChecksInSlidingWindow.BandDuration"),
          __CMP_Claim(id = "sliding-band-duration.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.3; Testing.ChecksInSlidingWindow.BandDuration.NoMargin")}),
        __CMP_Effect(id = "sliding-band-duration.max-duration", provides = {"maxDuration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-band-duration.max-duration/definition",
            referent = "closed-form",
            statement = "The output maxDuration equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants in [t - window, t] at which check is true, its longest interval",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: window = 4; lowerLimit = 0.4, 0.5, 1.5; upperLimit = 3, 1.5, 3.2; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 9 tests in Testing.ChecksInSlidingWindow.BandDuration")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "the ring buffer holds 20 changes: with more changes in one window the result covers only the newest ones"}));
end BandDuration;
