within Requirements;
package LogicalBlocks
  "Library of logical blocks (2-/4-valued logical operators with and without memory)"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(graphics={
                          Line(
          points={{-86,-12},{-50,-12},{-50,32},{48,32},{48,-12},{88,-12}},
          color={135,135,135})}), Documentation(info="<html>
<p>
This package contains input/output blocks that operate on Boolean and
<a href=\"modelica://Requirements.Types.Property\">Property</a> signals
(4-valued logic: Violated, Undecided, Satisfied, Undefined). The blocks are used to build the
condition and check signals of requirements graphically. The package contains:
</p>
<ul>
<li> Conversion blocks between Boolean, Integer and Property:
     <a href=\"modelica://Requirements.LogicalBlocks.BooleanToProperty\">BooleanToProperty</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.IntegerToProperty\">IntegerToProperty</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.PropertyToBoolean\">PropertyToBoolean</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.PropertyToInteger\">PropertyToInteger</a>.</li>
<li> Comparisons of a Real signal with thresholds:
     <a href=\"modelica://Requirements.LogicalBlocks.GreaterThreshold\">GreaterThreshold</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.GreaterEqualThreshold\">GreaterEqualThreshold</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.LessThreshold\">LessThreshold</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.LessEqualThreshold\">LessEqualThreshold</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">WithinBand</a>.</li>
<li> Boolean operators over a vector of inputs:
     <a href=\"modelica://Requirements.LogicalBlocks.AnyTrue\">AnyTrue</a> (or),
     <a href=\"modelica://Requirements.LogicalBlocks.AllTrue\">AllTrue</a> (and).</li>
<li> 4-valued Property operators:
     <a href=\"modelica://Requirements.LogicalBlocks.PropertyNot\">PropertyNot</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.PropertyOr\">PropertyOr</a>,
     <a href=\"modelica://Requirements.LogicalBlocks.PropertyAnd\">PropertyAnd</a>
     (based on the functions in <a href=\"modelica://Requirements.LogicalFunctions\">LogicalFunctions</a>).</li>
<li> Blocks with memory:
     <a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">DelayedRising</a> and
     <a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a>.</li>
</ul>
<p>
The blocks are demonstrated in
<a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks\">Examples.Elementary.LogicalBlocks</a>.
</p>
</html>"));
end LogicalBlocks;
