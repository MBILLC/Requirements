within Requirements.ChecksInFixedWindow;
block RegionFraction
  "In every true condition phase, the weighted fraction of n places where a check holds must stay within a lower and an upper limit"
  extends Requirements.Interfaces.PartialCheck(final check=fraction >= fractionMin and fraction <= fractionMax);
  import Requirements.Types.Property;

  parameter Integer n(min=1) = 1 "Number of places (nodes, cells or layers of a discretized region)";
  parameter Real weight[n](each min=0) = fill(1, n)
    "Weight of each place, its share of the region (volume, area or length; only the ratios count)";
  parameter Real fractionMin(min=0, max=1) = 0
    "Smallest permitted fraction of the region where checks holds (0: no lower limit)";
  parameter Real fractionMax(min=0, max=1) = 1
    "Largest permitted fraction of the region where checks holds (1: no upper limit)";
  Modelica.Blocks.Interfaces.BooleanInput checks[n]
    "Per place: = true where the checked state holds"
    annotation (Placement(transformation(extent={{-240,40},{-200,80}})));
  Real fraction "Weighted fraction of the region where checks holds (0 to 1)";
protected
  final parameter Real weightSum = sum(weight) "Sum of the weights";
equation
  assert(weightSum > 0, "RegionFraction: the weights must not all be zero");
  assert(fractionMin <= fractionMax, "RegionFraction: fractionMin <= fractionMax required");
  // max(): with all weights zero a tool may divide before it evaluates the assert; the assert's message shall come first
  fraction = sum(if checks[i] then weight[i] else 0 for i in 1:n)/max(weightSum, Modelica.Constants.small);
  y = if condition then (if check then Property.Satisfied else Property.Violated) else Property.Undefined;
  // a limit left at its default (0 below, 1 above) bounds nothing, so it does not enter the margin; 1 is the
  // largest distance a fraction can have
  robustness = min(if fractionMin > 0 then fraction - fractionMin else 1,
                   if fractionMax < 1 then fractionMax - fraction else 1);

  annotation (defaultComponentName="regionFraction1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
        Rectangle(extent={{-180,70},{-120,20}}, lineColor={95,95,95}, fillColor={0,140,72}, fillPattern=FillPattern.Solid),
        Rectangle(extent={{-120,70},{-60,20}}, lineColor={95,95,95}, fillColor={0,140,72}, fillPattern=FillPattern.Solid),
        Rectangle(extent={{-60,70},{0,20}}, lineColor={95,95,95}, fillColor={238,46,47}, fillPattern=FillPattern.Solid),
        Rectangle(extent={{0,70},{60,20}}, lineColor={95,95,95}, fillColor={0,140,72}, fillPattern=FillPattern.Solid),
        Text(
          extent={{70,70},{190,20}},
          textColor={95,95,95},
          textString="%fractionMax")}),
    Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
property = <b>RegionFraction</b>(condition=..., n=..., checks=..., weight=..., fractionMin=..., fractionMax=...).y;
</p></blockquote>

<h4>Description</h4>

<p>
A spatial measure: the counterpart over a region of
<a href=\"modelica://Requirements.ChecksInFixedWindow.MaxDuration\">MaxDuration</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow.MinDuration\">MinDuration</a> over time. The region is
discretized into <b>n</b> places (the nodes of a pipe, the cells of a wall, the layers of a plate), each with a
<b>weight</b>, its share of the region (default: all equal). The Boolean vector input <b>checks</b> tells at each
place whether the checked state holds there. Output <b>fraction</b> is the weighted fraction of the region where it
holds:
</p>

<pre>   fraction = sum(weight[i] for checks[i]) / sum(weight)</pre>

<p>
In every duration where the Boolean input <b>condition</b> is true, property output y = Satisfied while
<b>fractionMin</b> &le; fraction &le; <b>fractionMax</b> and y = Violated otherwise; while condition is false,
y = Undefined. A requirement such as \"the wall temperature shall be above 80 &deg;C over at most 10 % of the
wall\" is <code>checks[i] = T[i] &gt; 353.15</code>, <code>fractionMax = 0.1</code>; \"over at least 90 %\" is
<code>fractionMin = 0.9</code>. The check holds at each instant; the verdict over a run is the worst instant, as for
<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a>.
</p>

<p>
The weights are those of the discretization: a finite-volume pipe's cells weigh their volume (or length), a
nodal discretization a node's share of the region (half a cell at either end). A fraction of places with equal
weights is a fraction of the region only on a uniform grid.
</p>

<h4>Margin</h4>
<p>
Output <b>margin</b> (present if <b>computeMargin</b> = true, the default) is the distance of the fraction to the
nearer limit, <code>min(fraction - fractionMin, fractionMax - fraction)</code>, divided by parameter <b>scale</b>
(a fraction too: <code>scale = 0.02</code> is a tolerance of 2 %). A limit left at its default (fractionMin = 0,
fractionMax = 1) bounds nothing and does not enter the margin; with neither set, the robustness is 1. The fraction
moves in steps of a place's weight, so the margin does too.
</p>

<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.RegionFraction\">Examples.Elementary.ChecksInFixedWindow.RegionFraction</a>.
</p>

<h4>Origin</h4>
<p>
New in this library: Chaperone's spatial-measure requirement shape <code>RegionFraction</code> (\"&lt;state&gt; shall
be ... over at least / at most &lt;p&gt; % of the region\"), which Chaperone decides in Python over a field
solver's places and this block decides over the places of a Modelica model.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "6869c72a557c54c7df0d0c67054772c44393a37fefb3947d63940c6c25493e8b",
      effects = {
        __CMP_Effect(id = "fixed-region-fraction.verdict", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-region-fraction.verdict/definition",
            referent = "closed-form",
            statement = "The output y equals the value computed outside the library from the definition, at every check instant. Definition: the weighted share of the places at which the state holds, by hand",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: n = 4; fractionMin = 0, 0.3; fractionMax = 1, 0.8; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 8 tests in Testing.ChecksInFixedWindow.RegionFraction")}),
        __CMP_Effect(id = "fixed-region-fraction.margin", provides = {"margin"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-region-fraction.margin/definition",
            referent = "closed-form",
            statement = "The margin equals the value computed outside the library from the definition, at every check instant. Definition: the weighted share of the places at which the state holds, by hand",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: n = 4; fractionMin = 0, 0.3; fractionMax = 1, 0.8; scale = 1, 0.5; computeMargin = true",
            evidence = "report sec 3.2; 7 tests in Testing.ChecksInFixedWindow.RegionFraction"),
          __CMP_Claim(id = "fixed-region-fraction.margin/absent-without-option",
            referent = "closed-form",
            statement = "With computeMargin = false the block has no margin output: the test closes the missing equation itself and would be overdetermined otherwise",
            tolerance = "translation of the test succeeds, checked in every establishing test",
            domain = "as run: computeMargin = false",
            evidence = "report sec 3.2; Testing.ChecksInFixedWindow.RegionFraction.NoMargin")}),
        __CMP_Effect(id = "fixed-region-fraction.fraction", provides = {"fraction"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "fixed-region-fraction.fraction/definition",
            referent = "closed-form",
            statement = "The output fraction equals the value computed outside the library from the definition, at every check instant. Definition: the weighted share of the places at which the state holds, by hand",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: n = 4; fractionMin = 0, 0.3; fractionMax = 1, 0.8; scale = 1, 0.5; computeMargin = true, false",
            evidence = "report sec 3.2; 8 tests in Testing.ChecksInFixedWindow.RegionFraction")})},
      limitations = {"says whether the signal it is given keeps the limit it is given, not whether the limit is right for the application or the plant model is valid"}));
end RegionFraction;
