within Requirements.LinearAnalysis;
function propertyPerMode "The property of one eigenvalue predicate per mode (Undefined outside the band)"
  extends Modelica.Icons.Function;
  import Requirements.Types.Property;
  import Requirements.Types.EigenMetric;
  input EigenMetric metric "The predicate";
  input Real bound "The bound in the metric's unit (as for EigenvalueCheck)";
  input Real fBandLo "The band's lower frequency [Hz] (0 = none)";
  input Real fBandHi "The band's upper frequency [Hz] (0 = none)";
  input Real re[:] "Real parts of the modes";
  input Real im[size(re, 1)] "Imaginary parts (>= 0) of the modes";
  input Integer n "The number of valid modes (entries beyond n are ignored)";
  output Property p[size(re, 1)] "The property per mode";
protected
  Real f "Frequency |lambda|/(2*pi) of the current mode [Hz]";
  Real mag "Magnitude |lambda| of the current mode";
  Real zeta "Damping ratio -Re/|lambda| of the current mode (1 for lambda = 0)";
  Boolean holds "= true, if the current mode satisfies the predicate";
algorithm
  for k in 1:size(re, 1) loop
    p[k] := Property.Undefined;
    if k <= n then
      mag := sqrt(re[k]^2 + im[k]^2);
      f := mag/(2*Modelica.Constants.pi);
      if (fBandLo <= 0 or f > fBandLo) and (fBandHi <= 0 or f < fBandHi) then
        zeta := if mag > 0 then -re[k]/mag else 1;
        if metric == EigenMetric.RealPart then
          holds := re[k] < bound;
        elseif metric == EigenMetric.Damping then
          holds := zeta >= bound;
        elseif metric == EigenMetric.FrequencyMin then
          holds := f >= bound;
        elseif metric == EigenMetric.FrequencyMax then
          holds := f <= bound;
        elseif re[k] < 0 then
          holds := -1/re[k] <= bound;
        else
          holds := false;   // a non-decaying mode has no time constant
        end if;
        p[k] := if holds then Property.Satisfied else Property.Violated;
      end if;
    end if;
  end for;
  annotation(Documentation(info="<html>
<p>Evaluates one eigenvalue predicate for each of the first <code>n</code> modes <code>re[k] + j im[k]</code>. With
<code>|&lambda;| = sqrt(re^2 + im^2)</code>, the frequency <code>f = |&lambda;|/2&pi;</code> [Hz] and the damping
ratio <code>&zeta; = -re/|&lambda;|</code> (1 for <code>&lambda; = 0</code>), the mode holds if</p>
<ul>
<li><code>RealPart</code>: <code>re &lt; bound</code>;</li>
<li><code>Damping</code>: <code>&zeta; &ge; bound</code>;</li>
<li><code>FrequencyMin</code> / <code>FrequencyMax</code>: <code>f &ge; bound</code> / <code>f &le; bound</code>;</li>
<li><code>TimeConstant</code>: <code>re &lt; 0</code> and <code>-1/re &le; bound</code> (a non-decaying mode violates it).</li>
</ul>
<p>A mode that holds is Satisfied, otherwise Violated. Modes outside the open band
(<code>fBandLo</code>, <code>fBandHi</code>) (a bound &le; 0 means no limit) and entries beyond <code>n</code> are
Undefined. The matching margins are computed by <a href=\"modelica://Requirements.LinearAnalysis.marginPerMode\">marginPerMode</a>. Used by <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> and
<a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
end propertyPerMode;
