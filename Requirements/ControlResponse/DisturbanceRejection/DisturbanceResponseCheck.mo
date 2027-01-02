within Requirements.ControlResponse.DisturbanceRejection;
block DisturbanceResponseCheck
  "One metric of the deviation u - yRef after a disturbance, bounded: Property and margin"
  import Requirements.Types.DisturbanceMetric;
  extends Requirements.Interfaces.PartialResponseWindowCheck;

  Modelica.Blocks.Interfaces.RealInput u "The controlled variable"
    annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
  Modelica.Blocks.Interfaces.RealInput yRef "The reference; the deviation is always counted from its current value"
    annotation (Placement(transformation(extent={{-240,-10},{-200,30}})));
  parameter Boolean useEvent = false "= true: a rising edge of the Boolean input event is the disturbance; false: a step of d"
    annotation(Evaluate=true, choices(checkBox=true));
  Modelica.Blocks.Interfaces.RealInput d if not useEvent "The disturbance signal (useEvent = false)"
    annotation (Placement(transformation(extent={{-240,-60},{-200,-20}})));
  Modelica.Blocks.Interfaces.BooleanInput event if useEvent "The disturbance as an event: its rising edge counts (useEvent = true)"
    annotation (Placement(transformation(extent={{-240,-110},{-200,-70}})));
  parameter DisturbanceMetric metric = DisturbanceMetric.PeakDeviation "The metric bounded";
  parameter SI.Time T_window "The window: it closes T_window after the disturbance, or at the next disturbance";
  parameter Real band "Band around the reference, |u - yRef| <= band, in u's unit";
  parameter Real threshold = 0 "A disturbance is a change of d between two samples of at least this, in d's unit; must be given (> 0) unless useEvent = true"
    annotation(Dialog(enable=not useEvent));
  Modelica.Blocks.Interfaces.BooleanOutput outsideAtStart "= true if u was outside of the band at the last sample before the disturbance"
    annotation (Placement(transformation(extent={{200,-50},{220,-30}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse response(
    useEvent=useEvent, T_window=T_window, band=band, threshold=threshold, samplePeriod=samplePeriod)
    "Computes the metrics of u after each disturbance"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));
equation
  connect(u, response.u)
    annotation (Line(points={{-220,60},{-120,60},{-120,12},{-64,12}}, color={0,0,127}));
  connect(yRef, response.yRef)
    annotation (Line(points={{-220,10},{-140,10},{-140,0},{-64,0}}, color={0,0,127}));
  connect(d, response.d)
    annotation (Line(points={{-220,-40},{-140,-40},{-140,-12},{-64,-12}}, color={0,0,127}));
  connect(event, response.event)
    annotation (Line(points={{-220,-90},{-120,-90},{-120,-20},{-64,-20}}, color={255,0,255}));
  connect(response.outsideAtStart, outsideAtStart)
    annotation (Line(points={{-18,-18},{90,-18},{90,-40},{210,-40}}, color={255,0,255}));
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    opened := response.nEvents > pre(response.nEvents);
    closed := response.closed;
    // a disturbance that closes a window has reset the metrics: the window is judged on those of the sample before
    if metric == DisturbanceMetric.PeakDeviation then
      judged := if opened and closed then pre(response.peakDeviation) else response.peakDeviation;
    elseif metric == DisturbanceMetric.RecoveryTime then
      judged := if opened and closed then pre(response.recoveryTime) else response.recoveryTime;
    elseif metric == DisturbanceMetric.ResidualDeviation then
      judged := if opened and closed then pre(response.residualDeviation) else response.residualDeviation;
    else
      judged := if opened and closed then pre(response.returnOvershoot) else response.returnOvershoot;
    end if;
    growing := metric <> DisturbanceMetric.ResidualDeviation;
    unreached := metric == DisturbanceMetric.RecoveryTime and not (if opened and closed then pre(response.inBand) else response.inBand);
  end when;
  annotation (defaultComponentName="disturbanceCheck1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Line(points={{-170,-30},{-110,-30},{-96,-62},{-84,-78},{-66,-58},{-46,-24},{-26,-14},{0,-24},{40,-30},{170,-30}}, color={0,0,255}, thickness=0.5),
        Line(points={{-170,-30},{170,-30}}, color={0,140,72}, pattern=LinePattern.Dash)}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
property = <b>DisturbanceResponseCheck</b>(u=..., yRef=..., d=..., threshold=..., metric=..., bound=..., T_window=..., band=...).y;
</p></blockquote>

<h4>Description</h4>
<p>
One metric of the deviation <code>u - yRef</code> after a disturbance must be at most <b>bound</b>. The metrics
(<a href=\"modelica://Requirements.Types.DisturbanceMetric\">DisturbanceMetric</a>), the disturbance and its window are those of
<a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse\">DisturbanceResponse</a>.
The bound is in seconds for the recovery time and in u's unit for the others. If the disturbance is a step of <b>d</b>, <b>threshold</b> must
be given: the smallest step that counts.
</p>
<p>
The Property output <b>y</b> is Undefined before the first disturbance and Undecided from a disturbance to the decision:
</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
<tr><th>metric</th><th>Violated</th><th>Satisfied</th></tr>
<tr><td>PeakDeviation</td><td>as soon as the bound is exceeded</td><td>when the window closes</td></tr>
<tr><td>RecoveryTime</td><td>as soon as u is outside of the band later than bound after the disturbance, or when the window closes
    with u outside of the band</td><td>when the window closes with u in the band</td></tr>
<tr><td>ResidualDeviation</td><td>when the window closes</td><td>when the window closes</td></tr>
<tr><td>ReturnOvershoot</td><td>as soon as the bound is exceeded</td><td>when the window closes</td></tr>
</table>
<p>
A value on the bound satisfies the check. The decision holds until the next disturbance. A run that ends inside a window leaves y
Undecided, unless the bound was already exceeded: the requirement is untested, so let the run last longer than the window.
</p>
<p>
The next disturbance closes an open window. The closed window is judged on what was seen until then. For the recovery time u must
be back in the band by then, otherwise the check is Violated, also if the bound had not passed: a loop that is hit again before it
has recovered has not shown that it recovers. The decision lasts one sample; then the window of the new disturbance is Undecided.
</p>
<p>
If u was already outside of the band before the disturbance, the check still judges it, and output <b>outsideAtStart</b> is true.
A loop without integral action after an earlier load is such a case. Read a violation together with this output: it may come from
what was left from before.
</p>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true) is <code>(bound - value)/scale</code>, with <b>value</b> the running
metric. It follows the metric while the window is open, also after an early decision, and holds after the close. At every decided
sample it is &ge; 0 exactly when the check holds. If the window closes outside of the band, the recovery time is only known to be
larger than <b>value</b>; a margin that is still &ge; 0 is then replaced by <code>-bound/scale</code> (at least one
<b>samplePeriod</b> below 0). Set <b>scale</b> to the requirement's tolerance.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection\">Examples.Elementary.DisturbanceRejection</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2027-01-02T13:08:24Z",
      semanticHash = "9178c6f4274fc31ba173cfa5dee1bc8a2af736a1b63ef0f8f958ac0e829879c6",
      effects = {
        __CMP_Effect(id = "control-disturbance-response-check.peak-deviation", provides = {"y",
          "value",
          "margin",
          "outsideAtStart"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response-check.peak-deviation/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric PeakDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1, 1 + 0.1*time; bound = 1, 0.5, 0.6, 0.25; T_window = 4, 8; band = 0.1; threshold = 1, 0.5, 1.5; samplePeriod = 1, 0.01; scale = 10; computeMargin = false; useEvent = true",
            evidence = "report sec 3.5; 18 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.peak-deviation/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric PeakDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1, 1 + 0.1*time; bound = 1, 0.5, 0.6, 0.25; T_window = 4, 8; band = 0.1; threshold = 0.5, 1.5; samplePeriod = 1, 0.01; scale = 10; useEvent = true",
            evidence = "report sec 3.5; 10 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.peak-deviation/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric PeakDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.0025 absolute; 0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1, 1 + 0.1*time; bound = 1, 0.5, 0.6, 0.25; T_window = 4, 8; band = 0.1; threshold = 0.5, 1.5; samplePeriod = 1, 0.01; scale = 10; useEvent = true",
            evidence = "report sec 3.5; 10 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.peak-deviation/outside-at-start",
            referent = "closed-form",
            statement = "The output outsideAtStart equals the value computed outside the library from the definition, at every check instant, for the metric PeakDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.25; T_window = 4; band = 0.1; threshold = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; Testing.ControlResponse.DisturbanceResponseCheck.OutsideAtStart")}),
        __CMP_Effect(id = "control-disturbance-response-check.recovery-time", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response-check.recovery-time/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric RecoveryTime. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 2, 3, 5, 8, 9, 1.2, 1.5, 2.5; T_window = 4, 8; band = 0.1, 0.25; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 10 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.recovery-time/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric RecoveryTime. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 5, 8, 9, 1.2, 1.5, 2.5; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 6 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.recovery-time/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric RecoveryTime. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 5, 8, 9, 1.2, 1.5, 2.5; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 6 tests in Testing.ControlResponse.DisturbanceResponseCheck")}),
        __CMP_Effect(id = "control-disturbance-response-check.residual-deviation", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response-check.residual-deviation/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric ResidualDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.5, 0.05; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.residual-deviation/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric ResidualDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.5, 0.05; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.residual-deviation/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric ResidualDeviation. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.5, 0.05; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.DisturbanceResponseCheck")}),
        __CMP_Effect(id = "control-disturbance-response-check.return-overshoot", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response-check.return-overshoot/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric ReturnOvershoot. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.2, 0.4, 0.125; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.return-overshoot/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric ReturnOvershoot. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.2, 0.4, 0.125; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.DisturbanceResponseCheck"),
          __CMP_Claim(id = "control-disturbance-response-check.return-overshoot/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric ReturnOvershoot. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025. The second disturbance at 6 s gets no response",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; bound = 0.2, 0.4, 0.125; T_window = 4, 8; band = 0.1; threshold = 0.5; samplePeriod = 1, 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.DisturbanceResponseCheck")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "samples u, yRef and d: instants are known to samplePeriod and peaks to slope * samplePeriod; a step of d that returns between two samples is not seen",
        "a disturbance that changes gradually is seen only if it changes by the threshold between two samples"}));
end DisturbanceResponseCheck;
