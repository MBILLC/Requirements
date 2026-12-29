within Requirements;
package TimeLocators
  "Library of continuous time locators (output is true, if within time locator)"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics={
        Line(
          points={{-88,-68},{-2,-68},{-2,-22},{86,-22}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-2,84},{-2,-12}},
          color={0,0,0},
          smooth=Smooth.None),
        Polygon(
          points={{-28,34},{22,34},{-2,-12},{-28,34}},
          lineColor={135,135,135},
          smooth=Smooth.None,
          fillPattern=FillPattern.Solid,
          fillColor={135,135,135})}), Documentation(info="<html>
<p>
This library contains blocks defining <b>continuous time locators</b>.
All the blocks have a Boolean output <b>y</b>. Whenever y = true, 
the desired continuous time location is defined. The output y is
usually used as input to one of the 
<a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>
blocks that check particular properties at the defined time locations.
</p>
</html>"));
end TimeLocators;
