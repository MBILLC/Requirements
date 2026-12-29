within Testing.Functions.Polygon;
model Distance "Signed distance of points to a concave polygon"
  extends Modelica.Icons.Example;
  constant Real L[6, 2] = [0, 0; 4, 0; 4, 4; 2, 4; 2, 2; 0, 2] "An L-shaped polygon";
  Integer nFail = (if abs(Requirements.Utilities.distancePointToPolygon(L, {1, 1}) - (1)) <= 1e-9*max(1, abs(1)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {3, 3}) - (1)) <= 1e-9*max(1, abs(1)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {1, 3}) - (-1)) <= 1e-9*max(1, abs(-1)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {5, 1}) - (-1)) <= 1e-9*max(1, abs(-1)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {-3, -4}) - (-5)) <= 1e-9*max(1, abs(-5)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {2, 3}) - (0)) <= 1e-9*max(1, abs(0)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {4, 4}) - (0)) <= 1e-9*max(1, abs(0)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon(L, {7, 8}) - (-5)) <= 1e-9*max(1, abs(-5)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon({L[7 - i, :] for i in 1:6}, {1, 1}) - (1)) <= 1e-9*max(1, abs(1)) then 0 else 1)
    + (if abs(Requirements.Utilities.distancePointToPolygon({L[7 - i, :] for i in 1:6}, {1, 3}) - (-1)) <= 1e-9*max(1, abs(-1)) then 0 else 1) "Number of deviations";
  Boolean passed = nFail == 0 "= true, if every value agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Signed distance of points to a concave polygon.</p>
<p>MC/DC role: inside, outside, in the notch, on an edge, on a corner, both orientations</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"polygon.distance/definition"}));
end Distance;
