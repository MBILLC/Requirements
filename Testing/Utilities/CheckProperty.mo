within Testing.Utilities;
block CheckProperty "Compares a Property with the expected time line"
  extends Modelica.Blocks.Icons.Block;
  parameter Boolean enable = true "= false: no check, passed = true" annotation (Evaluate=true);
  input Requirements.Types.Property actual "Signal under test (bind by modifier)";
  parameter Modelica.Units.SI.Time t[:] = {0} "Instants from which the expected values hold (the first is 0)";
  parameter Requirements.Types.Property expected[size(t, 1)] = fill(Requirements.Types.Property.Undefined, size(t, 1)) "Expected value from t[i] on";
  parameter Modelica.Units.SI.Time offset = 0.05 "First check instant, off the grid of the stimuli";
  parameter Modelica.Units.SI.Time dt = 0.1 "Interval between check instants";
  discrete Integer nChecked(start=0, fixed=true) "Number of check instants so far";
  discrete Integer nFail(start=0, fixed=true) "Number of check instants with a deviation";
  discrete Integer k(start=0, fixed=true) "Segment of the expected values at the last check instant";
  discrete Real tFirst(start=-1, fixed=true) "Instant of the first deviation (-1: none)";
  Modelica.Blocks.Interfaces.BooleanOutput passed
    "= true, if every check instant agreed and the run reached the last expected value"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  when enable and sample(offset, dt) then
    k = sum(if time >= t[i] then 1 else 0 for i in 1:size(t, 1));
    nChecked = pre(nChecked) + 1;
    nFail = pre(nFail) + (if Integer(actual) == sum(if k == i then Integer(expected[i]) else 0 for i in 1:size(t, 1)) then 0 else 1);
    tFirst = if nFail > 0 and pre(nFail) == 0 then time else pre(tFirst);
  end when;
  passed = not enable or (nFail == 0 and nChecked > 0 and k == size(t, 1));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={Text(extent={{-90,40},{90,-40}}, textColor={0,0,0}, textString="=")}), Documentation(info="<html>
<p>Compares a Property signal with a time line of expected values.</p>
<p>The check instants <code>offset + i*dt</code> lie off the grid of the stimuli (multiples of 0.1 s), so no
verdict depends on the order of simultaneous events. An enabled check that never ran, or a run that ended before
the last expected value, does not pass.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end CheckProperty;
