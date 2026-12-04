within Requirements.Examples;
package AircraftRequirements "Library of examples to demonstrate requirement definitions for aircrafts"
  extends Modelica.Icons.ExamplesPackage;


annotation (Documentation(info="<html>
<p>
This package contains example models to demonstrate how typical requirements appearing 
in aircraft design can be formulated with the Requirements library.
These examples have been provided by the aircraft
manufacturer Dassault Aviation.
</p>

<p>
Every example is a self-contained, runnable model: the aircraft or system signals are
replaced by simple test signals (tables, pulses, steps or expressions), the requirement is
formalized with blocks from
<a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>,
<a href=\"modelica://Requirements.SignalAnalysis\">SignalAnalysis</a> and
<a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a>, and its result is fed into a
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> or
<a href=\"modelica://Requirements.Verify.BooleanRequirement\">Verify.BooleanRequirement</a>
block that carries the requirement text. An <code>inner</code>
<a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a>
block on the top level prints the violated, untested and satisfied requirements at the end
of the simulation. Simulate an example with its <code>experiment</code> settings and inspect
the requirement block and the log file. The documentation of each example states the informal
requirement, its formalization, the setup and the simulation result.
</p>
</html>"));
end AircraftRequirements;
