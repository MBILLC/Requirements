within Requirements;
package Utilities "Library of utility functions"
  extends Modelica.Icons.UtilitiesPackage;

  function distancePointToPolygon
    "Return minimum distance between a point and a polygon"
     extends Modelica.Icons.Function;
     import Modelica.Math.Vectors.length;

     input Real polygon[:,2] "Polygon points (x,y)";
     input Real point[2] "Point inside, outside or on polygon";
     output Real distance "Minimum distance of point to polygon";
     output Real polygonPoint[2] "Point on polygon that is closest to point";
  protected
     Integer nPoly = size(polygon,1) "Number of polygon points";
     Real p1[2] "Start point of the current polygon edge";
     Real p2[2] "End point of the current polygon edge (the first point for the last edge)";
     Real p1p[2] "Vector from p1 to point";
     Real p12[2] "Vector from p1 to p2 (the current edge)";
     Real p12_squared "Squared length of the current edge";
     Real eps = 100*Modelica.Constants.eps "Squared edge length below which an edge is treated as a single point";
     Real polygonPoint_temp[2] "Point on the current edge closest to point";
     Real d_temp "Distance of point to the current edge";
     Real lambda "Position of polygonPoint_temp on the edge (0: at p1, 1: at p2)";
  algorithm
     assert(nPoly > 1, "Polygon must have at least 2 points");

     /* Determine minimum distance to polygon:
      p1 and p2 are two points of the polygon connected by a straight line.
      Then all points on this line are described by:

         p12 = p2-p1
         p1p = point - p1  
         polygonPoint = p1 + lambda*p12  with  0 <= lambda <= 1
   
      The cosine of the angle between vectors p12 and p1p is computed with
      the dot product and with the relationships in a triangle, where lambda
      characterizes the point on the line with the shortest distance to point:

         cos(phi) = lambda*length(p12)/length(p1p) 
                  = p12*p1p/(length(p12)*length(p1p))

      and therefore

         lambda = p12*p1p/length(p12)^2
                = p12*p1p/(p12*p12)
   */
     for i in 1:nPoly loop
        p1  := polygon[i, :];
        p2  := if i < nPoly then polygon[i + 1, :] else polygon[1, :];
        p1p := point - p1;
        p12 := p2- p1;

        // Compute point on polygon segment that is closest to point: polygonPoint = p1 + lambda*p12
        p12_squared :=p12*p12;
        lambda :=if p12_squared > eps then p1p*p12/p12_squared else 0;
        lambda :=max(min(lambda,1),0) "Restrict lambda to the range 0..1";
        polygonPoint_temp :=p1 + lambda*p12;
        d_temp :=length(p1p - lambda*p12);

        // Select point with minimum distance so far
        if i == 1 then
           polygonPoint :=polygonPoint_temp;
           distance :=d_temp;
        else
           if d_temp < distance then
              polygonPoint :=polygonPoint_temp;
              distance :=d_temp;
           end if;
        end if;
     end for;

     // Determine whether point is inside or outside of polygon
     if not isInsidePolygon(polygon, point) then
        distance :=-distance;
     end if;

    annotation (Documentation(revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: a point on the polygon gets distance +0 on every edge (isInsidePolygon reports it as inside).</p>
</html>", info="<html>
<h4>Syntax</h4>

<blockquote><p>
(distance, polygonPoint) = <b>distancePointToPolygon</b>(polygon, point);
</p></blockquote>

<h4>Description</h4>
<p>
This function computes the minimum distance of a point to a polygon.
</p>

<p>
The polygon is defined by a set of points <b>polygon</b>[:,2],
where polygon[i,1] is the x-coordinate of
polygon point i and polygon[i,2] is the y-coordinate. The last point of the polygon
can be identical to the first point, so polygon[1,:] = polygon[end,:].
If this is not the case, the function assumes that the last point
polygon[end,:] is connected implicitely to the first point polygon[1,:].
</p>

<p>
The goal is to compute the minimum distance of the vector input <b>point</b> 
to polygon, where point[1] is the x-coordinate and point[2] the y-coordinate.
</p>

<p>
The function returns the minimum distance as <b>distance</b>. <br>
If distance &gt; 0, then point is inside of the polygon.<br>
If distance &lt; 0, then point is outside of the polygon.<br>
If distance = 0, then point is on the polygon.<br>
Furthermore, the point polygonPoint[2] is returned, which is a point
on polygon (either on an edge or a vertex of the polygon) 
that is closest to input argument point.
</p>

<h4>Algorithm</h4>
<p>
For every edge from polygon[i,:] to polygon[i+1,:] (and from the last point back to the first) the
closest point on the edge is <code>p1 + lambda*(p2 - p1)</code>, with <code>lambda</code> the projection of
<code>point - p1</code> onto the edge, limited to 0 &le; lambda &le; 1 (an edge whose squared length is below
<code>100*Modelica.Constants.eps</code> is treated as the point p1). The least of these distances is returned, with its sign
taken from <a href=\"modelica://Requirements.Utilities.isInsidePolygon\">isInsidePolygon</a>, which reports a
point on the polygon as inside, so its distance is +0 (it was -0 on some edges before 2026-12-03). The polygon needs at
least 2 points (assert). The polygon need not be convex; for a self-intersecting polygon the sign follows
the even-odd rule of isInsidePolygon.
</p>

<h4>Use</h4>
<p>
The signed distance is the margin of the region checks of the library:
<a href=\"modelica://Requirements.ChecksInFixedWindow.WithinDomain\">ChecksInFixedWindow.WithinDomain</a>
(a point of two signals inside a polygonal domain) and
<a href=\"modelica://Requirements.LinearAnalysis.regionMargins\">LinearAnalysis.regionMargins</a>, used by
<a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">LinearAnalysis.EigenvaluesWithinRegion</a>
(every eigenvalue inside a polygon of the complex plane).
</p>
</html>"));
  end distancePointToPolygon;

  function isInsidePolygon
    "Return true if a point is inside or on a polygon (otherwise return false)"
    extends Modelica.Icons.Function;
    input Real polygon[:, 2] "Polygon points (x,y)";
    input Real point[2] "Point inside, outside or on polygon";
    output Boolean inside
      "= true, if point is inside or on polygon, otherwise point is outside of polygon";

  protected
    Real x "x-coordinate of point", y "y-coordinate of point";
    Real x_old "x-coordinate of the previous polygon point", y_old "y-coordinate of the previous polygon point";
    Real x_new "x-coordinate of the current polygon point", y_new "y-coordinate of the current polygon point";
    Real x1 "x-coordinate of the left end of the current edge", y1 "y-coordinate of the left end of the current edge";
    Real x2 "x-coordinate of the right end of the current edge", y2 "y-coordinate of the right end of the current edge";
    constant Real eps = 100*Modelica.Constants.eps "Relative tolerance of the test whether point is on an edge";

  algorithm
    inside := false;
    x := point[1];
    y := point[2];

    x_old := polygon[end, 1];
    y_old := polygon[end, 2];

    for i in 1:size(polygon,1) loop
      x_new := polygon[i, 1];
      y_new := polygon[i, 2];
      if x_new > x_old then
        x1 := x_old;
        x2 := x_new;
        y1 := y_old;
        y2 := y_new;
      else
        x1 := x_new;
        x2 := x_old;
        y1 := y_new;
        y2 := y_old;
      end if;

      // A point on the edge (collinear with it, within its bounding box) is inside
      if abs((x - x1)*(y2 - y1) - (y - y1)*(x2 - x1)) <=
           eps*(abs(x2 - x1) + abs(y2 - y1))*(abs(x - x1) + abs(y - y1)) and
         x1 <= x and x <= x2 and min(y1, y2) <= y and y <= max(y1, y2) then
        inside := true;
        return;
      end if;

      if (x_new < x) == (x <= x_old) and
         (y - y1)*(x2 - x1) < (y2 - y1)*(x - x1) then
        /* first line: edge "open" at left end */
        inside := not inside;
      end if;
      x_old := x_new;
      y_old := y_new;
    end for;

    annotation (Documentation(revisions="<html>
<pre>2009/12/04 creation by E. Thomas from c code INPOLY.C (Freeware source code http://www.visibone.com/inpoly/inpoly.c)</pre>
<p>2026-12-03, Model Based Innovation LLC: a point on the boundary is reported as inside on every edge, as the
description says (before, it was outside on an upper edge and inside on a lower one).</p>
</html>",   info="<html>
<h4>Syntax</h4>
<blockquote><p>
inside = <b>isInsidePolygon</b>(polygon, point);
</p></blockquote>

<h4>Description</h4>
<p>
Returns <code>inside = true</code> if the vector <b>point</b> (point[1] = x, point[2] = y) lies inside the
polygon defined by the points <b>polygon</b>[:,2] (polygon[i,1] = x, polygon[i,2] = y), otherwise false.
As in <a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">distancePointToPolygon</a>, the
last point is implicitly connected to the first one; it may also repeat the first point.
</p>
<p>
The algorithm is a crossing-number (ray-casting) test after the C code INPOLY.C (see the revisions):
every edge is oriented from its left to its right end (x1 &le; x2), and the result is toggled for
every edge that spans the x-coordinate of the point (half-open, so that a vertex is counted once) and
passes above the point. A point inside a self-intersecting polygon is inside according to the even-odd
rule. Before the crossing test of an edge, the point is tested to lie on it (collinear within the relative
tolerance <code>100*Modelica.Constants.eps</code> and within the bounding box of the edge); a point on the
boundary, an edge or a vertex, is reported as inside.
</p>
<p>
Used by <a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">distancePointToPolygon</a> to give
the distance its sign.
</p>
</html>"));
  end isInsidePolygon;
  annotation (Documentation(info="<html>
<p>
Utility functions of the library that are not specific to requirements: the geometric functions
<a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">distancePointToPolygon</a> (the signed
minimum distance of a point to a polygon, positive inside) and
<a href=\"modelica://Requirements.Utilities.isInsidePolygon\">isInsidePolygon</a> (whether a point is
inside a polygon). The signed distance is the margin of the polygonal-region checks,
<a href=\"modelica://Requirements.ChecksInFixedWindow.WithinDomain\">ChecksInFixedWindow.WithinDomain</a> and
<a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">LinearAnalysis.EigenvaluesWithinRegion</a>:
positive while a point stays inside its domain, negative when it leaves it.
</p>
</html>"),
__CMP_Evidence(schema = "0.3", updated = "2026-12-31T06:47:28Z",
      semanticHash = "3048be73a7cf8f11001ac1e0cd97a1960d64d8ccca0f67c947df58dc83e0511e",
      effects = {
        __CMP_Effect(id = "polygon.distance", provides = {"distancePointToPolygon"},
          covers = {"distancePointToPolygon"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "polygon.distance/definition",
            referent = "closed-form",
            statement = "The signed distance of a point to a polygon with right angles is the distance read off the drawing, positive inside, for both orientations",
            tolerance = "1e-6 absolute, logic exact, checked in every establishing test",
            domain = "as run: arguments = 10 points at one concave polygon",
            evidence = "report sec 3.2; Testing.Functions.Polygon.Distance")}),
        __CMP_Effect(id = "polygon.inside", provides = {"isInsidePolygon"},
          covers = {"isInsidePolygon"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "polygon.inside/definition",
            referent = "closed-form",
            statement = "isInsidePolygon is true for points inside, on an edge and on a corner of a triangle, and false outside",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: arguments = 15 points at a triangle, at the origin and away from it",
            evidence = "report sec 3.2; Testing.Functions.Polygon.Inside")})}));
end Utilities;
