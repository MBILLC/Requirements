within Requirements.Examples;
package Uncertainty
  "Library of examples of the uncertainty band (0.19.0): a checked value with a known uncertainty interval, asserted in closed form"
  extends Modelica.Icons.ExamplesPackage;

  model Levels
    "Constant levels against 'u <= 8' with uncertainty intervals: certainly satisfied, certainly violated, in band on either side, asymmetric, zero width, no band"
    extends Modelica.Icons.Example;
    import Requirements.Types.Property;
    parameter Real limit = 8 "The upper limit";
    parameter Real u[9] = {6, 10, 7.5, 8.5, 8, 7.5, 7.5, 8.5, 8.5} "The checked values (nominal)";
    parameter Real uL[9] = {1, 1, 1, 1, 0, 0, 0, 0.4, 0.6} "The lower half-widths of their intervals";
    parameter Real uU[9] = {1, 1, 1, 1, 0, 0.4, 0.6, 0, 0} "The upper half-widths";
    parameter Boolean satisfied[9] = {true, false, true, false, true, true, true, false, false} "The nominal verdicts";
    parameter Boolean band[9] = {false, false, true, true, false, false, true, false, true} "The expected bands";
    Requirements.Sources.BooleanConstant always
      "Condition that is always true, so that the checks are active over the whole run"
      annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
    Requirements.ChecksInFixedWindow.During check[9](
      each useUncertainty=true,
      check={u[i] <= limit for i in 1:9},
      rho={limit - u[i] for i in 1:9},
      rhoLow={limit - (u[i] + uU[i]) for i in 1:9},
      rhoHigh={limit - (u[i] - uL[i]) for i in 1:9}) "u[i] <= 8 with the interval [u - uL, u + uU]"
      annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    Requirements.ChecksInFixedWindow.During plain(check=7.5 <= limit, rho=limit - 7.5)
      "useUncertainty = false: no output inBand, the block as before 0.19.0"
      annotation (Placement(transformation(extent={{-40,0},{0,20}})));
  equation
    for i in 1:9 loop
      connect(always.y, check[i].condition) annotation(Line(points = {{-59,50},{-42,50}},color = {255,0,255}));
    end for;
    connect(always.y, plain.condition) annotation (Line(points={{-59,50},{-50,50},{-50,10},{-42,10}}, color={255,0,255}));
    when sample(0, 0.1) then
      for i in 1:9 loop
        assert(noEvent((check[i].y == Property.Satisfied) == satisfied[i]), "Levels: the nominal verdict of a check is wrong");
        assert(noEvent(check[i].inBand == band[i]), "Levels: the band of a check is wrong");
        assert(noEvent(abs(check[i].margin - (limit - u[i])) < 1e-12), "Levels: the band changed the margin");
      end for;
      assert(noEvent(plain.y == Property.Satisfied and abs(plain.margin - 0.5) < 1e-12), "Levels: the plain check changed");
    end when;
    annotation (experiment(StopTime=1, Interval=0.1), Documentation(info="<html>
<p>
Nine constant levels against <em>u &le; 8</em>, each with an uncertainty interval [u &minus; uL, u + uU], through
<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a> with useUncertainty = true,
<code>rhoLow = 8 &minus; (u + uU)</code> and <code>rhoHigh = 8 &minus; (u &minus; uL)</code>:
</p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>i</th><th>u</th><th>uL</th><th>uU</th><th>verdict</th><th>inBand</th><th>why</th></tr>
<tr><td>1</td><td>6</td><td>1</td><td>1</td><td>satisfied</td><td>false</td><td>7 &le; 8: certainly satisfied</td></tr>
<tr><td>2</td><td>10</td><td>1</td><td>1</td><td>violated</td><td>false</td><td>9 &gt; 8: certainly violated</td></tr>
<tr><td>3</td><td>7.5</td><td>1</td><td>1</td><td>satisfied</td><td>true</td><td>up to 8.5: could fail</td></tr>
<tr><td>4</td><td>8.5</td><td>1</td><td>1</td><td>violated</td><td>true</td><td>down to 7.5: could pass</td></tr>
<tr><td>5</td><td>8</td><td>0</td><td>0</td><td>satisfied</td><td>false</td><td>zero width on the limit: the closed boundary, certain</td></tr>
<tr><td>6</td><td>7.5</td><td>0</td><td>0.4</td><td>satisfied</td><td>false</td><td>up to 7.9 only (asymmetric)</td></tr>
<tr><td>7</td><td>7.5</td><td>0</td><td>0.6</td><td>satisfied</td><td>true</td><td>up to 8.1</td></tr>
<tr><td>8</td><td>8.5</td><td>0.4</td><td>0</td><td>violated</td><td>false</td><td>down to 8.1 only</td></tr>
<tr><td>9</td><td>8.5</td><td>0.6</td><td>0</td><td>violated</td><td>true</td><td>down to 7.9</td></tr>
</table>
<p>
The verdicts, the bands and the unchanged margins (8 &minus; u) are asserted. <code>plain</code> has
useUncertainty = false: no output inBand, and its verdict and margin are what they were before 0.19.0.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Levels;

  model Ramp
    "A ramp against 'u <= 8' with +-1: the band is open from t = 7 s to t = 9 s, the verdict flips at 8 s"
    extends Modelica.Icons.Example;
    import Requirements.Types.Property;
    Modelica.Blocks.Sources.Ramp level(height=10, duration=10) "u = time on [0, 10]"
      annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
    Requirements.Sources.BooleanConstant always
      "Condition that is always true, so that the checks are active over the whole run"
      annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
    Requirements.ChecksInFixedWindow.During during1(
      useUncertainty=true,
      check=level.y <= 8,
      rho=8 - level.y,
      rhoLow=8 - (level.y + 1),
      rhoHigh=8 - (level.y - 1),
      scale=0.5) "the level shall be at most 8, the level known to +-1, tolerance 0.5"
      annotation (Placement(transformation(extent={{-40,40},{0,60}})));
  equation
    connect(always.y, during1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
    when sample(0.005, 0.01) then
      assert(noEvent(during1.inBand == (time > 7 and time <= 9)), "Ramp: the band is not (7, 9]");
      assert(noEvent((during1.y == Property.Satisfied) == (time <= 8)), "Ramp: the nominal verdict is not u <= 8");
      assert(noEvent(abs(during1.margin - (8 - time)/0.5) < 1e-6), "Ramp: the band changed the margin");
    end when;
    annotation (experiment(StopTime=10, Interval=0.01), Documentation(info="<html>
<p>
The level rises from 0 to 10 in 10 s against <em>the level shall be at most 8</em>, with the level known to
&plusmn;1: <code>rhoLow = 8 &minus; (u + 1)</code>, <code>rhoHigh = 8 &minus; (u &minus; 1)</code>. The check is
certainly satisfied until t = 7 s (u + 1 &le; 8), in band from 7 s to 9 s -- satisfied, then violated from 8 s,
the nominal crossing -- and certainly violated after 9 s (u &minus; 1 &gt; 8). The band, the verdict and the margin
(8 &minus; t)/0.5, unchanged by the band, are asserted every 10 ms, between the events.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Ramp;

  model WhenRising
    "A ramp checked at the rising edges of a pulse, 'u <= 5.5' with +-1: the band sampled with the decision"
    extends Modelica.Icons.Example;
    import Requirements.Types.Property;
    Modelica.Blocks.Sources.Ramp level(height=10, duration=10) "u = time on [0, 10]"
      annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
    Modelica.Blocks.Sources.BooleanPulse pulse(width=50, period=2) "rising edges at 0, 2, 4, 6, 8 s"
      annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
    Requirements.ChecksInFixedWindow.WhenRising whenRising1(
      useUncertainty=true,
      check=level.y <= 5.5,
      rho=5.5 - level.y,
      rhoLow=5.5 - (level.y + 1),
      rhoHigh=5.5 - (level.y - 1)) "at each rising edge the level shall be at most 5.5, known to +-1"
      annotation (Placement(transformation(extent={{-40,40},{0,60}})));
  equation
    connect(pulse.y, whenRising1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
    when time >= 1 then
      assert(whenRising1.y == Property.Satisfied and not whenRising1.inBand, "WhenRising: at 0 s u = 0, certainly satisfied");
    end when;
    when time >= 5 then
      assert(whenRising1.y == Property.Satisfied and not whenRising1.inBand, "WhenRising: at 4 s u = 4 (up to 5), certainly satisfied");
    end when;
    when time >= 7 then
      assert(whenRising1.y == Property.Violated and whenRising1.inBand, "WhenRising: at 6 s u = 6 (down to 5), violated in band");
    end when;
    when time >= 9 then
      assert(whenRising1.y == Property.Violated and not whenRising1.inBand, "WhenRising: at 8 s u = 8 (down to 7), certainly violated");
    end when;
    annotation (experiment(StopTime=10, Interval=0.01), Documentation(info="<html>
<p>
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenRising\">WhenRising</a> decides at each rising edge of a
pulse (0, 2, 4, 6, 8 s) whether the ramp u = t is at most 5.5, the level known to &plusmn;1. The band is sampled
with the decision and kept with it: certainly satisfied at 0, 2 and 4 s (u + 1 &le; 5.5), violated in band at
6 s (u &minus; 1 = 5 &le; 5.5), certainly violated at 8 s. Asserted one second after each of the decisive edges.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end WhenRising;

  model Fold
    "The band of a conjunction and a disjunction (bandAnd, bandOr): a certain violation decides, one in-band element flips a satisfied conjunction"
    extends Modelica.Icons.Example;
    import Requirements.Types.Property;
    import Requirements.LogicalFunctions.*;
    parameter Real u[5] = {7.5, 6, 6, 10, 8.5}
      "1-3: an in-band and two certain satisfactions; 4: a certain violation; 5: a violation in band (+-1, against 8)";
    Requirements.Sources.BooleanConstant always
      "Condition that is always true, so that the checks are active over the whole run"
      annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
    Requirements.ChecksInFixedWindow.During check[5](
      each useUncertainty=true,
      check={u[i] <= 8 for i in 1:5},
      rho={8 - u[i] for i in 1:5},
      rhoLow={8 - (u[i] + 1) for i in 1:5},
      rhoHigh={8 - (u[i] - 1) for i in 1:5}) "u[i] <= 8 with +-1"
      annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    Boolean satisfiedSet = bandAnd(check[1:3].inBand, check[1:3].y) "satisfied, one element in band: true";
    Boolean certainSet = bandAnd(check[2:3].inBand, check[2:3].y) "satisfied, none in band: false";
    Boolean violatedSet = bandAnd(check[4:5].inBand, check[4:5].y) "a certain violation beside one in band: false";
    Boolean bandViolation = bandAnd(check[{2, 5}].inBand, check[{2, 5}].y) "the only violation in band: true";
    Boolean orSet = bandOr(check[{1, 4}].inBand, check[{1, 4}].y) "satisfied only by an in-band element: true";
    Boolean orCertain = bandOr(check[{2, 5}].inBand, check[{2, 5}].y) "satisfied by a certain element: false";
  equation
    for i in 1:5 loop
      connect(always.y, check[i].condition)  annotation(Line(points = {{-59,50},{-42,50}},color = {255,0,255}));
    end for;
    when sample(0, 0.1) then
      assert(satisfiedSet and not certainSet, "Fold: bandAnd over satisfied elements");
      assert(not violatedSet, "Fold: a certain violation is in band beside an in-band one");
      assert(bandViolation, "Fold: the only violation, in band, does not put the conjunction in band");
      assert(orSet and not orCertain, "Fold: bandOr");
      assert(and4All(check[4:5].y) == Property.Violated and and4All(check[1:3].y) == Property.Satisfied,
        "Fold: the nominal folds changed");
    end when;
    annotation (experiment(StopTime=1, Interval=0.1), Documentation(info="<html>
<p>
The band of a combination of checks,
<a href=\"modelica://Requirements.LogicalFunctions.bandAnd\">bandAnd</a> and
<a href=\"modelica://Requirements.LogicalFunctions.bandOr\">bandOr</a>, over five constant levels against
<em>u &le; 8</em> known to &plusmn;1: 7.5 (satisfied, in band), 6 and 6 (certainly satisfied), 10 (certainly
violated) and 8.5 (violated, in band). A satisfied conjunction is in band as soon as one element is; a violated
one only when no violation is certain -- a certain violation beside an in-band one is certain. The disjunction is
the dual. The nominal folds (and4All) are unchanged.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Fold;
  annotation (Documentation(info="<html>
<p>
Examples of the uncertainty band (version 0.19.0): a checked value with a known uncertainty interval
[y &minus; lower, y + upper], the robustness at its two ends (rhoLow, rhoHigh) and output inBand of the check
blocks that compare with fixed limits (<a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>).
Every expected value is asserted in closed form.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Uncertainty;
