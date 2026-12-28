within Requirements.LinearAnalysis;
function worstMargin "The least margin over the decided modes (-inf where a violated mode has none, 0 when no mode is decided)"
  extends Modelica.Icons.Function;
  import Requirements.Types.Property;
  input Property p[:] "The property per mode";
  input Real m[size(p, 1)] "The margin per mode";
  output Real worst "The least margin over the decided modes (0 if none is decided)";
protected
  Boolean any "= true, once a decided mode has been found";
algorithm
  worst := 0;
  any := false;
  for k in 1:size(p, 1) loop
    if p[k] == Property.Satisfied or p[k] == Property.Violated then
      worst := if any then min(worst, m[k]) else m[k];
      any := true;
    end if;
  end for;
  annotation(Documentation(info="<html>
<p>Returns the smallest margin <code>m[k]</code> over the modes whose property <code>p[k]</code> is decided
(Satisfied or Violated); modes with an Undefined or Undecided property (outside the band, beyond the number of
modes, below the effective-mass fraction) are ignored. If no mode is decided, the result is 0. A violated mode
with no finite margin (<code>-inf</code> from <a href=\"modelica://Requirements.LinearAnalysis.marginPerMode\">marginPerMode</a>) makes the result <code>-inf</code>. The check
blocks <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a>, <a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a>, <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a> and
<a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a> divide the result by their <code>scale</code> to obtain the normalized
<code>margin</code> output.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
end worstMargin;
