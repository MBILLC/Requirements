within Testing.Utilities;
block RealSignal "Piecewise linear stimulus, jumps allowed"
  extends Modelica.Blocks.Icons.Block;
  parameter Modelica.Units.SI.Time t[:] = {0} "Start of each segment (the first is 0)";
  parameter Real y0[size(t, 1)] = fill(0.0, size(t, 1)) "Value at the start of each segment";
  parameter Real slope[size(t, 1)] = fill(0.0, size(t, 1)) "Slope in each segment";
  Modelica.Blocks.Interfaces.RealOutput y "The signal"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
protected
  Integer k = max(1, sum(if time >= t[i] then 1 else 0 for i in 1:size(t, 1))) "Current segment";
equation
  y = sum(if k == i then y0[i] + slope[i]*(time - t[i]) else 0 for i in 1:size(t, 1));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={Text(extent={{-90,40},{90,-40}}, textColor={0,0,0}, textString="R")}), Documentation(info="<html>
<p>From <code>t[i]</code> on the output is <code>y0[i] + slope[i]*(time - t[i])</code>. Each segment starts with a time event.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end RealSignal;
