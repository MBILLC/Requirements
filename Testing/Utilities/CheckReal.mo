within Testing.Utilities;
block CheckReal "Compares a Real with the expected value within a stated bound"
  extends Modelica.Blocks.Icons.Block;
  parameter Boolean enable = true "= false: no check, passed = true" annotation (Evaluate=true);
  input Real actual "Signal under test (bind by modifier)";
  parameter Modelica.Units.SI.Time t[:] = {0} "Instants from which the expected values hold (the first is 0)";
  parameter Real y0[size(t, 1)] = fill(0.0, size(t, 1)) "Expected value at t[i]";
  parameter Real slope[size(t, 1)] = fill(0.0, size(t, 1)) "Expected slope from t[i] on";
  parameter Real tol = 1e-6 "Bound on |actual - expected|";
  input Real expected = sum(if noEvent(time >= t[i] and (if i < size(t, 1) then time < t[min(i + 1, size(t, 1))] else true))
    then y0[i] + slope[i]*(time - t[i]) else 0 for i in 1:size(t, 1))
    "Expected value: the piecewise linear time line, or a closed form given by modifier";
  input Boolean active = true "Check instants count only while true (bind by modifier)";
  parameter Modelica.Units.SI.Time offset = 0.05 "First check instant, off the grid of the stimuli";
  parameter Modelica.Units.SI.Time dt = 0.1 "Interval between check instants";
  discrete Integer nChecked(start=0, fixed=true) "Number of check instants so far";
  discrete Integer nFail(start=0, fixed=true) "Number of check instants with a deviation";
  discrete Integer k(start=0, fixed=true) "Segment of the expected values at the last check instant";
  discrete Real tFirst(start=-1, fixed=true) "Instant of the first deviation (-1: none)";
  discrete Integer nActive(start=0, fixed=true) "Number of active check instants";
  discrete Real maxErr(start=0, fixed=true) "Largest |actual - expected| at an active check instant";
  Modelica.Blocks.Interfaces.BooleanOutput passed
    "= true, if every check instant agreed and the run reached the last expected value"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  when enable and sample(offset, dt) then
    k = sum(if time >= t[i] then 1 else 0 for i in 1:size(t, 1));
    nChecked = pre(nChecked) + 1;
    nFail = pre(nFail) + (if not active or abs(actual - expected) <= tol then 0 else 1);
    nActive = pre(nActive) + (if active then 1 else 0);
    maxErr = if active then max(pre(maxErr), abs(actual - expected)) else pre(maxErr);
    tFirst = if nFail > 0 and pre(nFail) == 0 then time else pre(tFirst);
  end when;
  passed = not enable or (nFail == 0 and nActive > 0 and k == size(t, 1));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={Text(extent={{-90,40},{90,-40}}, textColor={0,0,0}, textString="=")}), Documentation(info="<html>
<p>Compares a Real signal with a piecewise linear time line, or with a closed form given as <code>expected</code>.
The bound <code>tol</code> is stated per test, never measured.</p>
<p>The check instants <code>offset + i*dt</code> lie off the grid of the stimuli (multiples of 0.1 s), so no
verdict depends on the order of simultaneous events. An enabled check that never ran, or a run that ended before
the last expected value, does not pass.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end CheckReal;
