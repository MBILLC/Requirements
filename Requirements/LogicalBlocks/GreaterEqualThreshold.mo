within Requirements.LogicalBlocks;
block GreaterEqualThreshold
  "Output y is true if input u is greater or equal than threshold"
   extends Requirements.Interfaces.partialThresholdComparison;
equation
  y = u >= threshold;
  annotation (defaultComponentName="ge1",Icon(graphics={Line(
          points={{-179,13},{-159,0},{-179,-13}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5),      Line(
          points={{-179,-23},{-159,-10}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5)}),      Documentation(info="<html>
<p>
The output is <b>true</b> if the Real input is greater or equal than
parameter <b>threshold</b>, otherwise
the output is <b>false</b>.
</p>

<p>
The block extends <a href=\"modelica://Requirements.Interfaces.partialThresholdComparison\">Interfaces.partialThresholdComparison</a>
(Real input u, Boolean output y, parameter threshold with default 0). The comparison is evaluated
continuously; a change of the output generates a state event. The Boolean output is typically used as condition
or check of a requirement, e.g., converted with
<a href=\"modelica://Requirements.LogicalBlocks.BooleanToProperty\">BooleanToProperty</a>.
See also <a href=\"modelica://Requirements.LogicalBlocks.GreaterThreshold\">GreaterThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.LessThreshold\">LessThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.LessEqualThreshold\">LessEqualThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">WithinBand</a>.
</p>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.ThresholdComparisons\">ThresholdComparisons</a>.
</p>
</html>"),
    Diagram(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-100,-100},{100,100}},
        grid={1,1})),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "6a38a9aec8009aeb83e57980be635e79f3d2f7040cb5655ada111dd5ca0f1aff",
      effects = {
        __CMP_Effect(id = "logical-greater-equal-threshold.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-greater-equal-threshold.output/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: u >= threshold on steps below, at and above the threshold",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: threshold = 2, -2",
            evidence = "report sec 3.7; 2 tests in Testing.LogicalBlocks.GreaterEqualThreshold")})}));
end GreaterEqualThreshold;
