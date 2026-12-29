within Requirements.Internal;
block ContinuousWorst
  "Worst margin over the decided phases and over the current violation episode, at the local extrema of the margin (used by Verify.ViolationStatistics)"
  extends Modelica.Blocks.Math.ContinuousSignalExtrema;
  input Boolean decided "= true while the property is Satisfied or Violated"
    annotation(Dialog);
  input Boolean violated "= true while the property is Violated"
    annotation(Dialog);
  input Integer episode "Number of violation episodes started; a change starts a new episode"
    annotation(Dialog);
  Modelica.Blocks.Interfaces.RealOutput worst(unit="1")
    "Least margin over the decided phases (0 before the property is first decided)"
    annotation (Placement(transformation(extent={{100,10},{120,30}})));
  Modelica.Blocks.Interfaces.RealOutput tWorst(unit="s")
    "Instant of worst"
    annotation (Placement(transformation(extent={{100,-30},{120,-10}})));
  Modelica.Blocks.Interfaces.RealOutput episodeWorst(unit="1")
    "Least margin of the current (or last) violation episode (0 before the first episode)"
    annotation (Placement(transformation(extent={{100,-90},{120,-70}})));
  Modelica.Blocks.Interfaces.RealOutput tEpisodeWorst(unit="s")
    "Instant of episodeWorst"
    annotation (Placement(transformation(extent={{100,-110},{120,-90}})));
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
  // The extrema of the margin come from the inherited derivative filter: u <= x after a maximum,
  // u >= x after a minimum. The property's own edges are events already; pre(u) there is the
  // value just before the event, which belongs to the phase that ends.
  when {u <= x, u >= x, decided, not decided, violated, not violated, change(episode)} then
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
  // Between events the running value takes part as well, so that a run ending on a descent
  // reports its last value without terminal() (which Modelon Impact evaluates to false).
  worst = if found then (if decided then noEvent(min(held, u)) else held) else (if decided then u else 0);
  tWorst = if found then (if decided and noEvent(u < held) then time else tHeld) else (if decided then time else 0);
  episodeWorst = if epFound then (if violated then noEvent(min(epHeld, u)) else epHeld) else (if violated then u else 0);
  tEpisodeWorst = if epFound then (if violated and noEvent(u < epHeld) then time else tEpHeld) else (if violated then time else 0);
  annotation (Documentation(info="<html>
<p>
The worst margin for <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> with
<code>method = Continuous</code>. It extends
<a href=\"modelica://Modelica.Blocks.Math.ContinuousSignalExtrema\">Modelica.Blocks.Math.ContinuousSignalExtrema</a> and
reuses its derivative filter (time constant <code>T</code>, set by ViolationStatistics, default 0.01 s instead of
the base block's 1 &micro;s, see there): a state event at every local extremum of the margin <code>u</code>, without sampling. At
these events, and at every change of the property, it keeps the least margin over the phases in which the property is
decided (<code>worst</code>, <code>tWorst</code>) and over the current violation episode (<code>episodeWorst</code>,
<code>tEpisodeWorst</code>, reset when <code>episode</code> changes). The inherited <code>y_min</code> / <code>y_max</code>
are those of the raw margin, provisional values included.
</p>
<p>
Unlike the base block, the outputs include the running value between events, so the last value of a run that ends on a
descent counts without <code>terminal()</code>.
</p>
</html>"));
end ContinuousWorst;
