within Requirements.ControlResponse.DisturbanceRejection;
block DisturbanceResponse
  "Running metrics of the deviation u - yRef after a disturbance, sampled: peak and residual deviation, recovery time, return overshoot"

  Modelica.Blocks.Interfaces.RealInput u "The controlled variable"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
  Modelica.Blocks.Interfaces.RealInput yRef "The reference; the deviation is always counted from its current value"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  parameter Boolean useEvent = false "= true: a rising edge of the Boolean input event is the disturbance; false: a step of d"
    annotation(Evaluate=true, choices(checkBox=true));
  Modelica.Blocks.Interfaces.RealInput d if not useEvent "The disturbance signal (useEvent = false)"
    annotation (Placement(transformation(extent={{-140,-80},{-100,-40}})));
  Modelica.Blocks.Interfaces.BooleanInput event if useEvent "The disturbance as an event: its rising edge counts (useEvent = true)"
    annotation (Placement(transformation(extent={{-140,-120},{-100,-80}})));
  parameter SI.Time T_window "The window: it closes T_window after the disturbance, or at the next disturbance";
  parameter Real band "Band around the reference, |u - yRef| <= band, in u's unit";
  parameter Real threshold = 0 "A disturbance is a change of d between two samples of at least this, in d's unit; must be given (> 0) unless useEvent = true"
    annotation(Dialog(enable=not useEvent));
  parameter SI.Time samplePeriod = 1e-3
    "The metrics are evaluated at this period (at the half-periods, off a result grid of the same period); the return into the band is interpolated between two samples";

  Modelica.Blocks.Interfaces.BooleanOutput active "= true while the window of a disturbance is open"
    annotation (Placement(transformation(extent={{100,80},{120,100}})));
  Modelica.Blocks.Interfaces.BooleanOutput closed "= true at the sample that closes a window (the next disturbance, or T_window after the disturbance)"
    annotation (Placement(transformation(extent={{100,60},{120,80}})));
  Modelica.Blocks.Interfaces.IntegerOutput nEvents "Number of disturbances seen so far"
    annotation (Placement(transformation(extent={{100,40},{120,60}})));
  Modelica.Blocks.Interfaces.RealOutput deviation "u - yRef at the last sample"
    annotation (Placement(transformation(extent={{100,20},{120,40}})));
  Modelica.Blocks.Interfaces.RealOutput peakDeviation "The largest |u - yRef| since the disturbance"
    annotation (Placement(transformation(extent={{100,0},{120,20}})));
  Modelica.Blocks.Interfaces.RealOutput recoveryTime(unit="s") "The last return into the band, relative to the disturbance (the time since the disturbance while outside; 0 if the band was never left)"
    annotation (Placement(transformation(extent={{100,-20},{120,0}})));
  Modelica.Blocks.Interfaces.RealOutput residualDeviation "|u - yRef| at the last sample of the window"
    annotation (Placement(transformation(extent={{100,-40},{120,-20}})));
  Modelica.Blocks.Interfaces.RealOutput returnOvershoot "The largest deviation on the side opposite to the first excursion out of the band (0 without an excursion)"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}})));
  Modelica.Blocks.Interfaces.RealOutput peakPerUnit "peakDeviation/|stepSize|, the peak deviation of a linear loop for a unit step of d (0 for an event, which has no size)"
    annotation (Placement(transformation(extent={{100,-80},{120,-60}})));
  Modelica.Blocks.Interfaces.BooleanOutput outsideAtStart "= true if u was outside of the band at the last sample before the disturbance"
    annotation (Placement(transformation(extent={{100,-100},{120,-80}})));
  Modelica.Blocks.Interfaces.BooleanOutput cutShort "= true if the last closed window was closed by the next disturbance";
  Modelica.Blocks.Interfaces.BooleanOutput inBand "= true if |u - yRef| <= band at the last sample of the window";
  Modelica.Blocks.Interfaces.RealOutput tEvent(unit="s") "Sample at which the last disturbance was seen (-1 before the first)";
  Modelica.Blocks.Interfaces.RealOutput stepSize "Change of d at the last disturbance (0 for an event)";
protected
  Modelica.Blocks.Interfaces.RealInput dInternal "d, or 0 with an event"
    annotation (Placement(transformation(extent={{-80,-70},{-60,-50}})));
  Modelica.Blocks.Interfaces.BooleanInput eventInternal "event, or false without one"
    annotation (Placement(transformation(extent={{-80,-110},{-60,-90}})));
  discrete Integer nEdges "Rising edges of event so far; an event between two samples is not lost";
  discrete Integer nEdgesS "nEdges at the last sample";
  discrete Real dS "d at the last sample";
  discrete Boolean eventNow "A disturbance was seen at this sample";
  discrete Integer side "Side of the first excursion out of the band (0: none yet)";
initial equation
  nEdges = 0;
  nEdgesS = 0;
  dS = dInternal;
  eventNow = false;
  side = 0;
  active = false;
  closed = false;
  nEvents = 0;
  deviation = u - yRef;
  peakDeviation = 0;
  recoveryTime = 0;
  residualDeviation = 0;
  returnOvershoot = 0;
  peakPerUnit = 0;
  outsideAtStart = false;
  cutShort = false;
  inBand = true;
  tEvent = -1;
  stepSize = 0;
equation
  assert(T_window > 0, "DisturbanceResponse: T_window > 0 required");
  assert(samplePeriod > 0, "DisturbanceResponse: samplePeriod > 0 required");
  assert(band >= 0, "DisturbanceResponse: band >= 0 required");
  assert(useEvent or threshold > 0, "DisturbanceResponse: threshold > 0 required. State the size of a step of d that counts as a disturbance, or use an event (useEvent = true)");
  connect(d, dInternal)
    annotation (Line(points={{-120,-60},{-70,-60}}, color={0,0,127}));
  connect(event, eventInternal)
    annotation (Line(points={{-120,-100},{-70,-100}}, color={255,0,255}));
  if useEvent then
    dInternal = 0;
  else
    eventInternal = false;
  end if;
  when eventInternal then
    nEdges = pre(nEdges) + 1;
  end when;
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    // noEvent: Modelon Impact compares with a tolerance otherwise and misses a step of exactly the threshold
    eventNow := if useEvent then nEdges > pre(nEdgesS) else
      noEvent(abs(dInternal - pre(dS)) >= threshold*(1 - 1e-12));
    closed := pre(active) and (eventNow or time >= pre(tEvent) + T_window - 1e-9*samplePeriod);
    if closed then
      cutShort := eventNow;
    end if;
    deviation := u - yRef;
    if eventNow then
      // the metrics start again; a check block reads those of the window that this disturbance closes with pre()
      nEvents := pre(nEvents) + 1;
      tEvent := time;
      stepSize := dInternal - pre(dS);
      outsideAtStart := noEvent(abs(pre(deviation)) > band);
      side := if not outsideAtStart then 0 elseif pre(deviation) > 0 then 1 else -1;
      peakDeviation := 0;
      recoveryTime := 0;
      returnOvershoot := 0;
      inBand := true;
    end if;
    if eventNow or pre(active) then
      residualDeviation := abs(deviation);
      peakDeviation := max(peakDeviation, residualDeviation);
      peakPerUnit := if useEvent then 0 else peakDeviation/abs(stepSize);
      if noEvent(residualDeviation > band) then
        recoveryTime := time - tEvent;
        inBand := false;
        if side == 0 then
          side := if deviation > 0 then 1 else -1;
        end if;
      else
        if not inBand then
          // back inside: the edge of the band was passed between the two samples
          recoveryTime := time - tEvent - samplePeriod*(band - residualDeviation)/(abs(pre(deviation)) - residualDeviation);
        end if;
        inBand := true;
      end if;
      returnOvershoot := max(returnOvershoot, -side*deviation);
    end if;
    active := eventNow or (pre(active) and not closed);
    dS := dInternal;
    nEdgesS := nEdges;
  end when;
  annotation (defaultComponentName="disturbanceResponse1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Rectangle(extent={{-100,100},{100,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Line(points={{-80,30},{-50,30},{-36,-20},{-24,-46},{-8,-20},{10,24},{26,44},{46,36},{80,30}}, color={0,0,255}, thickness=0.5, smooth=Smooth.Bezier),
        Line(points={{-80,30},{80,30}}, color={0,140,72}, pattern=LinePattern.Dash),
        Text(extent={{-100,-70},{100,-100}}, textColor={0,0,0}, textString="disturbance response")}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
metrics = <b>DisturbanceResponse</b>(u=..., yRef=..., d=..., threshold=..., T_window=..., band=...);
</p></blockquote>

<h4>Description</h4>
<p>
The running metrics of the deviation <code>e = u - yRef</code> after a disturbance, evaluated at every <b>samplePeriod</b>. The
deviation is always counted from the current value of the reference, so a loop without integral action, which rests away from its
reference, has that offset in every metric.
</p>
<p>
A disturbance is a change of <b>d</b> between two samples of at least <b>threshold</b> or, with <b>useEvent</b> = true, a rising
edge of <b>event</b>, for a disturbance that is not one signal: a load that is connected, a valve that sticks. An event between two
samples is seen at the next one. A disturbance opens a window. It closes <b>T_window</b> later, or at the next disturbance; output
<b>cutShort</b> tells which. The window has no default: it is part of the requirement. So is the size of
the step: <b>threshold</b> must be given, unless the disturbance is an event.
</p>
<ul>
<li> <b>peakDeviation</b>: the largest |e|. <b>peakPerUnit</b> is the same per unit of the step of d; two linear loops with
     different loads compare by it.</li>
<li> <b>recoveryTime</b>: the time from the disturbance to the last return into the band |e| &le; <b>band</b>. While u is outside
     it is the time since the disturbance.</li>
<li> <b>residualDeviation</b>: |e| at the last sample of the window.</li>
<li> <b>returnOvershoot</b>: the largest deviation on the side opposite to the first excursion out of the band; 0 as long as u has
     not left the band.</li>
</ul>
<p>
After the window the metrics hold their values until the next disturbance. If u was already outside of the band at the last sample
before the disturbance, <b>outsideAtStart</b> is true and the first excursion is the one at the start: the metrics then also hold
what was left from before.
</p>
<h4>Limitations</h4>
<p>
An instant is known to one <b>samplePeriod</b>, a peak to the slope of u times <b>samplePeriod</b>. A disturbance that changes
gradually is only seen if it changes by the threshold between two samples; use an event for it. A pulse of d that starts and ends
between two samples is not seen.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection\">Examples.Elementary.DisturbanceRejection</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2027-01-02T13:08:24Z",
      semanticHash = "762136dcd5c4792390c4bcc64600fe66a5ba6387e41fb22968604130570fafd0",
      effects = {
        __CMP_Effect(id = "control-disturbance-response.peak-deviation", provides = {"peakDeviation"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.peak-deviation/definition",
            referent = "closed-form",
            statement = "The output peakDeviation equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.recovery-time", provides = {"recoveryTime"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.recovery-time/definition",
            referent = "closed-form",
            statement = "The output recoveryTime equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.residual-deviation", provides = {"residualDeviation"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.residual-deviation/definition",
            referent = "closed-form",
            statement = "The output residualDeviation equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.return-overshoot", provides = {"returnOvershoot"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.return-overshoot/definition",
            referent = "closed-form",
            statement = "The output returnOvershoot equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.peak-per-unit", provides = {"peakPerUnit"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.peak-per-unit/definition",
            referent = "closed-form",
            statement = "The output peakPerUnit equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.step-size", provides = {"stepSize"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.step-size/definition",
            referent = "closed-form",
            statement = "The output stepSize equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.deviation", provides = {"deviation"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.deviation/definition",
            referent = "closed-form",
            statement = "The output deviation equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.t-event", provides = {"tEvent"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.t-event/definition",
            referent = "closed-form",
            statement = "The output tEvent equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "0.025 absolute, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.n-events", provides = {"nEvents"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.n-events/definition",
            referent = "closed-form",
            statement = "The output nEvents equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01; useEvent = true",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.active", provides = {"active"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.active/definition",
            referent = "closed-form",
            statement = "The output active equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.outside-at-start", provides = {"outsideAtStart"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.outside-at-start/definition",
            referent = "closed-form",
            statement = "The output outsideAtStart equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.DisturbanceResponse")}),
        __CMP_Effect(id = "control-disturbance-response.cut-short", provides = {"cutShort"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-disturbance-response.cut-short/definition",
            referent = "closed-form",
            statement = "The output cutShort equals the value computed outside the library from the definition, at every check instant. Definition: the deviation of a polygonal response from its reference, read off the corner points. After the disturbance at 1 s the response falls 0.8 below its reference 1, returns past it by 0.3 and rests 0.02 below it. It is within 0.1 of the reference from 2.1 s to 2.3 s and from 2.9 s on. The block samples every 10 ms, so an instant is known to 10 ms and a peak to slope * 10 ms: the stated tolerance is 0.025",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: yRef = 1; T_window = 4, 4.4; band = 0.1; threshold = 0.5; samplePeriod = 0.4, 0.01",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.DisturbanceResponse")})},
      limitations = {"samples u, yRef and d: instants are known to samplePeriod and peaks to slope * samplePeriod; a step of d that returns between two samples is not seen",
        "a disturbance that changes gradually is seen only if it changes by the threshold between two samples"}));
end DisturbanceResponse;
