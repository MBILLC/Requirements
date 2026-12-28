within Requirements.LinearAnalysis;
impure function readStateMatrix "The A matrix of a linearization from a MATLAB v4 file"
  extends Modelica.Icons.Function;
  input String filePath "The file's path -- a modelica:// URI resolved by the caller (parameter String filePath = Modelica.Utilities.Files.loadResource(fileName)), so that the compiler folds the URI and leaves this impure read to initialization";
  input Integer nx "The number of states (the matrix is nx x nx; the caller knows it, the file's own size is not a structural parameter)";
  input String matrixName = "A" "The matrix's name in the file";
  output Real A[nx, nx] "The state matrix";
algorithm
  A := Modelica.Utilities.Streams.readRealMatrix(filePath, matrixName, nx, nx);
  annotation(Documentation(info="<html>
<p><code>Modelica.Utilities.Streams.readRealMatrix</code> on a MATLAB v4 file that holds the state matrix
of a linearization under the name <code>matrixName</code> (default <code>A</code>); other matrices in the
file (<code>B</code>, <code>C</code>, <code>D</code>, the operating point) are ignored. How to produce such
a file in different tools is described in <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a>.
v4 is the format every tool's ModelicaIO reads without a compression library.</p>
<p>The number of states is an input, not read from the file: an array dimension must be a structural
parameter, so the check model states it (it is the size of the linearized model's state vector). The
path is the caller's <code>loadResource</code> of the URI, in a parameter of its own: some tools fold
<code>loadResource</code> at translation and refuse to evaluate an impure function that calls it there,
while the read itself must happen at initialization (the matrix is a parameter with
<code>fixed = false</code> and an initial equation).</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end readStateMatrix;
