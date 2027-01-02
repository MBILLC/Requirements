within Requirements.ControlResponse.StepResponse;
block StepResponseCheck
  "One step-response metric of u after a step of r, bounded: Property and margin"
  import Requirements.Types.Property;
  import Requirements.Types.StepMetric;
  import Requirements.Types.StepTarget;

  Modelica.Blocks.Interfaces.RealInput u "The response"
    annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
  Modelica.Blocks.Interfaces.RealInput r "The stepping signal"
    annotation (Placement(transformation(extent={{-240,-20},{-200,20}})));
  parameter StepTarget target = StepTarget.Stepping "The target: the stepping signal after the step, or the yRef input"
    annotation(Evaluate=true);
  Modelica.Blocks.Interfaces.RealInput yRef if target == StepTarget.Reference "The reference (target = Reference)"
    annotation (Placement(transformation(extent={{-240,-80},{-200,-40}})));
  parameter StepMetric metric = StepMetric.Overshoot "The metric bounded";
  parameter Real bound "The bound: at most (at least for the damping ratio) -- in percent of the change when boundIsPercent, seconds for a time, u's unit otherwise";
  parameter Boolean boundIsPercent = true "= true: an overshoot / undershoot / steady-state error bound in percent of |deltaY|; false: in u's unit"
    annotation(Dialog(enable=metric == StepMetric.Overshoot or metric == StepMetric.Undershoot or metric == StepMetric.SteadyStateError));
  parameter Real threshold(min=0) = 0 "A step is a change of r between two samples of at least this (0: any change)";
  parameter SI.Time samplePeriod(min=Modelica.Constants.eps) = 1e-3 "The sampling period of the metrics";
  parameter Real level1(min=0, max=1) = 0.1 "Lower rise-time level (fraction of the change)";
  parameter Real level2(min=0, max=1) = 0.9 "Upper rise-time level";
  parameter Real band(min=0) = 0.02 "Settling band: a fraction of the change (bandIsFraction) or absolute";
  parameter Boolean bandIsFraction = true "= true: band is a fraction of |deltaY|";
  parameter SI.Time T_window(min=0) = 0 "0: the window runs to the next step; > 0: closes T_window after the step";
  parameter Real scale(min=Modelica.Constants.eps) = 1
    "Scale of the margin: margin = robustness/scale, with scale the requirement's tolerance (1 = the raw robustness in the metric's unit)"
    annotation(Dialog(tab="Margin"));
  parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
    annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
  Requirements.Interfaces.PropertyOutput y "Property output signal"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
  Requirements.Interfaces.MarginOutput margin = robustness/scale if computeMargin
    "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
    annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  Modelica.Blocks.Interfaces.RealOutput value "The metric's running value (its final value at the window's close)"
    annotation (Placement(transformation(extent={{200,60},{220,80}})));
  Requirements.ControlResponse.StepResponse.StepResponse stepResponse(
    target=target, threshold=threshold, samplePeriod=samplePeriod, level1=level1, level2=level2,
    band=band, bandIsFraction=bandIsFraction, T_window=T_window)
    "Computes the step-response metrics of u after each step of r"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));
protected
  discrete Real robustness "Signed distance of the metric to its bound, in the metric's unit (>= 0 exactly when the check holds)";
  discrete Boolean decided "The open window's property has been decided (held until the window closes)";
  discrete Boolean pendingStart "A window opened at a sample that also closed the previous one: Undecided from the next sample";
  discrete Boolean closingByStep "The window closed at this sample by the next step (the metrics read with pre())";
  discrete Real ov "Overshoot of the window being judged";
  discrete Real us "Undershoot of the window being judged";
  discrete Real dy "Change deltaY of the window being judged";
  discrete Real tl1 "Instant the lower level is first reached in the window being judged (-1 until then)";
  discrete Real tl2 "Instant the upper level is first reached in the window being judged (-1 until then)";
  discrete Real th "Instant half the change is first reached in the window being judged (-1 until then)";
  discrete Real rt "Rise time of the window being judged";
  discrete Real dl "Delay time of the window being judged";
  discrete Real st "Settling time of the window being judged";
  discrete Real er "Steady-state error |u - yInf| of the window being judged";
  discrete Real oa "Amplitude of the open extremum segment of the window being judged";
  discrete Real aa1 "Amplitude of the first extremum (including the open one)";
  discrete Real aa2 "Amplitude of the second extremum (including the open one)";
  discrete Real aa3 "Amplitude of the third extremum (including the open one)";
  discrete Real ts "Instant of the step of the window being judged";
  discrete Integer ne "Number of extrema of the window being judged (including the open one)";
  discrete Integer os "Sign of the open extremum segment (0: none)";
  discrete Integer neClosed "Number of closed extrema of the window being judged";
  discrete Real zetaClosed "Damping ratio from the closed extrema only (decides early)";
  discrete Real decayClosed "Decay ratio a3/a1 from the closed extrema only (decides early)";
  discrete Boolean ib "= true while u is inside the settling band (window being judged)";
  discrete Boolean nb "= true if the step has no base for the damping ratio from the overshoot alone";
  discrete Boolean notApplicable "= true if the metric needs a base (a percent, a rise time, a delay time) and the step has none (a disturbance)";
  discrete Real val "The metric's value now";
  discrete Real rho "The running robustness";
  discrete Boolean early "The bound is provably broken (or met) now";
  discrete Property yNew "Property computed at the current sample, assigned to y";
equation
  connect(u, stepResponse.u)
    annotation (Line(points={{-220,60},{-140,60},{-140,12},{-64,12}}, color={0,0,127}));
  connect(r, stepResponse.r)
    annotation (Line(points={{-220,0},{-64,0}}, color={0,0,127}));
  connect(yRef, stepResponse.yRef)
    annotation (Line(points={{-220,-60},{-140,-60},{-140,-12},{-64,-12}}, color={0,0,127}));
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    closingByStep := stepResponse.closed and stepResponse.nSteps > pre(stepResponse.nSteps);
    // the metrics of the window being judged: the previous sample's when the next step reset them
    ov := if closingByStep then pre(stepResponse.overshoot) else stepResponse.overshoot;
    us := if closingByStep then pre(stepResponse.undershoot) else stepResponse.undershoot;
    dy := if closingByStep then pre(stepResponse.deltaY) else stepResponse.deltaY;
    tl1 := if closingByStep then pre(stepResponse.tLevel1) else stepResponse.tLevel1;
    tl2 := if closingByStep then pre(stepResponse.tLevel2) else stepResponse.tLevel2;
    th := if closingByStep then pre(stepResponse.tHalf) else stepResponse.tHalf;
    rt := if closingByStep then pre(stepResponse.riseTime) else stepResponse.riseTime;
    dl := if closingByStep then pre(stepResponse.delayTime) else stepResponse.delayTime;
    st := if closingByStep then pre(stepResponse.settlingTime) else stepResponse.settlingTime;
    er := if closingByStep then pre(stepResponse.error) else stepResponse.error;
    ib := if closingByStep then pre(stepResponse.inBand) else stepResponse.inBand;
    nb := if closingByStep then pre(stepResponse.noBase) else stepResponse.noBase;
    // a percent, a rise time and a delay time count from the change of the target: a disturbance, or a step that lost its base, has none
    notApplicable := (metric == StepMetric.RiseTime or metric == StepMetric.DelayTime
      or boundIsPercent and (metric == StepMetric.Overshoot or metric == StepMetric.Undershoot or metric == StepMetric.SteadyStateError))
      and (nb or (if closingByStep then pre(stepResponse.disturbance) else stepResponse.disturbance));
    ts := if closingByStep then pre(stepResponse.tStep) else stepResponse.tStep;
    ne := if closingByStep then pre(stepResponse.nExtrema) else stepResponse.nExtrema;
    aa1 := if closingByStep then pre(stepResponse.a1) else stepResponse.a1;
    aa2 := if closingByStep then pre(stepResponse.a2) else stepResponse.a2;
    aa3 := if closingByStep then pre(stepResponse.a3) else stepResponse.a3;
    oa := if closingByStep then pre(stepResponse.openAmplitude) else stepResponse.openAmplitude;
    os := if closingByStep then pre(stepResponse.openSign) else stepResponse.openSign;
    // the extrema closed so far decide early; the open one counts for the running value
    // and at the window's close (every segment of the window counts)
    neClosed := ne;
    zetaClosed := if ne >= 2 and aa2 > 0 then 2*log(aa1/aa2)/sqrt(4*Modelica.Constants.pi^2 + (2*log(aa1/aa2))^2) else 1;
    decayClosed := if ne >= 3 and aa1 > 0 then aa3/aa1 else 0;
    if os <> 0 then
      ne := ne + 1;
      if ne == 1 then
        aa1 := oa;
      elseif ne == 2 then
        aa2 := oa;
      elseif ne == 3 then
        aa3 := oa;
      end if;
    end if;
    // -- the metric, its robustness and whether it is decided before the window closes
    early := false;
    if metric == StepMetric.Overshoot or metric == StepMetric.Undershoot then
      val := if boundIsPercent then (if abs(dy) > 0 then 100*(if metric == StepMetric.Overshoot then ov else us)/abs(dy) else 0)
             else (if metric == StepMetric.Overshoot then ov else us);
      rho := bound - val;
      early := rho < 0;
    elseif metric == StepMetric.RiseTime then
      val := rt;
      rho := bound - val;
      early := tl2 >= 0 or rho < 0;
      if stepResponse.closed and tl2 < 0 and rho >= 0 then
        // the window closes before the upper level is reached: there is no rise time that could keep the bound
        rho := -max(bound, samplePeriod);
      end if;
    elseif metric == StepMetric.DelayTime then
      val := dl;
      rho := bound - val;
      early := th >= 0 or rho < 0;
      if stepResponse.closed and th < 0 and rho >= 0 then
        // the window closes before half the change is reached: there is no delay time that could keep the bound
        rho := -max(bound, samplePeriod);
      end if;
    elseif metric == StepMetric.SettlingTime then
      val := st;
      rho := bound - val;
      early := time > ts + bound and not ib;
      if stepResponse.closed and not ib and rho >= 0 then
        // the window closes outside of the settling band: there is no settling time that could keep the bound
        rho := -max(bound, samplePeriod);
      end if;
    elseif metric == StepMetric.SteadyStateError then
      val := if boundIsPercent then (if abs(dy) > 0 then 100*er/abs(dy) else 0) else er;
      rho := bound - val;
    elseif metric == StepMetric.DampingRatio then
      if ne >= 2 and aa2 > 0 then
        val := 2*log(aa1/aa2)/sqrt(4*Modelica.Constants.pi^2 + (2*log(aa1/aa2))^2);
      elseif ne == 1 and not nb and abs(dy) > 0 then
        val := if aa1/abs(dy) >= 1 then 0 else -log(aa1/abs(dy))/sqrt(Modelica.Constants.pi^2 + log(aa1/abs(dy))^2);
      else
        val := 1;
      end if;
      rho := val - bound;
      early := neClosed >= 2 and zetaClosed - bound < 0;
    else
      val := if ne >= 3 and aa1 > 0 then aa3/aa1 else 0;
      rho := bound - val;
      early := neClosed >= 3 and bound - decayClosed < 0;
    end if;
    // -- the property
    yNew := pre(y);
    if pendingStart then
      // the window that opened at the last sample: Undecided from now
      yNew := Property.Undecided;
      pendingStart := false;
      decided := false;
    end if;
    if stepResponse.closed then
      // the window being judged closes: its decision, unless decided already
      if not pre(decided) then
        if notApplicable then
          yNew := Property.Undefined;          // no base for this metric (never applicable)
        else
          yNew := if rho >= 0 then Property.Satisfied else Property.Violated;
        end if;
      end if;
      decided := false;
      pendingStart := closingByStep;           // a new window opens at this sample: Undecided from the next
      if not closingByStep then
        decided := true;                        // hold the decision until the next step
      end if;
    elseif stepResponse.nSteps > pre(stepResponse.nSteps) then
      // the first window (or one after a closed-and-held window) opens
      yNew := Property.Undecided;
      decided := false;
    elseif stepResponse.active and not pre(decided) and (early or notApplicable) then
      // decided before the window closes; a metric that needs a base is Undefined as soon as it is
      // known that the step has none (a disturbance): it is never applicable
      if notApplicable then
        yNew := Property.Undefined;
      else
        yNew := if rho >= 0 then Property.Satisfied else Property.Violated;
      end if;
      decided := true;
    end if;
    y := yNew;
    // the robustness follows the running metric while the window is open -- after an early
    // decision too, so a violated overshoot's margin reaches the eventual peak's -- and
    // holds the final value after the close
    if stepResponse.active or stepResponse.closed then
      robustness := rho;
    end if;
  end when;
initial equation
  y = Property.Undefined;
  yNew = Property.Undefined;
  robustness = 0;
  decided = false;
  pendingStart = false;
  closingByStep = false;
  val = 0;
  rho = 0;
  early = false;
  ov = 0; us = 0; dy = 0; tl1 = -1; tl2 = -1; th = -1; rt = 0; dl = 0; st = 0; er = 0; oa = 0; aa1 = 0; aa2 = 0; aa3 = 0; ts = -1;
  ne = 0; os = 0; neClosed = 0; zetaClosed = 1; decayClosed = 0;
  ib = true; nb = false; notApplicable = false;
equation
  value = val;
  annotation (defaultComponentName="stepCheck1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Rectangle(extent={{-190,0},{190,-90}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={245,245,245},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Sunken),
        Line(points={{-170,-70},{-110,-70},{-110,-30},{-80,-8},{-50,-26},{-20,-18},{40,-22},{170,-22}}, color={0,0,255}, thickness=0.5),
        Line(points={{-110,-22},{170,-22}}, color={0,140,72}, pattern=LinePattern.Dash),
        Text(extent={{-190,90},{190,10}}, textColor={0,0,0}, textString="%metric <= %bound")}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
property = <b>StepResponseCheck</b>(u=..., r=..., metric=..., bound=...).y;
</p></blockquote>

<h4>Description</h4>
<p>
One metric of the step response of <b>u</b> after a step of <b>r</b>, bounded: the metric is computed by an inner
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">StepResponse</a> at every
<b>samplePeriod</b>, and the Property output <b>y</b> is Undefined before the first step, Undecided from a step
to the earliest sample at which the bound is provably met or broken -- an overshoot exceeding its bound, a
level not reached <b>bound</b> after the lower level (rise time) or after the step (delay time), the band left
after the deadline (settling time), a damping or decay ratio known from two or three extrema -- and decided
at the window's close otherwise (the peak is only known then; the steady-state error is read there). The
window closes at the next step of r or <b>T_window</b> after the step; a window that runs to the end of the
run stays Undecided, its running <b>value</b> and margin the evidence. A window closed by the next step is
judged on the previous sample's metrics (the step resets them) and the new window is Undecided from the
sample after. A rise time whose upper level, or a delay time whose half change, is not reached when the window closes
is Violated, also when there is no response at all; so is a settling time when u is outside of the band at the close.
</p>
<p>
The bound of an overshoot, undershoot or steady-state error is a percent of the change |deltaY| when
<b>boundIsPercent</b> (a disturbance step has no base: the property is Undefined), else in u's unit; the bound of a time is in seconds; the damping ratio must be
<em>at least</em> the bound, every other metric <em>at most</em>.
</p>
<p>
A step is a disturbance if the change of the response is below a quarter of its largest deviation or, with
<b>target</b> = Reference, if r steps and yRef does not. Its overshoot is the largest deviation from the reference after the
step, also when the response rests away from the reference, as in a loop without integral action.
</p>
<p>
A rise time and a delay time count from the change of the target. They do not apply to a disturbance: the property is Undefined, so the
requirement stays untested. From rest both times would be 0 and keep any bound, even if the response never returned. Bound the recovery time of
<a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">DisturbanceResponseCheck</a> or the settling time
instead. What was decided before the response got that far from the target stays decided.
</p>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true) is the signed distance of the running metric to
its bound -- <code>bound - value</code>, <code>zeta - bound</code> for the damping ratio -- divided by
<b>scale</b>, followed while the window is open (after an early decision too, so a violated overshoot's
margin reaches the eventual peak's) and held after the close: at every decided sample margin &ge; 0 exactly
when the check holds, and at the window's close it is the margin of the closed window. For a rise time whose upper
level, or a delay time whose half change, is not reached by then, and for a settling time when u is outside of the band then, <b>value</b> is only a lower bound, and a distance to the bound that is still &ge; 0 is
replaced by <code>-bound</code> (at least one <b>samplePeriod</b> below 0). Set
<b>scale</b> to the requirement's tolerance.
</p>
<p>
The metrics are sampled, so an instant is known to one <b>samplePeriod</b>. Where a step-response requirement
is also evaluated on the stored trajectory after the run (at the full resolution of the result), the decided
Property and the margin of this block agree with that evaluation to one sampling period in time. A target
<em>the response's final value</em> is only known after the run and is not offered here.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.StepResponse\">Examples.Elementary.StepResponse</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "07d17b66b5bc6dfb5c27fa4221cb4f251cf7eca211bcf19f2c66c8f109575beb",
      effects = {
        __CMP_Effect(id = "fixed-step-response-check.overshoot", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.overshoot/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric Overshoot. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 30, 50, 0.3, 0.5, 0.15, 0.25; boundIsPercent = true, false; samplePeriod = 1, 0.01; T_window = 4, 8; band = 0.05; threshold = 0, 1, 1.5; scale = 1, 10; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1, 1 + 0.01*(time - 1); computeMargin = false",
            evidence = "report sec 3.5; 18 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.overshoot/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric Overshoot. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute; 2.1 absolute, checked in every establishing test",
            domain = "as run: bound = 30, 50, 0.3, 0.15, 0.25; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1, 10; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 7 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.overshoot/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric Overshoot. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute; 2.1 absolute, checked in every establishing test",
            domain = "as run: bound = 30, 50, 0.3; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1, 10; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.undershoot", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.undershoot/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric Undershoot. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 10, 25, 50, 0.4; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.undershoot/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric Undershoot. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute; 2.1 absolute, checked in every establishing test",
            domain = "as run: bound = 10, 25, 0.4; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.undershoot/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric Undershoot. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "2.1 absolute, checked in every establishing test",
            domain = "as run: bound = 10, 25; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 2 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.rise-time", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.rise-time/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric RiseTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 1, 2, 3, 5, 0.3; boundIsPercent = true; samplePeriod = 1, 0.01; T_window = 1, 4, 8; band = 0.05; threshold = 0; scale = 1; level1 = 0.1, 0.25; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 25 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.rise-time/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric RiseTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 5, 0.3; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.rise-time/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric RiseTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 5, 0.3; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.delay-time", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.delay-time/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric DelayTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 1, 2, 5, 0.5; boundIsPercent = true, false; samplePeriod = 1, 0.01; T_window = 4, 8; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.delay-time/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric DelayTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 5, 0.5; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.delay-time/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric DelayTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 5, 0.5; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.settling-time", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.settling-time/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric SettlingTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 3, 5, 2.5; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05, 0.15; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true, false",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.settling-time/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric SettlingTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 3, 5, 2.5; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05, 0.15; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true, false",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.settling-time/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric SettlingTime. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 3, 5, 2.5; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05, 0.15; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true, false",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.steady-state-error", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.steady-state-error/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric SteadyStateError. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 5, 50, 0.05; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4, 8; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.steady-state-error/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric SteadyStateError. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute; 2.1 absolute, checked in every establishing test",
            domain = "as run: bound = 5, 0.05; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 2 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.steady-state-error/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric SteadyStateError. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute; 2.1 absolute, checked in every establishing test",
            domain = "as run: bound = 5, 0.05; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 2 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.damping-ratio", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.damping-ratio/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric DampingRatio. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 0, 0.1, 0.3, 0.5; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 10 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.damping-ratio/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric DampingRatio. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 0, 0.1, 0.3, 0.5; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.damping-ratio/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric DampingRatio. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute, checked in every establishing test",
            domain = "as run: bound = 0.1, 0.5; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 2 tests in Testing.ControlResponse.StepResponseCheck")}),
        __CMP_Effect(id = "fixed-step-response-check.decay-ratio", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-step-response-check.decay-ratio/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric DecayRatio. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 0.1, 0.5, 0.05; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 7 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.decay-ratio/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric DecayRatio. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.02 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 0.1, 0.5, 0.05; boundIsPercent = true, false; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true; target = Reference; yRef = 1",
            evidence = "report sec 3.5; 7 tests in Testing.ControlResponse.StepResponseCheck"),
          __CMP_Claim(id = "fixed-step-response-check.decay-ratio/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric DecayRatio. Definition: the metrics of a polygonal response, read off its corner points. The response undershoots to -0.2, reaches the target 1 at 2 s, and has the extrema 0.4, 0.2 and 0.1 beyond it. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.02 in the metric's unit (2 in percent). The second step of r gets no response",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 0.1, 0.5; boundIsPercent = true; samplePeriod = 0.01; T_window = 4; band = 0.05; threshold = 0; scale = 1; level1 = 0.1; level2 = 0.9; bandIsFraction = true",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.StepResponseCheck")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "samples u: instants are known to samplePeriod and peaks to slope * samplePeriod"}));
end StepResponseCheck;
