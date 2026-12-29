within Requirements;
package Units "Type definitions of non-SI units and conversion functions, for the units Modelica.Units lacks"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Documentation(info="<html>
<p>Non-SI unit types and their conversions to and from SI, complementing <a href=\"modelica://Modelica.Units\">Modelica.Units</a>: a requirement is written in the units its domain uses (an altitude in kft, an air flow in kg/min, a cabin pressure in mbar), a model computes in SI, and the conversion between the two must be one function with one factor, in the library, never a number typed into a generated model. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts every factor.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Units;
