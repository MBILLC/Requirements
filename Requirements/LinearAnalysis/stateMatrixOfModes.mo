within Requirements.LinearAnalysis;
function stateMatrixOfModes "The block-diagonal state matrix of a mode table: one block [0, 1; -w^2, -2 zeta w] per mode"
  extends Modelica.Icons.Function;
  input Real f[:] "Natural frequencies [Hz]";
  input Real zeta[size(f, 1)] "Damping ratios [1]";
  output Real A[2*size(f, 1), 2*size(f, 1)] "Block-diagonal state matrix";
protected
  Real w "Angular natural frequency 2*pi*f of the current mode";
algorithm
  A := zeros(2*size(f, 1), 2*size(f, 1));
  for k in 1:size(f, 1) loop
    w := 2*Modelica.Constants.pi*f[k];
    A[2*k - 1, 2*k] := 1;
    A[2*k, 2*k - 1] := -w^2;
    A[2*k, 2*k] := -2*zeta[k]*w;
  end for;
  annotation(Documentation(info="<html>
<p>The state matrix whose eigenvalues are a mode table's modes: the route a mode table had to take to the
state-matrix blocks before <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a>,
kept for comparing the two routes and for a model that needs the matrix.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end stateMatrixOfModes;
