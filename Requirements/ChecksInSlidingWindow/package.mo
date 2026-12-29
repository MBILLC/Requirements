within Requirements;
package ChecksInSlidingWindow
  "Library of check blocks that inspect a property in a sliding time window"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  annotation (Icon(graphics={
        Line(
          points={{60,-40},{40,-40},{22,-40}},
          color={175,175,175},
          smooth=Smooth.None),
        Rectangle(
          extent={{-56,64},{22,-40}},
          lineColor={175,175,175},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-88,-40},{-6,-40},{-6,30},{60,30},{60,-40},{90,-40}},
          color={0,0,0},
          smooth=Smooth.None)}), Documentation(info="<html>
<p>
This library provides blocks that check properties in a <b>sliding time window</b>.
Blocks performing checks in fixed windows defined by a Boolean condition variable
are provided in sublibrary
<a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>.
</p>

<p>
All blocks of this library have the following interface:
</p>

<ul>
<li> Boolean input <b>check</b> is a Boolean expression that must be true
     according to the property check of the particular block. </li>

<li> Real input <b>window</b> is the length of the sliding time window in seconds.
     A check is performed conceptually in every interval [time-window, time].</li>

<li> Property output <b>y</b> is of enumeration type
     <a href=\"modelica://Requirements.Types.Property\">Property</a>.
     If the check is successful, y = Property.Satisfied. If the check fails,
     y = Property.Violated. If neither of the two properties hold
     (the first sliding window is not yet complete), y = Property.Undecided.
     The sliding-window blocks have no condition input, so they never emit Property.Undefined
     (not applicable); combine them with <a href=\"modelica://Requirements.LogicalFunctions.during3\">during3</a>
     to restrict them to a condition.<br>
     If Property.Undecided cannot occur, output y is a Boolean instead of a Property.</li>
</ul>
<p></p>
</html>
"));
end ChecksInSlidingWindow;
