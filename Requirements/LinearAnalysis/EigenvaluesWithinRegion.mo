within Requirements.LinearAnalysis;
block EigenvaluesWithinRegion "Every mode of a state matrix inside a polygon of the (Re, Im) plane: Property and margin, constant over the run"
  import Requirements.Types.Property;
  parameter Integer nx(min=0) "The number of states: the size of A (a plain parameter, as in EigenvalueCheck)";
  parameter Real A[nx, nx] "The state matrix (readStateMatrix on the linearisation file)";
  parameter Real polygon[:, 2] "The region's vertices (Re [1/s], Im [rad/s])";
  parameter Real tauSlow = 0 "The slowest expected time constant [s] (the integrator rule); 0 = roundoff";
  parameter Real tauFast = 0 "The fastest expected time constant [s] (the parasitic cut); 0 = none";
  parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale, the requirement's tolerance in 1/s";
  final parameter Real re[nx] = modesRe "Real parts of the modes kept";
  final parameter Real im[nx] = modesIm "Imaginary parts of the modes kept";
  final parameter Integer n = modesN "The number of modes kept";
  final parameter Real m[nx] = regionMargins(polygon, re, im, n) "The signed distance to the polygon per mode (the least of the mode and its conjugate)";
  final parameter Property p[nx] = {if k <= n then (if m[k] >= 0 then Property.Satisfied else Property.Violated) else Property.Undefined for k in 1:nx}
    "The property per mode (Satisfied inside the polygon, Undefined beyond n)";
  final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
  final parameter Real marginFixed = worstMargin(p, m)/scale "The least signed distance over the modes, over scale";
  Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
    annotation (Placement(transformation(extent={{200,-10},{220,10}})));
  Requirements.Interfaces.MarginOutput margin "Normalized margin: the least signed distance over the modes, constant"
    annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
protected
  parameter Real modesRe[nx](each fixed=false) "Real parts of the modes, computed at initialization by modes()";
  parameter Real modesIm[nx](each fixed=false) "Imaginary parts of the modes, computed at initialization by modes()";
  parameter Integer modesN(fixed=false) "Number of modes kept, computed at initialization by modes()";
initial equation
  (modesRe, modesIm, modesN) = modes(A, tauSlow, tauFast);
equation
  y = yFixed;
  margin = marginFixed;
  annotation (defaultComponentName="region",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Text(extent={{-180,60},{180,-60}}, textString="eig(A) in D", textColor={0,0,0})}),
    Documentation(info="<html>
<p>The pole-region predicate: every mode of the state matrix inside the polygon, the margin the least
signed distance of any mode (or its conjugate) to it --
<a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">Utilities.distancePointToPolygon</a>,
positive inside -- over the requirement's scale. Evaluated once on parameters, constant over the run.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end EigenvaluesWithinRegion;
