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
  Modelica.Blocks.Interfaces.BooleanOutput cutShort "= true if the last window after an end was closed by the next movement";
  Modelica.Blocks.Interfaces.RealOutput tStart(unit="s") "Sample at which the last movement was seen to start (-1 before the first)";
  Modelica.Blocks.Interfaces.RealOutput tEnd(unit="s") "Sample at which the last movement ended (-1 before the first end)";
  Modelica.Blocks.Interfaces.RealOutput value[nMetrics] "All metrics, in the order of Types.TrackingMetric";
  Modelica.Blocks.Interfaces.BooleanOutput opens[nMetrics] "= true at the sample from which a metric counts";
  Modelica.Blocks.Interfaces.BooleanOutput closes[nMetrics] "= true at the sample at which a metric is complete";
protected
  constant Integer nMetrics = 5 "Number of values of Types.TrackingMetric";
  constant Integer nPeak = 2 "The metrics that are the largest value during the movement: 1 tracking error, 2 time lag";
  constant Integer kError = Integer(TrackingMetric.TrackingError) "Places in value, opens and closes";
  constant Integer kRMS = Integer(TrackingMetric.RMSTrackingError);
  constant Integer kLag = Integer(TrackingMetric.TimeLag);
  constant Integer kOver = Integer(TrackingMetric.EndOvershoot);
  constant Integer kSettle = Integer(TrackingMetric.EndSettlingTime);
  constant Real small = 1e-6 "Share of samplePeriod by which two instants may differ";
  final parameter Integer nD(min=1) = max(1, integer(ceil(detectionWindow/samplePeriod - small))) "The detection window in samples";
  Modelica.Blocks.Interfaces.BooleanInput movingInternal "moving, or false without it"
    annotation (Placement(transformation(extent={{-80,-50},{-60,-30}})));
  discrete Real uS[n] "u at the last sample";
  discrete Real rS[n] "r at the last sample";
  discrete Real rH[nD + 1, n] "r at the last nD + 1 samples";
  discrete Integer iH "Place of the last sample in rH";
  Integer iOld "Place of the oldest sample in rH";
  discrete Real tChange "Last sample at which r changed";
  discrete Real step "Change of r since the sample before";
  discrete Real speed "Speed of r over the detection window";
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
  end for;
  iH = 1;
  iOld = 1;
  tChange = time - detectionWindow;
  step = 0;
  speed = 0;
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
  assert(T_end > 0 and (useMoving or T_end > detectionWindow), "TrackingResponse: T_end > 0 and T_end > detectionWindow required");
  assert(band >= 0, "TrackingResponse: band >= 0 required");
  connect(moving, movingInternal)
    annotation (Line(points={{-120,-40},{-70,-40}}, color={255,0,255}));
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
    rH[iH, :] := rS;
    speed := sqrt((rS - rH[iOld, :])*(rS - rH[iOld, :]));
    direction := (rS - rH[iOld, :])/max(speed, Modelica.Constants.small);
    speed := speed/(nD*samplePeriod);
    lagSpeed := max(speed, pre(speed));

    // the movement
    mover := if useMoving then movingInternal else
      step > 0 and step >= speedMin*min(time - pre(tChange), detectionWindow)*(1 - 1e-9);
    if step > 0 then
      tChange := time;
    end if;
    started := mover and not pre(isMoving);
    ended := pre(isMoving) and not mover and (useMoving or time - pre(tMover) >= detectionWindow - small*samplePeriod);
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
      counts[1] := time >= tStart + settleTime - small*samplePeriod;
      // the slope of the sample in which r starts is too small, and the one before is 0
      counts[2] := counts[1] and speed > 0 and pre(speed) > 0 and speed >= speedMin*(1 - 1e-9);
      if counts[2] then
        lag := ((rS - uS)*direction)/lagSpeed;
      end if;
      x[2] := abs(lag);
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
        sumSquares := sumSquares + sumSquaresLater;
        value[kRMS] := sqrt(sumSquares/max(1, nCounted[1]));
        sumSquaresLater := 0;
        peakLater := zeros(nPeak);
        nLater := zeros(nPeak);
      end if;
    end if;
    value[kError] := peak[1];
    value[kLag] := peak[2];
    if ended then
      closes[kError] := nCounted[1] > 0;
      closes[kRMS] := nCounted[1] > 0;
      closes[kLag] := nCounted[2] > 0;
    end if;

    // the end point: counted anew from every sample that can be the end of the movement
    if isMoving or ended then
      speedMax := max(speedMax, speed);
      if started then
        arrival := zeros(n);
      end if;
      if speed > 1e-3*speedMax then
        arrival := direction;
      end if;
    end if;
    if mover or (useMoving and ended) then
      tLast := time;
      overshoot := 0;
      settling := 0;
      inBand := true;
    end if;
    beyond := if arrival*arrival > 0 then (uS - rS)*arrival else error;
    overshoot := max(overshoot, beyond);
    if error > band then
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
      closes[kOver] := started or time >= tEnd + T_end - small*samplePeriod;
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
  annotation (defaultComponentName="trackingResponse1");
end TrackingResponse;
