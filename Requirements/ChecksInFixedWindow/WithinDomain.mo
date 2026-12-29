within Requirements.ChecksInFixedWindow;
model WithinDomain
  "In every true condition phase, point input must be within the domain defined by a polygon"
  import Requirements.Types.Property;

  Modelica.Blocks.Interfaces.BooleanInput condition
    "Boolean input condition signal"
    annotation (Placement(transformation(extent={{-240,-19},{-200,21}})));

  Modelica.Blocks.Interfaces.RealInput point[2] "Point to test" annotation (Placement(
        transformation(extent={{-240,-120},{-200,-80}}),  iconTransformation(
          extent={{-240,-120},{-200,-80}})));

  Requirements.Interfaces.PropertyOutput y
    "Property output signal (Satisfied, if point is within polygon)"
    annotation (Placement(transformation(extent={{200,-10},{220,10}}),
        iconTransformation(extent={{200,-10},{220,10}})));

  Modelica.Blocks.Interfaces.RealOutput distance
    "Minimum distance of point to polygon (>= 0 if inside or on polygon, otherwise outside of polygon)"
     annotation (Placement(
        transformation(extent={{200,-110},{220,-90}}),  iconTransformation(
          extent={{200,-110},{220,-90}})));
  parameter Real scale(min=Modelica.Constants.eps) = 1
    "Scale of the margin: margin = distance/scale, with scale the requirement's tolerance (1 = the raw distance)"
    annotation(Dialog(tab="Margin"));
  parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
    annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
  Requirements.Interfaces.MarginOutput margin = distance/scale if computeMargin
    "Normalized margin of the check: >= 0 exactly when the point is inside, in units of scale"
    annotation (Placement(transformation(extent={{200,-150},{220,-130}}),
        iconTransformation(extent={{200,-150},{220,-130}})));
  output Real polygonPoint[2] "Point on polygon that is closest to point";

  parameter Real polygon[:,2]
    "Polygon defining the boundary of the domain (polygon[i,2] is point i of polygon)";

protected
  type Color = Integer[3](each min=0, each max=255);
  parameter Color inSide = {0, 127, 0} "Color when inside polygon (= green)";
  parameter Color outSide = {255, 0, 0} "Color when outside polygon (= red)";
  parameter Real icon_max = 195 "Length of x and y axis of icon";
  parameter Real x_min = -icon_max*0.8 "Minimum x-value of scaled polygon";
  parameter Real x_max = +icon_max*0.8 "Maximum x-value of scaled polygon";
  parameter Real y_min = -icon_max*0.8 "Minimum y-value of scaled polygon";
  parameter Real y_max = +icon_max*0.8 "Maximum y-value of scaled polygon";
  parameter Real poly_x_min = min(polygon[:,1]) "Minimum x-value of polygon";
  parameter Real poly_x_max = max(polygon[:,1]) "Maximum x-value of polygon";
  parameter Real poly_y_min = min(polygon[:,2]) "Minimum y-value of polygon";
  parameter Real poly_y_max = max(polygon[:,2]) "Maximum y-value of polygon";
  parameter Real x_scale = (x_max - x_min) / (poly_x_max - poly_x_min) "Scale factor from polygon to icon coordinates in x-direction";
  parameter Real y_scale = (y_max - y_min) / (poly_y_max - poly_y_min) "Scale factor from polygon to icon coordinates in y-direction";
  parameter Real scaledPoly[size(polygon,1),2]=
                    [x_min .+ x_scale*(polygon[:, 1].-poly_x_min),
                     y_min .+ y_scale*(polygon[:, 2].-poly_y_min)]
    "Scaled polygon" annotation(HideResult=false);

  Real px_temp = x_min + x_scale*(point[1]-poly_x_min) "x-coordinate of point in icon coordinates (unlimited)";
  Real py_temp = y_min + y_scale*(point[2]-poly_y_min) "y-coordinate of point in icon coordinates (unlimited)";
  Real px = max(min(px_temp, icon_max), -icon_max) "x-coordinate of point in icon coordinates (limited to the icon)";
  Real py = max(min(py_temp, icon_max), -icon_max) "y-coordinate of point in icon coordinates (limited to the icon)";
  Real poly_px "x-coordinate of polygonPoint in icon coordinates";
  Real poly_py "y-coordinate of polygonPoint in icon coordinates";
  Real line1[2,2] "Icon line from point to the closest polygon point" annotation(HideResult=false);
  Real circle1[2,2] "Extent of the icon circle around point" annotation(HideResult=false);
  Real circle2[2,2] "Extent of the icon circle around the closest polygon point" annotation(HideResult=false);
  Color varColor "Icon line color (green inside, red outside of polygon)" annotation(HideResult=false);
  Color fillColor "Icon fill color of the polygon (depends on whether point is inside)" annotation(HideResult=false);
equation
  (distance, polygonPoint) = Requirements.Utilities.distancePointToPolygon(polygon, point);
  y = if condition then
         (if distance >= 0 then Property.Satisfied else Property.Violated) else
         Property.Undefined;

  poly_px = x_min + x_scale*(polygonPoint[1]-poly_x_min);
  poly_py = y_min + y_scale*(polygonPoint[2]-poly_y_min);
  line1 = {{px,py},{poly_px, poly_py}};
  circle1 = {{px-10, py-10}, {px+10, py+10}};
  circle2 = {{poly_px-10, poly_py-10}, {poly_px+10, poly_py+10}};
  varColor = if distance >= 0 then inSide else outSide;
  fillColor = if distance >= 0 then {245,245,245} else {255,218,213};

  annotation (defaultComponentName="withinDomain1",Icon(coordinateSystem(preserveAspectRatio=false,extent={{-200,-200},
            {200,200}}), graphics={
        Rectangle(
          extent={{-200,200},{200,-200}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Rectangle(
          extent={{-190,190},{190,-190}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={245,245,245},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Sunken),
        Polygon(
          points=DynamicSelect({{-140,116},{-2,158},{158,98},{116,-88},{-14,-158},{-140,-142},{-140,116}},scaledPoly),
          lineColor={0,0,0},
          fillColor=DynamicSelect({245,245,245},fillColor),
          fillPattern=FillPattern.Solid),
        Line(points=DynamicSelect({{0,0},{-140,0}}, line1),
             color=DynamicSelect({0,127,0},varColor)),
        Ellipse(
          extent=DynamicSelect({{-10,10},{10,-10}}, circle1),
          fillPattern=FillPattern.Solid,
          lineColor=DynamicSelect({0,127,0}, varColor),
          fillColor=DynamicSelect({0,127,0}, varColor)),
        Ellipse(
          extent=DynamicSelect({{-150,10},{-130,-10}}, circle2),
          lineColor={135,135,135},
          fillPattern=FillPattern.Solid,
          fillColor={135,135,135}),
        Text(
          extent={{-250,210},{250,250}},
          textColor={175,175,175},
          textString="%name")}), Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-200,-200},{200,200}}), graphics),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>WithinDomain</b>(condition=..., point=..., polygon=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
In every duration where the Boolean input <b>condition</b> is true,
the <b>point</b> must be within the domain defined by the <b>polygon</b>.
The polygon is defined by a set of points <b>polygon</b>[:,2],
where polygon[i,1] is the x-coordinate of
polygon point i and polygon[i,2] is the y-coordinate. The last point of the polygon
can be identical to the first point, so polygon[1,:] = polygon[end,:].
If this is not the case, the block assumes that the last point
polygon[end,:] is connected implicitely to the first point polygon[1,:].
The area inside the polygon is the desired domain.
</p>

<p>
When condition is true, output y = Satisfied if the point is on or 
within the polygon, and y = Violated if the point is outside of the 
polygon. When condition is false, y = Undefined (not applicable).
</p>

<p>
The block provides additionally output <b>distance</b>
which is the minimum distance between the point and the polygon. <br>
If distance &gt; 0, then point is inside of the polygon.<br>
If distance &lt; 0, then point is outside of the polygon.<br>
If distance = 0, then point is on the polygon.
</p>

<p>
Violated, Undecided, and Satisfied are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>

<p>
This block is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.WithinDomain\">example</a>: 
</p>
<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain1a.png\">
</blockquote></p>

<p>
The polygon and the point are dynamically displayed in the icon of the block.
If the point is within the polygon,
the point is displayed in green and the polygon area in grey (the grey point on the polygon
marks the polygon point that is closest to the point).
If the point is outside of the polygon, it is displayed in red and the polygon area
in light red:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain1b.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Note, that the point is outside of the domain defined by the polygon if distance &lt; 0.
</p>
<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the signed distance of the check
to its limit, <em>the output <b>distance</b></em>, divided by parameter <b>scale</b>: margin &ge; 0 exactly when the check holds,
margin = 1 is one <b>scale</b> of headroom, margin &lt; 0 a violation by that many. Set <b>scale</b> to the
requirement's tolerance so that margins of different requirements compare; with the default scale = 1 the margin
is the raw robustness in the quantity's unit. The block computes the instantaneous value only; the worst value
over a run and the instant it occurs are taken from the stored trajectory.
</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "71e04962f8cbc5542da3b6dfc0e9059baa061c9aa60b65b150f8e0fbfa8606d5",
      effects = {
        __CMP_Effect(id = "fixed-within-domain.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-within-domain.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the distance of a point to a rectangle, worked out by hand; the sign by the side",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 3 tests in Testing.ChecksInFixedWindow.WithinDomain")}),
        __CMP_Effect(id = "fixed-within-domain.distance", provides = {"distance"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-within-domain.distance/definition",
            referent = "closed-form",
            statement = "The output distance equals the value computed outside the library from the definition, at every check instant. Definition: the distance of a point to a rectangle, worked out by hand; the sign by the side",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 3 tests in Testing.ChecksInFixedWindow.WithinDomain")}),
        __CMP_Effect(id = "fixed-within-domain.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-within-domain.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the distance of a point to a rectangle, worked out by hand; the sign by the side",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 2 tests in Testing.ChecksInFixedWindow.WithinDomain"),
          __CMP_Claim(id = "fixed-within-domain.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.WithinDomain.NoMargin")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end WithinDomain;
