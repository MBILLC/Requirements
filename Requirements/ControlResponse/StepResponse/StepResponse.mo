within Requirements.ControlResponse.StepResponse;
block StepResponse
  "Running step-response metrics of u after a step of r, sampled: the peak, the level crossings, the last exit from the settling band, the extrema"
  import Requirements.Types.StepTarget;

  Modelica.Blocks.Interfaces.RealInput u "The response"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
  Modelica.Blocks.Interfaces.RealInput r "The stepping signal (the setpoint or the disturbance)"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  parameter StepTarget target = StepTarget.Stepping
    "The target the metrics measure u against: the stepping signal after the step, or the yRef input"
    annotation(Evaluate=true);
  Modelica.Blocks.Interfaces.RealInput yRef if target == StepTarget.Reference
    "The reference the response is measured against (target = Reference)"
    annotation (Placement(transformation(extent={{-140,-80},{-100,-40}})));
  parameter Real threshold(min=0) = 0
    "A step is a change of r between two samples of at least this (0: any change)";
  parameter SI.Time samplePeriod(min=Modelica.Constants.eps) = 1e-3
    "The metrics are evaluated at this period (at the half-periods, off a result grid of the same period); a level crossing is interpolated between two samples";
  parameter Real level1(min=0, max=1) = 0.1 "Lower level of the rise time, a fraction of the change";
  parameter Real level2(min=0, max=1) = 0.9 "Upper level of the rise time, a fraction of the change";
  parameter Real band(min=0) = 0.02 "Settling band around the target: a fraction of the change (bandIsFraction) or an absolute value";
  parameter Boolean bandIsFraction = true "= true: band is a fraction of |deltaY|; false: in u's unit";
  parameter SI.Time T_window(min=0) = 0
    "0: a step's window runs to the next step of r; > 0: it closes T_window after the step";
  parameter Real peakFraction(min=0) = 0.001
    "An extremum beyond the target counts when its amplitude exceeds this fraction of the base (|deltaY|, or the largest deviation)";

  Modelica.Blocks.Interfaces.BooleanOutput active "= true while a step's window is open"
    annotation (Placement(transformation(extent={{100,80},{120,100}})));
  Modelica.Blocks.Interfaces.BooleanOutput closed "= true at the sample that closes a window (the next step, or T_window after the step)"
    annotation (Placement(transformation(extent={{100,60},{120,80}})));
  Modelica.Blocks.Interfaces.IntegerOutput nSteps "Number of steps seen so far"
    annotation (Placement(transformation(extent={{100,40},{120,60}})));
  Modelica.Blocks.Interfaces.RealOutput tStep(unit="s") "Instant of the last step (-1 before the first)"
    annotation (Placement(transformation(extent={{100,20},{120,40}})));
  Modelica.Blocks.Interfaces.RealOutput y0 "The response before the step"
    annotation (Placement(transformation(extent={{100,0},{120,20}})));
  Modelica.Blocks.Interfaces.RealOutput yInf "The target"
    annotation (Placement(transformation(extent={{100,-20},{120,0}})));
  Modelica.Blocks.Interfaces.RealOutput deltaY "The change yInf - y0, the base of every percent"
    annotation (Placement(transformation(extent={{100,-40},{120,-20}})));
  Modelica.Blocks.Interfaces.RealOutput overshoot "The largest excursion beyond the target in the direction of the change, in u's unit (never negative)"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}})));
  Modelica.Blocks.Interfaces.RealOutput undershoot "The largest excursion opposite to the change, beyond y0, in u's unit"
    annotation (Placement(transformation(extent={{100,-80},{120,-60}})));
  Modelica.Blocks.Interfaces.RealOutput tPeak(unit="s") "Instant of the overshoot"
    annotation (Placement(transformation(extent={{100,-100},{120,-80}})));
  Modelica.Blocks.Interfaces.RealOutput tLevel1(unit="s") "Instant the lower level is first reached (-1 until then)";
  Modelica.Blocks.Interfaces.RealOutput tLevel2(unit="s") "Instant the upper level is first reached (-1 until then)";
  Modelica.Blocks.Interfaces.RealOutput tHalf(unit="s") "Instant half the change is first reached (-1 until then)";
  Modelica.Blocks.Interfaces.RealOutput riseTime(unit="s") "The rise time: tLevel2 - tLevel1 once both are reached, else the time since tLevel1 so far -- a lower bound (0 until tLevel1 is reached)";
  Modelica.Blocks.Interfaces.RealOutput delayTime(unit="s") "The delay time: tHalf - tStep once reached, else the time since the step so far";
  Modelica.Blocks.Interfaces.RealOutput settlingTime(unit="s") "The last exit from the settling band so far, relative to the step (the time since the step while outside)";
  Modelica.Blocks.Interfaces.BooleanOutput inBand "= true while |u - yInf| <= the band";
  Modelica.Blocks.Interfaces.RealOutput error "|u - yInf| now: the steady-state error when the window closes";
  Modelica.Blocks.Interfaces.IntegerOutput nExtrema "Extrema beyond the target closed so far (alternating in sign)";
  Modelica.Blocks.Interfaces.RealOutput a1 "Amplitude of the first extremum (0 until it closes)";
  Modelica.Blocks.Interfaces.RealOutput a2 "Amplitude of the second extremum";
  Modelica.Blocks.Interfaces.RealOutput a3 "Amplitude of the third extremum";
  Modelica.Blocks.Interfaces.RealOutput zeta "The damping ratio: from the log decrement of a1 and a2, from the overshoot alone, or 1 (monotone); provisional until the window closes";
  Modelica.Blocks.Interfaces.RealOutput decayRatio "a3 / a1 (0 until a third extremum closes)";
  Modelica.Blocks.Interfaces.RealOutput openAmplitude "Amplitude of the extremum segment still open (0: none) -- the last extremum when the window closes at a step";
  Modelica.Blocks.Interfaces.IntegerOutput openSign "Sign of the open segment (0: none)";
  Modelica.Blocks.Interfaces.BooleanOutput noBase "= true when the response's change over the step is below a quarter of its largest deviation (a disturbance): no base for a percent";
  Modelica.Blocks.Interfaces.BooleanOutput disturbance "= true when r stepped and the reference did not (target = Reference): the overshoot is the peak deviation, and a percent has no base";
protected
  Modelica.Blocks.Interfaces.RealInput yRefInternal "yRef, or 0 without a reference input"
    annotation (Placement(transformation(extent={{-80,-70},{-60,-50}})));
  discrete Real rS "r at the last sample";
  discrete Real uS "u at the last sample";
  discrete Real s "Orientation of the excursion: sign(deltaY), or the side of the largest deviation for a disturbance";
  discrete Real way "Direction from y0 to the target: sign(deltaY), or s without a change (deltaY = 0)";
  discrete Real e "The excursion s (u - yInf) at the last sample";
  discrete Real eS "The excursion at the sample before";
  discrete Boolean reached "The response has reached its target since the step";
  discrete Boolean stepNow "A step was seen at this sample";
  discrete Real rAfter "r after the step";
  discrete Real maxDev "The largest |u - yInf| since the step";
  discrete Real uMin "The smallest u since the step";
  discrete Real uMax "The largest u since the step";
  discrete Integer segSign "Sign of the open extremum segment (0: none)";
  discrete Real segMax "Amplitude of the open segment";
  discrete Boolean wasOutside "Outside the band at the sample before";
  discrete Real base "The base of the extremum threshold: |deltaY| or the largest deviation";
  discrete Real yInfS "The target at the last sample";
  discrete Real yRefS "The reference at the last sample";
equation
  connect(yRef, yRefInternal)
    annotation (Line(points={{-120,-60},{-70,-60}}, color={0,0,127}));
  if target <> StepTarget.Reference then
    yRefInternal = 0;
  end if;
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    // -- the step: a change of r between two samples
    // (noEvent: Modelon Impact compares with a tolerance otherwise and misses a step of exactly the threshold)
    stepNow := noEvent(abs(r - pre(rS)) > (if threshold > 0 then threshold*(1 - 1e-12) else 0));
    // -- closing the open window: at the next step or T_window after the step
    closed := pre(active) and (stepNow or (T_window > 0 and time >= pre(tStep) + T_window - 1e-9*samplePeriod));
    if pre(active) and closed and not stepNow and pre(segSign) <> 0 then
      // the window closes T_window after the step: the open extremum segment closes with it
      // (a window closed by the next step keeps its open segment in openAmplitude / openSign,
      // read with pre() by a check block at that sample, since the step resets the metrics)
      nExtrema := pre(nExtrema) + 1;
      if nExtrema == 1 then
        a1 := pre(segMax);
      elseif nExtrema == 2 then
        a2 := pre(segMax);
      elseif nExtrema == 3 then
        a3 := pre(segMax);
      end if;
      segSign := 0;
      segMax := 0;
    end if;
    if stepNow then
      nSteps := pre(nSteps) + 1;
      active := true;
      tStep := time;
      y0 := pre(uS);
      rAfter := r;
      reached := false;
      maxDev := 0;
      uMin := u;
      uMax := u;
      overshoot := 0;
      undershoot := 0;
      tPeak := time;
      tLevel1 := -1;
      tLevel2 := -1;
      tHalf := -1;
      settlingTime := 0;
      wasOutside := false;
      nExtrema := 0;
      a1 := 0;
      a2 := 0;
      a3 := 0;
      segSign := 0;
      segMax := 0;
      eS := 0;
      // only r stepped: a disturbance, whatever offset the response had. A reference that changes by at most 1 % of
      // the distance between the response and its target within one sample drifts; it does not step
      disturbance := target == StepTarget.Reference and abs(yRefInternal - yRefS) <= 0.01*abs(yRefInternal - y0);
    elseif pre(active) and closed then
      active := false;
    end if;
    // -- the target and the orientation (a metric that a step resets is read without pre() from
    //    here on: its reset value at the sample of a step, the previous sample's value otherwise; where
    //    pre() of such a metric is left, it is not reached at the sample of a step)
    if active then
      yInf := if target == StepTarget.Reference then yRefInternal else rAfter;
      deltaY := yInf - y0;
      maxDev := max(maxDev, abs(u - yInf));
      if abs(deltaY) > max(1e-12, 0.25*maxDev) then
        s := if deltaY > 0 then 1 else -1;
      elseif stepNow or abs(u - yInf) >= pre(maxDev) then
        // a disturbance: the side of the largest deviation so far; at the sample of the step that is the deviation there
        s := if u - yInf >= 0 then 1 else -1;
      else
        s := pre(s);
      end if;
      if s*pre(s) < 0 then
        // the other side became the largest: the open extremum stays the same swing, seen from the new side
        segSign := -segSign;
      end if;
      base := max(abs(deltaY), maxDev);
      noBase := abs(deltaY) <= max(1e-12, 0.25*maxDev);
      e := s*(u - yInf);
      eS := if stepNow then s*(pre(uS) - yInf) else pre(e);
      // -- the peaks
      if disturbance and maxDev > overshoot then
        overshoot := maxDev;
        tPeak := time;
      elseif not disturbance and e > overshoot then
        overshoot := e;
        tPeak := time;
      end if;
      uMin := min(uMin, u);
      uMax := max(uMax, u);
      undershoot := max(0, if s > 0 then y0 - uMin else uMax - y0);
      // -- the level crossings, interpolated between the two samples. They lie between y0 and the target, so their direction is that
      //    of the change, also after a disturbance; the side of the largest deviation is for the excursions
      way := if noEvent(deltaY > 1e-12) then 1 elseif noEvent(deltaY < -1e-12) then -1 else s;
      if tLevel1 < 0 and way*(u - (y0 + level1*deltaY)) >= 0 then
        tLevel1 := if stepNow or way*(pre(uS) - (y0 + level1*deltaY)) >= 0 then time else
          time - samplePeriod*(way*(u - (y0 + level1*deltaY)))/(way*(u - pre(uS)));
      end if;
      if tLevel2 < 0 and way*(u - (y0 + level2*deltaY)) >= 0 then
        tLevel2 := if stepNow or way*(pre(uS) - (y0 + level2*deltaY)) >= 0 then time else
          time - samplePeriod*(way*(u - (y0 + level2*deltaY)))/(way*(u - pre(uS)));
      end if;
      if tHalf < 0 and way*(u - (y0 + 0.5*deltaY)) >= 0 then
        tHalf := if stepNow or way*(pre(uS) - (y0 + 0.5*deltaY)) >= 0 then time else
          time - samplePeriod*(way*(u - (y0 + 0.5*deltaY)))/(way*(u - pre(uS)));
      end if;
      riseTime := if tLevel1 < 0 then 0 else (if tLevel2 >= 0 then tLevel2 else time) - tLevel1;
      delayTime := if tHalf >= 0 then tHalf - tStep else time - tStep;
      // -- the settling band: the last exit
      inBand := abs(u - yInf) <= (if bandIsFraction then band*abs(deltaY) else band);
      if not inBand then
        settlingTime := time - tStep;
      elseif pre(wasOutside) and not stepNow then
        // back inside: the crossing between the two samples
        settlingTime := time - tStep - samplePeriod*((if bandIsFraction then band*abs(deltaY) else band) - abs(u - yInf))
          /max(1e-300, abs(pre(uS) - yInfS) - abs(u - yInf));
      end if;
      wasOutside := not inBand;
      error := abs(u - yInf);
      // -- the extrema beyond the target, counted from the first reach
      reached := reached or e >= 0;
      if reached then
        if e > peakFraction*base and segSign <> 1 or e < -peakFraction*base and segSign <> -1 then
          // a new segment on the other side: the previous one closes
          if segSign <> 0 then
            nExtrema := pre(nExtrema) + 1;
            if nExtrema == 1 then
              a1 := pre(segMax);
            elseif nExtrema == 2 then
              a2 := pre(segMax);
            elseif nExtrema == 3 then
              a3 := pre(segMax);
            end if;
          end if;
          segSign := if e > 0 then 1 else -1;
          segMax := abs(e);
        elseif segSign <> 0 then
          segMax := max(pre(segMax), if (e > 0) == (segSign > 0) then abs(e) else 0);
        end if;
      end if;
    else
      yInf := pre(yInf);
      deltaY := pre(deltaY);
      s := pre(s);
      base := pre(base);
      e := pre(e);
      inBand := pre(inBand);
      error := pre(error);
    end if;
    // -- the damping and decay ratios from the closed extrema
    if nExtrema >= 2 and a2 > 0 then
      zeta := 2*log(a1/a2)/sqrt(4*Modelica.Constants.pi^2 + (2*log(a1/a2))^2);
    elseif nExtrema == 1 and not noBase and abs(deltaY) > 0 then
      zeta := if a1/abs(deltaY) >= 1 then 0 else -log(a1/abs(deltaY))/sqrt(Modelica.Constants.pi^2 + log(a1/abs(deltaY))^2);
    else
      zeta := 1;
    end if;
    decayRatio := if nExtrema >= 3 and a1 > 0 then a3/a1 else 0;
    openAmplitude := segMax;
    openSign := segSign;
    rS := r;
    uS := u;
    yInfS := yInf;
    yRefS := yRefInternal;
  end when;
initial equation
  rS = r;
  uS = u;
  yInfS = 0;
  yRefS = yRefInternal;
  active = false;
  closed = false;
  stepNow = false;
  nSteps = 0;
  tStep = -1;
  y0 = 0;
  yInf = 0;
  deltaY = 0;
  s = 1;
  way = 1;
  e = 0;
  eS = 0;
  reached = false;
  rAfter = 0;
  maxDev = 0;
  uMin = 0;
  uMax = 0;
  overshoot = 0;
  undershoot = 0;
  tPeak = -1;
  tLevel1 = -1;
  tLevel2 = -1;
  tHalf = -1;
  riseTime = 0;
  delayTime = 0;
  settlingTime = 0;
  inBand = true;
  wasOutside = false;
  error = 0;
  nExtrema = 0;
  a1 = 0;
  a2 = 0;
  a3 = 0;
  segSign = 0;
  segMax = 0;
  base = 0;
  zeta = 1;
  decayRatio = 0;
  openAmplitude = 0;
  openSign = 0;
  noBase = false;
  disturbance = false;
  annotation (defaultComponentName="stepResponse1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Rectangle(extent={{-100,100},{100,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Line(points={{-80,-60},{-40,-60},{-40,20},{-20,50},{0,30},{20,42},{40,36},{80,38}}, color={0,0,255}, thickness=0.5),
        Line(points={{-40,38},{80,38}}, color={0,140,72}, pattern=LinePattern.Dash),
        Text(extent={{-100,-70},{100,-100}}, textColor={0,0,0}, textString="step response")}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
metrics = <b>StepResponse</b>(u=..., r=..., target=..., samplePeriod=...);
</p></blockquote>

<h4>Description</h4>
<p>
The running metrics of the step response of <b>u</b> after a step of <b>r</b>, evaluated at every
<b>samplePeriod</b>:
a step is a change of r between two samples of at least <b>threshold</b> (any change with the default 0);
its window runs to the next step of r, or closes <b>T_window</b> after it when that is set; the target
<b>yInf</b> is r after the step (<b>target</b> = Stepping) or the current value of the <b>yRef</b> input
(Reference); <code>y0</code> is u at the sample before the step, <code>deltaY = yInf - y0</code> the base
of every percent, and the excursion <code>e = s (u - yInf)</code> is oriented by the sign of the change
-- for a disturbance (the response starts and ends at the target, its change below a quarter of its
largest deviation) by the side of that deviation, so <b>overshoot</b> is the peak deviation.
</p>
<p>
With <b>target</b> = Reference the block compares the reference before and after the step of r. If r stepped and the
reference did not, the step is a disturbance, also when the response rests away from its target, as in a loop without
integral action: <b>disturbance</b> is true, <b>overshoot</b> is the largest deviation from the reference since the step, on
either side and including the one at the step, and a percent has no base. The reference counts as unchanged if it moves
within one sample by at most 1 % of the distance between the response and its target. A setpoint that passes a filter
before it reaches yRef therefore looks like a disturbance: use the unfiltered setpoint as yRef. If both step, the
orientation is by the change of the response.
</p>
<p>
A step without a change of the target that could give a direction (<b>noBase</b>) is oriented by the largest deviation from the
target since the step, the one at the sample of the step included. Above and below the target count alike: the metrics of a
response and of its mirror image are the same. <b>undershoot</b> is then the largest excursion from y0 to the side opposite to the largest
deviation, and the first extremum is the first excursion from the target. If a later swing to the other side becomes the largest,
the side changes, and each swing stays one extremum. Of two equally large deviations to opposite sides the later one gives the side. In a growing oscillation a2 is larger than a1, and <b>zeta</b> is negative.
</p>
<p>
A disturbance can push a response that rests away from its target still further away. The deviation counts from the target, so once it
is four times the distance before the step, or more, the swing away is the first extremum. The levels lie between y0 and the target and are
reached in that direction only: the swing away reaches none of them, and <b>tLevel1</b>, <b>tHalf</b>, <b>tLevel2</b>, <b>riseTime</b> and
<b>delayTime</b> are those of the way back.
If the response rests at its target before the step (deltaY = 0), the levels are y0 itself and count as reached at the step; close to the
target the sign of a tiny offset decides whether they are met at once or on the way back. Rise and delay time are therefore not applicable to a disturbance:
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a> gives Undefined for them. Use the recovery time of
<a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">DisturbanceResponseCheck</a>.
</p>
<p>
Outputs: <b>overshoot</b> and <b>undershoot</b> with <b>tPeak</b>; the level crossings <b>tLevel1</b>,
<b>tLevel2</b>, <b>tHalf</b> interpolated between the two samples around them, and from them
<b>riseTime</b> (a lower bound -- the time since the lower level, 0 before it -- until the upper level is reached)
and <b>delayTime</b>; <b>settlingTime</b> the last exit from the <b>band</b> around the target so far
(the time since the step while outside, the interpolated re-entry once inside); <b>error</b> the current
deviation from the target (the steady-state error when the window closes); the extrema beyond the
target, counted from the first reach of the target, each a maximal segment of one sign beyond
<b>peakFraction</b> of the base, closed when the other side is entered or the window closes
(<b>nExtrema</b>, <b>a1</b>, <b>a2</b>, <b>a3</b>); <b>zeta</b> the damping ratio from the log decrement
<code>2 ln(a1/a2)</code>, from the overshoot alone when only one extremum has closed, or 1 (monotone);
<b>decayRatio</b> = a3/a1.
</p>
<p>
The metrics are sampled: an instant is known to one <b>samplePeriod</b>, a peak read low by the
curvature over one period; a requirement that needs the full resolution of the result is evaluated on
the stored trajectory after the run instead, and this block then serves as its cross-check.
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a>
turns one of its metrics into a Property. The post-processing target <em>the response's final
value</em> has no running form and is not offered here.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>:
the second-order system's closed forms asserted against the block's outputs.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "204b79c201268a90c6f551dee60fd8f26c6606f5562b82ff27d6b5ffa7f36a81",
      effects = {
        __CMP_Effect(id = "signal-step-response.y0", provides = {"y0"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.y0/definition",
            referent = "closed-form",
            statement = "The output y0 equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.y-inf", provides = {"yInf"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.y-inf/definition",
            referent = "closed-form",
            statement = "The output yInf equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.delta-y", provides = {"deltaY"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.delta-y/definition",
            referent = "closed-form",
            statement = "The output deltaY equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.overshoot", provides = {"overshoot"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.overshoot/definition",
            referent = "closed-form",
            statement = "The output overshoot equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.undershoot", provides = {"undershoot"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.undershoot/definition",
            referent = "closed-form",
            statement = "The output undershoot equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.t-peak", provides = {"tPeak"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.t-peak/definition",
            referent = "closed-form",
            statement = "The output tPeak equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.t-level1", provides = {"tLevel1"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.t-level1/definition",
            referent = "closed-form",
            statement = "The output tLevel1 equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.t-half", provides = {"tHalf"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.t-half/definition",
            referent = "closed-form",
            statement = "The output tHalf equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.t-level2", provides = {"tLevel2"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.t-level2/definition",
            referent = "closed-form",
            statement = "The output tLevel2 equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.rise-time", provides = {"riseTime"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.rise-time/definition",
            referent = "closed-form",
            statement = "The output riseTime equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.delay-time", provides = {"delayTime"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.delay-time/definition",
            referent = "closed-form",
            statement = "The output delayTime equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.settling-time", provides = {"settlingTime"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.settling-time/definition",
            referent = "closed-form",
            statement = "The output settlingTime equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.error", provides = {"error"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.error/definition",
            referent = "closed-form",
            statement = "The output error equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.a1", provides = {"a1"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.a1/definition",
            referent = "closed-form",
            statement = "The output a1 equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.a2", provides = {"a2"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.a2/definition",
            referent = "closed-form",
            statement = "The output a2 equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.a3", provides = {"a3"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.a3/definition",
            referent = "closed-form",
            statement = "The output a3 equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.zeta", provides = {"zeta"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.zeta/definition",
            referent = "closed-form",
            statement = "The output zeta equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.decay-ratio", provides = {"decayRatio"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.decay-ratio/definition",
            referent = "closed-form",
            statement = "The output decayRatio equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.n-steps", provides = {"nSteps"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.n-steps/definition",
            referent = "closed-form",
            statement = "The output nSteps equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.n-extrema", provides = {"nExtrema"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.n-extrema/definition",
            referent = "closed-form",
            statement = "The output nExtrema equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.active", provides = {"active"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.active/definition",
            referent = "closed-form",
            statement = "The output active equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")}),
        __CMP_Effect(id = "signal-step-response.disturbance", provides = {"disturbance"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "signal-step-response.disturbance/definition",
            referent = "closed-form",
            statement = "The output disturbance equals the value computed outside the library from the definition, at every check instant. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent)",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: samplePeriod = 0.4, 0.01; T_window = 4, 5.5; band = 0.1, 0.05, 0.15; level1 = 0.25; level2 = 0.75; bandIsFraction = false; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 33 tests in Testing.ControlResponse.StepResponse")})},
      limitations = {"samples u: instants are known to samplePeriod and peaks to slope * samplePeriod",
        "the final value of the response itself is not offered as a target"}));
end StepResponse;
