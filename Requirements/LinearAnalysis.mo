within Requirements;
package LinearAnalysis "Eigenvalue predicates over the state matrix of a linearization, or over a mode table, read from a file"
  extends Modelica.Icons.Package;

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
    Integer k "Unused (the for-loop index k is local to the loops)";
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

  block EigenvalueCheck "One eigenvalue predicate over every mode of a state matrix (optionally in a frequency band): Property and margin, constant over the run"
    import Requirements.Types.Property;
    import Requirements.Types.EigenMetric;
    parameter Integer nx(min=0) "The number of states: the size of A (a plain parameter, so that A itself need not be evaluated when the model is translated -- some tools refuse to evaluate the impure file read at flattening)";
    parameter Real A[nx, nx] "The state matrix (readStateMatrix on the linearisation file)";
    parameter EigenMetric metric "The predicate";
    parameter Real bound "The bound: a real part [1/s] the modes stay below, a damping ratio [1] they reach, a frequency [Hz] they reach or stay below, a time constant [s] the slowest stays below";
    parameter Real fBandLo = 0 "The band's lower frequency [Hz] (0 = none): only the modes with a frequency above it are checked";
    parameter Real fBandHi = 0 "The band's upper frequency [Hz] (0 = none): only the modes with a frequency below it are checked";
    parameter Real tauSlow = 0 "The slowest expected time constant [s] (the integrator rule); 0 = roundoff";
    parameter Real tauFast = 0 "The fastest expected time constant [s] (the parasitic cut); 0 = none";
    parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale, the requirement's tolerance in the metric's unit";
    final parameter Real re[nx] = modesRe "Real parts of the modes kept";
    final parameter Real im[nx] = modesIm "Imaginary parts of the modes kept";
    final parameter Integer n = modesN "The number of modes kept";
    final parameter Property p[nx] = propertyPerMode(metric, bound, fBandLo, fBandHi, re, im, n) "The property per mode (Undefined outside the band and beyond n)";
    final parameter Real m[nx] = marginPerMode(metric, bound, fBandLo, fBandHi, re, im, n) "The raw margin per mode (-inf for a non-decaying mode against a time constant)";
    final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
    final parameter Real marginFixed = worstMargin(p, m)/scale "The least margin over the decided modes (-inf when a violated mode has none)";
    Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    Requirements.Interfaces.MarginOutput margin "Normalized margin: the least over the modes, constant"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  protected
    parameter Real modesRe[nx](each fixed=false) "Real parts of the modes, computed at initialization by modes()";
    parameter Real modesIm[nx](each fixed=false) "Imaginary parts of the modes, computed at initialization by modes()";
    parameter Integer modesN(fixed=false) "Number of modes kept, computed at initialization by modes()";
  initial equation
    (modesRe, modesIm, modesN) = modes(A, tauSlow, tauFast);
  equation
    y = yFixed;
    margin = marginFixed;
    annotation (defaultComponentName="eigen",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
          Text(extent={{-180,60},{180,-60}}, textString="eig(A)", textColor={0,0,0})}),
      Documentation(info="<html>
<p>One eigenvalue predicate over the modes of a state matrix read from a linearization file, evaluated
once on parameters and emitted as a constant <code>Property</code> and <code>margin</code>:</p>
<ul>
<li><code>RealPart</code>: every mode's real part below <code>bound</code> [1/s]; margin <code>bound - Re</code>.</li>
<li><code>Damping</code>: every mode's damping ratio <code>-Re/|&lambda;|</code> at least <code>bound</code>; margin the difference.</li>
<li><code>FrequencyMin</code> / <code>FrequencyMax</code>: every mode's frequency <code>|&lambda;|/2&pi;</code> [Hz] at least / at most <code>bound</code>.</li>
<li><code>TimeConstant</code>: every decaying mode's <code>-1/Re</code> [s] at most <code>bound</code>; a non-decaying mode
violates it with no finite margin (<code>-inf</code>).</li>
</ul>
<p>A band (<code>fBandLo</code>, <code>fBandHi</code>) selects the modes by frequency, the others being
Undefined; no mode in the band leaves the fold Undefined (untested). The fold over the modes is
<code>and4All</code>, the margin the least over the decided modes. <code>tauSlow</code> and <code>tauFast</code>
are the slowest and fastest time constants expected of the plant (see
<a href=\"modelica://Requirements.LinearAnalysis.modes\">modes</a>).</p>
<p>Connect <code>y</code> to a <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> to have
the verdict printed by <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> at the end
of the run.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end EigenvalueCheck;

  block EigenvaluesWithinRegion "Every mode of a state matrix inside a polygon of the (Re, Im) plane: Property and margin, constant over the run"
    import Requirements.Types.Property;
    parameter Integer nx(min=0) "The number of states: the size of A (a plain parameter, as in EigenvalueCheck)";
    parameter Real A[nx, nx] "The state matrix (readStateMatrix on the linearisation file)";
    parameter Real polygon[:, 2] "The region's vertices (Re [1/s], Im [rad/s])";
    parameter Real tauSlow = 0 "The slowest expected time constant [s] (the integrator rule); 0 = roundoff";
    parameter Real tauFast = 0 "The fastest expected time constant [s] (the parasitic cut); 0 = none";
    parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale, the requirement's tolerance in 1/s";
    final parameter Real re[nx] = modesRe "Real parts of the modes kept";
    final parameter Real im[nx] = modesIm "Imaginary parts of the modes kept";
    final parameter Integer n = modesN "The number of modes kept";
    final parameter Real m[nx] = regionMargins(polygon, re, im, n) "The signed distance to the polygon per mode (the least of the mode and its conjugate)";
    final parameter Property p[nx] = {if k <= n then (if m[k] >= 0 then Property.Satisfied else Property.Violated) else Property.Undefined for k in 1:nx}
      "The property per mode (Satisfied inside the polygon, Undefined beyond n)";
    final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
    final parameter Real marginFixed = worstMargin(p, m)/scale "The least signed distance over the modes, over scale";
    Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    Requirements.Interfaces.MarginOutput margin "Normalized margin: the least signed distance over the modes, constant"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  protected
    parameter Real modesRe[nx](each fixed=false) "Real parts of the modes, computed at initialization by modes()";
    parameter Real modesIm[nx](each fixed=false) "Imaginary parts of the modes, computed at initialization by modes()";
    parameter Integer modesN(fixed=false) "Number of modes kept, computed at initialization by modes()";
  initial equation
    (modesRe, modesIm, modesN) = modes(A, tauSlow, tauFast);
  equation
    y = yFixed;
    margin = marginFixed;
    annotation (defaultComponentName="region",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
          Text(extent={{-180,60},{180,-60}}, textString="eig(A) in D", textColor={0,0,0})}),
      Documentation(info="<html>
<p>The pole-region predicate: every mode of the state matrix inside the polygon, the margin the least
signed distance of any mode (or its conjugate) to it --
<a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">Utilities.distancePointToPolygon</a>,
positive inside -- over the requirement's scale. Evaluated once on parameters, constant over the run.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end EigenvaluesWithinRegion;

  impure function readModeColumn "One column of a mode table (MA-HS-CSV: mode, f, zeta, meff_x, ...) by its header name"
    extends Modelica.Icons.Function;
    input String filePath "The file's path -- a modelica:// URI resolved by the caller with loadResource, in a parameter of its own (as for readStateMatrix)";
    input Integer nModes "The number of modes: the table's rows read (the caller states it, as nx for readStateMatrix)";
    input String name "The column's header name: f [Hz], zeta [1], meff_x, meff_y, meff_z [1]";
    output Real values[nModes] "The column, one value per mode";
  protected
    String header "The header row of the table";
    String line "The current row of the table";
    Integer col "Index of the column name in the header";
    Integer k "Unused (the for-loop index k is local to the loop)";
    Integer i "Start index of the current field in line";
    Integer next "Index of the next comma in line (0: none)";
    Integer field "Number of the current field in line";
    Boolean found "= true, when the field of column col has been read";
    Boolean endOfFile "= true, if the requested line is beyond the end of the file";
  algorithm
    (header, endOfFile) := Modelica.Utilities.Streams.readLine(filePath, 1);
    assert(not endOfFile, "readModeColumn: " + filePath + " is empty");
    col := columnIndex(header, name);
    assert(col > 0, "readModeColumn: " + filePath + " has no column " + name + " (header: " + header + ")");
    for k in 1:nModes loop
      (line, endOfFile) := Modelica.Utilities.Streams.readLine(filePath, k + 1);
      assert(not endOfFile, "readModeColumn: " + filePath + " has fewer than " + String(nModes) + " modes");
      i := 1;
      field := 1;
      found := false;
      while not found loop
        next := Modelica.Utilities.Strings.find(line, ",", i);
        if field == col then
          values[k] := Modelica.Utilities.Strings.scanReal(
            Modelica.Utilities.Strings.substring(line, i, if next == 0 then Modelica.Utilities.Strings.length(line) else next - 1));
          found := true;
        else
          assert(next > 0, "readModeColumn: row " + String(k) + " of " + filePath + " has no field " + String(col));
          i := next + 1;
          field := field + 1;
        end if;
      end while;
    end for;
    Modelica.Utilities.Streams.close(filePath);
    annotation(Documentation(info="<html>
<p>One column of a <b>mode table</b> read at initialization: an MA-HS-CSV file whose first column is the mode's
number and whose other columns include <code>f</code> (the natural frequency [Hz]) and, optionally,
<code>zeta</code> (the damping ratio) and the effective-mass fractions <code>meff_x</code>, <code>meff_y</code>,
<code>meff_z</code> -- the table a finite-element modal run or an experimental modal analysis gives, and the
format of Chaperone's mode traces. The header row names the columns; each later row is one mode. Read in plain
Modelica (<code>Streams.readLine</code>, <code>Strings.scanReal</code>), so it needs no external code. Use
<a href=\"modelica://Requirements.LinearAnalysis.hasModeColumn\">hasModeColumn</a> to ask whether an optional
column is there.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end readModeColumn;

  impure function hasModeColumn "Whether a mode table has a column of this name"
    extends Modelica.Icons.Function;
    input String filePath "The file's path (loadResource of the URI)";
    input String name "The column's header name";
    output Boolean has "= true, if the header row contains the column name";
  protected
    String header "The header row of the table";
    Boolean endOfFile "= true, if the file is empty";
  algorithm
    (header, endOfFile) := Modelica.Utilities.Streams.readLine(filePath, 1);
    has := not endOfFile and columnIndex(header, name) > 0;
    Modelica.Utilities.Streams.close(filePath);
    annotation(Documentation(info="<html>
<p>Returns <code>true</code> if the first (header) row of the comma-separated mode table <code>filePath</code>
contains the column name <code>name</code>, and <code>false</code> if it does not or if the file is empty. The
header is read with <code>Modelica.Utilities.Streams.readLine</code> and searched with
<a href=\"modelica://Requirements.LinearAnalysis.columnIndex\">columnIndex</a>; the file is closed afterwards. Use it to decide whether an optional column such as
<code>zeta</code> or <code>meff_z</code> can be read with <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>, for example to set parameter
<code>damped</code> of <a href=\"modelica://Requirements.LinearAnalysis.ModeTableCheck\">ModeTableCheck</a> or <a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
  end hasModeColumn;

  function columnIndex "The 1-based index of a name in a comma-separated header (quotes and blanks ignored: a name holds neither), 0 when it is not there"
    extends Modelica.Icons.Function;
    input String header "Comma-separated header row";
    input String name "Column name to search for";
    output Integer index "1-based index of name in header (0: not found)";
  protected
    Integer i "Start index of the current cell in header";
    Integer next "Index of the next comma in header (0: none)";
    Integer field "Number of the current cell";
    String cell "The current cell with blanks and quotes removed";
  algorithm
    index := 0;
    i := 1;
    field := 1;
    while index == 0 and i <= Modelica.Utilities.Strings.length(header) + 1 loop
      next := Modelica.Utilities.Strings.find(header, ",", i);
      cell := Modelica.Utilities.Strings.substring(header, i, if next == 0 then Modelica.Utilities.Strings.length(header) else next - 1);
      cell := Modelica.Utilities.Strings.replace(Modelica.Utilities.Strings.replace(cell, " ", ""), "\"", "");
      if cell == name then
        index := field;
      end if;
      if next == 0 then
        i := Modelica.Utilities.Strings.length(header) + 2;
      else
        i := next + 1;
        field := field + 1;
      end if;
    end while;
    annotation(Documentation(info="<html>
<p>Returns the 1-based position of <code>name</code> among the comma-separated cells of <code>header</code>, or 0
if no cell matches. Before the comparison, blanks and double quotes are removed from each cell, so
<code>\"f\"</code>, <code> f </code> and <code>f</code> all match the name <code>f</code> (a column name must
therefore contain neither). The first matching cell is returned. Used by <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a> and
<a href=\"modelica://Requirements.LinearAnalysis.hasModeColumn\">hasModeColumn</a> to locate a column of a mode table.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
  end columnIndex;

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

  block ModeTableCheck "One eigenvalue predicate over every mode of a mode table (optionally in a frequency band, optionally above an effective-mass fraction): Property and margin, constant over the run"
    import Requirements.Types.Property;
    import Requirements.Types.EigenMetric;
    parameter Integer nModes(min=0) "The number of modes (the table's rows)";
    parameter Real f[nModes] "Natural frequencies [Hz] (readModeColumn(.., \"f\"))";
    parameter Boolean damped = true "= false: the table has no damping (a modal run without a damping matrix); the real part, the damping and the time constant are then unknown, not zero";
    parameter Real zeta[nModes] = zeros(nModes) "Damping ratios [1] (readModeColumn(.., \"zeta\")); not used when damped = false";
    parameter EigenMetric metric "The predicate";
    parameter Real bound "The bound, as for EigenvalueCheck";
    parameter Real fBandLo = 0 "The band's lower frequency [Hz] (0 = none)";
    parameter Real fBandHi = 0 "The band's upper frequency [Hz] (0 = none)";
    parameter Real meff[nModes] = ones(nModes) "Effective-mass fractions [1] in the direction of interest (readModeColumn(.., \"meff_z\")); all 1 = no filter";
    parameter Real meffMin = 0 "Only the modes carrying at least this effective-mass fraction are checked (0 = every mode)";
    parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale";
    final parameter Boolean known = damped or metric == EigenMetric.FrequencyMin or metric == EigenMetric.FrequencyMax "The predicate is decided by the table (false: a damping-dependent predicate on an undamped table)";
    final parameter Real re[nModes] = eigenvaluesOfModes(f, if damped then zeta else zeros(nModes)) "-zeta w (0 for an undamped table: never read)";
    final parameter Real im[nModes] = {2*Modelica.Constants.pi*f[k]*sqrt(1 - (if damped then zeta[k]^2 else 0)) for k in 1:nModes}
      "Imaginary parts w*sqrt(1 - zeta^2) of the modes";
    final parameter Property pAll[nModes] = propertyPerMode(metric, bound, fBandLo, fBandHi, re, im, nModes) "The property per mode before the mass filter";
    final parameter Property p[nModes] = {if known and meff[k] >= meffMin then pAll[k] else Property.Undefined for k in 1:nModes} "The property per mode (Undefined outside the band, below the mass fraction, or not decided by the table)";
    final parameter Real m[nModes] = marginPerMode(metric, bound, fBandLo, fBandHi, re, im, nModes) "The raw margin per mode";
    final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
    final parameter Real marginFixed = worstMargin(p, m)/scale "The least margin over the decided modes";
    Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    Requirements.Interfaces.MarginOutput margin "Normalized margin: the least over the modes, constant"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  equation
    y = yFixed;
    margin = marginFixed;
    annotation (defaultComponentName="modeCheck",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
          Text(extent={{-180,60},{180,-60}}, textString="modes", textColor={0,0,0})}),
      Documentation(info="<html>
<p>The predicates of <a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a> over a
<b>mode table</b> -- each mode's frequency and damping ratio, as a finite-element modal run or an experimental
modal analysis gives them -- with no state matrix: a mode is the eigenvalue
<code>-&zeta;&omega; + j&omega;&radic;(1-&zeta;&sup2;)</code>
(<a href=\"modelica://Requirements.LinearAnalysis.eigenvaluesOfModes\">eigenvaluesOfModes</a>), and the per-mode
functions are the state-matrix route's, so the two give identical margins on the same modes. Read the table with
<a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>.</p>
<p>A table without a damping column (<code>damped = false</code>): the frequency predicates are decided; the
real-part, damping and time-constant predicates are Undefined (untested), because the damping is unknown -- a
modal run without a damping matrix computes none -- and zero is never used in its place.</p>
<p><code>meffMin</code> selects the modes carrying at least that fraction of the mass in the direction whose
column <code>meff</code> holds (the others Undefined), which a state matrix cannot carry.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end ModeTableCheck;

  block ModesWithinRegion "Every mode of a mode table inside a polygon of the (Re, Im) plane: Property and margin, constant over the run"
    import Requirements.Types.Property;
    parameter Integer nModes(min=0) "The number of modes";
    parameter Real f[nModes] "Natural frequencies [Hz]";
    parameter Boolean damped = true "= false: the table has no damping; the region is then Undefined (the real parts are unknown)";
    parameter Real zeta[nModes] = zeros(nModes) "Damping ratios [1]";
    parameter Real polygon[:, 2] "The region's vertices (Re [1/s], Im [rad/s])";
    parameter Real scale(min=Modelica.Constants.eps) = 1 "Scale of the margin: margin = robustness/scale, in 1/s";
    final parameter Real re[nModes] = eigenvaluesOfModes(f, if damped then zeta else zeros(nModes))
      "Real parts -zeta*w of the modes (0 for an undamped table)";
    final parameter Real im[nModes] = {2*Modelica.Constants.pi*f[k]*sqrt(1 - (if damped then zeta[k]^2 else 0)) for k in 1:nModes}
      "Imaginary parts w*sqrt(1 - zeta^2) of the modes";
    final parameter Real m[nModes] = regionMargins(polygon, re, im, nModes)
      "The signed distance to the polygon per mode (the least of the mode and its conjugate)";
    final parameter Property p[nModes] = {if not damped then Property.Undefined elseif m[k] >= 0 then Property.Satisfied else Property.Violated for k in 1:nModes}
      "The property per mode (Undefined for an undamped table)";
    final parameter Property yFixed = Requirements.LogicalFunctions.and4All(p) "The fold over the modes";
    final parameter Real marginFixed = worstMargin(p, m)/scale "The least signed distance over the modes, over scale";
    Requirements.Interfaces.PropertyOutput y "Property output signal: the fold over the modes, constant"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    Requirements.Interfaces.MarginOutput margin "Normalized margin: the least signed distance over the modes, constant"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  equation
    y = yFixed;
    margin = marginFixed;
    annotation (defaultComponentName="modeRegion",
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210}, fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
          Text(extent={{-180,60},{180,-60}}, textString="modes in D", textColor={0,0,0})}),
      Documentation(info="<html>
<p><a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a> over a
mode table: each mode's eigenvalue <code>-&zeta;&omega; &plusmn; j&omega;&radic;(1-&zeta;&sup2;)</code> and its
signed distance to the polygon, positive inside. Undefined for a table without damping.</p>
<p>The eigenvalues are computed with <a href=\"modelica://Requirements.LinearAnalysis.eigenvaluesOfModes\">eigenvaluesOfModes</a> from the natural frequencies <code>f</code> [Hz] and
damping ratios <code>zeta</code>, which are typically read from the table with <a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>. The distances
are computed by <a href=\"modelica://Requirements.LinearAnalysis.regionMargins\">regionMargins</a> for each mode and its conjugate (the smaller counts), so a polygon need not
be symmetric about the real axis. A mode with <code>m &ge; 0</code> is Satisfied, otherwise Violated; the fold over
the modes is <code>and4All</code> and the <code>margin</code> output is the least distance over the decided modes
(see <a href=\"modelica://Requirements.LinearAnalysis.worstMargin\">worstMargin</a>) divided by <code>scale</code>, both constant over the run. Connect <code>y</code> to a
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end ModesWithinRegion;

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

  function regionMargins "The signed distance of every mode (and its conjugate) to a polygon, positive inside"
    extends Modelica.Icons.Function;
    input Real polygon[:, 2] "The region's vertices (Re [1/s], Im [rad/s])";
    input Real re[:] "Real parts of the modes";
    input Real im[size(re, 1)] "Imaginary parts of the modes";
    input Integer n "The number of valid modes (entries beyond n get 0)";
    output Real m[size(re, 1)] "Signed distance per mode to the polygon (positive inside)";
  algorithm
    for k in 1:size(re, 1) loop
      m[k] := if k <= n then min(Requirements.Utilities.distancePointToPolygon(polygon, {re[k], im[k]}),
                                 Requirements.Utilities.distancePointToPolygon(polygon, {re[k], -im[k]})) else 0;
    end for;
    annotation(Documentation(info="<html>
<p>For each of the first <code>n</code> modes, the signed distance of the eigenvalue <code>re + j im</code> and of its
conjugate <code>re - j im</code> to the polygon <code>polygon</code> in the (Re, Im) plane, computed with
<a href=\"modelica://Requirements.Utilities.distancePointToPolygon\">Utilities.distancePointToPolygon</a>
(positive inside, negative outside); the smaller of the two is returned, so a mode is inside only if both members
of its pair are. Entries beyond <code>n</code> are 0. Used by <a href=\"modelica://Requirements.LinearAnalysis.EigenvaluesWithinRegion\">EigenvaluesWithinRegion</a> and
<a href=\"modelica://Requirements.LinearAnalysis.ModesWithinRegion\">ModesWithinRegion</a>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p></html>"));
  end regionMargins;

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
        color={192,192,192})}));
end LinearAnalysis;
