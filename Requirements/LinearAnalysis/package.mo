within Requirements;
package LinearAnalysis "Eigenvalue predicates over the state matrix of a linearization, or over a mode table, read from a file"
  extends Modelica.Icons.Package;

  annotation (Documentation(info="<html>
<p>Requirements on the <b>eigenvalues</b> of a linearized plant: stability margins, damping, natural
frequencies, time constants, pole regions. A linearization is a tool operation, not a simulation, so no check
model can compute a plant's eigenvalues inside the run that produces them. The workflow therefore has two
steps:</p>
<ol>
<li><b>Linearize</b> the plant at its operating point in your Modelica tool (or on its FMU) and write the state
    matrix <code>A</code> to a MATLAB v4 file.</li>
<li><b>Check</b> it in a small Modelica model:
    <a href=\"modelica://Requirements.LinearAnalysis.readStateMatrix\">readStateMatrix</a> reads the matrix,
    <a href=\"modelica://Requirements.LinearAnalysis.modes\">modes</a> takes its eigenvalues (LAPACK's
    <code>dgeev</code>, as <code>Modelica.Math.Matrices.eigenValues</code> does) and folds them into modes, and the
    blocks evaluate the predicates as constants over a short nominal run:
    <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> (a real-part, damping,
    frequency or time-constant bound over every mode, optionally in a frequency band) and
    <a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a> (a
    polygon of the (Re, Im) plane), each with <code>Property</code> and <code>margin</code> outputs. Connect them to
    <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> blocks and a
    <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> as in any other check model.</li>
</ol>

<h4>Step 1: linearizing in different tools</h4>
<p>Linearization is available in every Modelica tool, but it is not standardized: the command, the operating
point it linearizes at, the state selection and the output format all differ. This library does not depend on any of
them; it only needs a MATLAB v4 file with the state matrix as a matrix named <code>A</code> (or another name passed
as <code>matrixName</code>). Some common routes (consult your tool's manual for the exact syntax of your version):</p>
<ul>
<li><b>Any tool that runs Modelica functions in its scripting</b>: once you have <code>A</code> as a Real matrix,
    <code>Modelica.Utilities.Streams.writeRealMatrix(\"lin.mat\", \"A\", A, format=\"4\")</code> writes it in the
    required format.</li>
<li><b>Dymola</b>: the <code>linearizeModel</code> command writes the linearization to <code>dslin.mat</code>, where
    the state matrix is the upper-left <code>nx</code> &times; <code>nx</code> block of the matrix <code>ABCD</code>;
    extract that block and write it as <code>A</code>. The Modelica_LinearSystems2 library returns
    <code>A</code> directly.</li>
<li><b>OpenModelica</b>: the <code>linearize</code> scripting command (or <code>ModelicaSystem.linearize()</code> in
    OMPython) gives <code>A</code>, <code>B</code>, <code>C</code>, <code>D</code>.</li>
<li><b>Tools with a linearization feature in their GUI or API</b> (e.g. a linearize custom function in Modelon
    Impact, SimulationX, MapleSim, Wolfram System Modeler): export <code>A</code> and convert it as below.</li>
<li><b>An FMU</b>, from any exporting tool: FMI 2.0 and 3.0 provide the directional derivatives from which
    <code>A</code> follows (for instance PyFMI's <code>get_state_space_representation()</code>), or difference
    the state derivatives numerically.</li>
<li><b>Python</b>, whatever produced <code>A</code>:
    <code>scipy.io.savemat(\"lin.mat\", {\"A\": A}, format=\"4\")</code>.</li>
</ul>
<p>Two things to keep consistent between the linearization and the check: the <b>operating point</b> (linearize where
the requirement is stated, e.g. after initialization or at a settled time, not at whatever instant the tool defaults
to), and the <b>number of states</b> <code>nx</code> given to the check model, which must be the size of the file's
<code>A</code>. Tools may choose different states for the same model, but the eigenvalues of <code>A</code> do not
depend on that choice.</p>

<h4>Step 2: a check model</h4>
<blockquote><pre>
model CheckPlantEigenvalues
  parameter String file = Modelica.Utilities.Files.loadResource(\"modelica://MyLib/Resources/lin.mat\");
  parameter Integer nx = 4;
  parameter Real A[nx, nx](each fixed=false);
  inner Requirements.Verify.PrintViolations printViolations(evaluationTime=1);
  Requirements.LinearAnalysis.EigenvalueCheck damping(nx=nx, A=A,
    metric=Requirements.Types.EigenMetric.Damping, bound=0.3);
  Requirements.Verify.Requirement R1(text=\"Every mode shall be damped at least 0.3\",
    property=damping.y);
initial equation
  A = Requirements.LinearAnalysis.readStateMatrix(file, nx);
  annotation(experiment(StopTime=1));
end CheckPlantEigenvalues;
</pre></blockquote>
<p><a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.SecondOrder\">Examples.Elementary.LinearAnalysis.SecondOrder</a>
is a complete example on a shipped file.</p>

<h4>A mode table instead of a state matrix</h4>
<p>A finite-element modal run or an experimental modal analysis gives the modes themselves: per mode a frequency, often
a damping ratio, and the effective-mass fractions. Read them with
<a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a> and check them with
<a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a> and
<a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a>, with no state matrix.
These blocks give the same margins as the state-matrix blocks on the same modes, and can also select the modes by
effective mass. <a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.ModeTable\">Examples.Elementary.LinearAnalysis.ModeTable</a>
is a complete example.</p>

<h4>Not covered</h4>
<p>The frequency-response family of linear requirements (gain and phase margin, bandwidth, resonance peak, dc and
envelope gain, sensitivity peak, delay margin) has no blocks here, by decision: it needs the complex evaluation of the
transfer function over a frequency grid and a crossover search, which no MSL function provides. Evaluate those on the
linearization outside Modelica.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),Icon(
      coordinateSystem(preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}),
        graphics={
      Text(extent={{-90,10},{-10,90}},
        textString="A",
        textColor={0,0,127}),
      Text(extent={{10,10},{90,90}},
        textString="B",
        textColor={0,0,127}),
      Text(extent={{-90,-10},{-10,-90}},
        textString="C",
        textColor={0,0,127}),
      Text(extent={{10,-10},{90,-90}},
        textString="D",
        textColor={0,0,127}),
      Line(points={{0,-90},{0,90}},
        color={192,192,192}),
      Line(points={{-90,0},{90,0}},
        color={192,192,192})}),
__CMP_Evidence(schema = "0.3", updated = "2026-12-30T02:22:31Z",
      semanticHash = "87c26e8f3e8798608f7fc2d365a83f877ffd92c664d272bd803d43f766a8f3b8",
      effects = {
        __CMP_Effect(id = "mode-functions.tables", provides = {"readModeColumn",
          "hasModeColumn",
          "columnIndex"},
          covers = {"readModeColumn",
            "hasModeColumn",
            "columnIndex"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "mode-functions.tables/definition",
            referent = "closed-form",
            statement = "The columns of a mode table are found by name and read with the values written in the file",
            tolerance = "1e-6 absolute, logic exact, checked in every establishing test",
            domain = "as run: arguments = one table of 2 modes",
            evidence = "report sec 3.6; Testing.LinearAnalysis.Functions.ModeTable")}),
        __CMP_Effect(id = "mode-functions.eigenvalues", provides = {"modes",
          "eigenvaluesOfModes",
          "stateMatrixOfModes"},
          covers = {"modes",
            "eigenvaluesOfModes",
            "stateMatrixOfModes"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "mode-functions.eigenvalues/definition",
            referent = "closed-form",
            statement = "The eigenvalues of the state matrix of two modes equal -zeta w +/- i w sqrt(1 - zeta^2), w = 2 pi f",
            tolerance = "1e-8 absolute, checked in every establishing test",
            domain = "as run: arguments = modes of 1 Hz, 0.1 and 3 Hz, 0.3",
            evidence = "report sec 3.6; Testing.LinearAnalysis.Functions.Modes")}),
        __CMP_Effect(id = "mode-functions.state-matrix", provides = {"readStateMatrix"},
          covers = {"readStateMatrix"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "mode-functions.state-matrix/definition",
            referent = "closed-form",
            statement = "The matrix A read from a MATLAB v4 file has the elements it was written with",
            tolerance = "1e-6 absolute, logic exact, checked in every establishing test",
            domain = "as run: arguments = one file with a 2 x 2 matrix",
            evidence = "report sec 3.6; Testing.LinearAnalysis.Functions.StateMatrix")}),
        __CMP_Effect(id = "mode-functions.predicates", provides = {"marginPerMode",
          "propertyPerMode",
          "worstMargin",
          "regionMargins"},
          covers = {"marginPerMode",
            "propertyPerMode",
            "worstMargin",
            "regionMargins"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "mode-functions.predicates/definition",
            referent = "closed-form",
            statement = "Seen through the four check blocks that call them: margin and property per mode, their worst case and the distance to a region give the verdict and the margin of the closed-form eigenvalues",
            tolerance = "1e-9 absolute, checked in every establishing test",
            domain = "as run: arguments = the modes of these tests",
            evidence = "report sec 3.6; 41 tests in Testing.LinearAnalysis.EigenvalueCheck, Testing.LinearAnalysis.EigenvaluesWithinRegion, Testing.LinearAnalysis.ModeTableCheck, Testing.LinearAnalysis.ModesWithinRegion")})}));
end LinearAnalysis;
