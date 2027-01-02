within Requirements;
package Types "Library of type definitions"
  extends Modelica.Icons.TypesPackage;

 type Property = enumeration(
      Violated,
      Undecided,
      Satisfied,
      Undefined) "Enumeration defining literals for four-valued logic (ETL): Undefined = not applicable, the neutral element of and/or"  annotation (
       Documentation(info="<html>
<p>
Enumeration defining literals for four-valued logic to model properties and requirements
(a requirement is a property that should be Satisfied). The second column (Integer value)
defines the (Modelica) value of the enumeration that is, for example, used when
storing a value in a result file.
</p>

<p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\"><b>Literal</b></td>
    <td valign=\"top\"><b>Integer value</b></td>
    <td valign=\"top\"><b>Description</b></td></tr>
<tr><td valign=\"top\">Violated</td>
    <td valign=\"top\" align=\"center\">= 1</td>
    <td valign=\"top\">The property is violated.</td></tr>
<tr><td valign=\"top\">Undecided</td>
    <td valign=\"top\" align=\"center\">= 2</td>
    <td valign=\"top\">The property is applicable, but neither satisfied nor violated yet
        (a window not yet full, a count still below its minimum, an FFT with too few periods).</td></tr>
<tr><td valign=\"top\">Satisfied</td>
    <td valign=\"top\" align=\"center\">= 3</td>
    <td valign=\"top\">The property is satisfied.</td></tr>
<tr><td valign=\"top\">Undefined</td>
    <td valign=\"top\" align=\"center\">= 4</td>
    <td valign=\"top\">The property is not applicable: its condition (time locator, scope) is false,
        or the component it is stated for is absent. Its value must not affect a logical
        combination, so it is the neutral element of <code>and4</code> and <code>or4</code>.</td></tr>
</table>
</p>

<h4>Four-valued logic</h4>
<p>
The four values and their operators follow the extended temporal logic (ETL) of EDF's
ReqSysPro and the CRML language (Bouskela et&nbsp;al., <i>Formal requirements modeling for
cyber-physical systems in CRML</i>, Modelica Conference 2023). In CRML's names,
<code>true4</code> is Satisfied, <code>false4</code> is Violated, <code>undecided</code> is Undecided
and <code>undefined</code> is Undefined; <code>CRML.Blocks.Logical4.and4/or4/not4</code> correspond to
<a href=\"modelica://Requirements.LogicalFunctions.and4\">LogicalFunctions.and4</a>,
<a href=\"modelica://Requirements.LogicalFunctions.or4\">or4</a> and
<a href=\"modelica://Requirements.LogicalFunctions.not4\">not4</a>, whose documentation holds the
tables. Three rules generate every table entry: Undefined is a neutral element of every logical
operation (<code>Undefined op x = x</code>); an Undecided operand gives Violated for <code>and</code>
when the other operand is Violated and Undecided otherwise, and Satisfied for <code>or</code> when the
other operand is Satisfied and Undecided otherwise; negation fixes both Undecided and Undefined;
on {Satisfied, Violated} the operators are classical.
</p>

<p>
Undefined is appended as the fourth literal (Integer value 4): the three earlier values keep
their Integer values in every stored result, and a consumer that only knows three values fails
on a 4 instead of misreading it. The value order carries no meaning: the algebra has two
different orders (Undefined is the top of the <code>and</code>-order and the bottom of the
<code>or</code>-order), so a logical combination is never a <code>min</code> or <code>max</code> over the
Integer values.
</p>

<p>
<b>The algebra is not a lattice.</b> De Morgan's laws, involution, commutativity, associativity
and idempotence hold; the complements law (<code>a and not a = Violated</code>), absorption
(<code>a and (a or b) = a</code>) and distributivity fail whenever Undefined is involved
(<code>Undefined and (Undefined or Satisfied) = Satisfied</code>). <b>Do not apply Boolean simplification
to expressions over Property values</b>: the block diagram or expression must be evaluated as written.
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyTable4\">Examples.Elementary.LogicalBlocks.PropertyTable4</a>
asserts every table entry and documents the failed laws with counterexamples.
</p>

<p>
At the boundary of a simulation, the four values collapse to three: a
<a href=\"modelica://Requirements.Verify.Requirement\">Requirement</a> whose property was Undefined or
Undecided throughout is <em>untested</em> (the log records the number of <em>attempts</em>, the times
the property became applicable, beside it); one that was Violated at any instant is
<em>violated</em>; otherwise it is <em>satisfied</em>.
</p>

</html>"));

  type Boolean4 = Property "CRML's name for the four-valued logic type (Requirements.Types.Property)"
    annotation (Documentation(info="<html>
<p>
An alias of <a href=\"modelica://Requirements.Types.Property\">Property</a> under the name the CRML language
uses for its four-valued logic type (Bouskela et&nbsp;al., Modelica Conference 2023). It has the same literals
(<code>Violated</code>, <code>Undecided</code>, <code>Satisfied</code>, <code>Undefined</code>), the same Integer values 1 to 4
and is interchangeable with Property everywhere, so a requirement translated from CRML can keep its type name.
In CRML's names, <code>true4</code> is Satisfied, <code>false4</code> is Violated, <code>undecided</code> is
Undecided and <code>undefined</code> is Undefined. The operators of the four-valued logic are
<a href=\"modelica://Requirements.LogicalFunctions.and4\">LogicalFunctions.and4</a>,
<a href=\"modelica://Requirements.LogicalFunctions.or4\">or4</a> and
<a href=\"modelica://Requirements.LogicalFunctions.not4\">not4</a>. The library's own components declare
Property; Boolean4 is offered for user models only.
</p>
</html>"));

  type StepTarget = enumeration(
      Stepping "The stepping signal after the step (the setpoint of a closed loop)",
      Reference "A reference signal's current value (a disturbance step measured against the setpoint)")
    "The target a step-response metric measures the response against; the response's own final value has no running form and is not offered"
    annotation (Documentation(info="<html>
<p>The target <code>yInf</code> of a step response's metrics: <b>Stepping</b> -- the stepping signal's
value after the step, the setpoint of a closed loop; <b>Reference</b> -- a separate reference signal's
current value, for a disturbance step measured against the setpoint. A third target one might want, the
response's own final value, is only known when the window closes and has no running form; the blocks do
not offer it (evaluate it on the stored trajectory after the run).</p>
</html>"));

  type EigenMetric = enumeration(
      RealPart "Every mode's real part below the bound [1/s]",
      Damping "Every mode's damping ratio -Re/|lambda| at least the bound",
      FrequencyMin "Every mode's frequency |lambda|/2 pi [Hz] at least the bound",
      FrequencyMax "Every mode's frequency [Hz] at most the bound",
      TimeConstant "Every decaying mode's time constant -1/Re [s] at most the bound; a non-decaying mode violates it")
    "The eigenvalue predicates over the modes of a state matrix"
    annotation (Documentation(info="<html>
<p>The eigenvalue predicates of a linear-analysis requirement, as
<a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">LinearAnalysis.EigenvalueCheck</a> evaluates them
over the modes of a state matrix; the pole region is
<a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a>.</p>
<p>The literals, with the bound of parameter <code>bound</code> of the check:</p>
<ul>
<li><b>RealPart</b>: every mode's real part below the bound [1/s] (a stability or decay-rate margin).</li>
<li><b>Damping</b>: every mode's damping ratio <code>-Re/|lambda|</code> at least the bound [1].</li>
<li><b>FrequencyMin</b>: every mode's frequency <code>|lambda|/(2 pi)</code> at least the bound [Hz].</li>
<li><b>FrequencyMax</b>: every mode's frequency at most the bound [Hz].</li>
<li><b>TimeConstant</b>: every decaying mode's time constant <code>-1/Re</code> at most the bound [s]; a mode that does not decay violates it.</li>
</ul>
<p>The metric is selected by parameter <code>metric</code> of
<a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> (state matrix) and
<a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a> (mode table, where
FrequencyMin and FrequencyMax are also decided without damping data). Example:
<a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.SecondOrder\">Examples.Elementary.LinearAnalysis.SecondOrder</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));

  type StepMetric = enumeration(
      Overshoot "The excursion beyond the target, in the direction of the change",
      Undershoot "The excursion opposite to the change, beyond the starting value",
      RiseTime "From the lower to the upper level (level1 .. level2 of the change); not applicable to a disturbance",
      DelayTime "To half of the change; not applicable to a disturbance",
      SettlingTime "The last exit from the band around the target",
      SteadyStateError "The deviation from the target at the window's end",
      DampingRatio "From the log decrement of the first two extrema beyond the target",
      DecayRatio "The third extremum over the first")
    "The classic step-response metrics"
    annotation (Documentation(info="<html>
<p>The eight classic metrics of a step response, as
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a> bounds them
(parameter <code>metric</code>), measured against the target selected with
<a href=\"modelica://Requirements.Types.StepTarget\">StepTarget</a>:</p>
<ul>
<li><b>Overshoot</b>: the excursion beyond the target, in the direction of the change.</li>
<li><b>Undershoot</b>: the excursion opposite to the change, beyond the starting value.</li>
<li><b>RiseTime</b>: the time from the lower to the upper level (<code>level1</code> .. <code>level2</code> of the change). Not applicable to a disturbance: Undefined.</li>
<li><b>DelayTime</b>: the time to half of the change. Not applicable to a disturbance: Undefined.</li>
<li><b>SettlingTime</b>: the time of the last exit from the band around the target.</li>
<li><b>SteadyStateError</b>: the deviation from the target at the window's end.</li>
<li><b>DampingRatio</b>: from the logarithmic decrement of the first two extrema beyond the target.</li>
<li><b>DecayRatio</b>: the third extremum over the first.</li>
</ul>
<p>The bound is an upper bound, except for the damping ratio, where it is a lower bound. The running values
of the metrics are computed by
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">StepResponse</a>. Example:
<a href=\"modelica://Requirements.Examples.Elementary.StepResponse.SecondOrder\">Examples.Elementary.StepResponse.SecondOrder</a>.</p>
</html>"));

  type DisturbanceMetric = enumeration(
      PeakDeviation "The largest deviation from the reference",
      RecoveryTime "From the disturbance to the last return into the band around the reference",
      ResidualDeviation "The deviation at the window's end",
      ReturnOvershoot "The largest deviation on the side opposite to the first excursion")
    "The metrics of the deviation from the reference after a disturbance"
    annotation (Documentation(info="<html>
<p>The metrics of the deviation <code>u - yRef</code> after a disturbance, as
<a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">DisturbanceResponseCheck</a>
bounds them (parameter <code>metric</code>):</p>
<ul>
<li><b>PeakDeviation</b>: the largest deviation in the window.</li>
<li><b>RecoveryTime</b>: the time from the disturbance to the last return into the band around the reference.</li>
<li><b>ResidualDeviation</b>: the deviation when the window closes.</li>
<li><b>ReturnOvershoot</b>: the largest deviation on the side opposite to the first excursion out of the band.</li>
</ul>
<p>The bound is an upper bound for each. The running values are computed by
<a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse\">DisturbanceResponse</a>. Example:
<a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection.LoadStep\">Examples.Elementary.DisturbanceRejection.LoadStep</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));

  type TrackingMetric = enumeration(
      TrackingError "The largest distance from the reference while it moves",
      RMSTrackingError "The root mean square of that distance while the reference moves",
      TimeLag "The largest error along the path divided by the reference speed",
      PathError "The largest distance from the path of the reference, whatever the timing (n = 2, 3)",
      SpeedError "The largest difference between the speeds along the two paths (n = 2, 3)",
      OrientationError "The largest angle between the frame and its reference (n = 3)",
      EndOvershoot "The largest excursion beyond the end point, in the direction of arrival",
      EndSettlingTime "From the end of the movement to the last return into the band around the end point")
    "The metrics of a response that follows a moving reference"
    annotation (Documentation(info="<html>
<p>The metrics of a response that follows a moving reference, as
<a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck\">TrackingResponseCheck</a>
bounds them (parameter <code>metric</code>):</p>
<ul>
<li><b>TrackingError</b>: the largest distance |u - r| while the reference moves.</li>
<li><b>RMSTrackingError</b>: the root mean square of |u - r| while the reference moves.</li>
<li><b>TimeLag</b>: the largest error along the path, divided by the reference speed; late and early count alike.</li>
<li><b>PathError</b>: the largest distance from the path of the reference, whatever the timing; a path in two or three dimensions.</li>
<li><b>SpeedError</b>: the largest difference between the speeds of u and r along their paths; two or three dimensions.</li>
<li><b>OrientationError</b>: the largest angle between a frame and its reference frame; three dimensions.</li>
<li><b>EndOvershoot</b>: the largest excursion beyond the end point, in the direction of arrival.</li>
<li><b>EndSettlingTime</b>: the time from the end of the movement to the last return into the band around the end point.</li>
</ul>
<p>The bound is an upper bound for each. The running values are computed by
<a href=\"modelica://Requirements.ControlResponse.ReferenceTracking.TrackingResponse\">TrackingResponse</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));

  type WorstMarginMethod = enumeration(
      Continuous "Every local extremum of the margin (Modelica.Blocks.Math.ContinuousSignalExtrema): exact, one event per local extremum",
      Ratchet "Every new low by more than resolution: within resolution of the exact value, one event per resolution of descent")
    "How Verify.ViolationStatistics finds the worst margin"
    annotation (Documentation(info="<html>
<p>The two ways <a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a> tracks the least
margin of a run.</p>
<ul>
<li><b>Continuous</b> (the default) detects every local extremum of the margin with the derivative filter of
    <a href=\"modelica://Modelica.Blocks.Math.ContinuousSignalExtrema\">Modelica.Blocks.Math.ContinuousSignalExtrema</a>,
    which it extends. The worst margin is exact up to the filter's lag (about <code>T</code>, to be chosen from the margin's
time scale); the cost is one state event
    per local extremum of the margin, minima and maxima.</li>
<li><b>Ratchet</b> fires a state event only when the margin falls more than <code>resolution</code> below the least value
    found so far. The worst margin is within <code>resolution</code> of the exact value; the number of events is bounded by
    the depth of the descent divided by <code>resolution</code>, however much the margin oscillates. Use it for a margin
    with many small local extrema (a temperature under an oscillating controller).</li>
</ul>
</html>"));

  annotation (Documentation(info="<html>
<p>
Type definitions used throughout the library:
</p>
<ul>
<li><a href=\"modelica://Requirements.Types.Property\">Property</a>: the four-valued logic
    (Violated, Undecided, Satisfied, Undefined) of every check block, property signal and requirement, with
    its alias <a href=\"modelica://Requirements.Types.Boolean4\">Boolean4</a> (CRML's name).</li>
<li>Enumerations that select a variant of a block: <a href=\"modelica://Requirements.Types.StepTarget\">StepTarget</a>
    and <a href=\"modelica://Requirements.Types.StepMetric\">StepMetric</a> for the step-response blocks,
    <a href=\"modelica://Requirements.Types.EigenMetric\">EigenMetric</a> for the eigenvalue checks of
    <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a>, and
    <a href=\"modelica://Requirements.Types.WorstMarginMethod\">WorstMarginMethod</a> for
    <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>.</li>
</ul>
<p>
Non-SI unit types and their conversions are in <a href=\"modelica://Requirements.Units\">Units</a>.
</p>
</html>"));
end Types;
