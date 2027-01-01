within Requirements;
package Verify "Library of components to verify requirements"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(graphics={             Line(
          points={{-46,-6},{-6,-64},{56,62}},
          color={135,135,135},
          smooth=Smooth.None,
          thickness=0.5)}),      Documentation(info="<html>
<p>
Sublibrary Verify contains components to evaluate whether requirements are
satisfied, violated, or not tested and to print the result of this assessment after
the simulation run to the output window.
</p>
<ul>
<li><a href=\"modelica://Requirements.Verify.Requirement\">Requirement</a> takes the verdict on a
    <a href=\"modelica://Requirements.Types.Property\">Property</a> signal (the output of a check block),
    <a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a> on a Boolean signal
    that shall be true. Each instance writes one line with its verdict (violated, untested or satisfied) and
    the number of attempts to the log file.</li>
<li><a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> must be present once, as
    <code>inner printViolations</code>, in the top level of the model: it names the log file, collects the
    lines of all requirements, prints the summary to the output window and writes it as an HTML report, and
    outputs the percentage of satisfied requirements.</li>
<li><a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a> counts how often,
    how long and how badly a property was violated over a run; the requirement blocks contain it when
    <code>computeStatistics = true</code>.</li>
</ul>
<p>
The verdict is taken when <code>terminal()</code> becomes true, or at <code>evaluationTime</code> of
PrintViolations for tools without <code>terminal()</code>. The values that the properties have at that instant count,
after its event iteration has settled; later changes do not. Examples are in
<a href=\"modelica://Requirements.Examples.Elementary.Verify\">Examples.Elementary.Verify</a> and
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics\">Examples.Elementary.ViolationStatistics</a>.
</p>
</html>"));
end Verify;
