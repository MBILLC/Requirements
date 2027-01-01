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
  final parameter Boolean endMetric = metric == TrackingMetric.EndOvershoot or metric == TrackingMetric.EndSettlingTime
    "The metric is judged after the end of a movement"
    annotation(Evaluate=true);
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse response(
    n=n, useMoving=useMoving, speedMin=speedMin, detectionWindow=detectionWindow, settleTime=settleTime,
    T_end=if endMetric then T_end else 2*detectionWindow, band=band, samplePeriod=samplePeriod)
    "Computes the metrics of u for each movement of r"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));
equation
  assert(metric <> TrackingMetric.TimeLag or speedMin > 0, "TrackingResponseCheck: speedMin > 0 required for the time lag");
  connect(u, response.u)
    annotation (Line(points={{-220,60},{-120,60},{-120,12},{-64,12}}, color={0,0,127}));
  connect(r, response.r)
    annotation (Line(points={{-220,10},{-140,10},{-140,2},{-64,2}}, color={0,0,127}));
  connect(moving, response.moving)
    annotation (Line(points={{-220,-40},{-140,-40},{-140,-8},{-64,-8}}, color={255,0,255}));
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    opened := response.opens[Integer(metric)];
    closed := response.closes[Integer(metric)];
    judged := response.value[Integer(metric)];
    growing := metric <> TrackingMetric.RMSTrackingError;
    unreached := metric == TrackingMetric.EndSettlingTime and not response.endInBand;
  end when;
  annotation (defaultComponentName="trackingCheck1");
end TrackingResponseCheck;
