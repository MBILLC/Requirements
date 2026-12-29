within Requirements;
package ChecksInFixedWindow
  "Library of check blocks (if the condition input is true, a property must hold)"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics={
        Line(
          points={{-88,-40},{-60,-40},{-60,40},{60,40},{60,-40},{90,-40}},
          color={0,0,0},
          smooth=Smooth.None),
        Rectangle(
          extent={{-40,0},{40,-40}},
          lineColor={175,175,175},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-40,-40},{-60,-40},{-60,-40}},
          color={175,175,175},
          smooth=Smooth.None),
        Line(
          points={{60,-40},{40,-40},{40,-40}},
          color={175,175,175},
          smooth=Smooth.None)}), Documentation(info="<html>
<p>
This library provides blocks that check properties in <b>fixed windows</b>
defined by the true value of Boolean input variable <b>condition</b>.
Whenever this variable is true, the check is performed.
Blocks performing checks in a sliding time window are provided in sublibrary
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>.
</p>

<p>
All blocks of this library have the following interface:
</p>

<ul>
<li> Boolean input <b>condition</b>. If true, the check is performed.
     Typically, condition is the output of a time locator from library
     <a href=\"modelica://Requirements.TimeLocators\">TimeLocators</a>.</li>

<li> Boolean input <b>check</b> is a Boolean expression that must be true
     according to the property check of the particular block. The blocks
     <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>,
     <a href=\"modelica://Requirements.ChecksInFixedWindow.GreaterEqual\">GreaterEqual</a> and
     <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a> (ported from the Modelica
     Buildings_Requirements library in version 0.13.0) form check from their Real inputs instead, and apply it only
     <b>delayTime</b> after each rising edge of condition. </li>

<li> Property output <b>y</b> is of enumeration type 
     <a href=\"modelica://Requirements.Types.Property\">Property</a>.
     If the check is successful, y = Property.Satisfied. If the check fails,
     y = Property.Violated. If neither of the two properties hold yet inside a true
     condition phase (a duration not yet reached, a count still below its minimum),
     y = Property.Undecided. While condition = false, and before the first true condition phase,
     y = Property.Undefined: the check is not applicable (before version 0.8.0 this was Undecided
     too; the two are distinguished so that a combination of checks and a requirement over a set
     of components can leave the inapplicable ones out, see
     <a href=\"modelica://Requirements.Types.Property\">Property</a>). A block that decides at the
     end of a condition phase (the duration and count checks) keeps that verdict on y after the
     phase, until the next phase starts.</li>
</ul>
</html>"));
end ChecksInFixedWindow;
