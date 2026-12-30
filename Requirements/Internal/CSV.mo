within Requirements.Internal;
package CSV "MA-HS-CSV file reader: the external object and its access functions (used by Sources.PartialSignalsFromFile)"
  extends Modelica.Icons.InternalPackage;

  class File "MA-HS-CSV file read into memory once; the requested columns by name and type"
    extends ExternalObject;

    function constructor "Open the file, resolve the requested column names against its header, convert the columns"
      extends Modelica.Icons.Function;
      input String fileName "Absolute path of the MA-HS-CSV file";
      input String realNames[:] "Header names of the columns read as Real";
      input String booleanNames[:] "Header names of the columns read as Boolean";
      input String integerNames[:] "Header names of the columns read as Integer";
      input Boolean extrapolateHold "= true: hold the first/last row outside the file's time range; = false: error";
      input Boolean rowEvents "= true: an event at every row's time, not only where a Boolean or Integer column changes";
      output File file "The file, held in memory";
      external "C" file = RequirementsCsv_open(fileName, realNames, size(realNames, 1), booleanNames, size(booleanNames, 1), integerNames, size(integerNames, 1), extrapolateHold, rowEvents)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation (Documentation(info="<html>
<p>
Reads the MA-HS-CSV file <code>fileName</code> completely into memory, resolves the names in
<code>realNames</code>, <code>booleanNames</code> and <code>integerNames</code> against its header row and converts
those columns to Real, Boolean and Integer values; the other columns are skipped. Called when the parameter
<code>file</code> of <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>
is evaluated (at initialization). It raises an error (ModelicaError) if the file cannot be opened or read, is
empty, has a column name twice in its header, if a requested name is not in the header or names the time column,
or if a field cannot be converted to the requested type. <code>extrapolateHold</code> and <code>rowEvents</code> are
stored with the file and used by <a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a> and
<a href=\"modelica://Requirements.Internal.CSV.nextTimeEvent\">nextTimeEvent</a>.
</p>
</html>"));
    end constructor;

    function destructor "Release the file's memory"
      extends Modelica.Icons.Function;
      input File file "The file to release";
      external "C" RequirementsCsv_close(file)
        annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
      annotation (Documentation(info="<html>
<p>
Frees the memory of the file read by the <a href=\"modelica://Requirements.Internal.CSV.File.constructor\">constructor</a>.
It is called by the simulation tool when the external object <code>file</code> of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> is no longer
needed, at the end of the simulation; it is never called from Modelica code. The file must not be accessed
afterwards.
</p>
</html>"));
    end destructor;
    annotation(Documentation(info="<html>
<p>External object holding one MA-HS-CSV file: read completely in the constructor, columns not requested are skipped. See
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> for the format and the value semantics.</p>
<p>The object is created as the parameter <code>file</code> of PartialSignalsFromFile,
<code>File(fileNameResolved, realNames, booleanNames, integerNames, extrapolateHold, rowEvents)</code>, and passed to the
access functions <a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a>,
<a href=\"modelica://Requirements.Internal.CSV.getBoolean\">getBoolean</a>,
<a href=\"modelica://Requirements.Internal.CSV.getInteger\">getInteger</a> and
<a href=\"modelica://Requirements.Internal.CSV.nextTimeEvent\">nextTimeEvent</a>; a column is addressed by its index in the
name list of its type. As an <code>ExternalObject</code>, the class contains only its constructor and destructor.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end File;

  pure function nextTimeEvent "Smallest event time of the file strictly after t (a huge value when there is none)"
    extends Modelica.Icons.Function;
    input File file "The file";
    input Real t "Current time";
    output Real tEvent "Next event time > t";
    external "C" tEvent = RequirementsCsv_nextTimeEvent(file, t)
      annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
    annotation(Documentation(info="<html>
<p>An event of the file is an instant at which a requested Boolean or Integer column changes, or at which any requested column changes inside a group of rows with the same time; when the file was opened with <code>rowEvents</code>, also every row's time.</p>
<p>The function returns the first such instant strictly after <code>t</code>, or the largest double value
(<code>DBL_MAX</code>) when there is none. <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a>
calls it at initialization and at every event of the file, <code>nextTimeEvent = nextTimeEvent(file, time)</code>; the
next event is then detected as the state event <code>clock &gt;= pre(nextTimeEvent)</code>. The pair
(<code>nextTimeEvent</code>, <code>pre(nextTimeEvent)</code>) is passed to the value functions as the event bracket.</p>
</html>"));
  end nextTimeEvent;

  pure function getReal "Value of the i-th Real column at time t (linear between rows; the event bracket picks the side of an event)"
    extends Modelica.Icons.Function;
    input File file "The file";
    input Integer column "Index into the realNames the file was opened with";
    input Real t "Current time";
    input Real nextTimeEvent "The block's nextTimeEvent";
    input Real preNextTimeEvent "pre(nextTimeEvent)";
    output Real y "Value of the column at time t";
    external "C" y = RequirementsCsv_getReal(file, column, t, nextTimeEvent, preNextTimeEvent)
      annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
    annotation(derivative(noDerivative=nextTimeEvent, noDerivative=preNextTimeEvent) = getRealDer,
      Documentation(info="<html>
<p>The <code>derivative</code> annotation names <a href=\"modelica://Requirements.Internal.CSV.getRealDer\">getRealDer</a>
(the slope of the linear segment), as <code>Modelica.Blocks.Sources.CombiTimeTable</code> does for its table
function, so <code>der(reader.x)</code> &mdash; a <code>SignalAnalysis.ExactDerivative</code> on a reader output &mdash; translates.</p>
<p>The column is addressed by its index <code>column</code> (1-based, an index into <code>realNames</code>; an index out of
range is an error). The value is interpolated linearly between the rows around <code>t</code>. At the time of a group of rows with the same
time (an event of the file), the event bracket decides the side: before the block's when-clause has updated
<code>nextTimeEvent</code> at the event instant (<code>nextTimeEvent == preNextTimeEvent</code>) the value of the group's first
row is returned, afterwards that of its last row. Outside the file's time range the first or last row is held, or an error is
raised if the file was opened with <code>extrapolateHold = false</code>. An extending block of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> uses it in the
declaration equation of each Real output.</p>
</html>"));
  end getReal;

  pure function getRealDer "Time derivative of the i-th Real column at time t (the slope of the linear segment, the last segment's at the last row; zero outside the file's range)"
    extends Modelica.Icons.Function;
    input File file "The file";
    input Integer column "Index into the realNames the file was opened with";
    input Real t "Current time";
    input Real nextTimeEvent "The block's nextTimeEvent";
    input Real preNextTimeEvent "pre(nextTimeEvent)";
    input Real der_t "der(t)";
    output Real der_y "Time derivative of the column at time t";
    external "C" der_y = RequirementsCsv_getRealDer(file, column, t, nextTimeEvent, preNextTimeEvent, der_t)
      annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
    annotation(Documentation(info="<html>
<p>On the left side of an event (the bracket as in <code>getReal</code>) the slope of the segment ending at the event's first row;
otherwise the slope of the segment starting at the last row at or before <code>t</code>; at the file's last row the slope of the segment ending there (or at the first row of a final event group), so a derived signal keeps its value in the final stored row of a run that reads the file to its end; zero outside the file's range, where the first / last row is held.</p>
</html>"));
  end getRealDer;

  pure function getBoolean "Value of the i-th Boolean column at time t (piecewise constant)"
    extends Modelica.Icons.Function;
    input File file "The file";
    input Integer column "Index into the booleanNames the file was opened with";
    input Real t "Current time";
    input Real nextTimeEvent "The block's nextTimeEvent";
    input Real preNextTimeEvent "pre(nextTimeEvent)";
    output Boolean y "Value of the column at time t";
    external "C" y = RequirementsCsv_getBoolean(file, column, t, nextTimeEvent, preNextTimeEvent)
      annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
    annotation(Documentation(info="<html>
<p>The value of the Boolean column <code>column</code> (an index into the <code>booleanNames</code> the file was opened
with) at time <code>t</code>: the value of the last row whose time is at or before <code>t</code>, constant between rows.
At an event of the file the bracket (<code>nextTimeEvent</code>, <code>preNextTimeEvent</code>) selects the side, as in
<a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a>: before the block's when-clause has fired the value of
the last row before the event, afterwards the new value. Outside the file's range the first or last row is held, or an
error is raised (<code>extrapolateHold = false</code>). An extending block of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> assigns each Boolean
output with it in <code>when {fileEvent, initial()}</code>, so that the output changes only at events.</p>
</html>"));
  end getBoolean;

  pure function getInteger "Value of the i-th Integer column at time t (piecewise constant)"
    extends Modelica.Icons.Function;
    input File file "The file";
    input Integer column "Index into the integerNames the file was opened with";
    input Real t "Current time";
    input Real nextTimeEvent "The block's nextTimeEvent";
    input Real preNextTimeEvent "pre(nextTimeEvent)";
    output Integer y "Value of the column at time t";
    external "C" y = RequirementsCsv_getInteger(file, column, t, nextTimeEvent, preNextTimeEvent)
      annotation(Include="#include \"RequirementsCsv.h\"", IncludeDirectory="modelica://Requirements/Resources/Include");
    annotation(Documentation(info="<html>
<p>The value of the Integer column <code>column</code> (an index into the <code>integerNames</code> the file was opened
with) at time <code>t</code>: the value of the last row whose time is at or before <code>t</code>, constant between rows.
At an event of the file the bracket (<code>nextTimeEvent</code>, <code>preNextTimeEvent</code>) selects the side, as in
<a href=\"modelica://Requirements.Internal.CSV.getReal\">getReal</a>: before the block's when-clause has fired the value of
the last row before the event, afterwards the new value. Outside the file's range the first or last row is held, or an
error is raised (<code>extrapolateHold = false</code>). An extending block of
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> assigns each Integer
output with it in <code>when {fileEvent, initial()}</code>, so that the output changes only at events.</p>
</html>"));
  end getInteger;
  annotation(Documentation(info="<html>
<p>The external object <code>File</code> and the functions
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Sources.PartialSignalsFromFile</a> and the blocks extending it call.
The C implementation is header-only, <code>Resources/Include/RequirementsCsv.h</code> (C89, external linkage, no dependency beyond libc and
<code>ModelicaUtilities.h</code>), pulled in through the <code>Include</code> annotation of every function; <code>Resources/C-Sources/RequirementsCsv.c</code>
is the same code as a compilation unit for a <code>Library=</code> build. <code>Resources/C-Sources/test/</code> tests the C reader against an independent Python reader.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.3", updated = "2026-12-30T02:22:31Z",
      semanticHash = "8f7f798f771ea6f87e4b9cb1ed52aca1b76fe41bcd9fe13e2f5e8edb70d0f67d",
      effects = {
        __CMP_Effect(id = "csv-reader.values", provides = {"getReal",
          "getBoolean",
          "getInteger"},
          covers = {"nextTimeEvent",
            "getReal",
            "getBoolean",
            "getInteger"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "csv-reader.values/definition",
            referent = "closed-form",
            statement = "Seen through a reader that extends Sources.PartialSignalsFromFile: Real, Boolean and Integer columns have the values of the file, linear between rows, with the jump at a repeated time and the last value held after the end",
            tolerance = "1e-6 absolute, logic exact, checked in every establishing test",
            domain = "as run: arguments = one file with 3 columns; extrapolateHold and rowEvents true and false",
            evidence = "report sec 3.7; 4 tests in Testing.Sources.SignalsFromFile")}),
        __CMP_Effect(id = "csv-reader.derivative", provides = {"getRealDer"},
          covers = {"getRealDer"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "csv-reader.derivative/definition",
            referent = "closed-form",
            statement = "The time derivative of a Real column is the slope of the segment between two rows, and zero after the last row",
            tolerance = "1e-6 absolute, logic exact, checked in every establishing test",
            domain = "as run: arguments = one Real column with segments of slope 2, 0 and -0.5; extrapolateHold and rowEvents true and false",
            evidence = "report sec 3.7; 4 tests in Testing.Sources.SignalsFromFile")})},
      limitations = {"one header line and scalar columns; no array fields"}));
end CSV;
