within Requirements.Verify;
model PrintViolations
  "Print violated, untested and satisfied requirements at end of simulation (drag in top level of your model)"
   import Modelica.Utilities.Streams.print;
   import Requirements.Internal;
   parameter String logFile = Internal.getFirstName(getInstanceName()) + "_log.txt"
    "Name of log file (default = <root name>_log.txt)";
   parameter String htmlFile = Internal.getFirstName(getInstanceName()) + "_log.html"
    "Name of html log file (default = <root name>_log.html)";
    parameter Boolean useEvaluationTime = false
      "= true: take the verdict at evaluationTime instead of at terminal() (tools without terminal())"
      annotation(Dialog(tab="Advanced"));
    parameter SI.Time evaluationTime = 1
      "Instant the verdict is taken at when useEvaluationTime = true"
      annotation(Dialog(tab="Advanced", enable=useEvaluationTime));
    parameter Boolean printViolated = true
    "= true, if violated requirements shall be printed"
     annotation(choices(checkBox=true));
    parameter Boolean printUntested = true
    "= true, if untested requirements shall be printed"
     annotation(choices(checkBox=true));
    parameter Boolean printSatisfied = true
    "= true, if satisfied requirements shall be printed"
     annotation(choices(checkBox=true));
   Requirements.Internal.SortingPort sortingPort(final dummy1=ok, final dummy2=0.0)
    "Dummy connector to enforce that printing to and reading from log file is performed in the correct order; do not connect to it)";
   final output Real satisfaction = noEvent(if abs(sortingPort.one) < 0.5 then 100.0 else 100*abs(sortingPort.status/(2*sortingPort.one)))
    "Satisfaction of all requirements in % (0% ... 100%)";
   Boolean verdictInstant = settled[size(settled, 1)]
    "= true from the instant of the verdict on, after the event iteration there has settled; the requirements write their log lines when it becomes true";
   Boolean closed(start=false, fixed=true) = pre(verdictInstant) "= true once the verdict is taken: later changes of a property do not count";
protected
   Boolean settled[4](each start=false, each fixed=true) "settled[1] = evaluationTime reached; every further element follows one event iteration later";
  constant String rootName = Internal.getFirstName( getInstanceName())
    "Name of the root model (first name of the instance path), printed in the heading of the summary";
  Real ok "Dummy value of the log-file initialization; orders the requirements' writes after it"
    annotation(HideResult=true);
equation
  when initial() then
     ok = Internal.initializeLogFile(logFile, time, htmlFile);
  end when;

  // Opt-in for tools without terminal(): evaluate at a fixed instant instead.
  // A few event iterations after it is reached, so that the properties that change
  // at the same instant have their final values.
  settled[1] = if useEvaluationTime then time >= evaluationTime else terminal();
  for i in 2:size(settled, 1) loop
    settled[i] = pre(settled[i - 1]);
  end for;
  when verdictInstant then
     Internal.printViolationsToOutput(logFile, htmlFile, rootName, sortingPort.one,
               satisfaction, time, printViolated, printUntested, printSatisfied);
  end when;

  annotation (
    defaultComponentName="printViolations",
    defaultComponentPrefixes="inner",
    missingInnerMessage="
Your model is using an outer \"printViolations\" component but
an inner \"printViolations\" component is not defined and therefore
a default inner \"printViolations\" component is introduced by the tool.
To change the default setting, drag Requirements.Verify.PrintViolations
into your model.
",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                         graphics={Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,127},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
          Text(
          extent={{-150,140},{150,100}},
          textString="%name",
          lineColor={175,175,175}),
          Line(
            points={{-48,-10},{-8,-68},{54,58}},
            color={0,127,0},
            smooth=Smooth.None,
            thickness=1),
        Text(
          extent={{-120,-105},{120,-135}},
          lineColor={0,0,0},
          textString="satisfaction:"),
        Text(
          extent={{-150,-140},{150,-175}},
          lineColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString=DynamicSelect("???", String(satisfaction,format="3.1f")) + " %% at " +
                     DynamicSelect("???", String(time)) + " s")}),
    Documentation(info="<html>
<p>
Block PrintViolations has to be dragged in the top-level of the model, where components of
library Requirements are used. This block provides the file name, to which the Requirement
blocks write their status at the end of the simulation (whether a Requirement is Violated,
Untested or Satisfied, and in how many attempts, i.e. phases in which its property was applicable). Furthermore, the PrintViolations block reads this log-file at the end of
the simulation and prints a summary to the output window.
</p>

<p>
The verdict is taken and printed when <code>terminal()</code> becomes true. A tool that does not
support <code>terminal()</code> (Modelon Impact evaluates it to <code>false</code>) never prints it.
For such a tool, set <code>useEvaluationTime = true</code> and <code>evaluationTime</code> to the instant
the verdict shall be taken at, normally the simulation stop time (both on the Advanced tab). Every
example of this library sets <code>evaluationTime</code> to its StopTime, so that it prints in either
kind of tool once <code>useEvaluationTime</code> is switched on; with the default
<code>useEvaluationTime = false</code> the parameter has no effect. The blocks of
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a> use the same instant to
evaluate a buffer that is not yet full.
</p>

<p>
The value that a property has at the instant of the verdict counts, so that a check that is decided only
there is reported. Several properties can change at that instant, one event iteration after the other. The
verdict is therefore taken three event iterations after the instant is reached (<code>verdictInstant</code>).
A value that a property has for a few event iterations only, and leaves again within the same event, does not count, at any time of the run.
</p>

<p>
A tool may evaluate the when-equations that take the verdict more than once at the same event instant
(Modelon Impact does). Each requirement writes its line to the log file only once, and the summary is
printed only once per run: the HTML report is removed at initialization, and printing stops as soon as
the report of this run exists.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Parameters <code>useEvaluationTime</code> and <code>evaluationTime</code> added: opt-in verdict at a fixed instant for tools without <code>terminal()</code> (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Oct. 16, 2026 </td>
    <td valign=\"top\"> The verdict is printed once in a tool that evaluates its when-equations twice at the event (Modelon Impact printed every requirement twice): the HTML report of an earlier run is removed at initialization and the summary is not printed again once the report exists; the log file holds one line per requirement (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-31T06:47:28Z",
      semanticHash = "202d5afad8b35f39542b3e2a1b2ed751d3428d87e165468a4ff36796862a9b67",
      effects = {
        __CMP_Effect(id = "verify-print-violations.satisfaction", provides = {"satisfaction"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-print-violations.satisfaction/share-satisfied",
            referent = "closed-form",
            statement = "The satisfaction is the share of all requirements that are Satisfied, in percent, and the log file holds one line per requirement",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: requirements = 1, 4",
            evidence = "report sec 3.8; 3 tests in Testing.Verify.Requirement")})}));
end PrintViolations;
