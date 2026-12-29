within Testing.LinearAnalysis.Functions;
model StateMatrix "A state matrix read from a MATLAB v4 file"
  extends Modelica.Icons.Example;
  parameter String file = Modelica.Utilities.Files.loadResource("modelica://Requirements/Resources/Data/SecondOrderLinearization.mat") "The library's example file";
  parameter Real A[2, 2] = Requirements.LinearAnalysis.readStateMatrix(file, 2) "Matrix A of the file";
  constant Real A21 = -4 "Known value";
  constant Real A22 = -0.8 "Known value";
  Integer nFail = (if abs(A[1, 1] - (0)) <= 1e-9*max(1, abs(0)) then 0 else 1)
    + (if abs(A[1, 2] - (1)) <= 1e-9*max(1, abs(1)) then 0 else 1)
    + (if abs(A[2, 1] - (A21)) <= 1e-9*max(1, abs(A21)) then 0 else 1)
    + (if abs(A[2, 2] - (A22)) <= 1e-9*max(1, abs(A22)) then 0 else 1) "Number of deviations";
  Boolean passed = nFail == 0 "= true, if every value agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>A state matrix read from a MATLAB v4 file.</p>
<p>MC/DC role: the reader against the same matrix built from its data</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"mode-functions.state-matrix/definition"}));
end StateMatrix;
