within Requirements.LinearAnalysis;
function eigenvaluesOfModes "The eigenvalue (Im >= 0 member of the pair) of each mode of a table: (-zeta w, w sqrt(1 - zeta^2)), w = 2 pi f"
  extends Modelica.Icons.Function;
  input Real f[:] "Natural frequencies [Hz]";
  input Real zeta[size(f, 1)] "Damping ratios [1], each in [0, 1)";
  output Real re[size(f, 1)] "Real parts -zeta*w of the eigenvalues";
  output Real im[size(f, 1)] "Imaginary parts w*sqrt(1 - zeta^2) of the eigenvalues";
protected
  Real w "Angular natural frequency 2*pi*f of the current mode";
algorithm
  for k in 1:size(f, 1) loop
    assert(f[k] > 0, "eigenvaluesOfModes: a mode's frequency is not positive");
    assert(zeta[k] >= 0 and zeta[k] < 1, "eigenvaluesOfModes: a mode's damping ratio is not in [0, 1)");
    w := 2*Modelica.Constants.pi*f[k];
    re[k] := -zeta[k]*w;
    im[k] := w*sqrt(1 - zeta[k]^2);
  end for;
  annotation(Documentation(info="<html>
<p>A mode of frequency <code>f</code> and damping ratio <code>&zeta;</code> is the eigenvalue pair
<code>-&zeta;&omega; &plusmn; j&omega;&radic;(1-&zeta;&sup2;)</code>, <code>&omega; = 2&pi;f</code>: its magnitude is
<code>&omega;</code> and <code>-Re/|&lambda;| = &zeta;</code>, so the per-mode predicates of the state-matrix
route (<a href=\"modelica://Requirements.LinearAnalysis.propertyPerMode\">propertyPerMode</a>,
<a href=\"modelica://Requirements.LinearAnalysis.marginPerMode\">marginPerMode</a>) read the table's frequency
and damping back exactly, and the two routes give the same margins on the same modes.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end eigenvaluesOfModes;
