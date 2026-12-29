within Testing.Utilities;
block BooleanSignal "Boolean stimulus: an initial value and the instants at which it toggles"
  extends Modelica.Blocks.Icons.BooleanBlock;
  parameter Boolean y0 = false "Value at the start";
  parameter Modelica.Units.SI.Time t[:] = fill(0.0, 0) "Instants at which y toggles (> 0, increasing)";
  Modelica.Blocks.Interfaces.BooleanOutput y "The signal"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
protected
  Integer n = sum(if time >= t[i] then 1 else 0 for i in 1:size(t, 1)) "Number of toggles so far";
equation
  y = if mod(n, 2) == 0 then y0 else not y0;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={Text(extent={{-90,40},{90,-40}}, textColor={0,0,0}, textString="B")}), Documentation(info="<html>
<p>The stimulus of the event-driven checks. Each toggle is a time event at exactly the instant written.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end BooleanSignal;
