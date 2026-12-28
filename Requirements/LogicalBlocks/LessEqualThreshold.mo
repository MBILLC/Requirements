within Requirements.LogicalBlocks;
block LessEqualThreshold
  "Output y is true if input u is less or equal than threshold"
   extends Requirements.Interfaces.partialThresholdComparison;
equation
  y = u <= threshold;
  annotation (defaultComponentName="le1",Icon(graphics={Line(
          points={{-158,13},{-178,0},{-158,-13}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5),      Line(
          points={{-178,-10},{-158,-23}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5)}),      Documentation(info="<html>
<p>
The output is <b>true</b> if the Real input is less or equal than
parameter <b>threshold</b>, otherwise
the output is <b>false</b>.
</p>

<p>
The block extends <a href=\"modelica://Requirements.Interfaces.partialThresholdComparison\">Interfaces.partialThresholdComparison</a>
(Real input u, Boolean output y, parameter threshold with default 0). The comparison is evaluated
continuously; a change of the output generates a state event. The Boolean output is typically used as condition
or check of a requirement, e.g., converted with
<a href=\"modelica://Requirements.LogicalBlocks.BooleanToProperty\">BooleanToProperty</a>.
See also <a href=\"modelica://Requirements.LogicalBlocks.GreaterThreshold\">GreaterThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.GreaterEqualThreshold\">GreaterEqualThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.LessThreshold\">LessThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">WithinBand</a>.
</p>

<p>
This block is demonstrated with example
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.ThresholdComparisons\">ThresholdComparisons</a>.
</p>
</html>"));
end LessEqualThreshold;
