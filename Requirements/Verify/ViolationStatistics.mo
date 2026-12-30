within Requirements.Verify;
block ViolationStatistics
  "Violation statistics of a property over a run: how often it was violated, for how long in total, the longest violation, the worst margin and when"
  import Requirements.Types.Property;
  import Requirements.Types.WorstMarginMethod;

  parameter Boolean useMargin = true
    "= true, if the margin input is enabled: the worst margin over the run and per violation episode"
    annotation(Evaluate=true, choices(checkBox=true));
  parameter SI.Time minDuration(min=0) = 0
    "Violation episodes shorter than this are not counted (0: every one is)";
  parameter SI.Time mergeGap(min=0) = 0
    "A violation that starts within this time after the previous one ended continues that episode (0: only at the same instant)";
  parameter Requirements.Types.WorstMarginMethod method = WorstMarginMethod.Continuous
    "How the worst margin is found"
    annotation(Dialog(group="Worst margin", enable=useMargin), Evaluate=true);
  parameter SI.Time T(min=Modelica.Constants.small) = 0.01
    "Continuous: time constant of the derivative filter, about a thousandth of the margin's time scale (60 s for a year)"
    annotation(Dialog(group="Worst margin", enable=useMargin and method == WorstMarginMethod.Continuous));
  parameter Real resolution(min=Modelica.Constants.small) = 0.01
    "Ratchet: resolution of the worst margin, in margin units (tolerances)"
    annotation(Dialog(group="Worst margin", enable=useMargin and method == WorstMarginMethod.Ratchet));
  parameter Boolean logStatistics = false
    "= true, if the statistics are written to the log file of the inner printViolations and printed in its summary"
    annotation(Dialog(tab="Log"), Evaluate=true, choices(checkBox=true));
  parameter String requirementName = getInstanceName()
    "Name the statistics are logged under"
    annotation(Dialog(tab="Log", enable=logStatistics));

  Requirements.Interfaces.PropertyInput property "Property of the requirement"
    annotation (Placement(transformation(extent={{-140,20},{-100,60}})));
  Requirements.Interfaces.MarginInput margin if useMargin
    "Margin of the requirement (the check block's margin output)"
    annotation (Placement(transformation(extent={{-140,-60},{-100,-20}})));

  Modelica.Blocks.Interfaces.IntegerOutput nViolations
    "Number of violation episodes (merged within mergeGap, at least minDuration long)"
    annotation (Placement(transformation(extent={{100,80},{120,100}})));
  Modelica.Blocks.Interfaces.RealOutput totalDuration(final quantity="Time", final unit="s")
    "Time in which the property was Violated, in total (every violation, unfiltered)"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Blocks.Interfaces.RealOutput violatedFraction(final unit="1")
    "totalDuration over the time in which the property was applicable (not Undefined)"
    annotation (Placement(transformation(extent={{100,20},{120,40}})));
  Modelica.Blocks.Interfaces.RealOutput longestDuration(final quantity="Time", final unit="s")
    "Duration of the longest counted violation episode"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.RealOutput tLongestStart(final quantity="Time", final unit="s")
    "Start of the longest counted violation episode"
    annotation (Placement(transformation(extent={{100,-40},{120,-20}})));
  Modelica.Blocks.Interfaces.RealOutput worstMargin(final unit="1")
    "Least margin over the phases in which the property was decided (0 before the first one, or without margin)"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
  Modelica.Blocks.Interfaces.RealOutput tWorst(final quantity="Time", final unit="s")
    "Instant of worstMargin"
    annotation (Placement(transformation(extent={{100,-100},{120,-80}})));
  Modelica.Blocks.Interfaces.RealOutput currentDuration(final quantity="Time", final unit="s")
    "Duration of the running violation (0 while not violated)"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, rotation=270, origin={-40,-110})));
  Modelica.Blocks.Interfaces.RealOutput episodeWorstMargin(final unit="1")
    "Least margin of the current (or last) violation episode (0 before the first one, or without margin)"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, rotation=270, origin={20,-110})));
  Modelica.Blocks.Interfaces.RealOutput tEpisodeWorst(final quantity="Time", final unit="s")
    "Instant of episodeWorstMargin"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, rotation=270, origin={60,-110})));

  Requirements.Internal.ContinuousWorst continuousWorst(
    final T=T,
    final decided=decided,
    final violated=violated,
    final episode=episode) if useMargin and method == WorstMarginMethod.Continuous
    "Worst margin at every local extremum of the margin (method = Continuous)"
    annotation (Placement(transformation(extent={{-40,-50},{-20,-30}})));
  Requirements.Internal.RatchetWorst ratchetWorst(
    final resolution=resolution,
    final decided=decided,
    final violated=violated,
    final episode=episode) if useMargin and method == WorstMarginMethod.Ratchet
    "Worst margin at every new low by more than resolution (method = Ratchet)"
    annotation (Placement(transformation(extent={{-40,-80},{-20,-60}})));
  Requirements.Internal.StatisticsLogger logger(
    final requirementName=requirementName,
    final hasMargin=useMargin,
    final minDuration=minDuration,
    final mergeGap=mergeGap,
    final nViolations=nViolations,
    final totalDuration=totalDuration,
    final violatedFraction=violatedFraction,
    final longestDuration=longestDuration,
    final tLongestStart=tLongestStart,
    final worst=worstMargin,
    final tWorst=tWorst) if logStatistics
    "Writes the statistics to the log file of the inner printViolations (logStatistics = true)"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));

protected
  Boolean violated = property == Property.Violated "= true while the property is Violated";
  Boolean decided = property == Property.Violated or property == Property.Satisfied
    "= true while the property is decided (its margin final)";
  Boolean applicable = property <> Property.Undefined "= true while the property is not Undefined";
  discrete SI.Time tViolatedStart "Start of the running violation";
  discrete SI.Time closedViolated "Violated time of the violations that have ended";
  discrete SI.Time tApplicableStart "Start of the running applicable phase";
  discrete SI.Time closedApplicable "Applicable time of the phases that have ended";
  discrete Integer episode "Number of violation episodes started (a merged violation does not start one)";
  discrete SI.Time tEpisodeStart "Start of the current (or last) episode";
  discrete SI.Time tEpisodeEnd "End of the last violation of the current episode";
  discrete Integer nClosed "Counted episodes before the current one";
  discrete SI.Time longestClosed "Longest counted episode before the current one";
  discrete SI.Time tLongestClosed "Its start";
  SI.Time episodeDuration = if episode == 0 then 0 elseif violated then time - tEpisodeStart
    else tEpisodeEnd - tEpisodeStart "Duration of the current (or last) episode, gaps of a merge included";
  Boolean episodeCounts = episode > 0 and episodeDuration >= minDuration "= true, if the current episode is counted";
  SI.Time applicableDuration = closedApplicable + (if applicable then time - tApplicableStart else 0)
    "Time in which the property was applicable";
  Modelica.Blocks.Interfaces.RealOutput worst_internal(unit="1") "Needed for the conditional worst-margin blocks"
    annotation (Placement(transformation(extent={{36,-34},{44,-26}})));
  Modelica.Blocks.Interfaces.RealOutput tWorst_internal(unit="s") "Needed for the conditional worst-margin blocks"
    annotation (Placement(transformation(extent={{36,-46},{44,-38}})));
  Modelica.Blocks.Interfaces.RealOutput episodeWorst_internal(unit="1") "Needed for the conditional worst-margin blocks"
    annotation (Placement(transformation(extent={{36,-58},{44,-50}})));
  Modelica.Blocks.Interfaces.RealOutput tEpisodeWorst_internal(unit="s") "Needed for the conditional worst-margin blocks"
    annotation (Placement(transformation(extent={{36,-70},{44,-62}})));

initial equation
  tViolatedStart = time;
  closedViolated = 0;
  tApplicableStart = time;
  closedApplicable = 0;
  episode = if violated then 1 else 0;
  tEpisodeStart = time;
  tEpisodeEnd = time;
  nClosed = 0;
  longestClosed = 0;
  tLongestClosed = time;

algorithm
  when violated then
    if episode > 0 and time - tEpisodeEnd <= mergeGap then
      // Within mergeGap of the previous violation: the same episode goes on.
    else
      // A new episode; the previous one is final now.
      if episode > 0 and tEpisodeEnd - tEpisodeStart >= minDuration then
        nClosed := nClosed + 1;
        if tEpisodeEnd - tEpisodeStart > longestClosed then
          longestClosed := tEpisodeEnd - tEpisodeStart;
          tLongestClosed := tEpisodeStart;
        end if;
      end if;
      episode := episode + 1;
      tEpisodeStart := time;
    end if;
    tViolatedStart := time;
  elsewhen not violated then
    tEpisodeEnd := time;
    closedViolated := closedViolated + time - tViolatedStart;
  end when;

  when applicable then
    tApplicableStart := time;
  elsewhen not applicable then
    closedApplicable := closedApplicable + time - tApplicableStart;
  end when;

equation
  currentDuration = if violated then time - tViolatedStart else 0;
  totalDuration = closedViolated + currentDuration;
  violatedFraction = totalDuration/max(applicableDuration, Modelica.Constants.small);
  nViolations = nClosed + (if episodeCounts then 1 else 0);
  longestDuration = if episodeCounts and noEvent(episodeDuration > longestClosed) then episodeDuration else longestClosed;
  tLongestStart = if episodeCounts and noEvent(episodeDuration > longestClosed) then tEpisodeStart else tLongestClosed;

  connect(margin, continuousWorst.u)
    annotation (Line(points={{-120,-40},{-42,-40}}, color={0,0,127}));
  connect(margin, ratchetWorst.u)
    annotation (Line(points={{-120,-40},{-60,-40},{-60,-70},{-42,-70}}, color={0,0,127}));
  connect(continuousWorst.worst, worst_internal)
    annotation (Line(points={{-19,-38},{0,-38},{0,-30},{40,-30}}, color={0,0,127}));
  connect(continuousWorst.tWorst, tWorst_internal)
    annotation (Line(points={{-19,-42},{40,-42}}, color={0,0,127}));
  connect(continuousWorst.episodeWorst, episodeWorst_internal)
    annotation (Line(points={{-19,-48},{4,-48},{4,-54},{40,-54}}, color={0,0,127}));
  connect(continuousWorst.tEpisodeWorst, tEpisodeWorst_internal)
    annotation (Line(points={{-19,-50},{2,-50},{2,-66},{40,-66}}, color={0,0,127}));
  connect(ratchetWorst.worst, worst_internal)
    annotation (Line(points={{-19,-64},{24,-64},{24,-30},{40,-30}}, color={0,0,127}));
  connect(ratchetWorst.tWorst, tWorst_internal)
    annotation (Line(points={{-19,-68},{20,-68},{20,-42},{40,-42}}, color={0,0,127}));
  connect(ratchetWorst.episodeWorst, episodeWorst_internal)
    annotation (Line(points={{-19,-72},{16,-72},{16,-54},{40,-54}}, color={0,0,127}));
  connect(ratchetWorst.tEpisodeWorst, tEpisodeWorst_internal)
    annotation (Line(points={{-19,-76},{12,-76},{12,-66},{40,-66}}, color={0,0,127}));
  if not useMargin then
    worst_internal = 0;
    tWorst_internal = 0;
    episodeWorst_internal = 0;
    tEpisodeWorst_internal = 0;
  end if;
  worstMargin = worst_internal;
  tWorst = tWorst_internal;
  episodeWorstMargin = episodeWorst_internal;
  tEpisodeWorst = tEpisodeWorst_internal;

  annotation (defaultComponentName="statistics", Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Line(points={{-80,0},{80,0}}, color={0,127,0}, pattern=LinePattern.Dash),
        Line(points={{-80,40},{-60,30},{-40,-30},{-20,-50},{0,-20},{20,30},{40,50},{60,-10},{80,-40}},
          color={0,127,0}, thickness=0.5),
        Rectangle(extent={{-46,-2},{-6,-14}}, lineColor={255,0,0}, fillColor={255,0,0}, fillPattern=FillPattern.Solid),
        Rectangle(extent={{54,-2},{80,-14}}, lineColor={255,0,0}, fillColor={255,0,0}, fillPattern=FillPattern.Solid),
        Text(extent={{-90,90},{90,60}}, textColor={0,0,0}, textString="n, T, max"),
        Text(extent={{-150,150},{150,110}}, textColor={0,0,255}, textString="%name")}),
    Documentation(info="<html>
<p>
Statistics of the violations of one requirement over a run, from its <code>property</code> and (optionally) its normalized
<code>margin</code>: how often it was violated, for how long in total, the longest violation, and the worst violation and when.
For a long run (an annual building simulation, a duty cycle) these answer what a verdict alone cannot: a requirement
violated once for a second and one violated every afternoon for three hours are both <em>violated</em>.
</p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Output</th><th>Meaning</th></tr>
<tr><td><code>nViolations</code></td><td>Number of violation <em>episodes</em>: maximal phases with <code>property = Violated</code>,
    merged when one starts within <code>mergeGap</code> after the previous one ended, and counted only when at least
    <code>minDuration</code> long (an episode still running is counted as soon as it is)</td></tr>
<tr><td><code>totalDuration</code></td><td>Time with <code>property = Violated</code> in total, every violation, unfiltered
    (for a comfort band this is the &quot;unmet hours&quot; of building simulation, in seconds)</td></tr>
<tr><td><code>violatedFraction</code></td><td><code>totalDuration</code> over the time in which the property was applicable
    (not <code>Undefined</code>)</td></tr>
<tr><td><code>longestDuration</code>, <code>tLongestStart</code></td><td>The longest counted episode and its start (the first
    of equally long ones); an episode's duration runs from its first violation to the end of its last, merged gaps included</td></tr>
<tr><td><code>worstMargin</code>, <code>tWorst</code></td><td>The least margin over the phases in which the property was
    decided (<code>Satisfied</code> or <code>Violated</code>) and its instant: the worst violation if the requirement was
    violated, the closest call if not. 0 before the property is first decided</td></tr>
<tr><td><code>episodeWorstMargin</code>, <code>tEpisodeWorst</code></td><td>The same over the current (or last) episode</td></tr>
<tr><td><code>currentDuration</code></td><td>Duration of the running violation, 0 while not violated</td></tr>
</table>
<p>
Every output holds its value at the end of the run without <code>terminal()</code> (which Modelon Impact evaluates to false):
the outputs include the episode still running.
</p>

<h4>What counts</h4>
<p>
An episode is a phase of <code>property = Violated</code>, not of a negative margin: while a check is still
<code>Undecided</code> (a duration not yet reached, a sliding window not yet full) its margin is provisional and may be
negative without a violation. For the same reason the worst margin is taken over the decided phases only. This is the
rule the verdict of the requirement follows, so the statistics agree with it: <code>nViolations &gt; 0</code> exactly when
the requirement is violated (with <code>minDuration = 0</code>), and a negative <code>worstMargin</code> then.
</p>
<p>
<code>mergeGap</code> and <code>minDuration</code> keep a signal that hovers at its limit from counting as hundreds of
violations: a room temperature that crosses its setpoint band back and forth for ten minutes is one episode with
<code>mergeGap</code> = 10 min. Both only change the episode count and the longest episode, never
<code>totalDuration</code>. With <code>mergeGap = 0</code> a violation that resumes at the very instant it ended (in the
same event iteration) still continues its episode.
</p>

<h4>Worst margin</h4>
<p>
The least value of a continuous signal is found at its local minima, which a block can only locate through events. The
two methods (parameter <code>method</code>, <a href=\"modelica://Requirements.Types.WorstMarginMethod\">WorstMarginMethod</a>):
</p>
<ul>
<li><b>Continuous</b> (default) reuses
    <a href=\"modelica://Modelica.Blocks.Math.ContinuousSignalExtrema\">Modelica.Blocks.Math.ContinuousSignalExtrema</a>:
    a first-order filter of the margin with time constant <code>T</code> approximates its derivative, and a state event
    fires at every local extremum. The event comes about <code>T</code> after the extremum, so <code>tWorst</code> is about
    <code>T</code> late, and the value is off by about <code>u''&middot;T&sup2;/2</code>, negligible. Cost: one event per local
    extremum of the margin, minima and maxima, plus the filter state.</li>
<li><b>Ratchet</b> fires an event only when the margin falls more than <code>resolution</code> below the least value so
    far. The value is within <code>resolution</code> (default 0.01: a hundredth of the tolerance) of the exact one; the
    number of events is the depth of the descent over <code>resolution</code>, however much the margin oscillates.</li>
</ul>
<p>
<b>Choosing <code>T</code>.</b> Near an extremum the filter's event indicator is about <code>T</code> times the margin's
slope. If that is smaller than the solver's absolute tolerance, integration noise flips its sign over and over and the
solver reports chattering at every extremum. This is why the default is 0.01 s, not the 1 &micro;s of the MSL block. Set
<code>T</code> to about a thousandth of the shortest time scale on which the margin varies: 0.01 s for a margin that
moves in seconds, 60 s for an annual building simulation driven by daily cycles.
</p>
<p>
Either method is more accurate than the minimum over a stored result, which sees only the output points: an annual run stored
hourly misses a peak between two of them. The counts and durations need no extra events at all: the property only changes
at events the check block produces anyway.
</p>

<h4>Use</h4>
<p>
Connect <code>property</code> to a check block's <code>y</code> and <code>margin</code> to its <code>margin</code>. The
requirement blocks <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> and
<a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a> contain this block when their parameter
<code>computeStatistics</code> is set, and then write the statistics to the log file and the summary of
<a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> beside the verdict (<code>logStatistics</code>
does the same for a stand-alone instance). Examples:
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics\">Examples.Elementary.ViolationStatistics</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Oct. 19, 2026 </td>
    <td valign=\"top\"> New block (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "68f3a84bedb66df6180c9339f821454f2450e0bf411dca71f3c0ec32bc9e5747",
      effects = {
        __CMP_Effect(id = "verify-violation-statistics.n-violations", provides = {"nViolations"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.n-violations/definition",
            referent = "closed-form",
            statement = "The output nViolations equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.total-duration", provides = {"totalDuration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.total-duration/definition",
            referent = "closed-form",
            statement = "The output totalDuration equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.current-duration", provides = {"currentDuration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.current-duration/definition",
            referent = "closed-form",
            statement = "The output currentDuration equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.longest-duration", provides = {"longestDuration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.longest-duration/definition",
            referent = "closed-form",
            statement = "The output longestDuration equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.violated-fraction", provides = {"violatedFraction"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.violated-fraction/definition",
            referent = "closed-form",
            statement = "The output violatedFraction equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.t-longest-start", provides = {"tLongestStart"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.t-longest-start/definition",
            referent = "closed-form",
            statement = "The output tLongestStart equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.worst-margin", provides = {"worstMargin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.worst-margin/definition",
            referent = "closed-form",
            statement = "The output worstMargin equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")}),
        __CMP_Effect(id = "verify-violation-statistics.episode-worst-margin", provides = {"episodeWorstMargin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-violation-statistics.episode-worst-margin/definition",
            referent = "closed-form",
            statement = "The output episodeWorstMargin equals the value computed outside the library from the definition, at every check instant. Definition: the violated phases of a given property, counted and measured by hand rules; the least value of a piecewise linear margin over the decided phases. The method Continuous finds a minimum about T = 0.01 s late, the method Ratchet to a resolution of 0.01: with slopes up to 1 the stated tolerance on the margin is 0.03",
            tolerance = "0.03 absolute, checked in every establishing test",
            domain = "as run: minDuration = 0, 0.9, 1.8; mergeGap = 0, 0.3; method = Ratchet, Continuous; useMargin = true, false",
            evidence = "report sec 3.8; 9 tests in Testing.Verify.ViolationStatistics")})},
      limitations = {"sees what the solver resolves: a plant without a state lets the solver step over short violations",
        "the worst margin is late by about T (Continuous) or known to resolution (Ratchet)"}));
end ViolationStatistics;
