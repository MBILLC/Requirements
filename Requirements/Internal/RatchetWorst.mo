within Requirements.Internal;
block RatchetWorst
  "Worst margin over the decided phases and over the current violation episode, at every new low by more than resolution (used by Verify.ViolationStatistics)"
  extends Modelica.Blocks.Icons.Block;
  parameter Real resolution(min=Modelica.Constants.small) = 0.01
    "Resolution of the worst margin, in margin units (tolerances)";
  Modelica.Blocks.Interfaces.RealInput u "Margin"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  input Boolean decided "= true while the property is Satisfied or Violated"
    annotation(Dialog);
  input Boolean violated "= true while the property is Violated"
    annotation(Dialog);
  input Integer episode "Number of violation episodes started; a change starts a new episode"
    annotation(Dialog);
  Modelica.Blocks.Interfaces.RealOutput worst(unit="1")
    "Least margin over the decided phases (0 before the property is first decided)"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Blocks.Interfaces.RealOutput tWorst(unit="s")
    "Instant of worst"
    annotation (Placement(transformation(extent={{100,10},{120,30}})));
  Modelica.Blocks.Interfaces.RealOutput episodeWorst(unit="1")
    "Least margin of the current (or last) violation episode (0 before the first episode)"
    annotation (Placement(transformation(extent={{100,-30},{120,-10}})));
  Modelica.Blocks.Interfaces.RealOutput tEpisodeWorst(unit="s")
    "Instant of episodeWorst"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
protected
  discrete Real held "Least decided margin at the events so far";
  discrete Real tHeld "Instant of held";
  discrete Boolean found "= true once the property has been decided";
  discrete Real epHeld "Least margin of the current episode at the events so far";
  discrete Real tEpHeld "Instant of epHeld";
  discrete Boolean epFound "= true once the current episode has a value";
initial equation
  found = decided;
  held = u;
  tHeld = time;
  epFound = violated;
  epHeld = u;
  tEpHeld = time;
algorithm
  // A new low: the margin fell a resolution below the least value (over the run, and in the episode). The
  // relations are in the when-condition of this algorithm, which reads held and epHeld as kept before the event.
  when {decided and found and u < held - resolution, violated and epFound and u < epHeld - resolution,
        decided, not decided, violated, not violated, change(episode)} then
    if pre(decided) and (not found or pre(u) < held) then
      held := pre(u);
      tHeld := time;
      found := true;
    end if;
    if decided and (not found or u < held) then
      held := u;
      tHeld := time;
      found := true;
    end if;
    if change(episode) then
      epFound := false;
    elseif pre(violated) and (not epFound or pre(u) < epHeld) then
      epHeld := pre(u);
      tEpHeld := time;
      epFound := true;
    end if;
    if violated and (not epFound or u < epHeld) then
      epHeld := u;
      tEpHeld := time;
      epFound := true;
    end if;
  end when;
equation
  worst = if found then (if decided then noEvent(min(held, u)) else held) else (if decided then u else 0);
  tWorst = if found then (if decided and noEvent(u < held) then time else tHeld) else (if decided then time else 0);
  episodeWorst = if epFound then (if violated then noEvent(min(epHeld, u)) else epHeld) else (if violated then u else 0);
  tEpisodeWorst = if epFound then (if violated and noEvent(u < epHeld) then time else tEpHeld) else (if violated then time else 0);
  annotation (Documentation(info="<html>
<p>
The worst margin for <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> with
<code>method = Ratchet</code>: a state event only when the margin falls more than <code>resolution</code> below the least
value found so far (over the decided phases, and over the current violation episode). The value kept is within
<code>resolution</code> of the true minimum; the number of events is bounded by the depth of the descent divided by
<code>resolution</code>, however often the margin oscillates. The outputs include the running value between events,
as in <a href=\"modelica://Requirements.Internal.ContinuousWorst\">ContinuousWorst</a>.
</p>
</html>"));
end RatchetWorst;
