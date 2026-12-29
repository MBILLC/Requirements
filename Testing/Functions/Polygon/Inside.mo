within Testing.Functions.Polygon;
model Inside "Points inside, on and outside a triangle"
  extends Modelica.Icons.Example;
  constant Real T[3, 2] = [0, 0; 4, 0; 0, 4] "A triangle";
  Integer nFail = (if Requirements.Utilities.isInsidePolygon(T, {1, 1}) then 0 else 1)
    + (if not Requirements.Utilities.isInsidePolygon(T, {3, 3}) then 0 else 1)
    + (if Requirements.Utilities.isInsidePolygon(T, {2, 2}) then 0 else 1)
    + (if Requirements.Utilities.isInsidePolygon(T, {0, 2}) then 0 else 1)
    + (if Requirements.Utilities.isInsidePolygon(T, {0, 0}) then 0 else 1)
    + (if not Requirements.Utilities.isInsidePolygon(T, {-1, 0}) then 0 else 1)
    + (if not Requirements.Utilities.isInsidePolygon(T, {5, 0}) then 0 else 1)
    + (if not Requirements.Utilities.isInsidePolygon(T, {0, 5}) then 0 else 1)
    + (if not Requirements.Utilities.isInsidePolygon(T, {1, -1}) then 0 else 1) "Number of deviations";
  Boolean passed = nFail == 0 "= true, if every value agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Points inside, on and outside a triangle.</p>
<p>MC/DC role: each condition of the crossing rule and of the edge rule</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Inside;
