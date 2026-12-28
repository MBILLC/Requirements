within Requirements;
package Sources
  "Library of signal source blocks generating Real, Integer, Boolean and Property signals"

  extends Modelica.Icons.Package;

  annotation (Icon(graphics={Line(
          points={{-76,0},{82,0}},
          color={135,135,135},
          smooth=Smooth.None,
          thickness=0.5),      Polygon(
          points={{82,0},{8,40},{8,-36},{82,0}},
          lineColor={135,135,135},
          smooth=Smooth.None,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<p>
Signal sources for the four signal types of the library: Real, Integer, Boolean and
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>
<ul>
<li><b>Constants</b>: <a href=\"modelica://Requirements.Sources.RealConstant\">RealConstant</a>,
    <a href=\"modelica://Requirements.Sources.IntegerConstant\">IntegerConstant</a>,
    <a href=\"modelica://Requirements.Sources.BooleanConstant\">BooleanConstant</a> and
    <a href=\"modelica://Requirements.Sources.PropertyConstant\">PropertyConstant</a> output a parameter
    <code>c</code>, which can be changed after translation; the icon shows its value.</li>
<li><b>Expressions</b>: <a href=\"modelica://Requirements.Sources.RealExpression\">RealExpression</a>,
    <a href=\"modelica://Requirements.Sources.IntegerExpression\">IntegerExpression</a> and
    <a href=\"modelica://Requirements.Sources.BooleanExpression\">BooleanExpression</a> output an expression
    entered as the modifier of <code>y</code>, typically a variable of the model under test; the icon shows
    the expression.</li>
<li><b>Tables</b>: <a href=\"modelica://Requirements.Sources.PropertyTable\">PropertyTable</a> outputs a
    piecewise constant Property signal from a [time, value] table.</li>
<li><b>Files</b>: <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">PartialSignalsFromFile</a>
    is the base of a reader of a measured or recorded trace in MA-HS-CSV format, whose columns become the
    outputs of the extending block.</li>
</ul>
<p>
The sources connect a model's signals, or test signals, to the check blocks of the library; see the
examples in <a href=\"modelica://Requirements.Examples.Elementary\">Examples.Elementary</a>.
</p>
</html>"));
end Sources;
