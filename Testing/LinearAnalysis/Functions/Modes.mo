within Testing.LinearAnalysis.Functions;
model Modes "Modes of a matrix and matrix of modes"
  extends Modelica.Icons.Example;
  parameter Real A[4, 4] = Requirements.LinearAnalysis.stateMatrixOfModes({3, 1}, {0.3, 0.1}) "Two modes, the fast one first";
  Real e[2] = Requirements.LinearAnalysis.eigenvaluesOfModes({1, 3}, {0.1, 0.3}) "Real parts from the table";
  Real re[4] "Real parts of the modes";
  Real im[4] "Imaginary parts of the modes";
  Integer n "Number of modes";
  Integer nFail = (if n == 2 then 0 else 1)
    + (if abs(re[1] - (-0.1*2*Modelica.Constants.pi)) <= 1e-8*max(1, abs(-0.1*2*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(im[1] - (2*Modelica.Constants.pi*sqrt(0.99))) <= 1e-8*max(1, abs(2*Modelica.Constants.pi*sqrt(0.99))) then 0 else 1)
    + (if abs(re[2] - (-0.9*2*Modelica.Constants.pi)) <= 1e-8*max(1, abs(-0.9*2*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(im[2] - (3*2*Modelica.Constants.pi*sqrt(0.91))) <= 1e-8*max(1, abs(3*2*Modelica.Constants.pi*sqrt(0.91))) then 0 else 1)
    + (if abs(e[1] - (-0.1*2*Modelica.Constants.pi)) <= 1e-8*max(1, abs(-0.1*2*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(e[2] - (-0.9*2*Modelica.Constants.pi)) <= 1e-8*max(1, abs(-0.9*2*Modelica.Constants.pi)) then 0 else 1) "Number of deviations";
  Boolean passed = nFail == 0 "= true, if every value agreed";
equation
  (re, im, n) = Requirements.LinearAnalysis.modes(A);
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Modes of a matrix and matrix of modes.</p>
<p>MC/DC role: round trip: the matrix built from a mode table has the table's eigenvalues</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"mode-functions.eigenvalues/definition"}));
end Modes;
