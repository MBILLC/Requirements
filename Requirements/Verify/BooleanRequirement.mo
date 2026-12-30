within Requirements.Verify;
block BooleanRequirement
  "Check requirement defined by Boolean input u (u shall be true for a satisfied requirement)"
  extends Requirements.Interfaces.PartialRequirement(final localProperty=Requirements.LogicalFunctions.BooleanToProperty(
                                                                                                  u));

  Modelica.Blocks.Interfaces.BooleanInput u
    "Boolean input that shall be true"
    annotation (Placement(transformation(extent={{-340,-20},{-300,20}})));
  annotation (defaultComponentName="requirement",Icon(coordinateSystem(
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
    Documentation(info="<html><p>
This block is used to verify a requirement. The Boolean input signal \"property\" shall always be true.
This signal is mapped to a 3-valued logic <a href=\"modelica://Requirements.Types.Property\">Property</a>
(= Property.Satisfied if true and Property.Violated if false).
</p>

<p>
In the top level of a model, block <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a>
has to be dragged. This block prints an information message at the end of a simulation, whether
a Requirement has been violated in the current simulation run.
Furthermore, all Requirement instances store information about the Requirement in a log file
(the default name is \"&lt;root-name&gt;_log.txt\"; this name can be changed via parameter logFile
in the instance of PrintViolations. Exactly one line is printed in the log file for every used
Requirement block that is either violated or untested:
</p>

<p>
If the Requirement instance is violated at least once:
</p>
<pre>
   Requirement violated: &lt;full path name&gt; (at time = &lt;first failure time&gt; s)
</pre>

<p>
If the Requirement instance is not tested:
</p>

<pre>
   Requirement untested: &lt;full path name&gt;
</pre>

<p>
For an example to use the Requirement block in graphical form, see
<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">Examples.Elementary.Verify.Requirement</a>.<br>
For an example to use the Requirement block in textual form, see
<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">Examples.Textual.Elementary.Verify.Requirement</a>.<br>

</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "886d4715ccec832dc2360719e64b8af69968700bbe797be2b1d9526fafcbd733",
      effects = {
        __CMP_Effect(id = "verify-boolean-requirement.verdict", provides = {"u"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "verify-boolean-requirement.verdict/log-line",
            referent = "closed-form",
            statement = "The verdict of the run is Satisfied when u was true throughout and Violated when it was false at any instant, and the log line says so",
            tolerance = "exact text, checked in every establishing test",
            domain = "as run: u = always true; false for 1 s",
            evidence = "report sec 3.8; Testing.Verify.Requirement.BooleanRequirements")})}));
end BooleanRequirement;
