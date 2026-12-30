within Testing;
package RefusalCases "Invalid models that the library must refuse"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Every model here is invalid on purpose. The library must stop it with the message of the assert that guards against the mistake; a model that runs to its end is a failed test. A tool that checks the whole package can therefore report errors here.</p>
<p>Only the cases that need a model are here. The others set single values of an existing test: see <code>Resources/Scripts/spec_refusals.py</code>, which lists all of them.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end RefusalCases;
