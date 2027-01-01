within Requirements.Verify;
block Requirement
  "Check requirement defined by Property input property (property shall be Property.Satisfied)"
  extends Requirements.Interfaces.PartialRequirement(final localProperty=property);
  Requirements.Interfaces.PropertyInput property
    "Property that shall be Satisfied"
    annotation (Placement(transformation(extent={{-340,-20},{-300,20}})));
  annotation (Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-300,-100},{300,100}},
        initialScale=0.1), graphics={
        Rectangle(
          extent={{-300,100},{300,-100}},
          lineColor={0,0,0},
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Rectangle(
          extent={{-300,100},{-240,-100}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Line(
          points={{-288,12},{-274,-30},{-252,42}},
          color={0,127,0},
          smooth=Smooth.None,
          thickness=0.5),
        Text(
          extent={{-230,90},{290,-90}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          horizontalAlignment=TextAlignment.Left,
          textString="%text"),
        Text(
          extent={{-300,150},{300,110}},
          textString="%name",
          lineColor={175,175,175})}),           Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-300,-100},{300,100}}),
                                                    graphics),
    Documentation(info="<html>
<p>
This block is used to verify a requirement. The input signal \"property\" can have the
four values Violated, Undecided, Satisfied or Undefined
(= elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>).
A requirement is violated, if property = Violated at any instant up to and including the instant of the
verdict, after the event iteration at that instant has settled; it is untested, if property was
Undecided (applicable, not decided) or Undefined (not applicable) all the time; and it is satisfied
otherwise. The number of <em>attempts</em> (phases in which the property was not Undefined) is
logged beside the verdict. If a required property is naturally 
defined as Boolean, use block 
<a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a>
instead.
</p>

<p>
With parameter <b>text</b> a textual description of the required property should be defined in
natural language.
This description is, for example, shown when a requirement is violated at the end of a simulation.
</p>

<p>
In the top level of a model, block <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a>
has to be dragged. This block prints an information message at the end of a simulation, whether
a Requirement has been violated, untested, or satisfied in the current simulation run
(the amount of output can be configured).
Furthermore, all Requirement instances store information about the Requirement in a log file
(the default name is \"&lt;root-name&gt;_log.txt\"; this name can be changed via parameter logFile
in the instance of PrintViolations. Exactly one line is printed in the log file with the status for every 
instance of a Requirement block.
</p>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">example</a>: 
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/Verify/Requirement1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/Verify/Requirement2.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
<b>Violation statistics.</b> With <code>computeStatistics = true</code> (tab Statistics) the block also counts
how often the property was violated, for how long in total and at most, and, with <code>useMargin = true</code>
and its <code>margin</code> input connected to the check block's <code>margin</code>, the worst margin and when.
The statistics are those of
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a>, which the block then
contains as <code>statistics</code>. They are logged as a <code>Statistics</code> line beside the verdict and
printed in the summary of PrintViolations. Example:
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.RequirementLog\">Examples.Elementary.ViolationStatistics.RequirementLog</a>.
</p>
<p>
In a textual definition, the Requirements block can be used as shown in this
<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">example</a>: 
</p>

<blockquote>
<pre>
import Requirements.LogicalFunctions.*;
import Requirements.Types.Property;
Requirement R_Violated (property = PropertyToBoolean(check));
Requirement R_Undecided(property = Property.Undecided);
Requirement R_Satisfied(property = during(check, check));
</pre>
</blockquote>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "b6dcdf0592cdbc1fcd2ad2feaa8f7d06bc8483ed09e94fec889e9f60b2a28b6e",
      effects = {
        __CMP_Effect(id = "verify-requirement.verdict", provides = {"property"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-requirement.verdict/log-line",
            referent = "closed-form",
            statement = "The verdict of the run and its log line are as documented. Violated when the property was Violated at any instant up to the evaluation, Satisfied when it was Satisfied and never Violated, else Untested; each requirement writes one line with verdict, instance, model, instants and text to the log file",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: evaluation = at a fixed instant (useEvaluationTime = true)",
            evidence = "report sec 3.8; 3 tests in Testing.Verify.Requirement"),
          __CMP_Claim(id = "verify-requirement.verdict/last-instant",
            referent = "closed-form",
            statement = "The value that the property has at the instant of the verdict counts, whether it was decided before or not",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: evaluation = at a fixed instant (useEvaluationTime = true)",
            evidence = "report sec 3.8; 2 tests in Testing.Verify.Requirement"),
          __CMP_Claim(id = "verify-requirement.verdict/settled-values",
            referent = "closed-form",
            statement = "A violation, or a first decision, that the property leaves again within the same event does not count",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: evaluation = at a fixed instant (useEvaluationTime = true); duration = one and two event iterations",
            evidence = "report sec 3.8; Testing.Verify.Requirement.BriefValues"),
          __CMP_Claim(id = "verify-requirement.verdict/end-of-run",
            referent = "closed-form",
            statement = "Without a fixed instant the verdict is taken in the last event of the run, with the values that the properties have there",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: evaluation = at terminal()",
            evidence = "report sec 3.8; Testing.Verify.Requirement.AtTheEnd")}),
        __CMP_Effect(id = "verify-requirement.statistics", provides = {"property"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-requirement.statistics/log-line",
            referent = "closed-form",
            statement = "With computeStatistics = true a second log line gives number, total and longest duration, fraction, worst margin and their instants as documented",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: evaluation = at a fixed instant (useEvaluationTime = true)",
            evidence = "report sec 3.8; Testing.Verify.Requirement.Statistics")})},
      limitations = {"the verdict at the end of the simulation (useEvaluationTime = false) is not tested here, only used in the examples"}));
end Requirement;
