within Requirements.ChecksInSlidingWindow;
block MaxDuration
  "In every sliding time window, the longest time duration where check was permanently true must be below an upper limit"
  import Requirements.Internal.SlidingWindow;
  extends Interfaces.PartialCheckInSlidingWindowWithBooleanOutput;

  parameter SI.Time upperLimit(min=Modelica.Constants.eps)
    "In sliding time window, maxDuration(check=true) <= upperLimit required";

  Modelica.Blocks.Interfaces.RealOutput maxDuration(final unit="s")
    "Longest time duration in the sliding time window where check was permanently true"
   annotation (Placement(transformation(extent={{200,-70},{220,-50}})));

protected
  SlidingWindow.Buffer buffer "Buffer for sliding window";

initial equation
  buffer = SlidingWindow.push(SlidingWindow.init(window,time), time, check);
  pre(check) = check;

equation
  assert(upperLimit < window, "upperLimit < window required");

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
  y = maxDuration <= upperLimit;
  robustness = upperLimit - maxDuration;


annotation (defaultComponentName="maxDuration1",Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
maxDurationLimited = <b>MaxDuration</b>(check=..., window=..., upperLimit=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In any (sliding) time window of length <b>window</b>, the longest
time duration where the Boolean input <b>check</b> was permanently true (= maxDuration)
must be &le; parameter <b>upperLimit</b>.
Whenever this property is fulfilled, Boolean output y = true,
otherwise y = false:
</p>

<blockquote><pre>
y =  maxDuration &le; upperLimit;
</pre></blockquote>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxDuration\">example</a> calling the block as:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em><code>upperLimit - maxDuration</code></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
Before the end of the first window the margin is provisional; a consumer takes the worst value over the decided points only. The sliding buffer holds 20 elements, so a margin over a busier window is approximate, as the property is.</p>
</html>"),   Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics),
                      Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-200,-100},{200,100}},
        grid={1,1}), graphics={
        Text(
          extent={{-200,110},{200,150}},
          lineColor={175,175,175},
          textString="%name"),
        Text(
          extent={{-180,45},{0,15}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          textString="%upperLimit s"),
        Text(
          extent={{-180,90},{0,65}},
          lineColor={95,95,95},
          textString="<="),
        Line(points={{-190,72},{-178,72},{-178,90},{-164,90},{-164,72},{-154,
              72}}, color={255,0,0})}),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "bc4ca05e66ff3a2f4e854dbe7b439e34dc6c1c5c3fac44cc9d5529e02add16c8",
      effects = {
        __CMP_Effect(id = "sliding-max-duration.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-duration.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants in [t - window, t] at which check is true, its longest interval",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: window = 4; upperLimit = 1.5, 3.3; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 7 tests in Testing.ChecksInSlidingWindow.MaxDuration")}),
        __CMP_Effect(id = "sliding-max-duration.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-duration.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants in [t - window, t] at which check is true, its longest interval",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: window = 4; upperLimit = 1.5, 3.3; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.3; 6 tests in Testing.ChecksInSlidingWindow.MaxDuration"),
          __CMP_Claim(id = "sliding-max-duration.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.3; Testing.ChecksInSlidingWindow.MaxDuration.NoMargin")}),
        __CMP_Effect(id = "sliding-max-duration.max-duration", provides = {"maxDuration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "sliding-max-duration.max-duration/definition",
            referent = "closed-form",
            statement = "The output maxDuration equals the value computed outside the library from the definition, at every check instant. Definition: the length of the set of instants in [t - window, t] at which check is true, its longest interval",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: window = 4; upperLimit = 1.5, 3.3; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.3; 7 tests in Testing.ChecksInSlidingWindow.MaxDuration")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "the ring buffer holds 20 changes: with more changes in one window the result covers only the newest ones"}));
end MaxDuration;
