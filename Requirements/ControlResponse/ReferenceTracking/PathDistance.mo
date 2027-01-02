within Requirements.ControlResponse.ReferenceTracking;
block PathDistance "Distance of a point to the path of its reference, whatever the timing; known lookAhead later"
  parameter Integer n(min=2, max=3) = 3 "Number of components of u and r, all in the same unit"
    annotation(Evaluate=true);
  Modelica.Blocks.Interfaces.RealInput u[n] "The point"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
  Modelica.Blocks.Interfaces.RealInput r[n] "The reference"
    annotation (Placement(transformation(extent={{-140,-80},{-100,-40}})));
  parameter SI.Time lookBack "The path starts this long before the judged instant: how late u may be and still be on the path";
  parameter SI.Time lookAhead "The path ends this long after the judged instant: how early u may be and still be on the path";
  parameter SI.Time samplePeriod = 1e-3
    "u and r are sampled at this period (at the half-periods, off a result grid of the same period); the path is straight between two samples of r";
  final parameter Integer nBack = if samplePeriod > 0 then max(0, integer(ceil(lookBack/samplePeriod - 1e-6))) else 0 "lookBack in samples";
  final parameter Integer nAhead = if samplePeriod > 0 then max(0, integer(ceil(lookAhead/samplePeriod - 1e-6))) else 0 "lookAhead in samples: the delay of the outputs";
  Modelica.Blocks.Interfaces.RealOutput distance "Distance of u, as it was nAhead samples ago, to the path"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.BooleanOutput valid "= true once the first sample of u is judged"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
protected
  discrete Real path[nBack + nAhead + 1, n] "The last samples of r; the oldest is overwritten";
  discrete Integer newest "Place of the last sample in path";
  discrete Real points[nAhead + 1, n] "The last samples of u; the oldest is judged";
  discrete Integer iu "Place of the last sample in points";
  discrete Integer nSamples "Number of samples so far";

  function distanceToPath "Distance of a point to the line through the points of a ring buffer, from the oldest to the newest"
    extends Modelica.Icons.Function;
    input Real path[:, :] "Points of the line";
    input Integer newest "Row of the newest point; the oldest is the next one";
    input Real points[:, size(path, 2)] "Points, one of them is judged";
    input Integer judged "Its row";
    output Real distance "Its distance to the line";
  protected
    Integer n = size(path, 2);
    Integer a "Start of a piece";
    Integer b "End of a piece";
    Real length2 "Squared length of the piece";
    Real s "Nearest point of the piece, from 0 at a to 1 at b";
    Real d2 "Squared distance to the piece";
    Real best "Smallest squared distance so far";
  algorithm
    b := if newest >= size(path, 1) then 1 else newest + 1;
    best := 0;
    for k in 1:n loop
      best := best + (points[judged, k] - path[b, k])^2;
    end for;
    for i in 2:size(path, 1) loop
      a := b;
      b := if a >= size(path, 1) then 1 else a + 1;
      length2 := 0;
      s := 0;
      for k in 1:n loop
        length2 := length2 + (path[b, k] - path[a, k])^2;
        s := s + (points[judged, k] - path[a, k])*(path[b, k] - path[a, k]);
      end for;
      s := if length2 > 0 then min(1, max(0, s/length2)) else 0;
      d2 := 0;
      for k in 1:n loop
        d2 := d2 + (points[judged, k] - path[a, k] - s*(path[b, k] - path[a, k]))^2;
      end for;
      best := min(best, d2);
    end for;
    distance := sqrt(best);
  end distanceToPath;
initial equation
  for i in 1:nBack + nAhead + 1 loop
    path[i, :] = r;
  end for;
  for i in 1:nAhead + 1 loop
    points[i, :] = u;
  end for;
  newest = 1;
  iu = 1;
  nSamples = 0;
  distance = 0;
  valid = false;
equation
  assert(n == 2 or n == 3, "PathDistance: n = 2 or 3 required");
  assert(samplePeriod > 0, "PathDistance: samplePeriod > 0 required");
  assert(lookBack >= 0 and lookAhead >= 0, "PathDistance: lookBack >= 0 and lookAhead >= 0 required");
algorithm
  when sample(samplePeriod/2, samplePeriod) then
    newest := mod(pre(newest), nBack + nAhead + 1) + 1;
    iu := mod(pre(iu), nAhead + 1) + 1;
    for k in 1:n loop
      path[newest, k] := r[k];
      points[iu, k] := u[k];
    end for;
    nSamples := min(pre(nSamples) + 1, nAhead + 1);
    valid := nSamples > nAhead;
    distance := if valid then distanceToPath(path, newest, points, mod(iu, nAhead + 1) + 1) else 0;
  end when;
  annotation (defaultComponentName="pathDistance1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Rectangle(extent={{-100,100},{100,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Line(points={{-80,-50},{-50,10},{0,40},{80,46}}, color={0,140,72}, pattern=LinePattern.Dash, smooth=Smooth.Bezier),
        Line(points={{6,36},{18,-12}}, color={0,0,0}),
        Ellipse(extent={{12,-6},{24,-18}}, lineColor={0,0,255}, fillColor={0,0,255}, fillPattern=FillPattern.Solid),
        Text(extent={{-100,-70},{100,-100}}, textColor={0,0,0}, textString="path distance")}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
distance = <b>PathDistance</b>(u=..., r=..., lookBack=..., lookAhead=...).distance;
</p></blockquote>

<h4>Description</h4>
<p>
How far the point <b>u</b> is from the path on which its reference <b>r</b> moves, whatever the timing: a tool that is late but on the
path has the distance 0. The path is the line through the samples of r from <b>lookBack</b> before to <b>lookAhead</b> after the judged
instant. The output is the distance to the nearest point of that line, not the component of the error across the path: that one is 0 for
a tool on a circle of 101 mm around the same centre as a reference circle of 100 mm, at a certain lag, where the distance is 1 mm.
</p>
<p>
The path ahead is only known later. <b>distance</b> therefore belongs to the instant <code>nAhead</code> samples ago, which is lookAhead
rounded up to whole samples; <b>valid</b> is false until then.
</p>
<h4>How to choose the window</h4>
<ul>
<li> A window that is too short can only make the distance larger: u is later or earlier than the window allows, so a good response may
     fail, but a bad one does not pass. With lookBack = lookAhead = 0 the output is the tracking error.</li>
<li> A window that is too long can make it smaller where the path crosses itself or returns: u may then be near a part of the path that
     belongs to another time. Keep the window shorter than the time between two passes.</li>
<li> Take lookBack a little longer than the largest time lag. A reference in steps needs at least the time of one step in lookAhead,
     because the next point of the path is not known before.</li>
</ul>
<h4>Limitations</h4>
<p>
Between two samples the path is straight. On an arc of radius R at the speed v it deviates from the arc by up to
<code>(v*samplePeriod)&sup2;/(8 R)</code>. The distance says nothing about the time: bound the tracking error or the time lag as well.
Each sample costs a loop over lookBack + lookAhead divided by samplePeriod pieces of the path.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking\">Examples.Elementary.ReferenceTracking</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2027-01-02T13:08:24Z",
      semanticHash = "4976ab69f82893240ff1a20c645d54645efc7dd98a71dffbacaa9f321b546598",
      effects = {
        __CMP_Effect(id = "control-path-distance.distance", provides = {"distance"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-path-distance.distance/definition",
            referent = "closed-form",
            statement = "The output distance equals the value computed outside the library from the definition, at every check instant. Definition: closed forms of the distance of a point to a circle, a line and a corner. The distance belongs to the instant lookAhead before the output",
            tolerance = "0.011 absolute; 1e-6 absolute; 1e-9 absolute; 2e-5 absolute; 2e-6 absolute, checked in every establishing test",
            domain = "as run: n = 2, 3; lookBack = 0, 1, 0.5; lookAhead = 0, 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.PathDistance")}),
        __CMP_Effect(id = "control-path-distance.valid", provides = {"valid"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-path-distance.valid/definition",
            referent = "closed-form",
            statement = "The output valid equals the value computed outside the library from the definition, at every check instant. Definition: closed forms of the distance of a point to a circle, a line and a corner. The distance belongs to the instant lookAhead before the output",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: n = 2, 3; lookBack = 0, 1, 0.5; lookAhead = 0, 0.5; samplePeriod = 0.01",
            evidence = "report sec 3.5; 8 tests in Testing.ControlResponse.PathDistance")})},
      limitations = {"the path is straight between two samples of r: on an arc of radius R at the speed v it deviates by up to (v*samplePeriod)^2/(8 R)",
        "a window that holds two passes of a path near each other can find the wrong one and give a distance that is too small"}));
end PathDistance;
