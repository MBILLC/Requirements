within Testing.RefusalCases;
model Polygon_OnePoint "Must be refused by Requirements.Utilities.distancePointToPolygon"
  Real d = Requirements.Utilities.distancePointToPolygon({{1, 1}}, {time, 0}) "Distance";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.Utilities.distancePointToPolygon</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Polygon_OnePoint;
