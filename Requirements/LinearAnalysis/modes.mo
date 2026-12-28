within Requirements.LinearAnalysis;
function modes "The modes of a state matrix: its eigenvalues with conjugate pairs folded into their Im >= 0 member, the integrator rule and the parasitic cut applied, sorted by magnitude"
  extends Modelica.Icons.Function;
  input Real A[:, size(A, 1)] "The state matrix";
  input Real tauSlow = 0 "The slowest expected time constant [s]: a mode with |Re| < 1/tauSlow is an integrator (Re := 0); 0 = the roundoff rule alone";
  input Real tauFast = 0 "The fastest expected time constant [s]: a mode with |lambda| > 1/tauFast is parasitic and left out; 0 = none";
  output Real re[size(A, 1)] "Real parts of the modes kept (entries beyond n unused)";
  output Real im[size(A, 1)] "Imaginary parts (>= 0) of the modes kept";
  output Integer n "The number of modes kept";
protected
  Real evRe[size(A, 1)] "Real parts of the eigenvalues from dgeev";
  Real evIm[size(A, 1)] "Imaginary parts of the eigenvalues from dgeev";
  Real evec[size(A, 1), size(A, 1)] "Eigenvectors from dgeev (not used)";
  Integer info "Return code of dgeev (0 = success)";
  Real eps "Roundoff threshold: 1e-12 of the largest eigenvalue magnitude (at least 1e-12)";
  Real slowEps "Integrator threshold on |Re|: max(eps, 1/tauSlow)";
  Real fastLim "Parasitic cut on |lambda|: 1/tauFast, or inf";
  Real mag[size(A, 1)] "Magnitudes of the modes kept (sort key)";
  Real r "Real part of the current eigenvalue";
  Real i "Imaginary part of the current eigenvalue";
  Integer j "Insertion position in the sort";
  Real tr "Swap buffer for re";
  Real ti "Swap buffer for im";
  Real tm "Swap buffer for mag";
algorithm
  n := 0;
  if size(A, 1) == 0 then
    return;
  end if;
  // LAPACK dgeev directly (Modelica.Math.Matrices.eigenValues wraps it with a slice
  // assignment OpenModelica 1.27 cannot generate code for in a parameter context)
  (evRe, evIm, evec, info) := Modelica.Math.Matrices.LAPACK.dgeev(A);
  assert(info == 0, "LinearAnalysis.modes: LAPACK dgeev failed (info = " + String(info) + ")");
  eps := 0;
  for k in 1:size(A, 1) loop
    eps := max(eps, sqrt(evRe[k]^2 + evIm[k]^2));
  end for;
  eps := 1e-12*max(1, eps);
  // if-statements, not if-expressions: a tool may evaluate both branches of an expression and divide by zero
  slowEps := eps;
  if tauSlow > 0 then
    slowEps := max(eps, 1/tauSlow);
  end if;
  fastLim := Modelica.Constants.inf;
  if tauFast > 0 then
    fastLim := 1/tauFast;
  end if;
  for k in 1:size(A, 1) loop
    r := evRe[k];
    i := evIm[k];
    if abs(i) <= eps then
      i := 0;
    end if;
    if i < 0 then
      // the conjugate carries the pair
    elseif sqrt(r^2 + i^2) > fastLim then
      // parasitic: outside the expected range
    else
      if abs(r) <= slowEps then
        r := 0;
      end if;
      n := n + 1;
      re[n] := r;
      im[n] := i;
      mag[n] := sqrt(r^2 + i^2);
    end if;
  end for;
  // sort by magnitude, the slowest first (insertion sort: n is small)
  for k in 2:n loop
    j := k;
    while j > 1 and mag[j - 1] > mag[j] loop
      tr := re[j]; re[j] := re[j - 1]; re[j - 1] := tr;
      ti := im[j]; im[j] := im[j - 1]; im[j - 1] := ti;
      tm := mag[j]; mag[j] := mag[j - 1]; mag[j - 1] := tm;
      j := j - 1;
    end while;
  end for;
  for k in n + 1:size(A, 1) loop
    re[k] := 0;
    im[k] := 0;
  end for;
  annotation(Documentation(info="<html>
<p>The modes of <code>A</code>:
LAPACK's <code>dgeev</code> (what <code>Modelica.Math.Matrices.eigenValues</code> wraps), a complex pair folded into one mode represented by
its <code>Im &ge; 0</code> member, an imaginary or real part below <code>1e-12</code> of the largest eigenvalue's
magnitude taken as zero, the integrator rule of <code>tauSlow</code> (a mode slower than the plant's slowest
expected time constant is an integrator, its real part zero) and the parasitic cut of <code>tauFast</code> (a
mode faster than the fastest expected one is left out), sorted by magnitude with the slowest first. The
damping ratio of a mode is <code>-Re/|&lambda;|</code> (1 for a real non-positive eigenvalue), its frequency
<code>|&lambda;|/2&pi;</code>, its time constant <code>-1/Re</code> where it decays.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end modes;
