within Testing.Utilities;
block PropertySignal "Piecewise constant Property stimulus"
  extends Modelica.Blocks.Icons.Block;
  parameter Modelica.Units.SI.Time t[:] = {0} "Instants from which the values hold (the first is 0)";
  parameter Requirements.Types.Property c[size(t, 1)] = fill(Requirements.Types.Property.Undefined, size(t, 1)) "Values";
  Requirements.Interfaces.PropertyOutput y "The signal"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
protected
  Integer k = max(1, sum(if time >= t[i] then 1 else 0 for i in 1:size(t, 1))) "Current segment";
equation
  y = c[k];
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={Text(extent={{-90,40},{90,-40}}, textColor={0,0,0}, textString="P")}), Documentation(info="<html>
<p>From <code>t[i]</code> on the output is <code>c[i]</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end PropertySignal;
