within Requirements.LinearAnalysis;
function marginPerMode "The raw margin of one eigenvalue predicate per mode (0 outside the band, -inf for a non-decaying mode against a time constant)"
  extends Modelica.Icons.Function;
  import Requirements.Types.EigenMetric;
  input EigenMetric metric "The predicate";
  input Real bound "The bound in the metric's unit (as for EigenvalueCheck)";
  input Real fBandLo "The band's lower frequency [Hz] (0 = none)";
  input Real fBandHi "The band's upper frequency [Hz] (0 = none)";
  input Real re[:] "Real parts of the modes";
  input Real im[size(re, 1)] "Imaginary parts (>= 0) of the modes";
  input Integer n "The number of valid modes (entries beyond n are ignored)";
  output Real m[size(re, 1)] "The raw margin per mode (>= 0 where the predicate holds)";
protected
  Real f "Frequency |lambda|/(2*pi) of the current mode [Hz]";
  Real mag "Magnitude |lambda| of the current mode";
  Real zeta "Damping ratio -Re/|lambda| of the current mode (1 for lambda = 0)";
algorithm
  for k in 1:size(re, 1) loop
    m[k] := 0;
    if k <= n then
      mag := sqrt(re[k]^2 + im[k]^2);
      f := mag/(2*Modelica.Constants.pi);
      if (fBandLo <= 0 or f > fBandLo) and (fBandHi <= 0 or f < fBandHi) then
        zeta := if mag > 0 then -re[k]/mag else 1;
        if metric == EigenMetric.RealPart then
          m[k] := bound - re[k];
        elseif metric == EigenMetric.Damping then
          m[k] := zeta - bound;
        elseif metric == EigenMetric.FrequencyMin then
          m[k] := f - bound;
        elseif metric == EigenMetric.FrequencyMax then
          m[k] := bound - f;
        elseif re[k] < 0 then
          m[k] := bound + 1/re[k];
        else
          m[k] := -Modelica.Constants.inf;   // no time constant, no finite margin (the division is guarded: a tool may evaluate both branches of an if-expression)
        end if;
      end if;
    end if;
  end for;
  annotation(Documentation(info="<html>
<p>The raw (unscaled) margin of one eigenvalue predicate for each of the first <code>n</code> modes, in the
metric's unit, with the same definitions of <code>f</code> and <code>&zeta;</code> as in <a href=\"modelica://Requirements.LinearAnalysis.propertyPerMode\">propertyPerMode</a>:</p>
<ul>
<li><code>RealPart</code>: <code>bound - re</code> [1/s];</li>
<li><code>Damping</code>: <code>&zeta; - bound</code>;</li>
<li><code>FrequencyMin</code> / <code>FrequencyMax</code>: <code>f - bound</code> / <code>bound - f</code> [Hz];</li>
<li><code>TimeConstant</code>: <code>bound + 1/re</code> [s] for a decaying mode (<code>re &lt; 0</code>),
    <code>-inf</code> for a non-decaying one (it has no time constant and no finite margin).</li>
</ul>
<p>Modes outside the band and entries beyond <code>n</code> get 0; they are excluded from the fold by their
Undefined property (see <a href=\"modelica://Requirements.LinearAnalysis.worstMargin\">worstMargin</a>). Used by <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> and <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
end marginPerMode;
