within Requirements.LinearAnalysis;
function regionMargins "The signed distance of every mode (and its conjugate) to a polygon, positive inside"
  extends Modelica.Icons.Function;
  input Real polygon[:, 2] "The region's vertices (Re [1/s], Im [rad/s])";
  input Real re[:] "Real parts of the modes";
  input Real im[size(re, 1)] "Imaginary parts of the modes";
  input Integer n "The number of valid modes (entries beyond n get 0)";
  output Real m[size(re, 1)] "Signed distance per mode to the polygon (positive inside)";
algorithm
  for k in 1:size(re, 1) loop
    m[k] := if k <= n then min(Requirements.Utilities.distancePointToPolygon(polygon, {re[k], im[k]}),
                               Requirements.Utilities.distancePointToPolygon(polygon, {re[k], -im[k]})) else 0;
  end for;
  annotation(Documentation(info="<html>
<p>For each of the first <code>n</code> modes, the signed distance of the eigenvalue <code>re + j im</code> and of its
conjugate <code>re - j im</code> to the polygon <code>polygon</code> in the (Re, Im) plane, computed with
<a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">Utilities.distancePointToPolygon</a>
(positive inside, negative outside); the smaller of the two is returned, so a mode is inside only if both members
of its pair are. Entries beyond <code>n</code> are 0. Used by <a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a> and
<a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
end regionMargins;
