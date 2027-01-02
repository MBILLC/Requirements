within Requirements.ControlResponse.ReferenceTracking;
block TrackingResponseCheck
  "One metric of a response that follows a moving reference, bounded: Property and margin"
  import Requirements.Types.TrackingMetric;
  extends Requirements.Interfaces.PartialResponseWindowCheck;

  parameter Integer n(min=1, max=3) = 1 "Number of components of u and r: 1 for a ramp or a servo, 2 or 3 for a path; all in the same unit"
    annotation(Evaluate=true);
  Modelica.Blocks.Interfaces.RealInput u[n] "The response"
    annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
  Modelica.Blocks.Interfaces.RealInput r[n] "The reference"
    annotation (Placement(transformation(extent={{-240,-10},{-200,30}})));
  parameter TrackingMetric metric = TrackingMetric.TrackingError "The metric bounded"
    annotation(Evaluate=true);
  parameter Boolean useMoving = false "= true: the Boolean input moving says when the reference moves; false: detected from the speed of r"
    annotation(Evaluate=true, choices(checkBox=true), Dialog(group="Movement"));
  Modelica.Blocks.Interfaces.BooleanInput moving if useMoving "= true while the reference moves (useMoving = true)"
    annotation (Placement(transformation(extent={{-240,-60},{-200,-20}})));
  Modelica.Blocks.Interfaces.RealInput T[3, 3] if orientationMetric "Rotation matrix of the frame (metric = OrientationError)"
    annotation (Placement(transformation(extent={{-240,-100},{-200,-60}})));
  Modelica.Blocks.Interfaces.RealInput TRef[3, 3] if orientationMetric "Rotation matrix of the reference frame, in the same convention"
    annotation (Placement(transformation(extent={{-240,-140},{-200,-100}})));
  parameter Real speedMin = 0 "Speed from which r moves, in r's unit per second; the time lag only counts at this speed or above"
    annotation(Dialog(group="Movement", enable=not useMoving or metric == TrackingMetric.TimeLag));
  parameter SI.Time detectionWindow = samplePeriod "For a reference in steps: the time between two steps. The speed is the slope over this time"
    annotation(Dialog(group="Movement"));
  parameter SI.Time settleTime = 0 "The first part of a movement that does not count"
    annotation(Dialog(group="Movement", enable=not endMetric));
  parameter SI.Time T_end = 0 "The window after the end of a movement; must be given for the end overshoot and the end settling time"
    annotation(Dialog(group="End point", enable=endMetric));
  parameter Real band = 0 "Band around the end point for the end settling time, |u - r| <= band, in u's unit"
    annotation(Dialog(group="End point", enable=metric == TrackingMetric.EndSettlingTime));
  parameter SI.Time lookBack = 0 "For the path error, the path starts this long before the judged instant: how late u may be and still be on the path"
    annotation(Dialog(group="Path", enable=metric == TrackingMetric.PathError));
  parameter SI.Time lookAhead = 0 "The path ends this long after the judged instant: how early u may be; the verdict comes this much later"
    annotation(Dialog(group="Path", enable=metric == TrackingMetric.PathError));
  parameter SI.Time T_path(min=0) = 0 "The path error is judged for this much longer after the end of a movement, the last piece of a late u; the next movement ends it early"
    annotation(Dialog(group="Path", enable=metric == TrackingMetric.PathError));
  final parameter Boolean orientationMetric = metric == TrackingMetric.OrientationError "The metric needs the rotation matrices"
    annotation(Evaluate=true);
  final parameter Boolean endMetric = metric == TrackingMetric.EndOvershoot or metric == TrackingMetric.EndSettlingTime
    "The metric is judged after the end of a movement"
    annotation(Evaluate=true);
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse response(
    n=n, computeOrientationError=orientationMetric, computePathError=metric == TrackingMetric.PathError, lookBack=lookBack, lookAhead=lookAhead, T_path=T_path, useMoving=useMoving, speedMin=speedMin, detectionWindow=detectionWindow, settleTime=settleTime,
    T_end=if endMetric then T_end else 2*detectionWindow, band=band, samplePeriod=samplePeriod)
    "Computes the metrics of u for each movement of r"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));
equation
  assert(metric <> TrackingMetric.TimeLag or speedMin > 0, "TrackingResponseCheck: speedMin > 0 required for the time lag");
  assert(not (metric == TrackingMetric.PathError or metric == TrackingMetric.SpeedError) or n >= 2, "TrackingResponseCheck: n = 2 or 3 required for the path error and the speed error");
  assert(not orientationMetric or n == 3, "TrackingResponseCheck: n = 3 required for the orientation error");
  connect(u, response.u)
    annotation (Line(points={{-220,60},{-120,60},{-120,12},{-64,12}}, color={0,0,127}));
  connect(r, response.r)
    annotation (Line(points={{-220,10},{-140,10},{-140,2},{-64,2}}, color={0,0,127}));
  connect(moving, response.moving)
    annotation (Line(points={{-220,-40},{-140,-40},{-140,-8},{-64,-8}}, color={255,0,255}));
  connect(T, response.T)
    annotation (Line(points={{-220,-80},{-130,-80},{-130,-16},{-64,-16}}, color={0,0,127}));
  connect(TRef, response.TRef)
    annotation (Line(points={{-220,-120},{-120,-120},{-120,-24},{-64,-24}}, color={0,0,127}));
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    opened := response.opens[Integer(metric)];
    closed := response.closes[Integer(metric)];
    judged := response.value[Integer(metric)];
    growing := metric <> TrackingMetric.RMSTrackingError;
    unreached := metric == TrackingMetric.EndSettlingTime and not response.endInBand;
  end when;
  annotation (defaultComponentName="trackingCheck1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Line(points={{-170,-76},{-90,-76},{60,-18},{170,-18}}, color={0,140,72}, pattern=LinePattern.Dash),
        Line(points={{-170,-76},{-80,-76},{-50,-70},{90,-14},{110,-12},{130,-18},{170,-18}}, color={0,0,255}, thickness=0.5)}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
property = <b>TrackingResponseCheck</b>(u=..., r=..., metric=..., bound=..., speedMin=...).y;
</p></blockquote>

<h4>Description</h4>
<p>
One metric of a response <b>u</b> that follows a moving reference <b>r</b> must be at most <b>bound</b>. The metrics
(<a href=\"modelica://Requirements.Types.TrackingMetric\">TrackingMetric</a>) and the movement are those of
<a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponse\">TrackingResponse</a>. The bound is in seconds for the
time lag and the end settling time, in rad for the orientation error, in u's unit per second for the speed error, and in u's unit for
the others. A value on the bound satisfies the check.
</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
<tr><th>metric</th><th>n</th><th>needs</th><th>Undecided from</th><th>Violated</th><th>Satisfied</th></tr>
<tr><td>TrackingError</td><td>1 to 3</td><td></td><td rowspan=\"5\">the first sample that counts, settleTime after the start of a movement</td><td>as soon as the bound is exceeded</td><td rowspan=\"5\">at the end of the movement</td></tr>
<tr><td>RMSTrackingError</td><td>1 to 3</td><td></td><td>at the end of the movement</td></tr>
<tr><td>TimeLag</td><td>1 to 3</td><td>speedMin</td><td>as soon as the bound is exceeded</td></tr>
<tr><td>SpeedError</td><td>2, 3</td><td></td><td>as soon as the bound is exceeded</td></tr>
<tr><td>OrientationError</td><td>3</td><td>T, TRef</td><td>as soon as the bound is exceeded</td></tr>
<tr><td>PathError</td><td>2, 3</td><td>lookBack, lookAhead, T_path</td><td>the same, lookAhead later</td><td>as soon as the bound is exceeded, lookAhead later</td><td>T_path + lookAhead after the end, or when the next movement starts, lookAhead later</td></tr>
<tr><td>EndOvershoot</td><td>1 to 3</td><td>T_end</td><td rowspan=\"2\">the end of a movement</td><td>as soon as the bound is exceeded</td><td>T_end after the end</td></tr>
<tr><td>EndSettlingTime</td><td>1 to 3</td><td>T_end, band</td><td>as soon as u is outside of the band later than bound after the end, or if it is outside when the window closes</td>
    <td>T_end after the end, with u in the band</td></tr>
</table>
<p>
The Property output <b>y</b> is Undefined before. A decision holds until the next movement is judged. Each movement is judged by itself, so
one violation is enough to fail the requirement. A movement that is shorter than <b>settleTime</b> is not judged: y stays as it was,
Undefined if nothing was judged before. A run that ends before the decision leaves y Undecided, and the requirement is untested.
</p>
<p>
If the next movement starts inside the window after an end, the window closes there. The end settling time is then Violated if u was still
outside of the band, also if the bound had not passed.
</p>
<h4>The last piece of the path</h4>
<p>
A late tool is still on its way when the reference stops. The path error does not judge this piece with the default <b>T_path</b> = 0. Take
T_path, and lookBack too, longer than the largest time lag, and let the run last until T_path + lookAhead after the end of the movement;
otherwise y stays Undecided. T_path acts on the path error only. The exact rule is in
<a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponse\">TrackingResponse</a>.
</p>
<h4>Which metric</h4>
<p>
The path error does not notice a tool that is late but on its path. State a tracking error, a time lag or a time limit beside it. The time
lag says how late u is, whatever the speed; the tracking error of a loop with a constant lag grows with the speed.
</p>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true) is <code>(bound - value)/scale</code>, with <b>value</b> the running
metric. At every decided sample it is &ge; 0 exactly when the check holds. If the window after the end closes with u outside of the band, a
margin that is still &ge; 0 is replaced by <code>-bound/scale</code> (at least one samplePeriod below 0). Set <b>scale</b> to the
requirement's tolerance.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking\">Examples.Elementary.ReferenceTracking</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2027-01-02T13:08:24Z",
      semanticHash = "a856a8ba5865a52c261257338b3cc05b64aff8f0cf373ac25abaf3fa1ab223d9",
      effects = {
        __CMP_Effect(id = "control-tracking-response-check.tracking-error", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.tracking-error/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric TrackingError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 0.1, 0.3, 0.5, 0.8, 0.9, 1.2, 1.3; speedMin = 1, 0.5, 0.25; samplePeriod = 1, 0.01; settleTime = 2, 1.5, 3.5; scale = 10; computeMargin = false; useMoving = true; detectionWindow = 0.1; n = 2; T_path = 1",
            evidence = "report sec 3.5; 26 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.tracking-error/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric TrackingError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 0.3, 0.5, 0.8, 0.9, 1.2, 1.3; speedMin = 0.5; samplePeriod = 0.01; settleTime = 1.5; scale = 10; useMoving = true; detectionWindow = 0.1; n = 2; T_path = 1",
            evidence = "report sec 3.5; 13 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.tracking-error/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric TrackingError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.003 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 0.3, 0.5, 0.8, 0.9, 1.2, 1.3; speedMin = 0.5; samplePeriod = 0.01; settleTime = 1.5; scale = 10; useMoving = true; detectionWindow = 0.1; n = 2; T_path = 1",
            evidence = "report sec 3.5; 13 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.rms-tracking-error", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.rms-tracking-error/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric RMSTrackingError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 1, 0.4, 0.8, 0.05; speedMin = 0.5; samplePeriod = 0.01; settleTime = 3.5",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.rms-tracking-error/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric RMSTrackingError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 0.4, 0.8; speedMin = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.rms-tracking-error/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric RMSTrackingError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 0.4, 0.8; speedMin = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.time-lag", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.time-lag/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric TimeLag. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 1, 0.4, 0.5, 0.6, 0.05, 0.55; speedMin = 1, 0.2, 0.5, 0.01; samplePeriod = 1, 0.01; useMoving = true; detectionWindow = 0.1; n = 2; settleTime = 3.5",
            evidence = "report sec 3.5; 12 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.time-lag/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric TimeLag. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 0.4, 0.5, 0.6, 0.55; speedMin = 1, 0.2, 0.5; samplePeriod = 1, 0.01; useMoving = true; detectionWindow = 0.1; n = 2",
            evidence = "report sec 3.5; 10 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.time-lag/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric TimeLag. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 0.4, 0.5, 0.6, 0.55; speedMin = 1, 0.2, 0.5; samplePeriod = 1, 0.01; useMoving = true; detectionWindow = 0.1; n = 2",
            evidence = "report sec 3.5; 10 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.end-overshoot", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.end-overshoot/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric EndOvershoot. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 0.3, 0.5; speedMin = 0.5, 0.25; samplePeriod = 1, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; n = 2",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.end-overshoot/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric EndOvershoot. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 0.3, 0.5; speedMin = 0.5, 0.25; samplePeriod = 1, 0.01; T_end = 2, 4; band = 0.2, 0.25; n = 2",
            evidence = "report sec 3.5; 6 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.end-overshoot/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric EndOvershoot. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 0.3, 0.5; speedMin = 0.5, 0.25; samplePeriod = 1, 0.01; T_end = 2, 4; band = 0.2, 0.25; n = 2",
            evidence = "report sec 3.5; 6 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.end-settling-time", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.end-settling-time/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric EndSettlingTime. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: bound = 1, 2, 3, 4, 5, 0.5, 0.8, 1.5, 0.25; speedMin = 0.5, 0.25; samplePeriod = 1, 0.01; T_end = 2, 4; band = 0.1, 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2",
            evidence = "report sec 3.5; 15 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.end-settling-time/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric EndSettlingTime. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 2, 3, 5, 0.5, 0.8, 1.5, 0.25; speedMin = 0.5, 0.25; samplePeriod = 1, 0.01; T_end = 2, 4; band = 0.1, 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2",
            evidence = "report sec 3.5; 13 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.end-settling-time/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric EndSettlingTime. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: bound = 1, 2, 3, 5, 0.5, 0.8, 1.5, 0.25; speedMin = 0.5, 0.25; samplePeriod = 1, 0.01; T_end = 2, 4; band = 0.1, 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2",
            evidence = "report sec 3.5; 13 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.path-error", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.path-error/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric PathError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: n = 2, 3; bound = 0.2, 0.3, 0.5, 0.6; speedMin = 0, 0.5, 0.25; samplePeriod = 1, 0.01; lookBack = 0, 1, 4, 0.2, 0.3, 0.5; lookAhead = 0, 1, 4, 0.2, 0.5, 0.6; useMoving = true; settleTime = 1, 1.5, 3.5, 0.93; T_path = 0, 1, 2, 5, 0.05; detectionWindow = 0.1",
            evidence = "report sec 3.5; 40 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.path-error/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric PathError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: n = 2, 3; bound = 0.2, 0.3, 0.5, 0.6; speedMin = 0, 0.5, 0.25; samplePeriod = 1, 0.01; lookBack = 0, 1, 4, 0.2, 0.3; lookAhead = 0, 1, 4, 0.2, 0.6; useMoving = true; settleTime = 1, 1.5; T_path = 0, 1, 2, 5, 0.05; detectionWindow = 0.1",
            evidence = "report sec 3.5; 32 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.path-error/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric PathError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: n = 2, 3; bound = 0.2, 0.3, 0.5, 0.6; speedMin = 0, 0.5, 0.25; samplePeriod = 1, 0.01; lookBack = 0, 1, 4, 0.2, 0.3; lookAhead = 0, 1, 4, 0.2, 0.6; useMoving = true; settleTime = 1, 1.5; T_path = 0, 1, 2, 5, 0.05; detectionWindow = 0.1",
            evidence = "report sec 3.5; 32 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.speed-error", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.speed-error/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric SpeedError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: n = 2; bound = 0.4, 0.6, 0.05; speedMin = 0.5; samplePeriod = 0.01; settleTime = 3.5",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.speed-error/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric SpeedError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: n = 2; bound = 0.4, 0.6; speedMin = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.speed-error/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric SpeedError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "1e-06 absolute, checked in every establishing test",
            domain = "as run: n = 2; bound = 0.4, 0.6; speedMin = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 4 tests in Testing.ControlResponse.TrackingResponseCheck")}),
        __CMP_Effect(id = "control-tracking-response-check.orientation-error", provides = {"y",
          "value",
          "margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response-check.orientation-error/verdict",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant, for the metric OrientationError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: n = 3; bound = 0.05, 0.15; speedMin = 0.5; samplePeriod = 0.01; settleTime = 3.5",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.orientation-error/value",
            referent = "closed-form",
            statement = "The value of the metric equals the value computed outside the library from the definition, at every check instant, for the metric OrientationError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: n = 3; bound = 0.05, 0.15; speedMin = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 2 tests in Testing.ControlResponse.TrackingResponseCheck"),
          __CMP_Claim(id = "control-tracking-response-check.orientation-error/margin",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant, for the metric OrientationError. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03. On the way back, from 7 s to 10 s, the response is 0.2 s late, 0.4 above the reference, and does not pass the end point",
            tolerance = "1e-06 absolute, checked in every establishing test",
            domain = "as run: n = 3; bound = 0.05, 0.15; speedMin = 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 2 tests in Testing.ControlResponse.TrackingResponseCheck")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid",
        "samples u and r: instants are known to samplePeriod and values to slope * samplePeriod; a pause of the movement shorter than samplePeriod is not seen",
        "the path error covers the samples of the movement and those up to T_path after it: with the default T_path = 0 the last piece of the path that a late response follows after the end of the movement is not judged",
        "the time lag has no meaning near rest and is evaluated at speedMin and above only"}));
end TrackingResponseCheck;
