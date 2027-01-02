within Requirements.ControlResponse.ReferenceTracking;
block TrackingResponse
  "Running metrics of a response that follows a moving reference, sampled: tracking error, time lag, overshoot and settling at the end point"
  import Requirements.Types.TrackingMetric;

  parameter Integer n(min=1, max=3) = 1 "Number of components of u and r: 1 for a ramp or a servo, 2 or 3 for a path; all in the same unit"
    annotation(Evaluate=true);
  Modelica.Blocks.Interfaces.RealInput u[n] "The response"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
  Modelica.Blocks.Interfaces.RealInput r[n] "The reference"
    annotation (Placement(transformation(extent={{-140,-10},{-100,30}})));
  parameter Boolean useMoving = false "= true: the Boolean input moving says when the reference moves; false: detected from the speed of r"
    annotation(Evaluate=true, choices(checkBox=true));
  Modelica.Blocks.Interfaces.BooleanInput moving if useMoving "= true while the reference moves (useMoving = true)"
    annotation (Placement(transformation(extent={{-140,-60},{-100,-20}})));
  parameter Boolean computeOrientationError = false "= true: the inputs T and TRef are the rotation matrices of the two frames"
    annotation(Evaluate=true, choices(checkBox=true));
  Modelica.Blocks.Interfaces.RealInput T[3, 3] if computeOrientationError "Rotation matrix of the frame (computeOrientationError = true)"
    annotation (Placement(transformation(extent={{-140,-100},{-100,-60}})));
  Modelica.Blocks.Interfaces.RealInput TRef[3, 3] if computeOrientationError "Rotation matrix of the reference frame, in the same convention"
    annotation (Placement(transformation(extent={{-140,-140},{-100,-100}})));
  parameter Boolean computePathError = n > 1 "= true: compute the distance to the path of r (n = 2, 3)"
    annotation(Evaluate=true, choices(checkBox=true), Dialog(group="Path"));
  parameter SI.Time lookBack = 0 "The path starts this long before the judged instant: how late u may be and still be on the path"
    annotation(Dialog(group="Path", enable=computePathError));
  parameter SI.Time lookAhead = 0 "The path ends this long after the judged instant: how early u may be; the path error is known this much later"
    annotation(Dialog(group="Path", enable=computePathError));
  parameter SI.Time T_path(min=0) = 0 "The path error is judged for this much longer after the end of a movement; the next movement ends it early"
    annotation(Dialog(group="Path", enable=computePathError));
  parameter Real speedMin = 0 "Speed from which r moves, in r's unit per second; the time lag only counts at this speed or above"
    annotation(Dialog(group="Movement"));
  parameter SI.Time detectionWindow = samplePeriod "For a reference in steps: the time between two steps. The speed is the slope over this time"
    annotation(Dialog(group="Movement"));
  parameter SI.Time settleTime = 0 "The first part of a movement that does not count"
    annotation(Dialog(group="Movement"));
  parameter SI.Time T_end "The window after the end of a movement, for the end point; the next movement closes it early"
    annotation(Dialog(group="End point"));
  parameter Real band = 0 "Band around the end point, |u - r| <= band, in u's unit"
    annotation(Dialog(group="End point"));
  parameter SI.Time samplePeriod = 1e-3
    "The metrics are evaluated at this period (at the half-periods, off a result grid of the same period)";

  Modelica.Blocks.Interfaces.BooleanOutput isMoving "= true while the reference moves"
    annotation (Placement(transformation(extent={{100,80},{120,100}})));
  Modelica.Blocks.Interfaces.BooleanOutput endActive "= true while the window after the end of a movement is open"
    annotation (Placement(transformation(extent={{100,60},{120,80}})));
  Modelica.Blocks.Interfaces.IntegerOutput nMovements "Number of movements seen so far"
    annotation (Placement(transformation(extent={{100,40},{120,60}})));
  Modelica.Blocks.Interfaces.RealOutput error "|u - r| at the last sample"
    annotation (Placement(transformation(extent={{100,20},{120,40}})));
  Modelica.Blocks.Interfaces.RealOutput trackingError = value[Integer(TrackingMetric.TrackingError)] "The largest |u - r| during the movement"
    annotation (Placement(transformation(extent={{100,0},{120,20}})));
  Modelica.Blocks.Interfaces.RealOutput rmsTrackingError = value[Integer(TrackingMetric.RMSTrackingError)] "The root mean square of |u - r| during the movement"
    annotation (Placement(transformation(extent={{100,-20},{120,0}})));
  Modelica.Blocks.Interfaces.RealOutput timeLag(unit="s") = value[Integer(TrackingMetric.TimeLag)] "The largest |lag| during the movement"
    annotation (Placement(transformation(extent={{100,-40},{120,-20}})));
  Modelica.Blocks.Interfaces.RealOutput endOvershoot = value[Integer(TrackingMetric.EndOvershoot)] "The largest excursion beyond the end point, in the direction of arrival"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}})));
  Modelica.Blocks.Interfaces.RealOutput endSettlingTime(unit="s") = value[Integer(TrackingMetric.EndSettlingTime)]
    "The last return into the band around the end point, relative to the end of the movement (the time since then while outside)"
    annotation (Placement(transformation(extent={{100,-80},{120,-60}})));
  Modelica.Blocks.Interfaces.BooleanOutput endInBand "= true if |u - r| <= band at the last sample of the window after the end"
    annotation (Placement(transformation(extent={{100,-100},{120,-80}})));
  Modelica.Blocks.Interfaces.RealOutput lag(unit="s") "The error along the path divided by the reference speed, at the last sample at which it counts (> 0: late, < 0: early)";
  Modelica.Blocks.Interfaces.RealOutput pathError = value[Integer(TrackingMetric.PathError)] "The largest distance to the path of r, of the samples of the movement (0 if not computed)";
  Modelica.Blocks.Interfaces.RealOutput speedError = value[Integer(TrackingMetric.SpeedError)] "The largest difference between the speeds of u and r during the movement";
  Modelica.Blocks.Interfaces.RealOutput orientationError(unit="rad", displayUnit="deg") = value[Integer(TrackingMetric.OrientationError)] "The largest angle between the two frames during the movement (0 if not computed)";
  Modelica.Blocks.Interfaces.RealOutput pathDistance "Distance of u to the path of r, lookAhead ago (0 if not computed)"
    annotation (Placement(transformation(extent={{-38,-80},{-18,-60}})));
  Modelica.Blocks.Interfaces.BooleanOutput cutShort "= true if the last window after an end was closed by the next movement";
  Modelica.Blocks.Interfaces.RealOutput tStart(unit="s") "Sample at which the last movement was seen to start (-1 before the first)";
  Modelica.Blocks.Interfaces.RealOutput tEnd(unit="s") "Sample at which the last movement ended (-1 before the first end)";
  Modelica.Blocks.Interfaces.RealOutput value[nMetrics] "All metrics, in the order of Types.TrackingMetric";
  Modelica.Blocks.Interfaces.BooleanOutput opens[nMetrics] "= true at the sample from which a metric counts";
  Modelica.Blocks.Interfaces.BooleanOutput closes[nMetrics] "= true at the sample at which a metric is complete";
protected
  constant Integer nMetrics = 8 "Number of values of Types.TrackingMetric";
  constant Integer nPeak = 4 "The metrics that are the largest value during the movement: 1 tracking error, 2 time lag, 3 speed error, 4 orientation error";
  constant Integer kError = Integer(TrackingMetric.TrackingError) "Places in value, opens and closes";
  constant Integer kRMS = Integer(TrackingMetric.RMSTrackingError);
  constant Integer kLag = Integer(TrackingMetric.TimeLag);
  constant Integer kPath = Integer(TrackingMetric.PathError);
  constant Integer kSpeed = Integer(TrackingMetric.SpeedError);
  constant Integer kOrientation = Integer(TrackingMetric.OrientationError);
  constant Integer kOver = Integer(TrackingMetric.EndOvershoot);
  constant Integer kSettle = Integer(TrackingMetric.EndSettlingTime);
  constant Real small = 1e-6 "Share of samplePeriod by which two instants may differ";
  final parameter Integer nD(min=1) = if samplePeriod > 0 then max(1, integer(ceil(detectionWindow/samplePeriod - small))) else 1 "The detection window in samples";
  final parameter Integer nAhead(min=0) = if computePathError and samplePeriod > 0 then max(0, integer(ceil(lookAhead/samplePeriod - small))) else 0
    "Samples by which the path error is known later";
  final parameter Integer nExtra(min=0) = if computePathError and samplePeriod > 0 then max(0, integer(ceil(T_path/samplePeriod - small))) else 0
    "Samples after the last one of a movement that count for the path error";
  Requirements.ControlResponse.ReferenceTracking.PathDistance path(n=n, lookBack=lookBack, lookAhead=lookAhead, samplePeriod=samplePeriod) if computePathError
    "Distance of u to the path of r"
    annotation (Placement(transformation(extent={{-70,-80},{-50,-60}})));
  Requirements.ControlResponse.ReferenceTracking.OrientationError orientation if computeOrientationError "Angle between the two frames"
    annotation (Placement(transformation(extent={{-70,-110},{-50,-90}})));
  Modelica.Blocks.Interfaces.RealOutput angle "Angle between the two frames, or 0"
    annotation (Placement(transformation(extent={{-38,-110},{-18,-90}})));
  Modelica.Blocks.Interfaces.BooleanInput movingInternal "moving, or false without it"
    annotation (Placement(transformation(extent={{-80,-50},{-60,-30}})));
  discrete Real uS[n] "u at the last sample";
  discrete Real rS[n] "r at the last sample";
  discrete Real rH[nD + 1, n] "r at the last nD + 1 samples";
  discrete Real uH[nD + 1, n] "u at the last nD + 1 samples";
  discrete Integer iH "Place of the last sample in rH and uH";
  discrete Integer iOld "Place of the oldest sample in rH and uH";
  discrete Real tChange "Last sample at which r changed";
  discrete Real step "Change of r since the sample before";
  discrete Real speed "Speed of r over the detection window";
  discrete Real speedU "Speed of u over the detection window";
  discrete Real speedMax "The highest speed in this movement";
  discrete Real lagSpeed "The higher speed of the last two samples: an end between two samples does not count as a slow movement";
  discrete Real direction[n] "Direction in which r moves";
  discrete Real arrival[n] "Direction of arrival (0: r has not moved)";
  discrete Boolean mover "r moves at this sample";
  discrete Boolean started "A movement starts at this sample";
  discrete Boolean ended "A movement is seen to have ended at this sample";
  discrete Real tMover "Last sample at which r moved";
  discrete Real x[nPeak] "The quantities whose largest value counts, at this sample";
  discrete Boolean counts[nPeak] "This sample counts for them";
  discrete Boolean first[nPeak] "The first sample that counts for them in this movement";
  // a sample between two steps of r only counts when the next step comes: the movement may have ended before it
  discrete Real peak[nPeak] "Largest value up to the last sample at which r moved";
  discrete Real peakLater[nPeak] "Largest value since then";
  discrete Integer nCounted[nPeak] "Number of samples that count, up to the last sample at which r moved";
  discrete Integer nLater[nPeak] "Number of samples that count, since then";
  discrete Real sumSquares "Sum of error^2, up to the last sample at which r moved";
  discrete Real sumSquaresLater "Sum of error^2, since then";
  // the path error is known nAhead samples later: what the samples since then were
  discrete Boolean wasStart[nAhead + 1] "A movement started at the sample";
  discrete Boolean wasMover[nAhead + 1] "r moved at the sample";
  discrete Boolean wasEnd[nAhead + 1] "A movement was seen to have ended at the sample";
  discrete Boolean didCount[nAhead + 1] "The sample counts";
  discrete Integer iw "Place of the last sample in these";
  discrete Integer ij "Place of the sample whose path error is known now";
  discrete Real peakPath "Largest distance to the path up to the last judged sample at which r moved";
  discrete Real peakPathLater "Largest distance since then";
  discrete Integer nPath "Number of samples that count, up to the last judged sample at which r moved";
  discrete Integer nPathLater "Number of samples that count, since then";
  discrete Integer nSince "Judged samples since the last one at which r moved, at most nExtra + 1";
  discrete Boolean pathEnded "The end of the movement is seen and its path error is not complete yet";
  discrete Real pathOfLast "Path error of the movement that the next one closes at this sample";
  // the end point is the last sample at which r moved, as far as known now
  discrete Real tLast "Instant from which the time at the end point counts";
  discrete Real overshoot "Largest excursion since tLast";
  discrete Real settling "Last return into the band since tLast";
  discrete Boolean inBand "u is within the band around r";
  discrete Real beyond "Excursion at this sample";
initial equation
  uS = u;
  rS = r;
  for i in 1:nD + 1 loop
    rH[i, :] = r;
    uH[i, :] = u;
  end for;
  iH = 1;
  iOld = 1;
  tChange = time - detectionWindow;
  step = 0;
  speed = 0;
  speedU = 0;
  speedMax = 0;
  lagSpeed = 0;
  direction = zeros(n);
  arrival = zeros(n);
  mover = false;
  started = false;
  ended = false;
  tMover = time;
  x = zeros(nPeak);
  counts = fill(false, nPeak);
  first = fill(false, nPeak);
  peak = zeros(nPeak);
  peakLater = zeros(nPeak);
  nCounted = zeros(nPeak);
  nLater = zeros(nPeak);
  sumSquares = 0;
  sumSquaresLater = 0;
  wasStart = fill(false, nAhead + 1);
  wasMover = fill(false, nAhead + 1);
  wasEnd = fill(false, nAhead + 1);
  didCount = fill(false, nAhead + 1);
  iw = 1;
  ij = 1;
  peakPath = 0;
  peakPathLater = 0;
  nPath = 0;
  nPathLater = 0;
  nSince = nExtra + 1;
  pathEnded = false;
  pathOfLast = 0;
  tLast = time;
  overshoot = 0;
  settling = 0;
  inBand = true;
  beyond = 0;
  isMoving = false;
  endActive = false;
  nMovements = 0;
  error = sqrt((u - r)*(u - r));
  endInBand = true;
  lag = 0;
  cutShort = false;
  tStart = -1;
  tEnd = -1;
  value = zeros(nMetrics);
  opens = fill(false, nMetrics);
  closes = fill(false, nMetrics);
equation
  assert(n >= 1 and n <= 3, "TrackingResponse: n = 1, 2 or 3 required");
  assert(samplePeriod > 0, "TrackingResponse: samplePeriod > 0 required");
  assert(useMoving or speedMin > 0, "TrackingResponse: speedMin > 0 required to detect a movement");
  assert(speedMin >= 0, "TrackingResponse: speedMin >= 0 required");
  assert(detectionWindow >= samplePeriod*(1 - small), "TrackingResponse: detectionWindow >= samplePeriod required");
  assert(settleTime >= 0, "TrackingResponse: settleTime >= 0 required");
  assert(T_path >= 0, "TrackingResponse: T_path >= 0 required");
  assert(T_end > 0 and (useMoving or T_end > detectionWindow), "TrackingResponse: T_end > 0 and T_end > detectionWindow required");
  assert(band >= 0, "TrackingResponse: band >= 0 required");
  connect(moving, movingInternal)
    annotation (Line(points={{-120,-40},{-70,-40}}, color={255,0,255}));
  connect(u, path.u)
    annotation (Line(points={{-120,60},{-90,60},{-90,-64},{-72,-64}}, color={0,0,127}));
  connect(r, path.r)
    annotation (Line(points={{-120,10},{-94,10},{-94,-76},{-72,-76}}, color={0,0,127}));
  connect(path.distance, pathDistance)
    annotation (Line(points={{-49,-70},{-28,-70}}, color={0,0,127}));
  connect(T, orientation.T)
    annotation (Line(points={{-120,-80},{-96,-80},{-96,-94},{-72,-94}}, color={0,0,127}));
  connect(TRef, orientation.TRef)
    annotation (Line(points={{-120,-120},{-96,-120},{-96,-106},{-72,-106}}, color={0,0,127}));
  connect(orientation.angle, angle)
    annotation (Line(points={{-49,-100},{-28,-100}}, color={0,0,127}));
  if not computePathError then
    pathDistance = 0;
  end if;
  if not computeOrientationError then
    angle = 0;
  end if;
  if not useMoving then
    movingInternal = false;
  end if;
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    // the reference: its change since the last sample, its speed and direction over the detection window
    uS := u;
    rS := r;
    step := sqrt((rS - pre(rS))*(rS - pre(rS)));
    iH := mod(pre(iH), nD + 1) + 1;
    iOld := mod(iH, nD + 1) + 1;
    for k in 1:n loop
      rH[iH, k] := rS[k];
      uH[iH, k] := uS[k];
    end for;
    speed := sqrt((rS - rH[iOld, :])*(rS - rH[iOld, :]));
    direction := (rS - rH[iOld, :])/max(speed, Modelica.Constants.small);
    speed := speed/(nD*samplePeriod);
    speedU := sqrt((uS - uH[iOld, :])*(uS - uH[iOld, :]))/(nD*samplePeriod);
    lagSpeed := max(speed, pre(speed));

    // the movement (noEvent here and below: Modelon Impact compares with a tolerance otherwise, and a value on its limit is misjudged)
    mover := if useMoving then movingInternal else
      noEvent(step > 0 and step >= speedMin*min(time - pre(tChange), detectionWindow)*(1 - 1e-9));
    if noEvent(step > 0) then
      tChange := time;
    end if;
    started := mover and not pre(isMoving);
    ended := pre(isMoving) and not mover and (useMoving or noEvent(time - pre(tMover) >= detectionWindow - small*samplePeriod));
    if mover then
      tMover := time;
    end if;
    isMoving := mover or (pre(isMoving) and not ended);
    opens := fill(false, nMetrics);
    closes := fill(false, nMetrics);
    error := sqrt((uS - rS)*(uS - rS));

    // the metrics of the movement
    if started then
      nMovements := pre(nMovements) + 1;
      tStart := time;
      speedMax := 0;
      peak := zeros(nPeak);
      peakLater := zeros(nPeak);
      nCounted := zeros(nPeak);
      nLater := zeros(nPeak);
      sumSquares := 0;
      sumSquaresLater := 0;
      value[kRMS] := 0;
    end if;
    if isMoving then
      x[1] := error;
      counts[1] := noEvent(time >= tStart + settleTime - small*samplePeriod);
      // the slope of the sample in which r starts is too small, and the one before is 0
      counts[2] := counts[1] and noEvent(speed > 0 and pre(speed) > 0 and speed >= speedMin*(1 - 1e-9));
      if counts[2] then
        lag := ((rS - uS)*direction)/lagSpeed;
      end if;
      x[2] := abs(lag);
      // the speed of r at the last two samples: r may have stopped between them
      counts[3] := counts[1] and not noEvent(speed > 0 and pre(speed) <= 0);
      x[3] := max(0, max(speedU - lagSpeed, min(speed, pre(speed)) - speedU));
      counts[4] := counts[1];
      x[4] := angle;
      for i in 1:nPeak loop
        if counts[i] then
          peakLater[i] := max(peakLater[i], x[i]);
          nLater[i] := nLater[i] + 1;
        end if;
        if mover then
          first[i] := nCounted[i] == 0 and nLater[i] > 0;
          peak[i] := max(peak[i], peakLater[i]);
          nCounted[i] := nCounted[i] + nLater[i];
        end if;
      end for;
      if counts[1] then
        sumSquaresLater := sumSquaresLater + error^2;
      end if;
      if mover then
        opens[kError] := first[1];
        opens[kRMS] := first[1];
        opens[kLag] := first[2];
        opens[kSpeed] := first[3];
        opens[kOrientation] := first[4];
        sumSquares := sumSquares + sumSquaresLater;
        value[kRMS] := sqrt(sumSquares/max(1, nCounted[1]));
        sumSquaresLater := 0;
        peakLater := zeros(nPeak);
        nLater := zeros(nPeak);
      end if;
    end if;
    value[kError] := peak[1];
    value[kLag] := peak[2];
    value[kSpeed] := peak[3];
    value[kOrientation] := peak[4];
    if ended then
      closes[kError] := nCounted[1] > 0;
      closes[kRMS] := nCounted[1] > 0;
      closes[kLag] := nCounted[2] > 0;
      closes[kSpeed] := nCounted[3] > 0;
      closes[kOrientation] := nCounted[4] > 0;
    end if;

    // the path error, in the same way for the sample nAhead ago
    iw := mod(pre(iw), nAhead + 1) + 1;
    ij := mod(iw, nAhead + 1) + 1;
    wasStart[iw] := started;
    wasMover[iw] := mover;
    wasEnd[iw] := ended;
    didCount[iw] := isMoving and counts[1];
    if wasStart[ij] then
      // the next movement: the one before is judged up to here, this sample belongs to the new one
      closes[kPath] := pathEnded;
      pathOfLast := peakPath;
      pathEnded := false;
      peakPath := 0;
      peakPathLater := 0;
      nPath := 0;
      nPathLater := 0;
    end if;
    nSince := if wasMover[ij] then 0 else min(nSince + 1, nExtra + 1);
    pathEnded := pathEnded or (wasEnd[ij] and nPath > 0);
    if didCount[ij] or (pathEnded and nSince <= nExtra) then
      peakPathLater := max(peakPathLater, pathDistance);
      nPathLater := nPathLater + 1;
    end if;
    // the first nExtra samples after the last movement of r count in any case
    if wasMover[ij] or (nPath > 0 and nSince <= nExtra) then
      opens[kPath] := nPath == 0 and nPathLater > 0;
      peakPath := max(peakPath, peakPathLater);
      nPath := nPath + nPathLater;
      peakPathLater := 0;
      nPathLater := 0;
    end if;
    value[kPath] := if closes[kPath] then pathOfLast else peakPath;
    if pathEnded and nSince >= nExtra then
      closes[kPath] := true;
      pathEnded := false;
    end if;

    // the end point: counted anew from every sample that can be the end of the movement
    if isMoving or ended then
      speedMax := max(speedMax, speed);
      if started then
        arrival := zeros(n);
      end if;
      if noEvent(speed > 1e-3*speedMax) then
        arrival := direction;
      end if;
    end if;
    if mover or (useMoving and ended) then
      tLast := time;
      overshoot := 0;
      settling := 0;
      inBand := true;
    end if;
    beyond := if noEvent(arrival*arrival > 0) then (uS - rS)*arrival else error;
    overshoot := max(overshoot, beyond);
    if noEvent(error > band) then
      settling := time - tLast;
      inBand := false;
    else
      if not inBand then
        // back inside: the edge of the band was passed between the two samples
        settling := time - tLast - samplePeriod*(band - error)/(pre(error) - error);
      end if;
      inBand := true;
    end if;
    if ended then
      tEnd := tLast;
      opens[kOver] := true;
      opens[kSettle] := true;
    elseif pre(endActive) then
      closes[kOver] := started or noEvent(time >= tEnd + T_end - small*samplePeriod);
      closes[kSettle] := closes[kOver];
    end if;
    if closes[kOver] then
      cutShort := started;
    end if;
    if ended or (pre(endActive) and not started) then
      value[kOver] := overshoot;
      value[kSettle] := settling;
      endInBand := inBand;
    end if;
    endActive := ended or (pre(endActive) and not closes[kOver]);
  end when;
  annotation (defaultComponentName="trackingResponse1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Rectangle(extent={{-100,100},{100,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Line(points={{-80,-40},{-46,-40},{30,50},{80,50}}, color={0,140,72}, pattern=LinePattern.Dash),
        Line(points={{-80,-40},{-40,-40},{-24,-30},{46,56},{60,58},{70,50},{80,50}}, color={0,0,255}, thickness=0.5),
        Text(extent={{-100,-70},{100,-100}}, textColor={0,0,0}, textString="tracking response")}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
metrics = <b>TrackingResponse</b>(u=..., r=..., speedMin=..., T_end=..., band=...);
</p></blockquote>

<h4>Description</h4>
<p>
The running metrics of a response <b>u</b> that follows a moving reference <b>r</b>, evaluated at every <b>samplePeriod</b>. With
<b>n</b> = 1 it is a ramp or a servo, whose signal may also be a speed; with n = 2 or 3 it is a path in the plane or in space. All
components have the same unit. Limits that differ between two directions need two blocks.
</p>
<h4>Movement</h4>
<p>
A run can hold several movements, each with its own metrics. With <b>useMoving</b> = true the Boolean <b>moving</b> says when the
reference moves. Otherwise it moves while its speed is at least <b>speedMin</b>. A reference in steps, such as the output of a digital
path planner, rests between two steps: set <b>detectionWindow</b> to the time between them, as a whole number of sample periods. The
speed is then the slope over this time, and the movement has ended when no step came for this long. Its end is the last step.
</p>
<p>
During the movement, from <b>settleTime</b> after its start:
</p>
<ul>
<li> <b>trackingError</b>: the largest |u - r|; <b>rmsTrackingError</b>: its root mean square.</li>
<li> <b>timeLag</b>: the largest error along the direction of r, divided by the speed of r. Late and early count alike; the output
     <b>lag</b> has the sign. It only counts while the speed is at least speedMin: near rest the quotient has no meaning.</li>
<li> <b>pathError</b>: the largest distance to the path of r, see
     <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.PathDistance\">PathDistance</a>, for the samples of the movement and, with
     <b>T_path</b> &gt; 0, for some after it, see below. It is known <b>lookAhead</b> later. With lookBack = lookAhead = T_path = 0 it is the
     tracking error.</li>
<li> <b>speedError</b>: the largest difference between the speeds |du/dt| and |dr/dt|, in milling the feed rate. The directions do not
     count.</li>
<li> <b>orientationError</b>: the largest angle between the frames with the rotation matrices <b>T</b> and <b>TRef</b>, see
     <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.OrientationError\">OrientationError</a>.</li>
</ul>
<h4>The last piece of the path</h4>
<p>
A late tool is still on its way when the reference stops. With <b>T_path</b> = 0 what it does then is not in the path error. With T_path
&gt; 0 the path error is judged for this much longer: also the samples up to T_path after the last one of the movement count. Nothing else
changes, neither the other metrics nor settleTime.
</p>
<ul>
<li> Take T_path at least as long as the largest time lag.</li>
<li> The path is that of the sampled reference, whose end point now stands still. <b>lookBack</b> must reach back to the piece on which the
     late tool still is, so it must be longer than the lag as well; otherwise the error only gets larger.</li>
<li> The path error is complete T_path + lookAhead after the end of the movement, for a reference in steps not before detectionWindow +
     lookAhead. If the run ends earlier, it is not complete.</li>
<li> If the next movement starts within T_path, the movement is judged up to the sample before it. The first sample of the next movement
     belongs to that one: no sample counts twice, and none is left out except those of its settleTime. At the sample that completes the
     movement so, pathError still has its value.</li>
<li> A movement that is shorter than settleTime is not judged, whatever T_path is.</li>
</ul>
<h4>End point</h4>
<p>
The end of a movement opens a window. It closes <b>T_end</b> later, or when the next movement starts; <b>cutShort</b> tells which.
</p>
<ul>
<li> <b>endOvershoot</b>: the largest excursion beyond r in the direction in which r arrived, 0 if there is none. If r did not move at
     all during the phase, an excursion to any side counts.</li>
<li> <b>endSettlingTime</b>: the time from the end of the movement to the last return into the band |u - r| &le; <b>band</b>; while u is
     outside it is the time since the end.</li>
</ul>
<p>
The metrics hold their values until the next movement starts, those of the end point until the next one ends. The vectors <b>value</b>,
<b>opens</b> and <b>closes</b> serve the check block.
</p>
<h4>Limitations</h4>
<ul>
<li> An instant is known to one samplePeriod, a value to its slope times samplePeriod. A pause shorter than samplePeriod is not seen.</li>
<li> If r starts or stops between two samples, its slope there is too small. The lag and the speed error therefore use the higher speed of
     the last two samples and do not count the sample in which r starts.</li>
<li> <b>A reference that turns back sharply between two samples</b> has a low mean speed in that sample. If it is below speedMin, the movement
     ends there and a new one starts, although r never rests: the samples are the same as for a stop of one sample. The metrics then start again,
     and the end point is judged at the corner, where a late response is outside of the band, so a bound of the end settling time can be
     violated. It depends on where the corner lies between the samples, and a smaller samplePeriod does not remove it. Give the phase of
     the movement with the input <b>moving</b> for such a reference.</li>
<li> What u does later than T_path after the end of the movement is not in the path error, with the default 0 the last piece of the path of a
     late tool.</li>
<li> An excursion beyond the end point before r has reached it is not in the end overshoot, but in the tracking error.</li>
<li> If u runs away along the path, only the tracking error and the time lag show it, and the path error when u leaves the window.</li>
</ul>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking\">Examples.Elementary.ReferenceTracking</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2027-01-02T13:08:24Z",
      semanticHash = "5d97e3c64a053e9e87ebd725183cae0d87e61f0395aa28db04038ee4b05798ff",
      effects = {
        __CMP_Effect(id = "control-tracking-response.tracking-error", provides = {"trackingError"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.tracking-error/definition",
            referent = "closed-form",
            statement = "The output trackingError equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.01 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1; settleTime = 2.5",
            evidence = "report sec 3.5; 12 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.rms-tracking-error", provides = {"rmsTrackingError"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.rms-tracking-error/definition",
            referent = "closed-form",
            statement = "The output rmsTrackingError equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.time-lag", provides = {"timeLag"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.time-lag/definition",
            referent = "closed-form",
            statement = "The output timeLag equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.end-overshoot", provides = {"endOvershoot"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.end-overshoot/definition",
            referent = "closed-form",
            statement = "The output endOvershoot equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.01 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; settleTime = 2.5",
            evidence = "report sec 3.5; 11 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.end-settling-time", provides = {"endSettlingTime"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.end-settling-time/definition",
            referent = "closed-form",
            statement = "The output endSettlingTime equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.02 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; settleTime = 2.5",
            evidence = "report sec 3.5; 11 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.t-start", provides = {"tStart"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.t-start/definition",
            referent = "closed-form",
            statement = "The output tStart equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2; T_path = 1; lookBack = 1; lookAhead = 0.2",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.t-end", provides = {"tEnd"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.t-end/definition",
            referent = "closed-form",
            statement = "The output tEnd equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2; T_path = 1; lookBack = 1; lookAhead = 0.2",
            evidence = "report sec 3.5; 9 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.error", provides = {"error"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.error/definition",
            referent = "closed-form",
            statement = "The output error equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.lag", provides = {"lag"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.lag/definition",
            referent = "closed-form",
            statement = "The output lag equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.n-movements", provides = {"nMovements"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.n-movements/definition",
            referent = "closed-form",
            statement = "The output nMovements equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1",
            evidence = "report sec 3.5; 12 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.is-moving", provides = {"isMoving"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.is-moving/definition",
            referent = "closed-form",
            statement = "The output isMoving equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1",
            evidence = "report sec 3.5; 12 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.end-active", provides = {"endActive"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.end-active/definition",
            referent = "closed-form",
            statement = "The output endActive equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.4, 0.01; T_end = 2, 4; band = 0.2, 0.25; useMoving = true; detectionWindow = 0.1; n = 2, 3; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1",
            evidence = "report sec 3.5; 12 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.cut-short", provides = {"cutShort"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.cut-short/definition",
            referent = "closed-form",
            statement = "The output cutShort equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2",
            evidence = "report sec 3.5; Testing.ControlResponse.TrackingResponse.CutShort")}),
        __CMP_Effect(id = "control-tracking-response.path-error", provides = {"pathError"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.path-error/definition",
            referent = "closed-form",
            statement = "The output pathError equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.01 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: n = 2, 3; speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1; settleTime = 2.5",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.speed-error", provides = {"speedError"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.speed-error/definition",
            referent = "closed-form",
            statement = "The output speedError equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.01 absolute; 0.03 absolute, checked in every establishing test",
            domain = "as run: n = 2, 3; speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2; computeOrientationError = true; lookBack = 1; lookAhead = 0.2; T_path = 1; settleTime = 2.5",
            evidence = "report sec 3.5; 3 tests in Testing.ControlResponse.TrackingResponse")}),
        __CMP_Effect(id = "control-tracking-response.orientation-error", provides = {"orientationError"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.orientation-error/definition",
            referent = "closed-form",
            statement = "The output orientationError equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: n = 3; speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2; computeOrientationError = true; lookBack = 1; lookAhead = 0.2",
            evidence = "report sec 3.5; Testing.ControlResponse.TrackingResponse.Paths")}),
        __CMP_Effect(id = "control-tracking-response.path-distance", provides = {"pathDistance"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-tracking-response.path-distance/definition",
            referent = "closed-form",
            statement = "The output pathDistance equals the value computed outside the library from the definition, at every check instant. Definition: a polygonal reference and a polygonal response, read off the corner points. The reference rises at 2 per second from 1 s to 4 s. The response is 0.5 s late, 1 below it, from 2 s on; it passes the end point 6 by 0.4 and is within 0.2 of it from 4.9 s on. The blocks sample every 10 ms, so an instant is known to 10 ms and a value to slope * 10 ms: the stated tolerance is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: n = 3; speedMin = 0.5; samplePeriod = 0.01; T_end = 2; band = 0.2; computeOrientationError = true; lookBack = 1; lookAhead = 0.2",
            evidence = "report sec 3.5; Testing.ControlResponse.TrackingResponse.Paths")})},
      limitations = {"samples u and r: instants are known to samplePeriod and values to slope * samplePeriod; a pause of the movement shorter than samplePeriod is not seen",
        "the path error covers the samples of the movement and those up to T_path after it: with the default T_path = 0 the last piece of the path that a late response follows after the end of the movement is not judged",
        "the time lag has no meaning near rest and is evaluated at speedMin and above only"}));
end TrackingResponse;
