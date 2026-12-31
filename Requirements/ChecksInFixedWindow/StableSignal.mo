within Requirements.ChecksInFixedWindow;
block StableSignal
  "In every true condition phase (after an optional delay), the moving average of the input's rate of change must stay at or below a limit"
  extends Requirements.Interfaces.PartialCheck(final check=not unstable);
  import Requirements.Types.Property;

  parameter SI.Time window(min=Modelica.Constants.eps) = 360
    "Length of the moving window over which |du/dt| is averaged (a few times the settling time of the loop)";
  parameter Real upperLimit(min=0) = 0.01
    "Largest moving average of |du/dt| (unit of u per second) at which u counts as stable";
  parameter Real h(min=0) = 0
    "Hysteresis: once unstable, u counts as stable again only at or below upperLimit - h (0: none, and the sign of the margin is the verdict)";
  parameter SI.Time delayTime(min=0) = 0
    "Time after each rising edge of condition before the averaging starts (to skip a start-up transient)";
  parameter SI.Time Td(min=Modelica.Constants.eps) = 0.1
    "Time constant of the filter that approximates du/dt: at most a tenth of the fastest movement of u to be counted and a hundredth of window (see Choosing Td)"
    annotation(Dialog(tab="Advanced"));
  Modelica.Blocks.Interfaces.RealInput u "Monitored quantity"
    annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
  Modelica.Blocks.Interfaces.RealOutput rateAverage
    "Moving average of |du/dt| over the last window, 0 until a full window has passed in the current phase"
    annotation (Placement(transformation(extent={{200,-70},{220,-50}})));
protected
  Requirements.LogicalBlocks.DelayedRising delayedCondition(
    u=condition,
    final duration=delayTime) "condition, delayed by delayTime after each rising edge";
  Boolean active = delayedCondition.y "= true, while u is being averaged";
  Requirements.LogicalBlocks.DelayedRising windowFilled(
    u=active,
    final duration=window) "= true, once the moving average covers a full window of the current phase";
  Modelica.Blocks.Continuous.Derivative derivative(
    final k=1,
    final T=Td,
    initType=Modelica.Blocks.Types.Init.SteadyState,
    u=u) "Approximate du/dt, started in steady state and fed u at all times: no spike at the start of a phase";
  Real I(start=0, fixed=true)
    "Integral of |du/dt| since the start of the current phase";
  Real I_delayed "I, delayed by window";
  Boolean unstable "= true, if the moving average is above the limit (with hysteresis h)";
initial equation
  pre(unstable) = false;
equation
  der(I) = if active then abs(derivative.y) else 0;
  when active then
    reinit(I, 0);
  end when;
  // the exact moving average over the last window: a difference of the integral, whose numerical error does
  // not accumulate (an integrator of u - delay(u, window), as SignalAnalysis.MovingAverage is, keeps every error
  // forever, and the derivative's spike at the start of a phase is never cancelled exactly by its delayed copy)
  // delay() outside the if-expression: a tool may record a delay() in conditional code only while its branch is
  // active (Dymola does, and warns), and the window's first delayed values would then be missing
  I_delayed = delay(I, window);
  rateAverage = if windowFilled.y then (I - I_delayed)/window else 0;
  unstable = not pre(unstable) and rateAverage > upperLimit or pre(unstable) and rateAverage > upperLimit - h;
  y = if not active then Property.Undefined elseif not windowFilled.y then Property.Undecided
      elseif check then Property.Satisfied else Property.Violated;
  robustness = upperLimit - rateAverage;

  annotation (defaultComponentName="stableSignal1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Line(
          points={{-180,45},{-160,45},{-150,75},{-140,20},{-130,60},{-120,35},{-110,50},{-100,42},
                  {-80,46},{20,45}},
          color={0,140,72},
          smooth=Smooth.Bezier,
          thickness=0.5),
        Text(
          extent={{30,90},{190,60}},
          textColor={95,95,95},
          textString="%window s"),
        Text(
          extent={{30,40},{190,10}},
          textColor={95,95,95},
          textString="%upperLimit /s")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>StableSignal</b>(condition=..., u=..., window=..., upperLimit=..., delayTime=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true, the Real input <b>u</b> must be <em>stable</em>:
it must not oscillate. Stability is measured by the average speed of u, the moving average of
|du/dt| over the last <b>window</b> seconds, output <b>rateAverage</b>; u is stable while it is at or below
<b>upperLimit</b>. Averaging starts <b>delayTime</b> after each rising edge of condition; it needs a full
window of the phase before the first verdict.
</p>

<ul>
<li> y = Undefined while condition is false and during the delay: the check is not applicable.</li>
<li> y = Undecided during the first window of a phase: the average does not yet cover a full window.</li>
<li> y = Satisfied while rateAverage &le; upperLimit, y = Violated while it is above.</li>
</ul>

<p>
Set delayTime to the time the system needs to reach quasi steady state, for example 600 s after a chiller
switches on, and the window to a few times the settling time of the closed loop: a valve that settles in
about 120 s suggests window = 360 s. With the output rateAverage one sees how close the signal comes to
the limit and can adjust upperLimit.
</p>

<h4>Implementation</h4>
<p>
du/dt is approximated with a first-order filter (time constant <b>Td</b>, default 0.1 s; see Choosing Td). Its absolute value is
integrated from the start of each phase, and the moving average is the difference of that integral over the last
window, <code>(I(t) - I(t - window))/window</code>. This avoids the state events that a test on changes of direction
would generate. The filter is started in steady state and always sees u: the original held its input at 0 while the
check did not apply, and the step to u at the start of a phase (290 K for a temperature in kelvin) put a derivative
spike into the first window -- harmless during that window, but at the instant it was full the spike was still at its
edge, and the average read 290 K / window for a few seconds: a violation that never happened. The original averaged with
<a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">SignalAnalysis.MovingAverage</a>, which integrates
<code>u - delay(u, window)</code>: its numerical error never decays, and over a long run (or a pulsed condition, whose
derivative spike at every start is not cancelled exactly by its delayed copy) the average drifts by tens of percent
with the solver's step sequence. The difference of the integral has no such drift. Parameter <b>h</b> adds a hysteresis: once unstable, u counts as stable again only at
or below upperLimit - h, which avoids chattering verdicts at the limit.
</p>

<h4>Choosing Td</h4>
<p>
The filter is <code>s/(1 + Td s)</code>: it follows u only on time scales well above Td, and the check measures what
the filter lets through, not the signal's own rate of change.
</p>
<ul>
<li> <b>A sine</b> of angular frequency &omega; reaches |du/dt| with the gain <code>1/sqrt(1 + (&omega; Td)&sup2;)</code>, so
     rateAverage reads low by that factor: 0.1 % at &omega; Td = 0.045, 29 % at &omega; Td = 1.</li>
<li> <b>A move faster than Td is smeared</b>, and back-and-forth movements within about Td partly cancel before the
     absolute value is taken: the average reads closer to the net change than to the travel. Measured (Chaperone,
     2026-11-19): a level with an inverse response, (1 - 0.1 s&middot;s)/(1 + 0.2 s&middot;s)&sup2; after a 0.1 m step, dips
     by 7.5 mm within 67 ms and then rises; over a 1 s window its travel is 0.109 m. With Td = 1 s the block read
     rateAverage = 0.053 m/s; with Td = 0.01 s, 0.1087 m/s. A requirement checked with a filter as long as its window
     passed where the signal violated it.</li>
<li> <b>The rule:</b> Td at most a tenth of the fastest time constant of the movements the requirement means to count,
     and at most a hundredth of <b>window</b>. A window of minutes on a building's temperatures is met by the default;
     a window of a second on a mechanical or a level loop needs Td = window/100 or less.</li>
<li> <b>Not smaller than needed:</b> the filter is a state with time constant Td, which the solver has to resolve;
     a small Td on a long run of a slow signal costs steps and accuracy for nothing. Measured on
     <a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.StableSignal\">Examples.Elementary.ChecksInFixedWindow.StableSignal</a>
     (a 120 s sine, a 360 s window, an hour): at 100 times the rtol the final rateAverage moves by 0.26 % with Td = 0.1 s
     and by 0.01 % with Td = 1 s, which the rule gives there and the example sets. Fast noise on u (a measured signal, a
     chattering controller) passes a small Td and counts in |du/dt|: there a Td above the noise's time scale is the
     point, and the requirement's limit has to allow for it.</li>
</ul>
<p>
The default is 0.1 s since version 0.18.0. It was 1 s before, the original's fixed value, which is negligible for the
windows of minutes it was written for and wrong for windows of a few seconds. A model that relied on the old default
and wants its old results sets <code>Td = 1</code>.
</p>

<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is <code>(upperLimit - rateAverage)/scale</code>.
With h = 0 (the default), margin &ge; 0 exactly when the check holds. With h &gt; 0, the verdict stays Violated
while the margin lies between 0 and h/scale after a violation, so the sign of the margin is no longer the
verdict there. During the first window of a phase the margin is provisional (rateAverage is 0 then); a
consumer takes the worst value over the decided points only.
</p>

<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.StableSignal\">Examples.Elementary.ChecksInFixedWindow.StableSignal</a>
and, with the moving average and the margin asserted in closed form,
<a href=\"modelica://Requirements.Examples.Elementary.Margin.StableSignal\">Examples.Elementary.Margin.StableSignal</a>.
</p>

<h4>Origin</h4>
<p>
Ported in version 0.13.0 from block <code>Buildings_Requirements.StableContinuousSignal</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, Lawrence Berkeley National Laboratory, 2024-2025). Parameters <code>T</code> and <code>t</code> of the
original are <b>window</b> and <b>upperLimit</b> here, the activation input and its delay are <b>condition</b> and
<b>delayTime</b>. Changes besides those listed in
<a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>: the hysteresis is a parameter
<b>h</b> with default 0 (the original fixed it to upperLimit/20) so that the margin's sign is the verdict, and
the derivative filter's time constant is a parameter <b>Td</b> (fixed to 1 s in the original; default 1 s up to
version 0.17.0, 0.1 s from 0.18.0, see Choosing Td), the moving
average is the difference of an integral instead of <code>SignalAnalysis.MovingAverage</code>, and the derivative filter
always sees u instead of 0 while inactive (see Implementation for both).
Copyright (c) 1998-2024 Modelica Association, International Building Performance Simulation Association (IBPSA),
The Regents of the University of California, through Lawrence Berkeley National Laboratory, and contributors;
see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "00a075e59ea2d27c8962b815e6b8140777066fb504cb37342f37b4f54dfd6c45",
      effects = {
        __CMP_Effect(id = "fixed-stable-signal.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-stable-signal.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the total variation of a piecewise linear u over the last window, divided by the window. The block approximates du/dt with a filter of time constant Td = 1 ms; its error is at most 2*Td/window = 0.001 for slopes up to 1, the stated tolerance is 0.002",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: window = 2; upperLimit = 0, 0.4, 0.7; h = 0, 0.4; delayTime = 0, 2; Td = 1e-3",
            evidence = "report sec 3.2; 6 tests in Testing.ChecksInFixedWindow.StableSignal")}),
        __CMP_Effect(id = "fixed-stable-signal.rate-average", provides = {"rateAverage"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-stable-signal.rate-average/definition",
            referent = "closed-form",
            statement = "The output rateAverage equals the value computed outside the library from the definition, at every check instant. Definition: the total variation of a piecewise linear u over the last window, divided by the window. The block approximates du/dt with a filter of time constant Td = 1 ms; its error is at most 2*Td/window = 0.001 for slopes up to 1, the stated tolerance is 0.002",
            tolerance = "2e-3 absolute, checked in every establishing test",
            domain = "as run: window = 2; upperLimit = 0, 0.4, 0.7; h = 0, 0.4; delayTime = 0, 2; Td = 1e-3",
            evidence = "report sec 3.2; 6 tests in Testing.ChecksInFixedWindow.StableSignal")}),
        __CMP_Effect(id = "fixed-stable-signal.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-stable-signal.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the total variation of a piecewise linear u over the last window, divided by the window. The block approximates du/dt with a filter of time constant Td = 1 ms; its error is at most 2*Td/window = 0.001 for slopes up to 1, the stated tolerance is 0.002",
            tolerance = "2e-3 absolute, checked in every establishing test",
            domain = "as run: window = 2; upperLimit = 0, 0.4, 0.7; h = 0, 0.4; delayTime = 0, 2; Td = 1e-3",
            evidence = "report sec 3.2; 6 tests in Testing.ChecksInFixedWindow.StableSignal")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "the derivative is filtered with the time constant Td: the rate is approximate, with an error of about 2*Td/window for slopes up to 1"}));
end StableSignal;
