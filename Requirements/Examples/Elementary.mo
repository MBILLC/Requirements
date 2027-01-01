within Requirements.Examples;
package Elementary
  "Library of examples to demonstrate the features of single property functions/blocks using a graphical description"
  import SI = Modelica.Units.SI;
    extends Modelica.Icons.ExamplesPackage;

  package Verify "Library of examples using Verify blocks"
    extends Modelica.Icons.ExamplesPackage;

    model Requirement
      "Example for Requirement (Property shall not be Violated)"
      import Requirements;
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=true, table={1.5,3.3,4.2}) "Boolean signal true until 1.5 s, toggling at 1.5, 3.3 and 4.2 s"
        annotation (Placement(transformation(extent={{-88,20},{-68,40}})));
      Requirements.Sources.PropertyConstant propertyConstant(c=Requirements.Types.Property.Undecided) "Constant Undecided property, so R_Undecided stays untested"
        annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));
      inner Requirements.Verify.PrintViolations printViolations(evaluationTime=5) "Prints the requirement summary at 5 s"
        annotation (Placement(transformation(extent={{40,62},{60,82}})));
      Requirements.Verify.Requirement R_violated(text=
            "Input gives a violated requirement") "Requirement fed by the converted check signal: violated when check becomes false"
        annotation (Placement(transformation(extent={{0,20},{60,40}})));
      Requirements.Verify.Requirement R_Satisfied(text=
            "Input gives a satisfied requirement") "Requirement fed by a During check whose condition equals its check: always satisfied"
        annotation (Placement(transformation(extent={{0,-10},{60,10}})));
      Requirements.Verify.Requirement R_Undecided(text=
            "Input gives an undecided requirement") "Requirement fed by a constant Undecided property"
        annotation (Placement(transformation(extent={{0,-40},{60,-20}})));

      Requirements.LogicalBlocks.BooleanToProperty BtoP1 "Converts check to a property (false is Violated, true is Satisfied)"
        annotation (Placement(transformation(extent={{-40,20},{-20,40}})));
      Requirements.ChecksInFixedWindow.During during1(check=check.y) "While check is true, check must be true: never violated"
        annotation (Placement(transformation(extent={{-52,-10},{-12,10}})));
    equation

      connect(propertyConstant.y, R_Undecided.property) annotation (Line(
          points={{-59,-30},{-2,-30}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(check.y, BtoP1.u) annotation (Line(
          points={{-67,30},{-37,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(BtoP1.y, R_violated.property) annotation (Line(
          points={{-24,30},{-2,30}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(R_Satisfied.property, during1.y)
        annotation (Line(points={{-2,0},{-6,0},{-11,0}}, color={255,0,128}));
      connect(check.y, during1.condition) annotation (Line(points={{-67,30},{-60,30},{-60,0},{-54,0}}, color={255,0,255}));
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Using the <a href=\"modelica://Requirements.Verify.Requirement\">Requirement</a> block as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/Verify/Requirement1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/Verify/Requirement2.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
and gives the following output to the output window:
</p>

<blockquote>
<pre>
Requirements violated (1 of 3):
    (R_violated at 1.5 s): Input gives a violated requirement

Requirements untested (1 of 3):
    (R_Undecided): Input gives an undecided requirement

Requirements satisfied (1 of 3):
    (R_Satisfied): Input gives a satisfied requirement
</pre>
</blockquote>
</html>"),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
                {100,100}})));
    end Requirement;
    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.Verify\">Verify</a>, which turn the Property output of a check into a
reported requirement. <a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">Requirement</a> feeds three
<a href=\"modelica://Requirements.Verify.Requirement\">Requirement</a> blocks with a violated, a satisfied and an undecided property and
shows the summary that the inner <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> block prints at the end of
the simulation. Further uses of Verify blocks, including the violation statistics, are found in the packages
ChecksInFixedWindow and ViolationStatistics of this package.
</p>
</html>"));
  end Verify;

  package TimeLocators "Library of examples using TimeLocators blocks"
      extends Modelica.Icons.ExamplesPackage;

    model Every
      "Example for Every (output is true, during every interval for a defined duration)"
       extends Modelica.Icons.Example;

      Requirements.TimeLocators.Every every(interval=2, duration=0.5) "True for 0.5 s at the start of every 2 s interval"
        annotation (Placement(transformation(extent={{-80,40},{-40,60}})));
      annotation (experiment(StopTime=11),Documentation(info="<html>
<p>
Using time locator block <a href=\"modelica://Requirements.TimeLocators.Every\">Every</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Every1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Every2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The block <code>every</code> is parameterized with <code>interval</code> = 2 s and <code>duration</code> = 0.5 s, so its
Boolean output is true for the first 0.5 s of every 2 s interval: on [0, 0.5), [2, 2.5), [4, 4.5) s and so on up to the
stop time of 11 s. The block has no input; such a time locator is typically connected to the <code>condition</code>
input of a check block, so that a requirement is only evaluated in these periodically recurring time windows.
</p>
</html>
"),     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics));
    end Every;

    model Until
      "Example for Until (output is true, until first rising edge of input)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanPulse pulse1(period=2) "Boolean pulse with period 2 s, first rising edge at 0 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanPulse pulse2(period=2, startTime=3) "Boolean pulse with period 2 s, first rising edge at 3 s"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));

      Requirements.TimeLocators.Until until1(u=pulse1.y) "True until the first rising edge of pulse1"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.TimeLocators.Until until2(u=pulse2.y) "True until the first rising edge of pulse2"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      annotation (experiment(StopTime=8), Documentation(info="<html>
<p>
Using time locator block <a href=\"modelica://Requirements.TimeLocators.Until\">Until</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Until1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/Until2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Two <a href=\"modelica://Requirements.TimeLocators.Until\">Until</a> blocks receive Boolean pulses with a period of 2 s
through their input <code>u</code>: <code>pulse1</code> rises first at 0 s, <code>pulse2</code> at 3 s. The output of
<code>until1</code> and <code>until2</code> is true from the start of the simulation until the first rising edge of the
respective input and false afterwards, whatever the input does later. Since <code>pulse1</code> rises at the start time,
<code>until1</code> shows how the block treats an edge at the initial time.
</p>
</html>
"),     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics));
    end Until;

    model After
      "Example for After (output is true, after first rising edge of input)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanPulse pulse1(period=2) "Boolean pulse with period 2 s, first rising edge at 0 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanPulse pulse2(period=2, startTime=3) "Boolean pulse with period 2 s, first rising edge at 3 s"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));

      Requirements.TimeLocators.After after1(u=pulse1.y) "True from the first rising edge of pulse1 on"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.TimeLocators.After after2(u=pulse2.y) "True from the first rising edge of pulse2 on"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      annotation (experiment(StopTime=8), Documentation(info="<html>
<p>
Using time locator block <a href=\"modelica://Requirements.TimeLocators.After\">After</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/After1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/After2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Two <a href=\"modelica://Requirements.TimeLocators.After\">After</a> blocks receive Boolean pulses with a period of 2 s
through their input <code>u</code>: <code>pulse1</code> rises first at 0 s, <code>pulse2</code> at 3 s. The output of
<code>after1</code> and <code>after2</code> is false until the first rising edge of the respective input and true from
then on, so <code>after2</code> switches to true at 3 s. Later edges of the input have no effect. Since
<code>pulse1</code> rises at the start time, <code>after1</code> shows how the block treats an edge at the initial time.
</p>
</html>
"),     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics));
    end After;

    model AfterFor
      "Example for AfterFor (output is true, after rising edge of input for defined duration)"
       extends Modelica.Icons.Example;

      Requirements.TimeLocators.AfterFor afterFor(duration=1, u=timeTable.y) "True for 1 s after every rising edge of timeTable"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Modelica.Blocks.Sources.BooleanTable timeTable(table={1,3,5,5.2,9,9.2,9.5,9.7},
          startValue=false) "Boolean signal with rising edges at 1, 5, 9 and 9.5 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      annotation (experiment(StopTime=12),Documentation(info="<html>
<p>
Using time locator block <a href=\"modelica://Requirements.TimeLocators.AfterFor\">AfterFor</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterFor1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterFor2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The input <code>u</code> of <code>afterFor</code> is the Boolean table <code>timeTable</code>, which is true on
[1, 3), [5, 5.2), [9, 9.2) and [9.5, 9.7) s, i.e. it has rising edges at 1, 5, 9 and 9.5 s. With <code>duration</code>
= 1 s, the output is true for 1 s after every rising edge, independently of how long the input stays true. The edges at
9 s and 9.5 s are closer together than the duration, which shows how overlapping time windows are handled.
</p>
</html>
"),     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics));
    end AfterFor;

    model AfterUntil
      "Example for AfterUntil (output is true, after rising edge of input u1 until rising edge of input u2)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanPulse pulse1(period=2) "Start signal: Boolean pulse with period 2 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanPulse pulse2(          startTime=3, period=1.5) "Stop signal: Boolean pulse with period 1.5 s, starting at 3 s"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));

      Requirements.TimeLocators.AfterUntil afterUntil1(u1=pre(pulse1.y),u2=pulse2.y) "True from a rising edge of pulse1 until the next rising edge of pulse2"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (experiment(StopTime=8), Documentation(info="<html>
<p>
Using time locator block <a href=\"modelica://Requirements.TimeLocators.AfterUntil\">AfterUntil</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterUntil1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/TimeLocators/AfterUntil2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The input <code>u1</code> of <code>afterUntil1</code> is the start signal <code>pulse1</code> (period 2 s, rising
edges at 0, 2, 4, 6 s), the input <code>u2</code> is the stop signal <code>pulse2</code> (period 1.5 s, rising edges
from 3 s on). The output becomes true at a rising edge of <code>u1</code> and false again at the next rising edge of
<code>u2</code>. Before 3 s there is no stop edge, so once the output has become true it remains true until the
first rising edge of <code>pulse2</code> at 3 s.
</p>
<p>
Both signals rise at 6 s. The block refuses rising edges at the same instant, so the model has to say which one acts last:
<code>u1 = pre(pulse1.y)</code> makes the start signal the later one, at the same instant, and the output is true from 6 s on.
</p>
</html>
"),     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics));

    end AfterUntil;
    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.TimeLocators\">TimeLocators</a>. A time locator produces a Boolean
signal that marks the time ranges in which a requirement shall be evaluated, for example every interval
(<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.Every\">Every</a>), until or after the first rising edge of a signal
(<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.Until\">Until</a>,
<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.After\">After</a>), for a duration after every rising edge
(<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.AfterFor\">AfterFor</a>) or between the rising edges of two signals
(<a href=\"modelica://Requirements.Examples.Elementary.TimeLocators.AfterUntil\">AfterUntil</a>). The output is typically connected to the
<code>condition</code> input of a check block. Each example plots the inputs and the output.
</p>
</html>"));
  end TimeLocators;

  package ChecksInFixedWindow
    "Library of examples using ChecksInFixedWindow blocks"
    model During
      "Example for During (in every true condition phase, check must be true)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,3,5,7,9,9.5,11,13},
          startValue=false) "Condition phases [1,3), [5,7), [9,9.5) and [11,13) s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={0.5,2.5,5.5,8,9.1,10.5,11.5,12}) "Signal that must be true during every condition phase"
        annotation (Placement(transformation(extent={{-80,12},{-60,32}})));
      Requirements.ChecksInFixedWindow.During during(check=check.y) "Check that check is true throughout every condition phase"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, during.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/During1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/During2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases of the Boolean table <code>condition</code> are [1, 3), [5, 7), [9, 9.5) and [11, 13) s. The
signal <code>check</code> is true on [0.5, 2.5), [5.5, 8), [9.1, 10.5) and [11.5, 12) s. Within a condition phase,
the property output <code>during.y</code> is Satisfied while check is true and Violated while it is false; every phase
contains an interval in which check is false (from 2.5 s, before 5.5 s, before 9.1 s and before 11.5 s). Outside the
condition phases the property is Undefined (not applicable).
</p>
</html>"));
    end During;

    model MinDuration
      "Example for MinDuration (in every true condition phase, check must be true for at least the defined duration)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,3,5,7,9,9.5,11,13},
          startValue=false) "Condition phases [1,3), [5,7), [9,9.5) and [11,13) s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={0.5,2.5,5.2,5.4,5.6,5.8,6.0,8,9.1,10.5,11.5,12}) "Signal whose true phases are checked against the minimum duration"
        annotation (Placement(transformation(extent={{-80,12},{-60,32}})));
      Requirements.ChecksInFixedWindow.MinDuration minDuration(durationMin=1,
                check=check.y) "In every condition phase, check must be true for at least 1 s"
              annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, minDuration.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.MinDuration\">MinDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases of the Boolean table <code>condition</code> are [1, 3), [5, 7), [9, 9.5) and [11, 13) s. The
signal <code>check</code> is true on [0.5, 2.5), [5.2, 5.4), [5.6, 5.8), [6, 8), [9.1, 10.5) and [11.5, 12) s, so the
true phases of check inside the condition phases have different lengths, some shorter and some longer than the
required <code>durationMin</code> = 1 s. The property output <code>minDuration.y</code> shows the verdict in every
condition phase; outside the condition phases it is Undefined.
</p>
</html>"));
    end MinDuration;
    extends Modelica.Icons.ExamplesPackage;

    model MaxDuration
      "Example for MaxDuration (in every true condition phase, check must be true for at most the defined duration)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,3,5,7,9,9.5,11,13},
          startValue=false) "Condition phases [1,3), [5,7), [9,9.5) and [11,13) s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={0.5,2.5,5.2,5.4,5.6,5.8,6.0,8,9.1,10.5,11.5,12}) "Signal whose true phases are checked against the maximum duration"
        annotation (Placement(transformation(extent={{-80,12},{-60,32}})));
      Requirements.ChecksInFixedWindow.MaxDuration maxDuration(durationMax=1,
                check=check.y) "In every condition phase, check may be true for at most 1 s"
              annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, maxDuration.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.MaxDuration\">MaxDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases of the Boolean table <code>condition</code> are [1, 3), [5, 7), [9, 9.5) and [11, 13) s. The
signal <code>check</code> is true on [0.5, 2.5), [5.2, 5.4), [5.6, 5.8), [6, 8), [9.1, 10.5) and [11.5, 12) s, so the
true phases of check inside the condition phases have different lengths, some shorter and some longer than the
permitted <code>durationMax</code> = 1 s. The property output <code>maxDuration.y</code> shows the verdict in every
condition phase; outside the condition phases it is Undefined.
</p>
</html>"));
    end MaxDuration;

    model BandDuration
      "Example for BandDuration (in every true condition phase, check must be true for at least a minimum duration and at most a maximum duration)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,3,5,7,9,9.5,11,13},
          startValue=false) "Condition phases [1,3), [5,7), [9,9.5) and [11,13) s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={0.5,2.5,5.2,5.4,5.6,5.8,6.0,8,9.1,10.5,11.5,12}) "Signal whose true phases are checked against the duration band"
        annotation (Placement(transformation(extent={{-80,12},{-60,32}})));
      Requirements.ChecksInFixedWindow.BandDuration bandDuration1(
        check=check.y,
        durationMin=0.9,
        durationMax=1.3) "In every condition phase, check must be true for between 0.9 s and 1.3 s"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, bandDuration1.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.BandDuration\">BandDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition and check signals are those of
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow.MinDuration\">MinDuration</a>: condition
phases [1, 3), [5, 7), [9, 9.5) and [11, 13) s, check true on [0.5, 2.5), [5.2, 5.4), [5.6, 5.8), [6, 8),
[9.1, 10.5) and [11.5, 12) s. <code>bandDuration1</code> requires check to be true for at least
<code>durationMin</code> = 0.9 s and at most <code>durationMax</code> = 1.3 s, so it combines the lower bound of
MinDuration and the upper bound of MaxDuration in one property.
</p>
</html>"));
    end BandDuration;

    model NoRising
      "Example for NoRising (in every true condition phase, no rising edge of check is allowed)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,2,3,3.5,4},
          startValue=false) "Condition phases [1,2), [3,3.5) and from 4 s on"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=true, table={0.2,0.3,0.4,
            1.1,1.2,1.3,1.4,2.2,2.5,2.8,3.4,3.6,3.8}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.ChecksInFixedWindow.NoRising noRising1(check=check.y) "No rising edge of check is allowed in a condition phase"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, noRising1.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=5),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.NoRising\">NoRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/NoRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/NoRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases are [1, 2), [3, 3.5) and from 4 s to the stop time of 5 s. The signal <code>check</code> starts
true and toggles at the table times, so it has rising edges at 0.3, 1.1, 1.3, 2.2, 2.8 and 3.6 s. Counted
within the condition phases, there are two rising edges in [1, 2) (at 1.1 and 1.3 s), none in [3, 3.5) (check rose at
2.8 s, before the phase started) and none from 4 s on, so <code>noRising1</code> is expected to be Violated only in the
first phase.
</p>
</html>"));
    end NoRising;

    model FixedRising
      "Example for FixedRising (in every true condition phase, a defined number of check rising edges must occur)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,2,3,3.5,4},
          startValue=false) "Condition phases [1,2), [3,3.5) and from 4 s on"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=true, table={0.2,0.3,0.4,
            1.1,1.2,1.3,1.4,2.2,2.5,3.1,3.15,3.2,3.25,3.3, 3.35,3.4,3.45,
            4.1,4.15,4.3,4.35,4.5,4.55,4.7,4.75,4.9,4.95}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.ChecksInFixedWindow.FixedRising fixedRising1(check=check.y, nRising=4) "Exactly 4 rising edges of check per condition phase"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.FixedRising fixedRising2(check=check.y, nRising=
            0) "Exactly 0 rising edges of check per condition phase"
        annotation (Placement(transformation(extent={{-40,10},{0,30}})));
    equation
      connect(condition.y, fixedRising1.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition.y, fixedRising2.condition) annotation (Line(
          points={{-59,50},{-50,50},{-50,20},{-42,20}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=5),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.FixedRising\">FixedRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/FixedRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/FixedRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases are [1, 2), [3, 3.5) and from 4 s to the stop time of 5 s. The signal <code>check</code> has two
rising edges in the first phase (1.1 and 1.3 s), four in the second (3.1, 3.2, 3.3 and 3.4 s) and five in the third
(4.1, 4.3, 4.5, 4.7 and 4.9 s). <code>fixedRising1</code> requires exactly <code>nRising</code> = 4 rising edges per
phase, which only the second phase has; <code>fixedRising2</code> requires exactly 0 rising edges, which none of the
phases has.
</p>
</html>"));
    end FixedRising;

    model MinRising
      "Example for MinRising (in every true condition phase, a minimum number of check rising edges must occur)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,2,3,3.5,4},
          startValue=false) "Condition phases [1,2), [3,3.5) and from 4 s on"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=true, table={0.2,0.3,0.4,
            1.1,1.2,1.3,1.4,2.2,2.5,3.1,3.15,3.2,3.25,3.3, 3.35,3.4,3.45}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.ChecksInFixedWindow.MinRising minRising1(check=check.y,
          nRisingMin=3) "At least 3 rising edges of check per condition phase"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, minRising1.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=5),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.MinRising\">MinRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MinRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases are [1, 2), [3, 3.5) and from 4 s to the stop time of 5 s. The signal <code>check</code> has two
rising edges in the first phase (1.1 and 1.3 s), four in the second (3.1, 3.2, 3.3 and 3.4 s) and none in the third.
<code>minRising1</code> requires at least <code>nRisingMin</code> = 3 rising edges per phase, so only the second phase
fulfils the requirement.
</p>
</html>"));
    end MinRising;

    model MaxRising
      "Example for MaxRising (in every true condition phase, the number of check rising edges is bounded)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,2,3,3.5,4},
          startValue=false) "Condition phases [1,2), [3,3.5) and from 4 s on"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=true, table={0.2,0.3,0.4,
            1.1,1.2,1.3,1.4,2.2,2.5,3.1,3.15,3.2,3.25,3.3, 3.35,3.4,3.45}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,12},{-60,32}})));
      Requirements.ChecksInFixedWindow.MaxRising maxRising(nRisingMax=3, check=
            check.y) "At most 3 rising edges of check per condition phase"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, maxRising.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=5),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.MaxRising\">MaxRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases are [1, 2), [3, 3.5) and from 4 s to the stop time of 5 s. The signal <code>check</code> has two
rising edges in the first phase (1.1 and 1.3 s), four in the second (3.1, 3.2, 3.3 and 3.4 s) and none in the third.
<code>maxRising</code> permits at most <code>nRisingMax</code> = 3 rising edges per phase, so the second phase violates
the requirement at its fourth edge, while the first and third phases fulfil it.
</p>
</html>"));
    end MaxRising;

    model BandRising
      "Example for BandRising (in every true condition phase, a minimum number of check rising edges must occur and the number of check rising edges is bounded)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable condition(table={1,2,3,3.5,4},
          startValue=false) "Condition phases [1,2), [3,3.5) and from 4 s on"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=true, table={0.2,0.3,0.4,
            1.1,1.2,1.3,1.4,2.2,2.5,3.1,3.15,3.2,3.25,3.3, 3.35,3.4,3.45}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,12},{-60,32}})));
      Requirements.ChecksInFixedWindow.BandRising bandRising(nRisingMax=3, check=check.y,
        nRisingMin=2) "Between 2 and 3 rising edges of check per condition phase"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(condition.y, bandRising.condition) annotation (Line(
          points={{-59,50},{-42,50}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=5),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.BandRising\">BandRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/BandRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The condition phases are [1, 2), [3, 3.5) and from 4 s to the stop time of 5 s. The signal <code>check</code> has two
rising edges in the first phase (1.1 and 1.3 s), four in the second (3.1, 3.2, 3.3 and 3.4 s) and none in the third.
<code>bandRising</code> requires between <code>nRisingMin</code> = 2 and <code>nRisingMax</code> = 3 rising edges per
phase: the first phase lies within the band, the second has too many and the third too few edges.
</p>
</html>"));
    end BandRising;

    model MaxRisingFrequency
      "Example for MaxRisingFrequency (in every true condition phase, the frequency of the check rising edges is limited)"
       extends Modelica.Icons.Example;
      constant Real pi = Modelica.Constants.pi "Circle constant";

      Modelica.Blocks.Sources.BooleanTable condition(
          startValue=false, table={1,3,5,7,9,9.5,11,13,17}) "Condition phases [1,3), [5,7), [9,9.5), [11,13) s and from 17 s on"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.SignalAnalysis.CrossingMonitoring crossing "True while expr1 is above the zero threshold: a rising edge per sine period"
        annotation (Placement(transformation(extent={{36,10},{56,30}})));
      Requirements.ChecksInFixedWindow.MaxRisingFrequency maxFrequency1(
          freqHzMax=3, check=crossing.y) "In every condition phase, the rising edges of crossing.y may occur with at most 3 Hz"
                       annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.Sources.RealExpression expr1(y=sin(2*pi*(if time < 5
             then 2 elseif time < 10 then 4 elseif time < 15 then 2 else 0)*time)) "Sine whose frequency switches between 2 Hz and 4 Hz and is zero after 15 s"
        annotation (Placement(transformation(extent={{-92,10},{16,30}})));
    equation
      connect(condition.y, maxFrequency1.condition)
        annotation (Line(points={{-59,50},{-42,50},{-42,50}},   color={255,0,255}));
      connect(expr1.y, crossing.u)
        annotation (Line(points={{18.7,20},{26,20},{34,20}},
                                                           color={0,0,127}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
                100}}),            graphics), experiment(StopTime=18, Interval=1e-4),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.MaxRisingFrequency\">MaxRisingFrequency</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRisingFrequency1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/MaxRisingFrequency2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>expr1</code> is a sine whose frequency is 2 Hz before 5 s, 4 Hz between 5 s and 10 s, 2 Hz between
10 s and 15 s and zero afterwards. <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a>
turns it into a Boolean signal with one rising edge per period. <code>maxFrequency1</code> permits a frequency of the
rising edges of at most <code>freqHzMax</code> = 3 Hz in the condition phases [1, 3), [5, 7), [9, 9.5), [11, 13) s and
from 17 s on. The output interval of 1e-4 s resolves the fast edges in the plot.
</p>
</html>"));
    end MaxRisingFrequency;

    model WhenRising
      "Example for WhenRising (return Satisfied when check is true and condition has a rising edge)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check1(startValue=true, table={1.5,
            3.3,4.2}) "Check signal, true until 1.5 s, toggling at 1.5, 3.3 and 4.2 s"
        annotation (Placement(transformation(extent={{-60,-20},{-40,0}})));
      Modelica.Blocks.Sources.BooleanTable condition1(table={1,2,3,3.5,4},
          startValue=false) "Condition signal with rising edges at 1, 3 and 4 s"
        annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
      Requirements.ChecksInFixedWindow.WhenRising whenRising1(check=check1.y) "check1 must be true at every rising edge of condition1"
        annotation (Placement(transformation(extent={{20,20},{60,40}})));
      Requirements.ChecksInFixedWindow.WhenRising whenRising2(check=check1.y) "check1 must be true at every rising edge of the negated condition"
        annotation (Placement(transformation(extent={{20,-10},{60,10}})));
      Modelica.Blocks.MathBoolean.Not condition2 "Negated condition1"
        annotation (Placement(transformation(extent={{0,-4},{8,4}})));
      Requirements.ChecksInFixedWindow.WhenRising whenRising3(check=check2.y) "The negated check must be true at every rising edge of condition1"
        annotation (Placement(transformation(extent={{20,-40},{60,-20}})));
      Modelica.Blocks.MathBoolean.Not check2 "Negated check1"
        annotation (Placement(transformation(extent={{-28,-14},{-20,-6}})));
    equation

      connect(condition1.y, whenRising1.condition) annotation (Line(
          points={{-39,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition2.u, whenRising1.condition) annotation (Line(
          points={{-1.6,0},{-10,0},{-10,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(whenRising3.condition, whenRising1.condition) annotation (Line(
          points={{18,-30},{-10,-30},{-10,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(check1.y, check2.u) annotation (Line(
          points={{-39,-10},{-29.6,-10}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition2.y, whenRising2.condition) annotation (Line(
          points={{8.8,0},{18,0}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.WhenRising\">WhenRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
<code>check1</code> is true until 1.5 s, false until 3.3 s, true until 4.2 s and false afterwards;
<code>condition1</code> has rising edges at 1, 3 and 4 s. <code>whenRising1</code> checks <code>check1</code> at the
rising edges of <code>condition1</code>, <code>whenRising2</code> checks <code>check1</code> at the rising edges of the
negated condition <code>condition2</code> (the falling edges of <code>condition1</code>), and <code>whenRising3</code>
checks the negated check <code>check2</code> at the rising edges of <code>condition1</code>. The three outputs show the
Satisfied and Violated verdicts at the edge instants.
</p>
</html>"),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
                100}}), graphics));
    end WhenRising;

    model WhenFalling
      "Example for WhenFalling (return Satisfied when check is true and condition has a falling edge)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check1(startValue=true, table={1.5,
            3.3,4.2}) "Check signal, true until 1.5 s, toggling at 1.5, 3.3 and 4.2 s"
        annotation (Placement(transformation(extent={{-60,-20},{-40,0}})));
      Modelica.Blocks.Sources.BooleanTable condition1(table={1,2,3,3.5,4},
          startValue=false) "Condition signal with falling edges at 2 and 3.5 s"
        annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
      Requirements.ChecksInFixedWindow.WhenFalling whenFalling1(check=check1.y) "check1 must be true at every falling edge of condition1"
        annotation (Placement(transformation(extent={{20,20},{60,40}})));
      Requirements.ChecksInFixedWindow.WhenFalling whenFalling2(check=check1.y) "check1 must be true at every falling edge of the negated condition"
        annotation (Placement(transformation(extent={{20,-10},{60,10}})));
      Modelica.Blocks.MathBoolean.Not condition2 "Negated condition1"
        annotation (Placement(transformation(extent={{0,-4},{8,4}})));
      Requirements.ChecksInFixedWindow.WhenFalling whenFalling3(check=check2.y) "The negated check must be true at every falling edge of condition1"
        annotation (Placement(transformation(extent={{20,-40},{60,-20}})));
      Modelica.Blocks.MathBoolean.Not check2 "Negated check1"
        annotation (Placement(transformation(extent={{-28,-14},{-20,-6}})));
    equation

      connect(condition1.y, whenFalling1.condition) annotation (Line(
          points={{-39,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition2.u, whenFalling1.condition) annotation (Line(
          points={{-1.6,0},{-10,0},{-10,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(whenFalling3.condition, whenFalling1.condition) annotation (Line(
          points={{18,-30},{-10,-30},{-10,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(check1.y, check2.u) annotation (Line(
          points={{-39,-10},{-29.6,-10}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition2.y, whenFalling2.condition) annotation (Line(
          points={{8.8,0},{18,0}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.WhenFalling\">WhenFalling</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenFalling1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenFalling2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td></tr>
</table>
<p>
<code>check1</code> is true until 1.5 s, false until 3.3 s, true until 4.2 s and false afterwards;
<code>condition1</code> has falling edges at 2 and 3.5 s. <code>whenFalling1</code> checks <code>check1</code> at the
falling edges of <code>condition1</code>, <code>whenFalling2</code> checks <code>check1</code> at the falling edges of
the negated condition <code>condition2</code> (the rising edges of <code>condition1</code>), and
<code>whenFalling3</code> checks the negated check <code>check2</code> at the falling edges of <code>condition1</code>.
The three outputs show the Satisfied and Violated verdicts at the edge instants.
</p>
</html>"),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
                100}}), graphics));
    end WhenFalling;

    model WhenChanging
      "Example for WhenChanging (return Satisfied when check is true and condition has a changing edge)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check1(startValue=true, table={1.5,
            3.3,4.2}) "Check signal, true until 1.5 s, toggling at 1.5, 3.3 and 4.2 s"
        annotation (Placement(transformation(extent={{-60,-20},{-40,0}})));
      Modelica.Blocks.Sources.BooleanTable condition1(table={1,2,3,3.5,4},
          startValue=false) "Condition signal changing at 1, 2, 3, 3.5 and 4 s"
        annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
      Requirements.ChecksInFixedWindow.WhenChanging whenChanging1(check=check1.y) "check1 must be true at every change of condition1"
        annotation (Placement(transformation(extent={{20,20},{60,40}})));
      Requirements.ChecksInFixedWindow.WhenChanging whenChanging2(check=check1.y) "check1 must be true at every change of the negated condition"
        annotation (Placement(transformation(extent={{20,-10},{60,10}})));
      Modelica.Blocks.MathBoolean.Not condition2 "Negated condition1"
        annotation (Placement(transformation(extent={{0,-4},{8,4}})));
      Requirements.ChecksInFixedWindow.WhenChanging whenChanging3(check=check2.y) "The negated check must be true at every change of condition1"
        annotation (Placement(transformation(extent={{20,-40},{60,-20}})));
      Modelica.Blocks.MathBoolean.Not check2 "Negated check1"
        annotation (Placement(transformation(extent={{-28,-14},{-20,-6}})));
    equation

      connect(condition1.y, whenChanging1.condition) annotation (Line(
          points={{-39,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition2.u, whenChanging1.condition) annotation (Line(
          points={{-1.6,0},{-10,0},{-10,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(whenChanging3.condition, whenChanging1.condition) annotation (Line(
          points={{18,-30},{-10,-30},{-10,30},{18,30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(check1.y, check2.u) annotation (Line(
          points={{-39,-10},{-29.6,-10}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(condition2.y, whenChanging2.condition) annotation (Line(
          points={{8.8,0},{18,0}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.WhenChanging\">WhenChanging</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenChanging1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WhenChanging2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
<code>check1</code> is true until 1.5 s, false until 3.3 s, true until 4.2 s and false afterwards;
<code>condition1</code> changes at 1, 2, 3, 3.5 and 4 s. <code>whenChanging1</code> checks <code>check1</code> at every
change of <code>condition1</code>, <code>whenChanging2</code> at every change of the negated condition
<code>condition2</code> (the same instants), and <code>whenChanging3</code> checks the negated check
<code>check2</code> at every change of <code>condition1</code>. The three outputs show the Satisfied and Violated
verdicts at the change instants.
</p>
</html>"),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
                100}}), graphics));
    end WhenChanging;

    model WithinDomain
      "Example for WithinDomain (in every true condition phase, point input must be within domain defined by polygon)"
       import Requirements;
       extends Modelica.Icons.Example;

      Requirements.ChecksInFixedWindow.WithinDomain withinDomain(polygon=[
            0.200003,1; 0.262864,1.06863; 0.31059,1.13545; 0.328082,1.18709;
            0.339319,1.2227; 0.366828,1.2975; 0.394388,1.35717; 0.413196,
            1.39279; 0.434519,1.4311; 0.45963,1.46851; 0.473459,1.48366;
            0.497347,1.50951; 0.518703,1.53802; 0.542597,1.56209; 0.556408,
            1.58258; 0.574017,1.59952; 0.596673,1.61646; 0.621856,1.63252;
            0.647041,1.64769; 0.673492,1.66197; 0.698669,1.67981; 0.723857,
            1.69409; 0.749043,1.70926; 0.772973,1.72265; 0.796897,1.73782;
            0.827112,1.75834; 0.859848,1.77975; 0.883775,1.79403; 0.901416,
            1.80118; 1.79731,1.80267; 1.79787,1.25984; 1.74873,1.2384; 1.70086,
            1.21608; 1.65676,1.19554; 1.6114,1.17499; 1.56474,1.16691; 1.53575,
            1.15796; 1.48661,1.1383; 1.44375,1.12488; 1.38575,1.11143; 1.31012,
            1.08728; 1.24708,1.07294; 1.19289,1.05238; 1.15004,1.0354; 1.11854,
            1.022; 1.09965,1.01129; 1.08581,1.00059; 0.200006,0.99911; 0.200003,
            1]) "The point (x, y) must stay inside the polygon while the condition is true" annotation (Placement(transformation(extent={{-20,0},{20,40}})));

      Modelica.Blocks.Sources.CombiTimeTable table(table=[0,0.26,1; 0.023,
            0.262864,1.02; 0.046,0.31059,1.02; 0.069,0.328082,1.03; 0.092,
            0.339319,1.05; 0.115,0.366828,1.07; 0.138,0.394388,1.1; 0.161,
            0.413196,1.11; 0.184,0.434519,1.12; 0.207,0.45963,1.13; 0.23,
            0.473459,1.14; 0.253,0.497347,1.15; 0.276,0.518703,1.16; 0.299,
            0.542597,1.17; 0.322,0.556408,1.18; 0.345,0.574017,1.19; 0.368,
            0.596673,1.2; 0.391,0.621856,1.21; 0.414,0.647041,1.22; 0.437,
            0.673492,1.23; 0.46,0.698669,1.24; 0.483,0.723857,1.25; 0.506,
            0.749043,1.26; 0.529,0.772973,1.27; 0.552,0.796897,1.25; 0.575,
            0.827112,1.22; 0.598,0.859848,1.19; 0.621,0.883775,1.18; 0.644,
            0.901416,1.19; 0.667,1.08581,1.18; 0.69,1.09965,1.17; 0.713,1.11854,
            1.16; 0.736,1.15004,1.15; 0.759,1.19289,1.14; 0.782,1.24708,1.13;
            0.805,1.31012,1.12; 0.828,1.38575,1.11; 0.851,1.44375,1.1; 0.874,
            1.48661,1.09; 0.897,1.53575,1.08; 0.92,1.56474,1.07; 0.943,1.6114,
            1.06; 0.966,1.65676,1.05; 0.989,1.70086,1.04; 1.012,1.74873,1.03;
            1.035,1.79787,1.02; 1.058,1.79731,1.01]) "Trajectory of the point: columns 2 and 3 are x and y over time"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));

      Requirements.Sources.BooleanConstant const1 "Condition, always true"
        annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
    equation
      connect(table.y, withinDomain.point) annotation (Line(points={{-59,10},{-42,
              10},{-22,10}}, color={0,0,127}));
      connect(withinDomain.condition, const1.y) annotation (Line(points={{-22,20},{-29,20}}, color={255,0,255}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics={
            Text(
              extent={{-190,120},{210,160}},
              lineColor={175,175,175},
              textString="%name")}),          experiment(StopTime=1.2),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinDomain\">WithinDomain</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain1a.png\">
</blockquote></p>

<p>
displays the polygon and the point in the icon of the block. If the point is within the polygon,
the point is displayed in green and the polygon area in grey (the grey point on the polygon
marks the polygon point that is closest to the point).
If the point is outside of the polygon, it is displayed in red and the polygon area
in light red:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain1b.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow/WithinDomain2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Note, that the point is outside of the domain defined by the polygon if distance &lt; 0.
</p>
</html>"));
    end WithinDomain;

    model WithinBand
      "Example for WithinBand (a sine and three constants against a band, always, never and sometimes active)"
      extends Modelica.Icons.Example;
      Modelica.Blocks.Sources.Sine sin(f=1) "u = sin(2 pi t / 1 s)"
        annotation (Placement(transformation(extent={{-100,70},{-80,90}})));
      Modelica.Blocks.Sources.Constant zer(k=0) "u = 0, inside the band"
        annotation (Placement(transformation(extent={{-100,-30},{-80,-10}})));
      Modelica.Blocks.Sources.Constant zer1(k=0.5) "u = 0.5, on the upper limit"
        annotation (Placement(transformation(extent={{-100,-60},{-80,-40}})));
      Modelica.Blocks.Sources.Constant zer2(k=-0.5) "u = -0.5, on the lower limit"
        annotation (Placement(transformation(extent={{-100,-90},{-80,-70}})));
      Requirements.Sources.BooleanConstant on(c=true) "Always active"
        annotation (Placement(transformation(extent={{-100,40},{-80,60}})));
      Requirements.Sources.BooleanConstant off(c=false) "Never active"
        annotation (Placement(transformation(extent={{-100,10},{-80,30}})));
      Modelica.Blocks.Sources.BooleanPulse booPul(width=50, period=0.25) "Active in the first half of every 0.25 s"
        annotation (Placement(transformation(extent={{-100,-110},{-80,-90}})));
      Requirements.ChecksInFixedWindow.WithinBand witBan(u_max=0.5, u_min=-0.5) "Always active: violated"
        annotation (Placement(transformation(extent={{-40,80},{0,100}})));
      Requirements.ChecksInFixedWindow.WithinBand witBan1(u_max=0.5, u_min=-0.5) "Never active: Undefined, untested"
        annotation (Placement(transformation(extent={{-40,50},{0,70}})));
      Requirements.ChecksInFixedWindow.WithinBand witBan2(u_max=0.5, u_min=-0.5) "Sometimes active: violated"
        annotation (Placement(transformation(extent={{-40,20},{0,40}})));
      Requirements.ChecksInFixedWindow.WithinBand con1(u_max=0.5, u_min=-0.5) "Constant inside the band: satisfied"
        annotation (Placement(transformation(extent={{-40,-30},{0,-10}})));
      Requirements.ChecksInFixedWindow.WithinBand con2(u_max=0.5, u_min=-0.5) "Constant on the upper limit: satisfied, margin 0"
        annotation (Placement(transformation(extent={{-40,-60},{0,-40}})));
      Requirements.ChecksInFixedWindow.WithinBand con3(u_max=0.5, u_min=-0.5) "Constant on the lower limit: satisfied, margin 0"
        annotation (Placement(transformation(extent={{-40,-90},{0,-70}})));
      Requirements.Verify.Requirement reqWitBan(text="Test whether signal is within band", computeStatistics=true, useMargin=true) "Requirement on witBan, with statistics and margin"
        annotation (Placement(transformation(extent={{30,80},{90,100}})));
      Requirements.Verify.Requirement reqWitBan1(text="Test whether signal is within band", computeStatistics=true, useMargin=true) "Requirement on witBan1, with statistics and margin"
        annotation (Placement(transformation(extent={{30,50},{90,70}})));
      Requirements.Verify.Requirement reqWitBan2(text="Test whether signal is within band", computeStatistics=true, useMargin=true) "Requirement on witBan2, with statistics and margin"
        annotation (Placement(transformation(extent={{30,20},{90,40}})));
      Requirements.Verify.Requirement reqCon1(text="Test whether signal is within band", computeStatistics=true, useMargin=true) "Requirement on con1, with statistics and margin"
        annotation (Placement(transformation(extent={{30,-30},{90,-10}})));
      Requirements.Verify.Requirement reqCon2(text="Test whether signal is within band", computeStatistics=true, useMargin=true) "Requirement on con2, with statistics and margin"
        annotation (Placement(transformation(extent={{30,-60},{90,-40}})));
      Requirements.Verify.Requirement reqCon3(text="Test whether signal is within band", computeStatistics=true, useMargin=true) "Requirement on con3, with statistics and margin"
        annotation (Placement(transformation(extent={{30,-90},{90,-70}})));
      inner Requirements.Verify.PrintViolations printViolations(useEvaluationTime=true, evaluationTime=1) "Prints the requirement summary at 1 s"
        annotation (Placement(transformation(extent={{30,-130},{90,-110}})));
    equation
      connect(sin.y, witBan.u) annotation (Line(points={{-79,80},{-60,80},{-60,96},{-42,96}}, color={0,0,127}));
      connect(sin.y, witBan1.u) annotation (Line(points={{-79,80},{-60,80},{-60,66},{-42,66}}, color={0,0,127}));
      connect(sin.y, witBan2.u) annotation (Line(points={{-79,80},{-60,80},{-60,36},{-42,36}}, color={0,0,127}));
      connect(zer.y, con1.u) annotation (Line(points={{-79,-20},{-60,-20},{-60,-14},{-42,-14}}, color={0,0,127}));
      connect(zer1.y, con2.u) annotation (Line(points={{-79,-50},{-60,-50},{-60,-44},{-42,-44}}, color={0,0,127}));
      connect(zer2.y, con3.u) annotation (Line(points={{-79,-80},{-60,-80},{-60,-74},{-42,-74}}, color={0,0,127}));
      connect(on.y, witBan.condition) annotation (Line(points={{-79,50},{-66,50},{-66,90},{-42,90}}, color={255,0,255}));
      connect(off.y, witBan1.condition) annotation (Line(points={{-79,20},{-70,20},{-70,60},{-42,60}}, color={255,0,255}));
      connect(booPul.y, witBan2.condition) annotation (Line(points={{-79,-100},{-50,-100},{-50,30},{-42,30}}, color={255,0,255}));
      connect(on.y, con1.condition) annotation (Line(points={{-79,50},{-66,50},{-66,-20},{-42,-20}}, color={255,0,255}));
      connect(on.y, con2.condition) annotation (Line(points={{-79,50},{-66,50},{-66,-50},{-42,-50}}, color={255,0,255}));
      connect(on.y, con3.condition) annotation (Line(points={{-79,50},{-66,50},{-66,-80},{-42,-80}}, color={255,0,255}));
      connect(witBan.y, reqWitBan.property) annotation (Line(points={{1,90},{26,90}}, color={0,0,255}));
      connect(witBan.margin, reqWitBan.margin) annotation (Line(points={{1,81},{26,81},{26,83}}, color={0,127,0}));
      connect(witBan1.y, reqWitBan1.property) annotation (Line(points={{1,60},{26,60}}, color={0,0,255}));
      connect(witBan1.margin, reqWitBan1.margin) annotation (Line(points={{1,51},{26,51},{26,53}}, color={0,127,0}));
      connect(witBan2.y, reqWitBan2.property) annotation (Line(points={{1,30},{26,30}}, color={0,0,255}));
      connect(witBan2.margin, reqWitBan2.margin) annotation (Line(points={{1,21},{26,21},{26,23}}, color={0,127,0}));
      connect(con1.y, reqCon1.property) annotation (Line(points={{1,-20},{26,-20}}, color={0,0,255}));
      connect(con1.margin, reqCon1.margin) annotation (Line(points={{1,-29},{26,-29},{26,-27}}, color={0,127,0}));
      connect(con2.y, reqCon2.property) annotation (Line(points={{1,-50},{26,-50}}, color={0,0,255}));
      connect(con2.margin, reqCon2.margin) annotation (Line(points={{1,-59},{26,-59},{26,-57}}, color={0,127,0}));
      connect(con3.y, reqCon3.property) annotation (Line(points={{1,-80},{26,-80}}, color={0,0,255}));
      connect(con3.margin, reqCon3.margin) annotation (Line(points={{1,-89},{26,-89},{26,-87}}, color={0,127,0}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-120,-140},{120,120}})),
        experiment(StopTime=1, Tolerance=1e-06),
        Documentation(info="<html>
<p>
Check block <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a> with the band
[&minus;0.5, 0.5], each check feeding a <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a>
with violation statistics and margin:
</p>
<ul>
<li> <code>witBan</code>, <code>witBan1</code> and <code>witBan2</code> check sin(2&pi;t) with the condition always true,
     always false and true in the first half of every 0.25 s. The first is violated; the second is Undefined
     throughout, so its requirement is <em>untested</em>; the third is violated in the active windows that the sine
     spends outside the band.</li>
<li> <code>con1</code>, <code>con2</code> and <code>con3</code> check the constants 0, 0.5 and &minus;0.5, always active:
     all three are satisfied (both limits are part of the band), the last two with margin 0.</li>
</ul>
<p>
This is the validation model <code>Buildings_Requirements.Validation.WithinBand</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, LBNL), ported with the block in version 0.13.0. The verdicts are the original's, except that an
inactive check is Undefined (4) where the original reported Undecided (2).
Copyright (c) 1998-2024 The Regents of the University of California, through Lawrence Berkeley National Laboratory,
and contributors; see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"));
    end WithinBand;

    model GreaterEqual
      "Example for GreaterEqual (a sine and a constant compared, always, never and sometimes active)"
      extends Modelica.Icons.Example;
      Modelica.Blocks.Sources.Sine sin(f=1) "sin(2 pi t / 1 s)"
        annotation (Placement(transformation(extent={{-100,70},{-80,90}})));
      Modelica.Blocks.Sources.Constant con(k=0) "Outputs zero"
        annotation (Placement(transformation(extent={{-100,-40},{-80,-20}})));
      Requirements.Sources.BooleanConstant on(c=true) "Always active"
        annotation (Placement(transformation(extent={{-100,40},{-80,60}})));
      Requirements.Sources.BooleanConstant off(c=false) "Never active"
        annotation (Placement(transformation(extent={{-100,10},{-80,30}})));
      Modelica.Blocks.Sources.BooleanPulse booPul(width=50, period=0.25) "Active in the first half of every 0.25 s"
        annotation (Placement(transformation(extent={{-100,-80},{-80,-60}})));
      Requirements.ChecksInFixedWindow.GreaterEqual greAct "sin >= 0, always active: violated"
        annotation (Placement(transformation(extent={{-40,80},{0,100}})));
      Requirements.ChecksInFixedWindow.GreaterEqual greAct1 "sin >= 0, never active: Undefined, untested"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.GreaterEqual greAct2 "sin >= 0, sometimes active: violated"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      Requirements.ChecksInFixedWindow.GreaterEqual greAct3 "0 >= 0, sometimes active: satisfied, margin 0"
        annotation (Placement(transformation(extent={{-40,-40},{0,-20}})));
      Requirements.Verify.Requirement reqGreAct(text="sin >= 0", computeStatistics=true, useMargin=true) "Requirement on greAct, with statistics and margin"
        annotation (Placement(transformation(extent={{30,80},{90,100}})));
      Requirements.Verify.Requirement reqGreAct1(text="sin >= 0 (never active)", computeStatistics=true, useMargin=true) "Requirement on greAct1, with statistics and margin"
        annotation (Placement(transformation(extent={{30,40},{90,60}})));
      Requirements.Verify.Requirement reqGreAct2(text="sin >= 0 (sometimes active)", computeStatistics=true, useMargin=true) "Requirement on greAct2, with statistics and margin"
        annotation (Placement(transformation(extent={{30,0},{90,20}})));
      Requirements.Verify.Requirement reqGreAct3(text="0 >= 0 (sometimes active)", computeStatistics=true, useMargin=true) "Requirement on greAct3, with statistics and margin"
        annotation (Placement(transformation(extent={{30,-40},{90,-20}})));
      inner Requirements.Verify.PrintViolations printViolations(useEvaluationTime=true, evaluationTime=1) "Prints the requirement summary at 1 s"
        annotation (Placement(transformation(extent={{30,-90},{90,-70}})));
    equation
      connect(sin.y, greAct.u_max) annotation (Line(points={{-79,80},{-60,80},{-60,96},{-42,96}}, color={0,0,127}));
      connect(sin.y, greAct1.u_max) annotation (Line(points={{-79,80},{-60,80},{-60,56},{-42,56}}, color={0,0,127}));
      connect(sin.y, greAct2.u_max) annotation (Line(points={{-79,80},{-60,80},{-60,16},{-42,16}}, color={0,0,127}));
      connect(con.y, greAct.u_min) annotation (Line(points={{-79,-30},{-56,-30},{-56,84},{-42,84}}, color={0,0,127}));
      connect(con.y, greAct1.u_min) annotation (Line(points={{-79,-30},{-56,-30},{-56,44},{-42,44}}, color={0,0,127}));
      connect(con.y, greAct2.u_min) annotation (Line(points={{-79,-30},{-56,-30},{-56,4},{-42,4}}, color={0,0,127}));
      connect(con.y, greAct3.u_max) annotation (Line(points={{-79,-30},{-56,-30},{-56,-24},{-42,-24}}, color={0,0,127}));
      connect(con.y, greAct3.u_min) annotation (Line(points={{-79,-30},{-56,-30},{-56,-36},{-42,-36}}, color={0,0,127}));
      connect(on.y, greAct.condition) annotation (Line(points={{-79,50},{-66,50},{-66,90},{-42,90}}, color={255,0,255}));
      connect(off.y, greAct1.condition) annotation (Line(points={{-79,20},{-70,20},{-70,50},{-42,50}}, color={255,0,255}));
      connect(booPul.y, greAct2.condition) annotation (Line(points={{-79,-70},{-50,-70},{-50,10},{-42,10}}, color={255,0,255}));
      connect(booPul.y, greAct3.condition) annotation (Line(points={{-79,-70},{-50,-70},{-50,-30},{-42,-30}}, color={255,0,255}));
      connect(greAct.y, reqGreAct.property) annotation (Line(points={{1,90},{26,90}}, color={0,0,255}));
      connect(greAct.margin, reqGreAct.margin) annotation (Line(points={{1,81},{26,81},{26,83}}, color={0,127,0}));
      connect(greAct1.y, reqGreAct1.property) annotation (Line(points={{1,50},{26,50}}, color={0,0,255}));
      connect(greAct1.margin, reqGreAct1.margin) annotation (Line(points={{1,41},{26,41},{26,43}}, color={0,127,0}));
      connect(greAct2.y, reqGreAct2.property) annotation (Line(points={{1,10},{26,10}}, color={0,0,255}));
      connect(greAct2.margin, reqGreAct2.margin) annotation (Line(points={{1,1},{26,1},{26,3}}, color={0,127,0}));
      connect(greAct3.y, reqGreAct3.property) annotation (Line(points={{1,-30},{26,-30}}, color={0,0,255}));
      connect(greAct3.margin, reqGreAct3.margin) annotation (Line(points={{1,-39},{26,-39},{26,-37}}, color={0,127,0}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-120,-100},{120,120}})),
        experiment(StopTime=1, Tolerance=1e-06),
        Documentation(info="<html>
<p>
Check block <a href=\"modelica://Requirements.ChecksInFixedWindow.GreaterEqual\">GreaterEqual</a>, each check feeding a
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> with violation statistics and margin:
</p>
<ul>
<li> <code>greAct</code>, <code>greAct1</code> and <code>greAct2</code> require sin(2&pi;t) &ge; 0 with the condition always
     true, always false and true in the first half of every 0.25 s: violated, Undefined throughout (untested), and
     violated in the active window [0.5, 0.625) s where the sine is negative.</li>
<li> <code>greAct3</code> requires 0 &ge; 0 in the same windows: satisfied, with margin 0.</li>
</ul>
<p>
This is the validation model <code>Buildings_Requirements.Validation.GreaterEqual</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, LBNL), ported with the block in version 0.13.0. The verdicts are the original's, except that an
inactive check is Undefined (4) where the original reported Undecided (2).
Copyright (c) 1998-2024 The Regents of the University of California, through Lawrence Berkeley National Laboratory,
and contributors; see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"));
    end GreaterEqual;

    model StableSignal
      "Example for StableSignal (a slow and a fast sine, always and sometimes active)"
      extends Modelica.Icons.Example;
      Modelica.Blocks.Sources.Sine sin(amplitude=0.5, f=0.1/120, offset=0.5) "Slow: a period of 1200 s"
        annotation (Placement(transformation(extent={{-100,70},{-80,90}})));
      Modelica.Blocks.Sources.Sine sin1(amplitude=0.5, f=1/120, offset=0.5) "Fast: a period of 120 s"
        annotation (Placement(transformation(extent={{-100,-30},{-80,-10}})));
      Requirements.Sources.BooleanConstant on(c=true) "Always active"
        annotation (Placement(transformation(extent={{-100,40},{-80,60}})));
      Modelica.Blocks.Sources.BooleanPulse booPul(width=50, period=600) "Active in the first half of every 600 s"
        annotation (Placement(transformation(extent={{-100,10},{-80,30}})));
      Modelica.Blocks.Sources.BooleanPulse booPul1(width=50, period=1200) "Active in the first half of every 1200 s"
        annotation (Placement(transformation(extent={{-100,-70},{-80,-50}})));
      Requirements.ChecksInFixedWindow.StableSignal staSigOn(window=120, Td=1) "Slow sine, always active: satisfied"
        annotation (Placement(transformation(extent={{-40,80},{0,100}})));
      Requirements.ChecksInFixedWindow.StableSignal staSigPul(window=120, Td=1) "Slow sine, sometimes active: satisfied"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.StableSignal staSigOn1(Td=1) "Fast sine, always active: violated"
        annotation (Placement(transformation(extent={{-40,-10},{0,10}})));
      Requirements.ChecksInFixedWindow.StableSignal staSigPul1(Td=1) "Fast sine, sometimes active: violated"
        annotation (Placement(transformation(extent={{-40,-50},{0,-30}})));
      Requirements.Verify.Requirement reqStaSigOn(method=Requirements.Types.WorstMarginMethod.Ratchet, text="Slow sine is stable", computeStatistics=true, useMargin=true) "Requirement on staSigOn, ratchet worst margin"
        annotation (Placement(transformation(extent={{30,80},{90,100}})));
      Requirements.Verify.Requirement reqStaSigPul(method=Requirements.Types.WorstMarginMethod.Ratchet, text="Slow sine is stable while active", computeStatistics=true, useMargin=true) "Requirement on staSigPul, ratchet worst margin"
        annotation (Placement(transformation(extent={{30,40},{90,60}})));
      Requirements.Verify.Requirement reqStaSigOn1(method=Requirements.Types.WorstMarginMethod.Ratchet, text="Fast sine is stable", computeStatistics=true, useMargin=true) "Requirement on staSigOn1, ratchet worst margin"
        annotation (Placement(transformation(extent={{30,-10},{90,10}})));
      Requirements.Verify.Requirement reqStaSigPul1(method=Requirements.Types.WorstMarginMethod.Ratchet, text="Fast sine is stable while active", computeStatistics=true, useMargin=true) "Requirement on staSigPul1, ratchet worst margin"
        annotation (Placement(transformation(extent={{30,-50},{90,-30}})));
      inner Requirements.Verify.PrintViolations printViolations(useEvaluationTime=true, evaluationTime=3600) "Prints the requirement summary at 3600 s"
        annotation (Placement(transformation(extent={{30,-90},{90,-70}})));
    equation
      connect(sin.y, staSigOn.u) annotation (Line(points={{-79,80},{-60,80},{-60,96},{-42,96}}, color={0,0,127}));
      connect(sin.y, staSigPul.u) annotation (Line(points={{-79,80},{-60,80},{-60,56},{-42,56}}, color={0,0,127}));
      connect(sin1.y, staSigOn1.u) annotation (Line(points={{-79,-20},{-60,-20},{-60,6},{-42,6}}, color={0,0,127}));
      connect(sin1.y, staSigPul1.u) annotation (Line(points={{-79,-20},{-60,-20},{-60,-34},{-42,-34}}, color={0,0,127}));
      connect(on.y, staSigOn.condition) annotation (Line(points={{-79,50},{-66,50},{-66,90},{-42,90}}, color={255,0,255}));
      connect(booPul.y, staSigPul.condition) annotation (Line(points={{-79,20},{-56,20},{-56,50},{-42,50}}, color={255,0,255}));
      connect(on.y, staSigOn1.condition) annotation (Line(points={{-79,50},{-66,50},{-66,0},{-42,0}}, color={255,0,255}));
      connect(booPul1.y, staSigPul1.condition) annotation (Line(points={{-79,-60},{-50,-60},{-50,-40},{-42,-40}}, color={255,0,255}));
      connect(staSigOn.y, reqStaSigOn.property) annotation (Line(points={{1,90},{26,90}}, color={0,0,255}));
      connect(staSigOn.margin, reqStaSigOn.margin) annotation (Line(points={{1,81},{26,81},{26,83}}, color={0,127,0}));
      connect(staSigPul.y, reqStaSigPul.property) annotation (Line(points={{1,50},{26,50}}, color={0,0,255}));
      connect(staSigPul.margin, reqStaSigPul.margin) annotation (Line(points={{1,41},{26,41},{26,43}}, color={0,127,0}));
      connect(staSigOn1.y, reqStaSigOn1.property) annotation (Line(points={{1,0},{26,0}}, color={0,0,255}));
      connect(staSigOn1.margin, reqStaSigOn1.margin) annotation (Line(points={{1,-9},{26,-9},{26,-7}}, color={0,127,0}));
      connect(staSigPul1.y, reqStaSigPul1.property) annotation (Line(points={{1,-40},{26,-40}}, color={0,0,255}));
      connect(staSigPul1.margin, reqStaSigPul1.margin) annotation (Line(points={{1,-49},{26,-49},{26,-47}}, color={0,127,0}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-120,-100},{120,120}})),
        experiment(StopTime=3600, Tolerance=1e-06),
        Documentation(info="<html>
<p>
Check block <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a> with the default limit of
0.01 s<sup>-1</sup> on the moving average of |du/dt|, each check feeding a
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> with violation statistics and margin:
</p>
<ul>
<li> <code>staSigOn</code> and <code>staSigPul</code> check a slow sine, 0.5 + 0.5 sin(2&pi;t/1200 s), over a 120 s window,
     always active and active in the first half of every 600 s. Its average speed is at most
     0.5&middot;2&pi;/1200 s = 0.0026 s<sup>-1</sup>: satisfied, after an Undecided first window of each phase.</li>
<li> <code>staSigOn1</code> and <code>staSigPul1</code> check a fast sine, 0.5 + 0.5 sin(2&pi;t/120 s), over the default
     360 s window, always active and active in the first half of every 1200 s. Its average speed is
     (2/&pi;)&middot;0.5&middot;2&pi;/120 s = 0.0167 s<sup>-1</sup>: violated once the first window is complete.</li>
</ul>
<p>
Every check sets <code>Td = 1 s</code>, the derivative filter's time constant (the default is 0.1 s since version 0.18.0):
the rule of the block's <em>Choosing Td</em> -- at most a hundredth of the window and a tenth of the fastest movement --
gives about 1 s for windows of 120 s and 360 s and sines of 120 s and 1200 s. A smaller Td measures nothing more here
and costs accuracy over the hour: at 100 times the rtol, the fast sine's final average moves by 0.26 % with Td = 0.1 s
and by 0.01 % with Td = 1 s (Modelon Impact, 2026-11-19).
</p>
<p>
This is the validation model <code>Buildings_Requirements.Validation.StableContinuousSignal</code> of
<a href=\"https://github.com/lbl-srg/modelica-buildings-requirements\">modelica-buildings-requirements</a>
(M. Wetter, LBNL), ported with the block in version 0.13.0. The verdicts are the original's, except that an
inactive check is Undefined (4) where the original reported Undecided (2), and the original's hysteresis of
upperLimit/20 is not set (default h = 0); neither signal comes near the limit, so the verdicts do not depend on it.
The requirements' statistics use <code>method = WorstMarginMethod.Ratchet</code>: the fast sine's window holds a whole
number of periods, so its average and margin are constant up to numerical noise, and the default continuous search
for the margin's extrema would fire an event at every sign change of that noise (35,000 events in this hour).
Copyright (c) 1998-2024 The Regents of the University of California, through Lawrence Berkeley National Laboratory,
and contributors; see <a href=\"modelica://Requirements.UsersGuide.BuildingsLicense\">UsersGuide.BuildingsLicense</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC (the port). All rights reserved.</p>
</html>"));
    end StableSignal;
    model RegionFraction
      "Example for RegionFraction (a temperature wave along a rod of 10 cells, held over at most 30 % of the rod)"
      extends Modelica.Icons.Example;
      parameter Integer n = 10 "Number of cells of the rod";
      parameter Real w[n] = {0.5, 1, 1, 1, 1, 1, 1, 1, 1, 0.5}
        "Weight of each cell (the end cells are half cells)";
      Real T[n] = {300 + 100*max(0, 1 - abs(time - (i - 0.5)/n)/0.15) for i in 1:n}
        "Cell temperatures [K]: a 100 K peak of half-width 15 % of the rod travelling along it in 1 s";
      Requirements.Sources.BooleanConstant on(c=true) "Always active"
        annotation (Placement(transformation(extent={{-100,40},{-80,60}})));
      Requirements.ChecksInFixedWindow.RegionFraction hot(
        n=n, weight=w, fractionMax=0.3, scale=0.05,
        checks={T[i] > 350 for i in 1:n}) "Above 350 K over at most 30 % of the rod: satisfied"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.RegionFraction tight(
        n=n, weight=w, fractionMax=0.15, scale=0.05,
        checks={T[i] > 350 for i in 1:n}) "Above 350 K over at most 15 % of the rod: violated"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      Requirements.ChecksInFixedWindow.RegionFraction cool(
        n=n, weight=w, fractionMin=0.7, scale=0.05,
        checks={T[i] <= 350 for i in 1:n}) "At most 350 K over at least 70 % of the rod: satisfied"
        annotation (Placement(transformation(extent={{-40,-40},{0,-20}})));
      Requirements.Verify.Requirement reqHot(text="The rod shall be above 350 K over at most 30 % of its length",
        computeStatistics=true, useMargin=true) "Requirement on hot"
        annotation (Placement(transformation(extent={{30,40},{90,60}})));
      Requirements.Verify.Requirement reqTight(text="The rod shall be above 350 K over at most 15 % of its length",
        computeStatistics=true, useMargin=true) "Requirement on tight"
        annotation (Placement(transformation(extent={{30,0},{90,20}})));
      Requirements.Verify.Requirement reqCool(text="The rod shall be at most 350 K over at least 70 % of its length",
        computeStatistics=true, useMargin=true) "Requirement on cool"
        annotation (Placement(transformation(extent={{30,-40},{90,-20}})));
      inner Requirements.Verify.PrintViolations printViolations(useEvaluationTime=true, evaluationTime=1)
        "Prints the requirement summary at 1 s"
        annotation (Placement(transformation(extent={{30,-80},{90,-60}})));
    equation
      assert(abs(hot.fraction - tight.fraction) < 1e-12, "hot and tight see the same fraction");
      assert(abs(hot.fraction + cool.fraction - 1) < 1e-12, "the hot and the cool fractions add up to the rod");
      connect(on.y, hot.condition) annotation (Line(points={{-79,50},{-42,50}}, color={255,0,255}));
      connect(on.y, tight.condition) annotation (Line(points={{-79,50},{-60,50},{-60,10},{-42,10}}, color={255,0,255}));
      connect(on.y, cool.condition) annotation (Line(points={{-79,50},{-60,50},{-60,-30},{-42,-30}}, color={255,0,255}));
      connect(hot.y, reqHot.property) annotation (Line(points={{1,50},{26,50}}, color={0,0,255}));
      connect(hot.margin, reqHot.margin) annotation (Line(points={{1,41},{26,41},{26,43}}, color={0,127,0}));
      connect(tight.y, reqTight.property) annotation (Line(points={{1,10},{26,10}}, color={0,0,255}));
      connect(tight.margin, reqTight.margin) annotation (Line(points={{1,1},{26,1},{26,3}}, color={0,127,0}));
      connect(cool.y, reqCool.property) annotation (Line(points={{1,-30},{26,-30}}, color={0,0,255}));
      connect(cool.margin, reqCool.margin) annotation (Line(points={{1,-39},{26,-39},{26,-37}}, color={0,127,0}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-120,-100},{120,80}})),
        experiment(StopTime=1, Tolerance=1e-06),
        Documentation(info="<html>
<p>
Check block <a href=\"modelica://Requirements.ChecksInFixedWindow.RegionFraction\">RegionFraction</a> on a rod
of 10 cells (weights 0.5, 1, ..., 1, 0.5: the end cells are half cells, the rod is 9 weight units long) whose
temperature carries a 100 K triangular peak of half-width 0.15 travelling from one end to the other in 1 s. Above
350 K is the middle half of the peak, 0.15 of the rod long, so it covers at most two cells at a time:
</p>
<ul>
<li> <code>hot</code>: above 350 K over at most 30 % of the rod. The fraction never exceeds 2/9 = 22.2 %:
     satisfied, worst margin (0.3 - 2/9)/0.05 = 1.56, largest (0.3 - 1/18)/0.05 = 4.89 when only an end cell is hot.</li>
<li> <code>tight</code>: the same over at most 15 %: violated whenever two full cells are hot
     (2/9 &gt; 15 %), worst margin (0.15 - 2/9)/0.05 = -1.44.</li>
<li> <code>cool</code>: at most 350 K over at least 70 % of the rod, the complement of <code>hot</code>:
     satisfied, the same worst margin 1.56 (the asserts check that the two fractions add up to 1).</li>
</ul>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end RegionFraction;
    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>. These blocks check a
property in every time window in which the Boolean input <code>condition</code> is true: whether <code>check</code> is
true during the window (During), for how long (MinDuration, MaxDuration, BandDuration), how often it rises
(NoRising, FixedRising, MinRising, MaxRising, BandRising, MaxRisingFrequency), whether it holds at the edges of the
condition (WhenRising, WhenFalling, WhenChanging), or whether a Real signal or point stays within limits
(WithinBand, GreaterEqual, StableSignal, WithinDomain).
Most examples use Boolean tables as inputs, so that the verdicts can be followed in the plots of the documentation;
WithinBand, GreaterEqual and StableSignal also report the verdicts with
<a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> blocks.
</p>
</html>"));
  end ChecksInFixedWindow;

    package ChecksInFixedWindow_withFFT
      "Library of check blocks that inspect properties in a fixed time window using FFT (Fast Fourier Transform)"
      extends Modelica.Icons.ExamplesPackage;

      model WithinAbsoluteDomain1
        "Example for WithinAbsoluteDomain block with one FFT computation (a rising condition input triggers an FFT calculation. The amplitudes of the FFTs must be below a frequency dependent limit)"
        extends Modelica.Icons.Example;
        inner Requirements.Verify.PrintViolations printViolations(evaluationTime=6) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
          annotation (Placement(transformation(extent={{40,70},{60,90}})));

        Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain
          fft_absoluteDomain1(
          f_max=4,
          f_resolution=0.2,
          maxAmplitude=[0,6; 1,6; 2,4; 3,1.5; 4,1.5]) "FFT of u up to 4 Hz, resolution 0.2 Hz; the amplitudes must stay below the maxAmplitude curve"
          annotation (Placement(transformation(extent={{8,0},{68,60}})));
      Modelica.Blocks.Sources.Sine sine2(amplitude=3, f=2) "Sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Modelica.Blocks.Sources.Sine sine3(amplitude=1.5, f=3) "Sine of amplitude 1.5 at 3 Hz"
        annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));
        Modelica.Blocks.Sources.Constant const(k=5) "Constant offset 5"
          annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
        Modelica.Blocks.Math.MultiSum multiSum(nu=3) "Sum of offset and sines: the analysed signal"
          annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
        Requirements.Sources.BooleanConstant const1 "Condition, always true: one FFT at the start"
          annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
        Requirements.LogicalBlocks.FallingEdgeTerminate terminate1(text=
              "Terminated since FFT computation finished") "Terminates the simulation when the FFT computation has finished"
          annotation (Placement(transformation(extent={{78,40},{98,60}})));
      equation
        connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,50},{-48,50},{-48,
                32.8},{-36,32.8}},            color={0,0,127}));
        connect(sine2.y, multiSum.u[2]) annotation (Line(points={{-59,10},{-48,10},{-48,
                30},{-36,30}},                color={0,0,127}));
        connect(sine3.y, multiSum.u[3]) annotation (Line(points={{-59,-30},{-46,-30},{
                -46,27.2},{-36,27.2}},         color={0,0,127}));
        connect(multiSum.y, fft_absoluteDomain1.u)
          annotation (Line(points={{-23,30},{6,30}},
                                                         color={0,0,127}));
        connect(const1.y, fft_absoluteDomain1.condition) annotation (Line(
              points={{-19,70},{-10,70},{-10,50},{6,50}},  color={255,0,255}));
        connect(fft_absoluteDomain1.FFT_computation, terminate1.u)
          annotation (Line(points={{69,50},{76,50}}, color={255,0,255}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
              coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=6),
          Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red).
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the simulation is terminate (via instance <b>terminate1</b> of block 
<a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a>) once
the FFT has been computed (signaled via the falling edge of FFT_computation).
Since all FFT amplitudes between 0 &le; f &le; min(f_max, maxAmplitude[end,1]) are below the maximally allowed limit,
the block returns Property.Satisfied.
</p>

<p>
A plot of the FFT result file is shown in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain1_FFT.png\">
</blockquote></p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>"));
      end WithinAbsoluteDomain1;

      model WithinAbsoluteDomain2
        "Example for WithinAbsoluteDomain block with two FFT computations (a rising condition input triggers an FFT calculation. The amplitudes of the FFTs must be below a frequency dependent limit)"
        extends Modelica.Icons.Example;
        inner Requirements.Verify.PrintViolations printViolations(evaluationTime=16) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
          annotation (Placement(transformation(extent={{40,70},{60,90}})));

        Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain
          fft_absoluteDomain1(
          f_resolution=0.2,
          f_max=6,
          maxAmplitude=[0,6; 1,6; 2,4; 3,1.5; 10,1.5]) "FFT of u up to 6 Hz, resolution 0.2 Hz; the amplitudes must stay below the maxAmplitude curve"
          annotation (Placement(transformation(extent={{20,0},{80,60}})));
      Modelica.Blocks.Sources.Sine sine2(amplitude=3, f=2) "Sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,8},{-60,28}})));
      Modelica.Blocks.Sources.Sine sine3(amplitude=1.5, f=3) "Sine of amplitude 1.5 at 3 Hz"
        annotation (Placement(transformation(extent={{-80,-24},{-60,-4}})));
        Modelica.Blocks.Sources.Constant const(k=5) "Constant offset 5"
          annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.Sine sine5(
        f=5,
        startTime=7,
        amplitude=2) "Sine of amplitude 2 at 5 Hz, starting at 7 s"
        annotation (Placement(transformation(extent={{-80,-56},{-60,-36}})));
        Modelica.Blocks.Math.MultiSum multiSum(nu=4) "Sum of offset and sines: the analysed signal"
          annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
        Modelica.Blocks.Sources.BooleanTable booleanTable(table={1,1.5,9,9.5}) "Condition with rising edges at 1 s and 9 s: two FFT computations"
          annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
      equation
        connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,50},{-48,50},{-48,33},{-36,33}}, color={0,0,127}));
        connect(sine2.y, multiSum.u[2]) annotation (Line(points={{-59,18},{-48,18},{-48,31},{-36,31}},          color={0,0,127}));
        connect(sine3.y, multiSum.u[3]) annotation (Line(points={{-59,-14},{-46,-14},{-46,29},{-36,29}},       color={0,0,127}));
        connect(sine5.y, multiSum.u[4]) annotation (Line(points={{-59,-46},{-44,-46},{-44,27},{-36,27}},       color={0,0,127}));
        connect(multiSum.y, fft_absoluteDomain1.u)
          annotation (Line(points={{-23,30},{18,30}}, color={0,0,127}));
        connect(booleanTable.y, fft_absoluteDomain1.condition) annotation (Line(
              points={{-19,70},{-8,70},{-8,50},{18,50}}, color={255,0,255}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
              coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=16),
          Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain\">WithinAbsoluteDomain</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain2_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red). At the end of the simulation, one of the amplitudes
is larger as allowed:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain2_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinAbsoluteDomain2_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the first FFT fulfills the check (scaledDistance = 0), whereas the second FFT has amplitudes that are larger as allowed (scaledDistance = -0.1).
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>"));
      end WithinAbsoluteDomain2;

      model WithinRelativeDomain1
        "Example for RelativeDomain block with one FFT computation (a rising condition input triggers an FFT calculation. The amplitudes of the FFTs must be below a frequency dependent limit that is defined relative to the amplitude of the base frequency)"
        extends Modelica.Icons.Example;
        inner Requirements.Verify.PrintViolations printViolations(evaluationTime=6) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
          annotation (Placement(transformation(extent={{40,70},{60,90}})));

        Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain
          fft_relativeDomain1(
          f_max=4,
          f_resolution=0.2,
          f_base=2,
          maxAmplitude=[0,120; 1,120; 2,100; 3,50; 4,50]) "FFT of u up to 4 Hz, resolution 0.2 Hz; the amplitudes relative to the 2 Hz base amplitude must stay below the maxAmplitude curve"
          annotation (Placement(transformation(extent={{4,0},{64,60}})));
      Modelica.Blocks.Sources.Sine sine2(amplitude=3, f=2) "Base frequency: sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Modelica.Blocks.Sources.Sine sine3(amplitude=1.5, f=3) "Sine of amplitude 1.5 at 3 Hz"
        annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));
        Modelica.Blocks.Sources.Constant const(k=3) "Constant offset 3"
          annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
        Modelica.Blocks.Math.MultiSum multiSum(nu=3) "Sum of offset and sines: the analysed signal"
          annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
        Requirements.Sources.BooleanConstant const1 "Condition, always true: one FFT at the start"
          annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
        Requirements.LogicalBlocks.FallingEdgeTerminate
                                           terminate1(text=
              "Terminated since FFT computation finished") "Terminates the simulation when the FFT computation has finished"
          annotation (Placement(transformation(extent={{74,40},{94,60}})));
      equation
        connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,50},{-48,50},{-48,
                32.8},{-36,32.8}},            color={0,0,127}));
        connect(sine2.y, multiSum.u[2]) annotation (Line(points={{-59,10},{-48,10},{-48,
                30},{-36,30}},                color={0,0,127}));
        connect(sine3.y, multiSum.u[3]) annotation (Line(points={{-59,-30},{-46,-30},{
                -46,27.2},{-36,27.2}},         color={0,0,127}));
        connect(multiSum.y,fft_relativeDomain1. u)
          annotation (Line(points={{-23,30},{2,30}},  color={0,0,127}));
        connect(const1.y,fft_relativeDomain1. condition) annotation (Line(
              points={{-19,70},{-10,70},{-10,50},{2,50}},  color={255,0,255}));
        connect(fft_relativeDomain1.FFT_computation, terminate1.u) annotation (
            Line(points={{65,50},{68,50},{72,50}}, color={255,0,255}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
              coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=6),
          Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red).
The computed amplitude of the base frequency is shown in green (so this amplitude is 100 %)
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the simulation is terminate (via instance <b>terminate1</b> of block 
<a href=\"modelica://Requirements.LogicalBlocks.FallingEdgeTerminate\">FallingEdgeTerminate</a>) once
the FFT has been computed (signaled via the falling edge of FFT_computation).
Since all FFT amplitudes between 0 &le; f &le; min(f_max, maxAmplitude[end,1]) are below the maximally allowed limit,
the block returns Property.Satisfied.
</p>

<p>
A plot of the FFT result file is shown in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain1_FFT.png\">
</blockquote></p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>"));
      end WithinRelativeDomain1;

      model WithinRelativeDomain2
        "Example for RelativeDomain block with two FFT computations (a rising condition input triggers an FFT calculation. The amplitudes of the FFTs must be below a frequency dependent limit that is defined relative to the amplitude of the base frequency)"
        extends Modelica.Icons.Example;
        inner Requirements.Verify.PrintViolations printViolations(evaluationTime=16) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
          annotation (Placement(transformation(extent={{40,70},{60,90}})));

        Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain
          fft_relativeDomain1(
          f_resolution=0.2,
          f_max=6,
          f_base=2,
          maxAmplitude=[0,120; 1,120; 2,100; 3,50; 10,50]) "FFT of u up to 6 Hz, resolution 0.2 Hz; the amplitudes relative to the 2 Hz base amplitude must stay below the maxAmplitude curve"
          annotation (Placement(transformation(extent={{20,0},{80,60}})));
      Modelica.Blocks.Sources.Sine sine2(amplitude=3, f=2) "Base frequency: sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,8},{-60,28}})));
      Modelica.Blocks.Sources.Sine sine3(amplitude=1.5, f=3) "Sine of amplitude 1.5 at 3 Hz"
        annotation (Placement(transformation(extent={{-80,-24},{-60,-4}})));
        Modelica.Blocks.Sources.Constant const(k=3) "Constant offset 3"
          annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.Sine sine5(
        f=5,
        startTime=7,
        amplitude=2) "Sine of amplitude 2 at 5 Hz, starting at 7 s"
        annotation (Placement(transformation(extent={{-80,-56},{-60,-36}})));
        Modelica.Blocks.Math.MultiSum multiSum(nu=4) "Sum of offset and sines: the analysed signal"
          annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
        Modelica.Blocks.Sources.BooleanTable booleanTable(table={1,1.5,9,9.5}) "Condition with rising edges at 1 s and 9 s: two FFT computations"
          annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
      equation
        connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,50},{-48,50},{-48,33},{-36,33}}, color={0,0,127}));
        connect(sine2.y, multiSum.u[2]) annotation (Line(points={{-59,18},{-48,18},{-48,31},{-36,31}},          color={0,0,127}));
        connect(sine3.y, multiSum.u[3]) annotation (Line(points={{-59,-14},{-46,-14},{-46,29},{-36,29}},       color={0,0,127}));
        connect(sine5.y, multiSum.u[4]) annotation (Line(points={{-59,-46},{-44,-46},{-44,27},{-36,27}},       color={0,0,127}));
        connect(multiSum.y,fft_relativeDomain1. u)
          annotation (Line(points={{-23,30},{18,30}}, color={0,0,127}));
        connect(booleanTable.y,fft_relativeDomain1. condition) annotation (Line(
              points={{-19,70},{-8,70},{-8,50},{18,50}}, color={255,0,255}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
              coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=16),
          Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.WithinRelativeDomain\">WithinRelativeDomain</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain2_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black), as well
as the maximume amplitudes maxAmplitude (in red). 
The computed amplitude of the base frequency is shown in green (so this amplitude is 100 %).
At the end of the simulation, one of the amplitudes
is larger as allowed:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain2_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/WithinRelativeDomain2_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the first FFT fulfills the check (scaledDistance = 0), whereas the second FFT has amplitudes that are larger as allowed (scaledDistance = -0.1).
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>"));
      end WithinRelativeDomain2;

      model MaxTotalHarmonicDistortion1
        "Example for MaxTotalHarmonicDistortion block with one FFT computation (a rising condition input triggers an FFT calculation. The Total Harmonic Distortion (THD) of the FFTs must be below the given limit)"

        extends Modelica.Icons.Example;
        inner Requirements.Verify.PrintViolations printViolations(evaluationTime=6) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
          annotation (Placement(transformation(extent={{40,70},{60,90}})));

        Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion
          maxTHD1(f_resolution=0.2, f_base=2) "FFT of u with base frequency 2 Hz; the total harmonic distortion must stay below THDmax"
          annotation (Placement(transformation(extent={{-2,0},{58,60}})));
      Modelica.Blocks.Sources.Sine sine1(amplitude=3, f=2) "Fundamental: sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.Sine sine2(f=4, amplitude=0.2) "Second harmonic: amplitude 0.2 at 4 Hz"
        annotation (Placement(transformation(extent={{-80,8},{-60,28}})));
        Modelica.Blocks.Sources.Constant const(k=2.5) "Constant offset 2.5"
          annotation (Placement(transformation(extent={{-80,70},{-60,90}})));
        Modelica.Blocks.Math.MultiSum multiSum(nu=6) "Sum of offset, fundamental and harmonics: the analysed signal"
          annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
        Requirements.Sources.BooleanConstant const1 "Condition, always true: one FFT at the start"
          annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
      Modelica.Blocks.Sources.Sine sine3(f=6, amplitude=0.15) "Third harmonic: amplitude 0.15 at 6 Hz"
        annotation (Placement(transformation(extent={{-80,-26},{-60,-6}})));
      Modelica.Blocks.Sources.Sine sine4(f=8, amplitude=0.1) "Fourth harmonic: amplitude 0.1 at 8 Hz"
        annotation (Placement(transformation(extent={{-14,-40},{-34,-20}})));
      Modelica.Blocks.Sources.Sine sine5(f=10, amplitude=0.08) "Fifth harmonic: amplitude 0.08 at 10 Hz"
        annotation (Placement(transformation(extent={{-14,-6},{-34,14}})));
      equation
        connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,80},{-46,80},{-46,
                33.5},{-36,33.5}},            color={0,0,127}));
        connect(sine1.y, multiSum.u[2]) annotation (Line(points={{-59,50},{-48,50},{-48,32},{-36,32}},            color={0,0,127}));
        connect(sine2.y, multiSum.u[3]) annotation (Line(points={{-59,18},{-48,18},{-48,
                30.7},{-36,30.7}},             color={0,0,127}));
        connect(multiSum.y, maxTHD1.u)
          annotation (Line(points={{-23,30},{-4,30}}, color={0,0,127}));
        connect(const1.y, maxTHD1.condition) annotation (Line(points={{-19,70},{-10,70},
                {-10,50},{-4,50}},          color={255,0,255}));
        connect(sine3.y, multiSum.u[4]) annotation (Line(points={{-59,-16},{-46,-16},{
                -46,29.3},{-36,29.3}}, color={0,0,127}));
        connect(sine4.y, multiSum.u[5]) annotation (Line(points={{-35,-30},{-44,-30},{-44,28},{-36,28}}, color={0,0,127}));
        connect(sine5.y, multiSum.u[6]) annotation (Line(points={{-35,4},{-42,4},{-42,
                26.5},{-36,26.5}},     color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
              coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=6),
          Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black).
The computed amplitude of the base frequency is shown in green:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
A plot of the FFT result file is shown in the next figure:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion1_FFT.png\">
</blockquote></p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>"));
      end MaxTotalHarmonicDistortion1;

      model MaxTotalHarmonicDistortion2
        "Example for MaxTotalHarmonicDistortion block with two FFT computations (a rising condition input triggers an FFT calculation. The Total Harmonic Distortion (THD) of the FFTs must be below the given limit)"

        extends Modelica.Icons.Example;
        inner Requirements.Verify.PrintViolations printViolations(evaluationTime=16) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
          annotation (Placement(transformation(extent={{40,70},{60,90}})));

        Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion
          maxTHD1(f_resolution=0.2, f_base=2,
          THDmax=0.1) "FFT of u with base frequency 2 Hz; the total harmonic distortion must stay below 0.1"
          annotation (Placement(transformation(extent={{20,0},{80,60}})));
      Modelica.Blocks.Sources.Sine sine1(amplitude=3, f=2) "Fundamental: sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.Sine sine2(f=4, amplitude=0.2) "Second harmonic: amplitude 0.2 at 4 Hz"
        annotation (Placement(transformation(extent={{-80,8},{-60,28}})));
        Modelica.Blocks.Sources.Constant const(k=2.5) "Constant offset 2.5"
          annotation (Placement(transformation(extent={{-80,70},{-60,90}})));
        Modelica.Blocks.Math.MultiSum multiSum(nu=6) "Sum of offset, fundamental and harmonics: the analysed signal"
          annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
      Modelica.Blocks.Sources.Sine sine3(
        f=6,
        amplitude=0.3,
        startTime=7) "Third harmonic: amplitude 0.3 at 6 Hz, starting at 7 s"
        annotation (Placement(transformation(extent={{-80,-26},{-60,-6}})));
      Modelica.Blocks.Sources.Sine sine4(amplitude=0.15, f=8) "Fourth harmonic: amplitude 0.15 at 8 Hz"
        annotation (Placement(transformation(extent={{0,-34},{-20,-14}})));
      Modelica.Blocks.Sources.Sine sine5(f=10, amplitude=0.1) "Fifth harmonic: amplitude 0.1 at 10 Hz"
        annotation (Placement(transformation(extent={{0,0},{-20,20}})));
        Modelica.Blocks.Sources.BooleanTable booleanTable(table={1,1.5,9,9.5}) "Condition with rising edges at 1 s and 9 s: two FFT computations"
          annotation (Placement(transformation(extent={{-32,60},{-12,80}})));
      equation
        connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,80},{-46,80},{-46,
                33.5},{-36,33.5}},            color={0,0,127}));
        connect(sine1.y, multiSum.u[2]) annotation (Line(points={{-59,50},{-48,50},{-48,32},{-36,32}},            color={0,0,127}));
        connect(sine2.y, multiSum.u[3]) annotation (Line(points={{-59,18},{-48,18},{-48,
                30.7},{-36,30.7}},             color={0,0,127}));
        connect(multiSum.y, maxTHD1.u)
          annotation (Line(points={{-23,30},{18,30}}, color={0,0,127}));
        connect(sine3.y, multiSum.u[4]) annotation (Line(points={{-59,-16},{-46,-16},{
                -46,29.3},{-36,29.3}}, color={0,0,127}));
        connect(sine4.y, multiSum.u[5]) annotation (Line(points={{-21,-24},{-44,-24},{-44,28},{-36,28}}, color={0,0,127}));
        connect(sine5.y, multiSum.u[6]) annotation (Line(points={{-21,10},{-42,10},{-42,
                26.5},{-36,26.5}},     color={0,0,127}));
        connect(booleanTable.y, maxTHD1.condition) annotation (Line(points={{-11,70},{
                6,70},{6,50},{18,50}}, color={255,0,255}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
              coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=16),
          Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion\">MaxTotalHarmonicDistortion</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion2_example.png\">
</blockquote></p>

<p>
The amplitutes of the FFT are dynamically displayed in the icon of the block (in black).
The computed amplitude of the base frequency is shown in green:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion2_icon.png\">
</blockquote></p>

<p>
Simulating this examples results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInFixedWindow_withFFT/MaxTotalHarmonicDistortion2_result.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
As can be seen, the first FFT fulfills the check (THD &lt; THDmax), whereas the second FFT has a too large THD value.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>"));
      end MaxTotalHarmonicDistortion2;
      annotation (Documentation(revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Nov. 29, 2015 </td>
    <td valign=\"top\">
     Initial version implemented by
     Martin R. Kuhn and Martin Otter 
     (<a href=\"http://www.dlr.de/rmc/sr/en\">DLR Institute of System Dynamics and Control</a>)<br>  
     The research leading to these results has received funding from the European Union’s Seventh
     Framework Programme (FP7/2007-2016) for the Clean Sky Joint Technology Initiative under
     grant agreement no. CSJU-GAM-SGO-2008-001.</td></tr>
</table>
</html>", info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>.
A rising edge of the Boolean input <code>condition</code> triggers a Fast Fourier Transform of the Real input
<code>u</code>, whose amplitude spectrum is then checked. The analysed signal is the sum of a constant and sines of
known amplitude and frequency, so the expected spectrum is known. WithinAbsoluteDomain checks the amplitudes against a
frequency-dependent limit, WithinRelativeDomain against a limit relative to the amplitude of the base frequency, and
MaxTotalHarmonicDistortion checks the total harmonic distortion. The examples ending in 1 perform one FFT (the
WithinAbsoluteDomain1 and WithinRelativeDomain1 examples terminate the simulation when it has finished), those ending
in 2 perform two FFTs, the second one after a further sine has been switched on.
</p>
</html>"));
    end ChecksInFixedWindow_withFFT;

  package ChecksInSlidingWindow
    "Library of examples using ChecksInSlidingWindow blocks"
    extends Modelica.Icons.ExamplesPackage;

    model MinDuration
      "Example for MinDuration (in every sliding time window, the longest time duration where check was permanently true must be above a lower limit)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,8,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MinDuration minDuration(
        lowerLimit=1,
        check=check.y,
        window=2) "In every 2 s window, check must be true without interruption for at least 1 s"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinDuration\">MinDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 8), [9.1, 10.5) and [11.5, 12) s.
<code>minDuration</code> uses a sliding time window of <code>window</code> = 2 s and requires that, within every
window, check was permanently true for at least <code>lowerLimit</code> = 1 s. Windows that cover only the short
true phases around 5.5 s or the gaps between the phases do not contain such a phase, and the property output shows
where this is the case.
</p>
</html>"));
    end MinDuration;

    model MinAccumulatedDuration
      "Example for MinAccumulatedDuration (in every sliding time window, the accumulated time duration where check was true must be above a lower limit)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,8,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MinAccumulatedDuration minAccDuration(
        lowerLimit=1,
        check=check.y,
        window=2) "In every 2 s window, check must be true for at least 1 s in total"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration\">MinAccumulatedDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinAccumulatedDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinAccumulatedDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 8), [9.1, 10.5) and [11.5, 12) s.
<code>minAccDuration</code> uses a sliding time window of <code>window</code> = 2 s and requires that, within every
window, check was true for at least <code>lowerLimit</code> = 1 s in total. In contrast to
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MinDuration\">MinDuration</a>, the short
true phases are added up, so a window may fulfil the requirement without containing one long true phase.
</p>
</html>"));
    end MinAccumulatedDuration;

    model MinAccumulatedDuration2
      "Example for MinAccumulatedDuration2 (in every sliding time window, the accumulated time duration where check was true must be above a lower limit)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,8,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MinAccumulatedDuration2 minAccDuration(
        lowerLimit=1,
        check=check.y,
        window=2) "In every 2 s window, check must be true for at least 1 s in total (Boolean output)"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration2\">MinAccumulatedDuration2</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinAccumulatedDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinAccumulatedDuration2_2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The same test as <a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MinAccumulatedDuration\">MinAccumulatedDuration</a>
(check true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 8), [9.1, 10.5) and [11.5, 12) s, window 2 s, lower limit 1 s),
but with the block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration2\">MinAccumulatedDuration2</a>,
whose output is a Boolean instead of a Property. The two examples can be compared to see how the verdicts map to
the two output types.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Documentation: the first paragraph names and links the block used, MinAccumulatedDuration2, instead of MinAccumulatedDuration (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end MinAccumulatedDuration2;

    model MaxDuration
      "Example for MaxDuration (in every sliding time window, the longest time duration where check was permanently true must be below an upper limit)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,8,8.2,8.4,8.6,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MaxDuration maxDuration1(check=
            check.y, upperLimit=1,
        window=2) "In every 2 s window, check may be true without interruption for at most 1 s"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxDuration\">MaxDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 8), [8.2, 8.4), [8.6, 9.1),
[10.5, 11.5) s and from 12 s on. <code>maxDuration1</code> uses a sliding time window of <code>window</code> = 2 s and
requires that, within every window, the longest phase in which check was permanently true lasts at most
<code>upperLimit</code> = 1 s. The long true phases from 1 s, from 6 s and from 12 s (until the stop time of 14 s)
exceed this limit, while the short ones do not.
</p>
</html>"));
    end MaxDuration;

    model MaxAccumulatedDuration
      "Example for MaxAccumulatedDuration (in every sliding time window, the accumulated time duration where check was true must be below an upper limit)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,8,8.2,8.4,8.6,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MaxAccumulatedDuration maxAccDuration(
        check=check.y,
        upperLimit=1,
        window=2) "In every 2 s window, check may be true for at most 1 s in total"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxAccumulatedDuration\">AccumulatedMaxDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxAccumulatedDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxAccumulatedDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 8), [8.2, 8.4), [8.6, 9.1),
[10.5, 11.5) s and from 12 s on. <code>maxAccDuration</code> uses a sliding time window of <code>window</code> = 2 s
and requires that, within every window, check was true for at most <code>upperLimit</code> = 1 s in total. In contrast
to <a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxDuration\">MaxDuration</a>, several
short true phases in one window are added up and can together exceed the limit.
</p>
</html>"));
    end MaxAccumulatedDuration;

    model BandDuration
      "Example for BandDuration (in every sliding time window, the longest time duration where check was permanently true must be within a given band)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.5,5.2,5.4,5.6,5.8,6.0,8.5,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.BandDuration bandDuration(
        lowerLimit=1,
        upperLimit=2,
        check=check.y,
        window=3) "In every 3 s window, the longest true phase of check must last between 1 s and 2 s"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandDuration\">BandDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.5), [5.2, 5.4), [5.6, 5.8), [6, 8.5), [9.1, 10.5) and [11.5, 12) s.
<code>bandDuration</code> uses a sliding time window of <code>window</code> = 3 s and requires that, within every
window, the longest phase in which check was permanently true lasts at least <code>lowerLimit</code> = 1 s and at most
<code>upperLimit</code> = 2 s. The phases of 2.5 s length violate the upper limit, windows with only short phases the
lower limit.
</p>
</html>"));
    end BandDuration;

    model BandAccumulatedDuration
      "Example for BandAccumulatedDuration (in every sliding time window, the accumulated time duration where check was true must be within a given band)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.5,5.2,5.4,5.6,5.8,6.0,8.5,9.1,10.5,11.5,12}) "Signal whose true phases are monitored"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.BandAccumulatedDuration bandAccDuration(
        lowerLimit=1,
        upperLimit=2,
        check=check.y,
        window=3) "In every 3 s window, check must be true for between 1 s and 2 s in total"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandAccumulatedDuration\">BandAccumulatedDuration</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandAccumulatedDuration1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandAccumulatedDuration2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.5), [5.2, 5.4), [5.6, 5.8), [6, 8.5), [9.1, 10.5) and [11.5, 12) s.
<code>bandAccDuration</code> uses a sliding time window of <code>window</code> = 3 s and requires that, within every
window, check was true for at least <code>lowerLimit</code> = 1 s and at most <code>upperLimit</code> = 2 s in total.
In contrast to <a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.BandDuration\">BandDuration</a>,
the durations of all true phases in a window are added up.
</p>
</html>"));
    end BandAccumulatedDuration;

    model MinRising
      "Example for MinRising (in every sliding time window, a minimum number of check rising edges must occur)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,8,9.1,9.3,9.5,9.7,10,10.5,11.5,12}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MinRising minRising(
        nRisingMin=1,
        check=check.y,
        window=2) "At least 1 rising edge of check in every 2 s window"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MinRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 8), [9.1, 9.3), [9.5, 9.7),
[10, 10.5) and [11.5, 12) s, so it has rising edges at 1, 5.2, 5.6, 6, 9.1, 9.5, 10 and 11.5 s.
<code>minRising</code> requires at least <code>nRisingMin</code> = 1 rising edge in every sliding window of
<code>window</code> = 2 s; the gaps without an edge, e.g. between 1 s and 5.2 s, are longer than the window and are
reported by the property output.
</p>
</html>"));
    end MinRising;

    model MaxRising
      "Example for MaxRising (in every sliding time window, the number of check rising edges is bounded)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,6.2,6.4,8,9.1,9.3,9.5,9.7,10,10.5,11.5,12}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.MaxRising maxRising(
        nRisingMax=2,
        check=check.y,
        window=2) "At most 2 rising edges of check in every 2 s window"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRising\">MaxRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> is true on [1, 3.3), [5.2, 5.4), [5.6, 5.8), [6, 6.2), [6.4, 8), [9.1, 9.3),
[9.5, 9.7), [10, 10.5) and [11.5, 12) s, so it has rising edges at 1, 5.2, 5.6, 6, 6.4, 9.1, 9.5, 10 and 11.5 s.
<code>maxRising</code> permits at most <code>nRisingMax</code> = 2 rising edges in every sliding window of
<code>window</code> = 2 s. The bursts of edges between 5.2 s and 6.4 s and between 9.1 s and 10 s put more than two
edges into one window.
</p>
</html>"));
    end MaxRising;

    model BandRising
      "Example for BandRising (in every sliding time window, a minimum number of check rising edges must occur and the number of check rising edges is bounded)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable check(startValue=false,
            table={1,3.3,5.2,5.4,5.6,5.8,6.0,6.2,6.4,8,9.1,9.3,9.5,9.7,10,10.2,10.4,10.6,11.5,12}) "Signal whose rising edges are counted"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInSlidingWindow.BandRising bandRising(
        nRisingMin=1,
        nRisingMax=3,
        check=check.y,
        window=2) "Between 1 and 3 rising edges of check in every 2 s window"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=14),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandRising\">BandRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/BandRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>check</code> has rising edges at 1, 5.2, 5.6, 6, 6.4, 9.1, 9.5, 10, 10.4 and 11.5 s.
<code>bandRising</code> requires between <code>nRisingMin</code> = 1 and <code>nRisingMax</code> = 3 rising edges in
every sliding window of <code>window</code> = 2 s. The long gap between 1 s and 5.2 s violates the lower limit, the
bursts of edges around 5 to 6.5 s and 9 to 10.5 s test the upper limit. The block thus combines
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MinRising\">MinRising</a> and
<a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxRising\">MaxRising</a>.
</p>
</html>"));
    end BandRising;

    model MaxFrequency
      "Example for MaxFrequency (in every sliding time window, the mean frequency of check is limited)"
      import Requirements;
       extends Modelica.Icons.Example;
      constant Real pi = Modelica.Constants.pi "Circle constant";

      Requirements.SignalAnalysis.CrossingMonitoring crossing "True while expr1 is above the zero threshold"
        annotation (Placement(transformation(extent={{34,10},{54,30}})));
      Requirements.ChecksInSlidingWindow.MaxFrequency maxFrequency(
        check=crossing.y,
        freqHzMeanMax=3,
        window=2) "In every 2 s window, the mean frequency of crossing.y may be at most 3 Hz"
        annotation (Placement(transformation(extent={{-60,40},{-20,60}})));
      Requirements.Sources.RealExpression expr1(
        y=sin(2*pi*(if time < 5 then 2 elseif time < 10 then 4 elseif time < 15 then 2 else 0)*time)) "Sine whose frequency switches between 2 Hz and 4 Hz and is zero after 15 s"
        annotation (Placement(transformation(extent={{-88,10},{20,30}})));
    equation
      connect(expr1.y, crossing.u)
        annotation (Line(points={{22.7,20},{28,20},{28,20},{32,20}},
                                                     color={0,0,127}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=18,Interval=4e-3),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxFrequency\">MaxFrequency</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxFrequency1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxFrequency2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Note, the check signal has first a frequency of 2 Hz, then of 4 Hz, then of 2 Hz and finally of 0 Hz.
The MaxFrequency block can reproduce these frequencies approximately. It is not exact, because
the frequency is only determined based on the rising and falling edges of check. However, it is slightly
more precise as using the <a href=\"modelica://Requirements.Examples.Elementary.ChecksInSlidingWindow.MaxRisingFrequency\">MaxRisingFrequency</a> block that takes only the rising edges of check into account.
</p>
</html>"));
    end MaxFrequency;

    model MaxRisingFrequency
      "Example for MaxRisingFrequency (in every sliding time window, the frequency of the check rising edges is limited)"
      import Requirements;
       extends Modelica.Icons.Example;
      constant Real pi = Modelica.Constants.pi "Circle constant";

      Requirements.SignalAnalysis.CrossingMonitoring crossing "True while expr1 is above the zero threshold"
        annotation (Placement(transformation(extent={{34,10},{54,30}})));
      Requirements.ChecksInSlidingWindow.MaxRisingFrequency maxRisingFrequency(
        check=crossing.y,
        freqHzMeanMax=3,
        window=2) "In every 2 s window, the mean frequency of the rising edges of crossing.y may be at most 3 Hz"
        annotation (Placement(transformation(extent={{-60,40},{-20,60}})));
      Requirements.Sources.RealExpression expr1(
        y=sin(2*pi*(if time < 5 then 2 elseif time < 10 then 4 elseif time < 15 then 2 else 0)*time)) "Sine whose frequency switches between 2 Hz and 4 Hz and is zero after 15 s"
        annotation (Placement(transformation(extent={{-88,10},{20,30}})));
    equation
      connect(expr1.y, crossing.u)
        annotation (Line(points={{22.7,20},{32,20}}, color={0,0,127}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), experiment(StopTime=18,Interval=4e-3),
        Documentation(info="<html>
<p>
Using check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRisingFrequency\">MaxRisingFrequency</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxRisingFrequency1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxRisingFrequency2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal <code>expr1</code> is a sine whose frequency is 2 Hz before 5 s, 4 Hz between 5 s and 10 s, 2 Hz between
10 s and 15 s and zero afterwards. <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a>
turns it into a Boolean signal with one rising edge per period. <code>maxRisingFrequency</code> requires that the mean
frequency of the rising edges in every sliding window of <code>window</code> = 2 s is at most
<code>freqHzMeanMax</code> = 3 Hz, so the 4 Hz section between 5 s and 10 s violates the requirement.
</p>
</html>"));
    end MaxRisingFrequency;

    model MaxIncrease
      "Example for MaxIncrease (in every sliding time window, the increase of the input is limited)"
      import Requirements;
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.CombiTimeTable signal(table=[0,20; 4,22.5; 6,27;
            8,28; 12,28]) "Piecewise linear signal rising from 20 to 28 within 8 s"
        annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
      Requirements.ChecksInSlidingWindow.MaxIncrease maxIncrease(
          upperLimit=3, window(displayUnit="s") = 2) "In every 2 s window, the increase of the signal may be at most 3"
        annotation (Placement(transformation(extent={{-44,60},{-24,80}})));
    equation
      connect(signal.y[1], maxIncrease.u) annotation (Line(points={{-59,70},{-52.5,
              70},{-46,70}}, color={0,0,127}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}})),           experiment(StopTime=12),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxIncrease\">MaxIncrease</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxIncrease1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxIncrease2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal is a piecewise linear table: 20 at 0 s, 22.5 at 4 s, 27 at 6 s and 28 from 8 s on. <code>maxIncrease</code>
requires that the increase of the input within every sliding window of <code>window</code> = 2 s is at most
<code>upperLimit</code> = 3. The slope between 4 s and 6 s (4.5 in 2 s) exceeds the limit, while the slopes before and
after it stay below it.
</p>
</html>"));
    end MaxIncrease;

    model MaxPercentageIncrease
      "Example for MaxPercentageIncrease (in every sliding time window, the increase of the input is limited)"
      import Requirements;
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.CombiTimeTable signal(table=[0,20; 2,20; 4,24; 6,
            27; 8,28; 12,28]) "Piecewise linear signal rising from 20 to 28 between 2 s and 8 s"
        annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
      Requirements.ChecksInSlidingWindow.MaxPercentageIncrease
                                        maxIncrease1(
                                  window(displayUnit="s") = 2,
          upperPercentageLimit=10) "In every 2 s window, the increase of the signal may be at most 10 %"
        annotation (Placement(transformation(extent={{-44,60},{-24,80}})));
    equation
      connect(signal.y[1], maxIncrease1.u)
        annotation (Line(points={{-59,70},{-52.5,70},{-46,70}}, color={0,0,127}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}})),           experiment(StopTime=12),
        Documentation(info="<html>
<p>
Using sliding time window check block <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxPercentageIncrease\">MaxPercentageIncrease</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxPercentageIncrease1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/ChecksInSlidingWindow/MaxPercentageIncrease2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The signal is a piecewise linear table: 20 until 2 s, 24 at 4 s, 27 at 6 s and 28 from 8 s on.
<code>maxIncrease1</code> requires that the increase of the input within every sliding window of <code>window</code> =
2 s is at most <code>upperPercentageLimit</code> = 10 % of the value at the start of the window. The rise from 20 to
24 between 2 s and 4 s (20 %) exceeds the limit, the rise from 27 to 28 between 6 s and 8 s (about 3.7 %) does not.
</p>
</html>"));
    end MaxPercentageIncrease;
    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>. In contrast to the
fixed windows of ChecksInFixedWindow, these blocks evaluate a property in a time window of length <code>window</code>
that slides along with time: at every time instant, the last <code>window</code> seconds are inspected. The examples
check the longest and the accumulated duration in which a Boolean signal is true (Min, Max and Band variants), the
number and the mean frequency of its rising edges, and the increase of a Real signal in absolute and percentage
terms. Each example plots the input and the property output.
</p>
</html>"));
  end ChecksInSlidingWindow;

  package SignalAnalysis "Library of examples using SignalAnalysis blocks"
      extends Modelica.Icons.ExamplesPackage;

    model Derivatives
      "Examples for DerXXX (various ways to compute derivatives of signals)"
       extends Modelica.Icons.Example;

      Requirements.SignalAnalysis.ExactDerivative der1 "Exact (analytic) derivative of the sine"
        annotation (Placement(transformation(extent={{-40,20},{-20,40}})));
      Requirements.SignalAnalysis.ApproximateDerivativeWithFilter
        approxDerFilter(f_cut=10) "Filtered derivative of the sine, cut-off frequency 10 Hz"
        annotation (Placement(transformation(extent={{-40,-4},{-20,16}})));
      Modelica.Blocks.Sources.Sine sine(
        amplitude=2,
        f=1,
        phase=0.78539816339745) "Sine of amplitude 2 at 1 Hz, phase 45 deg: the differentiated signal"
        annotation (Placement(transformation(extent={{-80,20},{-60,40}})));
      Requirements.SignalAnalysis.ApproximateDerivativeWithWindow
        approxDerWindow(dt=0.1) "Finite difference quotient of the sine over 0.1 s"
        annotation (Placement(transformation(extent={{-40,-26},{-20,-6}})));
    equation
      connect(sine.y, der1.u) annotation (Line(
          points={{-59,30},{-37,30}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(sine.y, approxDerFilter.u) annotation (Line(
          points={{-59,30},{-52,30},{-52,6},{-42,6}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(approxDerWindow.u, der1.u) annotation (Line(
          points={{-42,-16},{-52,-16},{-52,30},{-37,30}},
          color={0,0,127},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{
                -100,-100},{100,100}}), graphics), experiment(StopTime=2),
        Documentation(info="<html>
<p>
Using the signal analysis blocks
<a href=\"modelica://Requirements.SignalAnalysis.ExactDerivative\">ExactDerivative</a>,
<a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithFilter\">ApproximateDerivativeWithFilter</a>, and 
<a href=\"modelica://Requirements.SignalAnalysis.ApproximateDerivativeWithWindow\">ApproximateDerivativeWithWindow</a>
to compute the derivative of the input signal analytically or approximately with
the following example
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Derivatives1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Derivatives2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
Note, the approximate derivatives have a large error at the start of the simulation, because
no information about the derivative of the signal is known. For this reason, the
ApproximateDerivativeWithFilter block starts, for example, with steady-state (so zero derivative), and then
needs some time until the approximation of the derivative is fine.
</p>
</html>"));
    end Derivatives;

    model Integrator
      "Example for Integrator (output is the integral over the input, as long as input active is true)"
      extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.Sine sine(f=0.3, offset=2) "Sine at 0.3 Hz with offset 2: the integrated signal"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Modelica.Blocks.Sources.BooleanPulse pulse(period=2, startTime=1) "Activation signal: pulse with period 2 s, starting at 1 s"
        annotation (Placement(transformation(extent={{-40,-40},{-20,-20}})));
      Requirements.SignalAnalysis.TriggeredIntegrator integrator1 "Integral of the sine while pulse is true, reset at every rising edge of pulse"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(sine.y, integrator1.u)
        annotation (Line(points={{-39,10},{-30.5,10},{-22,10}}, color={0,0,127}));
      connect(pulse.y, integrator1.active) annotation (Line(points={{-19,-30},{
              -10,-30},{-10,3}}, color={255,0,255}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using signal analysis block <a href=\"modelica://Requirements.SignalAnalysis.TriggeredIntegrator\">TriggeredIntegrator</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Integrator1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/Integrator2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The input <code>u</code> of <a href=\"modelica://Requirements.SignalAnalysis.TriggeredIntegrator\">TriggeredIntegrator</a>
is a sine of 0.3 Hz around an offset of 2, the Boolean input <code>active</code> is a pulse of period 2 s that starts at
1 s. The output is the integral of the sine while <code>active</code> is true; at every rising edge of
<code>active</code> the integrator state is reset to zero, so the output shows the integral over each active phase
separately.
</p>
</html>
"),     experiment(StopTime=8));
    end Integrator;

    model MovingAverage
      "Example for MovingAverage (output is the continuous moving average of the input, as long as input active is true)"
      extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.Sine sine(f=0.3, offset=2) "Sine at 0.3 Hz with offset 2: the averaged signal"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Modelica.Blocks.Sources.BooleanPulse pulse(          startTime=1, period=3) "Activation signal: pulse with period 3 s, starting at 1 s"
        annotation (Placement(transformation(extent={{-40,-40},{-20,-20}})));
      Requirements.SignalAnalysis.MovingAverage movAv1(T=0.2) "Moving average of the sine over 0.2 s while pulse is true"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(sine.y, movAv1.u)
        annotation (Line(points={{-39,10},{-30.5,10},{-22,10}}, color={0,0,127}));
      connect(pulse.y, movAv1.active) annotation (Line(points={{-19,-30},{-10,-30},{
              -10,-2}}, color={255,0,255}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using signal analysis block <a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">MovingAverage</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/MovingAverage1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/MovingAverage2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The input <code>u</code> of <a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">MovingAverage</a> is a sine
of 0.3 Hz around an offset of 2, the Boolean input <code>active</code> is a pulse of period 3 s that starts at 1 s. The
output is the continuous moving average of the sine over the last <code>T</code> = 0.2 s, computed only while
<code>active</code> is true. Compare the output with the sine to see the smoothing and delay of the average.
</p>
</html>
"),     experiment(StopTime=8));
    end MovingAverage;

    model TimeMonitoring
      "Example for TimeMonitoring (output is the time duration where the Boolean input was true)"
      extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable booleanTable(startValue=false, table={1,2,
            3.5,5,6,6.5}) "Boolean signal true on [1,2), [3.5,5) and [6,6.5) s"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Requirements.SignalAnalysis.TimeMonitoring timeMon1 "Time for which booleanTable has been true in its current true phase"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(booleanTable.y, timeMon1.u)
        annotation (Line(points={{-39,10},{-22,10},{-22,10}}, color={255,0,255}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using signal analysis block <a href=\"modelica://Requirements.SignalAnalysis.TimeMonitoring\">TimeMonitoring</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/TimeMonitoring1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/TimeMonitoring2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The Boolean input of <a href=\"modelica://Requirements.SignalAnalysis.TimeMonitoring\">TimeMonitoring</a> is true on
[1, 2), [3.5, 5) and [6, 6.5) s. The output is the time duration for which the input has been true: it rises with
slope 1 during every true phase, reaching 1 s, 1.5 s and 0.5 s at the ends of the three phases, and is zero while the
input is false. Such an output can be
compared with a limit to formulate duration requirements.
</p>
</html>
"),     experiment(StopTime=8));
    end TimeMonitoring;

    model CrossingMonitoring
      "Example for CrossingMonitoring (output is true for a positive threshold crossing of the input and false for a negative threshold crossing)"
      extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.Sine sine(f=2) "Sine of amplitude 1 at 2 Hz"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Requirements.SignalAnalysis.CrossingMonitoring crossingMon1(
          threshold=0.5) "True from an upward crossing of 0.5 until the next downward crossing"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(sine.y, crossingMon1.u)
        annotation (Line(points={{-39,10},{-22,10}},          color={0,0,127}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using signal analysis block <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/CrossingMonitoring1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/SignalAnalysis/CrossingMonitoring2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The input of <a href=\"modelica://Requirements.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a> is a sine of
amplitude 1 and frequency 2 Hz, the threshold is 0.5. The Boolean output becomes true when the sine crosses 0.5 in
positive direction and false when it crosses 0.5 in negative direction, so it is true for a part of every period of
0.5 s. Counting the rising edges of this output gives the frequency of the signal, as used in the MaxRisingFrequency
examples.
</p>
</html>
"),     experiment(StopTime=2));
    end CrossingMonitoring;

    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.SignalAnalysis\">SignalAnalysis</a>, which compute signals that are
then checked by the check blocks: exact and approximate derivatives of a sine
(<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.Derivatives\">Derivatives</a>), a triggered integral and a moving
average over the phases in which an activation signal is true
(<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.Integrator\">Integrator</a>,
<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.MovingAverage\">MovingAverage</a>), the duration for which a Boolean
signal is true (<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.TimeMonitoring\">TimeMonitoring</a>) and the
crossings of a threshold (<a href=\"modelica://Requirements.Examples.Elementary.SignalAnalysis.CrossingMonitoring\">CrossingMonitoring</a>).
</p>
</html>"));
  end SignalAnalysis;

  package LogicalBlocks "Library of examples using LogicalBlocks blocks"
    model Conversions
      "Examples for BooleanToProperty, IntegerToProperty, PropertyToBoolean, PropertyToInteger"
       import Requirements.Types.Property;
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable booleanTable(startValue=true, table={1.5,
            3.3,4.2}) "Boolean signal true until 1.5 s, toggling at 1.5, 3.3 and 4.2 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.LogicalBlocks.BooleanToProperty BtoP1 "Boolean to Property: false is Violated, true is Satisfied"
        annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
      Modelica.Blocks.Sources.IntegerTable integerTable(table=[0,3; 1,2; 2,1; 3,3; 4,
            2]) "Integer signal running through the values 3, 2, 1, 3, 2" annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Requirements.LogicalBlocks.IntegerToProperty ItoP1 "Integer to Property: 1 Violated, 2 Undecided, 3 Satisfied"
        annotation (Placement(transformation(extent={{-52,0},{-32,20}})));
      Requirements.LogicalBlocks.PropertyToBoolean PtoB1 "Property to Boolean, Undecided mapped to false"
        annotation (Placement(transformation(extent={{-20,-20},{0,0}})));
      Requirements.LogicalBlocks.PropertyToBoolean PtoB2(undecided=true) "Property to Boolean, Undecided mapped to true"
        annotation (Placement(transformation(extent={{-20,-40},{0,-20}})));
      Requirements.LogicalBlocks.PropertyToInteger PtoI1 "Property to Integer"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation

      connect(booleanTable.y, BtoP1.u) annotation (Line(
          points={{-59,50},{-47,50}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(integerTable.y, ItoP1.u) annotation (Line(
          points={{-59,10},{-49,10}},
          color={255,127,0},
          smooth=Smooth.None));
      connect(ItoP1.y, PtoB1.u) annotation (Line(
          points={{-36,10},{-30,10},{-30,-10},{-22,-10}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(ItoP1.y, PtoB2.u) annotation (Line(
          points={{-36,10},{-30,10},{-30,-30},{-22,-30}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(ItoP1.y, PtoI1.u) annotation (Line(
          points={{-36,10},{-17,10}},
          color={255,0,128},
          smooth=Smooth.None));
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Using conversion blocks from package
 <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/Conversions5.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/Conversions1.png\"></td>
<br>
    </tr>

<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/Conversions2.png\"></td>
<br>
    </tr>

<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/Conversions3.png\"></td>
<br>
    </tr>

<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/Conversions4.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation results</td>
   </tr>
</table>
<p>
<code>booleanTable</code> (true until 1.5 s, false until 3.3 s, true until 4.2 s, then false) is converted by
<code>BtoP1</code> into a Property (false gives Violated, true Satisfied). <code>integerTable</code> runs through the
Integer values 3, 2, 1, 3, 2 and is converted by <code>ItoP1</code> into Satisfied, Undecided, Violated, Satisfied,
Undecided. This Property is converted back by <code>PtoB1</code> (Undecided mapped to false), <code>PtoB2</code>
(Undecided mapped to true) and <code>PtoI1</code> (Integer code of the Property).
</p>
</html>"),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
                100}}),            graphics));
    end Conversions;
    extends Modelica.Icons.ExamplesPackage;

    model ThresholdComparisons
      "Examples for the threshold comparison blocks in package LogicalBlocks"
       import Requirements.Types.Property;
       extends Modelica.Icons.Example;

      Requirements.LogicalBlocks.GreaterThreshold gt1(threshold=0.5) "True while the sine is greater than 0.5"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Modelica.Blocks.Sources.Sine sine(amplitude=2, f=1) "Sine of amplitude 2 at 1 Hz: the compared signal"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.LogicalBlocks.GreaterEqualThreshold ge1(threshold=
            0.5) "True while the sine is greater than or equal to 0.5"
        annotation (Placement(transformation(extent={{-40,20},{0,40}})));
      Requirements.LogicalBlocks.LessThreshold lt1(threshold=0.5) "True while the sine is less than 0.5"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      Requirements.LogicalBlocks.LessEqualThreshold le1(threshold=0.5) "True while the sine is less than or equal to 0.5"
        annotation (Placement(transformation(extent={{-40,-20},{0,0}})));
      Requirements.LogicalBlocks.WithinBand band1(u_min=-0.5, u_max=
            0.5) "True while the sine is within -0.5 and 0.5"
        annotation (Placement(transformation(extent={{-40,-44},{0,-24}})));
    equation
      connect(sine.y, gt1.u) annotation (Line(
          points={{-59,50},{-42,50}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(sine.y, ge1.u) annotation (Line(
          points={{-59,50},{-52,50},{-52,30},{-42,30}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(lt1.u, ge1.u) annotation (Line(
          points={{-42,10},{-52,10},{-52,30},{-42,30}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(le1.u, ge1.u) annotation (Line(
          points={{-42,-10},{-52,-10},{-52,30},{-42,30}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(band1.u, gt1.u) annotation (Line(
          points={{-42,-34},{-52,-34},{-52,50},{-42,50}},
          color={0,0,127},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{
                -100,-100},{100,100}}), graphics), experiment(StopTime=2),
        Documentation(info="<html>
<p>
Using comparison blocks from package
 <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/ThresholdComparisons1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/ThresholdComparisons2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
A sine of amplitude 2 and frequency 1 Hz is compared with the threshold 0.5 by
<a href=\"modelica://Requirements.LogicalBlocks.GreaterThreshold\">GreaterThreshold</a>,
<a href=\"modelica://Requirements.LogicalBlocks.GreaterEqualThreshold\">GreaterEqualThreshold</a>,
<a href=\"modelica://Requirements.LogicalBlocks.LessThreshold\">LessThreshold</a> and
<a href=\"modelica://Requirements.LogicalBlocks.LessEqualThreshold\">LessEqualThreshold</a>, and with the band
[-0.5, 0.5] by <a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">WithinBand</a>. The Boolean outputs can be
used as the <code>check</code> or <code>condition</code> signals of the check blocks.
</p>
</html>"));
    end ThresholdComparisons;

    model DelayedRising
      "Example for DelayedRising (output is true, after a duration of a rising input edge and false after a falling input edge)"
       extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanTable timeTable(table={1,3,5,5.2,9,9.2,9.5,10.7},
          startValue=false) "Boolean signal true on [1,3), [5,5.2), [9,9.2) and [9.5,10.7) s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.LogicalBlocks.DelayedRising delayedRising1(u=
            timeTable.y, duration=1) "True 1 s after a rising edge of timeTable, false at its falling edge"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      annotation (experiment(StopTime=12),Documentation(info="<html>
<p>
Using logical block <a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">DelayedRising</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/DelayedRising1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/DelayedRising2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The input of <code>delayedRising1</code> is true on [1, 3), [5, 5.2), [9, 9.2) and [9.5, 10.7) s. With
<code>duration</code> = 1 s, the output becomes true 1 s after a rising edge of the input and false at the falling
edge. It is therefore true on [2, 3) and [10.5, 10.7) s only; the true phases of 0.2 s at 5 s and 9 s are shorter than
the delay and do not appear in the output.
</p>
</html>
"),     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                                   graphics));
    end DelayedRising;

    model AnyTrue
      "Example for AnyTrue (output is true if at least one input is true)"
      extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanStep booleanStep(startTime=2) "Boolean step to true at 2 s"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Modelica.Blocks.Sources.BooleanPulse booleanPulse(
        width=50,
        period=1.5,
        startTime=1.5) "Boolean pulse with period 1.5 s, starting at 1.5 s"
        annotation (Placement(transformation(extent={{-60,-32},{-40,-12}})));
      Requirements.Sources.BooleanConstant const1(c=false) "Constant false input"
        annotation (Placement(transformation(extent={{-60,24},{-40,44}})));
      Requirements.LogicalBlocks.AnyTrue anyTrue1(nu=3) "True if at least one of the three inputs is true"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(const1.y, anyTrue1.u[1]) annotation (Line(points={{-39,34},{-26,
              34},{-26,12.6667},{-15,12.6667}}, color={255,0,255}));
      connect(booleanStep.y, anyTrue1.u[2]) annotation (Line(points={{-39,10},{
              -15,10},{-15,10}}, color={255,0,255}));
      connect(booleanPulse.y, anyTrue1.u[3]) annotation (Line(points={{-39,-22},
              {-28,-22},{-28,7.33333},{-15,7.33333}}, color={255,0,255}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using logical block <a href=\"modelica://Requirements.LogicalBlocks.AnyTrue\">AnyTrue</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/AnyTrue1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/AnyTrue2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The three inputs of <code>anyTrue1</code> are a constant false, a Boolean step to true at 2 s and a Boolean pulse of
period 1.5 s that starts at 1.5 s. The output is the logical or of the inputs: it is true while the pulse is true
before 2 s and permanently true from 2 s on, because the step input stays true. The number of inputs is set by
<code>nu</code> = 3.
</p>
</html>
"),     experiment(StopTime=5));
    end AnyTrue;

    model AllTrue "Example for AllTrue (output is true if all inputs are true)"
      extends Modelica.Icons.Example;

      Modelica.Blocks.Sources.BooleanStep booleanStep(startTime=2) "Boolean step to true at 2 s"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Modelica.Blocks.Sources.BooleanPulse booleanPulse(
        width=50,
        period=1.5,
        startTime=1.5) "Boolean pulse with period 1.5 s, starting at 1.5 s"
        annotation (Placement(transformation(extent={{-60,-32},{-40,-12}})));
      Requirements.Sources.BooleanConstant const1 "Constant true input"
        annotation (Placement(transformation(extent={{-60,24},{-40,44}})));
      Requirements.LogicalBlocks.AllTrue allTrue1(nu=3) "True if all three inputs are true"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(const1.y, allTrue1.u[1]) annotation (Line(points={{-39,34},{-28,
              34},{-28,12.6667},{-15,12.6667}}, color={255,0,255}));
      connect(booleanStep.y, allTrue1.u[2]) annotation (Line(points={{-39,10},{
              -15,10},{-15,10}}, color={255,0,255}));
      connect(booleanPulse.y, allTrue1.u[3]) annotation (Line(points={{-39,-22},
              {-28,-22},{-28,7.33333},{-15,7.33333}}, color={255,0,255}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using logical block <a href=\"modelica://Requirements.LogicalBlocks.AllTrue\">AllTrue</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/AllTrue1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/AllTrue2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The three inputs of <code>allTrue1</code> are a constant true, a Boolean step to true at 2 s and a Boolean pulse of
period 1.5 s that starts at 1.5 s. The output is the logical and of the inputs: it is false before 2 s, because the
step input is still false, and follows the pulse from 2 s on. The number of inputs is set by <code>nu</code> = 3.
</p>
</html>
"),     experiment(StopTime=5));
    end AllTrue;

    model PropertyNot
      "Example for PropertyNot (4-valued logic 'not' of a Property input)"
      import Requirements;
      extends Modelica.Icons.Example;

      Requirements.Sources.PropertyTable p(table=[0,1; 3,2; 6,3; 9,2;
            12,1; 13,3]) "Property signal running through Violated, Undecided and Satisfied"
        annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
      Requirements.LogicalBlocks.PropertyNot not1 "Logical not of p"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(p.y, not1.u)
        annotation (Line(points={{-29,10},{-17,10}}, color={255,0,128}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using logical block <a href=\"modelica://Requirements.LogicalBlocks.PropertyNot\">PropertyNot</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyNot1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyNot2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
The <a href=\"modelica://Requirements.Sources.PropertyTable\">PropertyTable</a> <code>p</code> runs through Violated
(0 s), Undecided (3 s), Satisfied (6 s), Undecided (9 s), Violated (12 s) and Satisfied (13 s).
<a href=\"modelica://Requirements.LogicalBlocks.PropertyNot\">PropertyNot</a> negates it in the multi-valued logic of
the library: Violated becomes Satisfied and vice versa, while Undecided stays Undecided.
</p>
</html>
"),     experiment(StopTime=14));
    end PropertyNot;

    model PropertyOr
      "Example for PropertyOr (3-valued logic 'or' of Property input u)"
      import Requirements;
      extends Modelica.Icons.Example;

      Requirements.Sources.PropertyTable p1(table=[0,1; 3,2; 6,3; 9,2; 12,1; 13,3]) "First property input"
        annotation (Placement(transformation(extent={{-60,30},{-40,50}})));
      Requirements.Sources.PropertyTable p2(table=[0,1; 1,2; 4,3; 7,1; 10,2; 12,3]) "Second property input"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Requirements.Sources.PropertyTable p3(table=[0,1; 2,3; 5,1; 8,2; 11,3; 13,3]) "Third property input"
        annotation (Placement(transformation(extent={{-60,-30},{-40,-10}})));
      Requirements.LogicalBlocks.PropertyOr or1(nu=3) "Logical or of p1, p2 and p3"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(p1.y, or1.u[1]) annotation (Line(points={{-39,40},{-34,40},{-28,
              40},{-28,12.6667},{-15,12.6667}}, color={255,0,128}));
      connect(p2.y, or1.u[2])
        annotation (Line(points={{-39,10},{-15,10}}, color={255,0,128}));
      connect(p3.y, or1.u[3]) annotation (Line(points={{-39,-20},{-28,-20},{-28,
              7.33333},{-15,7.33333}}, color={255,0,128}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using logical block <a href=\"modelica://Requirements.LogicalBlocks.PropertyOr\">PropertyOr</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyOr1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyOr2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Three <a href=\"modelica://Requirements.Sources.PropertyTable\">PropertyTable</a> sources <code>p1</code>,
<code>p2</code> and <code>p3</code> run through the values Violated, Undecided and Satisfied at different times, so
that many combinations of the three inputs occur within 14 s. <code>or1</code> computes their logical or in the
multi-valued logic of the library: the result is Satisfied if one input is Satisfied, Violated if all are Violated,
and Undecided otherwise.
</p>
</html>
"),     experiment(StopTime=14));
    end PropertyOr;

    model PropertyAnd
      "Example for PropertyAnd (3-valued logic 'and' of Property input u)"
      import Requirements;
      extends Modelica.Icons.Example;

      Requirements.Sources.PropertyTable p1(table=[0,1; 3,2; 6,3; 9,2; 12,1; 13,3]) "First property input"
        annotation (Placement(transformation(extent={{-60,30},{-40,50}})));
      Requirements.Sources.PropertyTable p2(table=[0,1; 1,2; 4,3; 7,1; 10,2; 12,3]) "Second property input"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
      Requirements.Sources.PropertyTable p3(table=[0,1; 2,3; 5,1; 8,2; 11,3; 13,3]) "Third property input"
        annotation (Placement(transformation(extent={{-60,-30},{-40,-10}})));
      Requirements.LogicalBlocks.PropertyAnd and1(nu=3) "Logical and of p1, p2 and p3"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
    equation
      connect(p1.y, and1.u[1]) annotation (Line(points={{-39,40},{-34,40},{-28,
              40},{-28,12.6667},{-15,12.6667}},
                                           color={255,0,128}));
      connect(p2.y, and1.u[2])
        annotation (Line(points={{-39,10},{-15,10}},          color={255,0,128}));
      connect(p3.y, and1.u[3]) annotation (Line(points={{-39,-20},{-28,-20},{
              -28,7.33333},{-15,7.33333}},
                              color={255,0,128}));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics),
                Documentation(info="<html>
<p>
Using logical block <a href=\"modelica://Requirements.LogicalBlocks.PropertyAnd\">PropertyAnd</a> as
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyAnd1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Elementary/LogicalBlocks/PropertyAnd2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
<p>
Three <a href=\"modelica://Requirements.Sources.PropertyTable\">PropertyTable</a> sources <code>p1</code>,
<code>p2</code> and <code>p3</code> run through the values Violated, Undecided and Satisfied at different times, so
that many combinations of the three inputs occur within 14 s. <code>and1</code> computes their logical and in the
multi-valued logic of the library: the result is Violated if one input is Violated, Satisfied if all are Satisfied,
and Undecided otherwise.
</p>
</html>
"),     experiment(StopTime=14));
    end PropertyAnd;

    model PropertyTable4
      "The four-valued (ETL) tables of and4, or4 and not4 asserted entry by entry, and the laws that fail"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.LogicalFunctions.and4;
      import Requirements.LogicalFunctions.or4;
      import Requirements.LogicalFunctions.not4;
      import Requirements.LogicalFunctions.and4All;
      import Requirements.LogicalFunctions.or4All;

      // The four values in their Integer order (1, 2, 3, 4)
      constant Property V = Property.Violated "Violated";
      constant Property U = Property.Undecided "Undecided";
      constant Property S = Property.Satisfied "Satisfied";
      constant Property N = Property.Undefined "Undefined: not applicable, the neutral element";
      constant Property values[4] = {V, U, S, N} "The four property values in their Integer order";
      // The tables, transcribed from the CRML specification (rows a, columns b):
      // Undefined is neutral, an Undecided operand decides only against Violated (and)
      // or Satisfied (or), negation fixes Undecided and Undefined
      constant Property andTable[4, 4] = {{V, V, V, V}, {V, U, U, U}, {V, U, S, S}, {V, U, S, N}} "Expected and4(a, b), row a, column b";
      constant Property orTable[4, 4] = {{V, U, S, V}, {U, U, S, U}, {S, S, S, S}, {V, U, S, N}} "Expected or4(a, b), row a, column b";
      constant Property notTable[4] = {S, U, V, N} "Expected not4(a)";

      // The two sources run through all 16 pairs (a changes every 4 s, b every second)
      Requirements.Sources.PropertyTable a(table=[0,1; 4,2; 8,3; 12,4]) "First operand, changing every 4 s"
        annotation (Placement(transformation(extent={{-80,20},{-60,40}})));
      Requirements.Sources.PropertyTable b(table=[0,1; 1,2; 2,3; 3,4; 4,1; 5,2; 6,3; 7,4;
            8,1; 9,2; 10,3; 11,4; 12,1; 13,2; 14,3; 15,4]) "Second operand, changing every second"
        annotation (Placement(transformation(extent={{-80,-20},{-60,0}})));
      Requirements.LogicalBlocks.PropertyAnd and1(nu=2) "and of a and b, compared with andTable"
        annotation (Placement(transformation(extent={{-20,30},{0,50}})));
      Requirements.LogicalBlocks.PropertyOr or1(nu=2) "or of a and b, compared with orTable"
        annotation (Placement(transformation(extent={{-20,0},{0,20}})));
      Requirements.LogicalBlocks.PropertyNot not1 "not of a, compared with notTable"
        annotation (Placement(transformation(extent={{-20,-30},{0,-10}})));
      Requirements.LogicalBlocks.PropertyAnd andEmpty "nu = 0: the neutral element, Undefined"
        annotation (Placement(transformation(extent={{40,30},{60,50}})));
      Requirements.LogicalBlocks.PropertyOr orEmpty "nu = 0: the neutral element, Undefined"
        annotation (Placement(transformation(extent={{40,0},{60,20}})));
      Integer nAbsorption = countAbsorptionFailures(values)
        "Triples (a,b,c) at which a and (a or b) = a fails: 12 of 64";
      Integer nDistributivity = countDistributivityFailures(values)
        "Triples (a,b,c) at which a and (b or c) = (a and b) or (a and c) fails: 6 of 64";
    protected
      function tablesHold
        "true if and4, or4 and not4 reproduce the tables at every entry and are commutative, associative, involutive and De Morgan dual"
        input Property values[4] "The four property values";
        input Property andTable[4, 4] "Expected and4 table";
        input Property orTable[4, 4] "Expected or4 table";
        input Property notTable[4] "Expected not4 table";
        output Boolean ok = true "True if every entry and law holds";
      algorithm
        for i in 1:4 loop
          ok := ok and not4(values[i]) == notTable[i] and not4(not4(values[i])) == values[i];
          for j in 1:4 loop
            ok := ok and and4(values[i], values[j]) == andTable[i, j];
            ok := ok and or4(values[i], values[j]) == orTable[i, j];
            ok := ok and and4(values[i], values[j]) == and4(values[j], values[i]);
            ok := ok and or4(values[i], values[j]) == or4(values[j], values[i]);
            ok := ok and or4(values[i], values[j]) == not4(and4(not4(values[i]), not4(values[j])));
            for k in 1:4 loop
              ok := ok and and4(and4(values[i], values[j]), values[k]) == and4(values[i], and4(values[j], values[k]));
              ok := ok and or4(or4(values[i], values[j]), values[k]) == or4(values[i], or4(values[j], values[k]));
            end for;
          end for;
        end for;
      end tablesHold;

      function countAbsorptionFailures "Number of triples (a,b,c) at which a and4 (a or4 b) <> a"
        input Property values[4] "The four property values";
        output Integer n = 0 "Number of failing triples";
      algorithm
        for i in 1:4 loop
          for j in 1:4 loop
            for k in 1:4 loop
              n := n + (if and4(values[i], or4(values[i], values[j])) <> values[i] then 1 else 0);
            end for;
          end for;
        end for;
      end countAbsorptionFailures;

      function countDistributivityFailures "Number of triples (a,b,c) at which a and4 (b or4 c) <> (a and4 b) or4 (a and4 c)"
        input Property values[4] "The four property values";
        output Integer n = 0 "Number of failing triples";
      algorithm
        for i in 1:4 loop
          for j in 1:4 loop
            for k in 1:4 loop
              n := n + (if and4(values[i], or4(values[j], values[k])) <>
                           or4(and4(values[i], values[j]), and4(values[i], values[k])) then 1 else 0);
            end for;
          end for;
        end for;
      end countDistributivityFailures;
    equation
      connect(a.y, and1.u[1]) annotation (Line(points={{-59,30},{-40,30},{-40,43.5},{-15,43.5}}, color={255,0,128}));
      connect(b.y, and1.u[2]) annotation (Line(points={{-59,-10},{-40,-10},{-40,36.5},{-15,36.5}}, color={255,0,128}));
      connect(a.y, or1.u[1]) annotation (Line(points={{-59,30},{-40,30},{-40,13.5},{-15,13.5}}, color={255,0,128}));
      connect(b.y, or1.u[2]) annotation (Line(points={{-59,-10},{-40,-10},{-40,6.5},{-15,6.5}}, color={255,0,128}));
      connect(a.y, not1.u) annotation (Line(points={{-59,30},{-40,30},{-40,-20},{-17,-20}}, color={255,0,128}));

      // The blocks follow the tables at every instant of the 16 pairs
      assert(and1.y == andTable[Integer(a.y), Integer(b.y)], "PropertyAnd differs from the and4 table");
      assert(or1.y == orTable[Integer(a.y), Integer(b.y)], "PropertyOr differs from the or4 table");
      assert(not1.y == notTable[Integer(a.y)], "PropertyNot differs from the not4 table");
      assert(andEmpty.y == N and orEmpty.y == N, "an unconnected PropertyAnd / PropertyOr is Undefined, the neutral element");

      // Every entry of the three tables through the functions, with the laws that hold
      assert(tablesHold(values, andTable, orTable, notTable),
        "and4 / or4 / not4 differ from the ETL tables, or commutativity, associativity, involution or De Morgan fails");

      // The laws that FAIL, with the counterexamples of the research (every one involves Undefined):
      // absorption: Undefined and (Undefined or Satisfied) = Satisfied, not Undefined
      assert(and4(N, or4(N, S)) == S and or4(N, and4(N, S)) == S, "absorption counterexample");
      // distributivity: Satisfied and (Violated or Undefined) = Violated, but (S and V) or (S and N) = Satisfied
      assert(and4(S, or4(V, N)) == V and or4(and4(S, V), and4(S, N)) == S, "distributivity counterexample");
      // complements: Undecided and not Undecided = Undecided, Undefined and not Undefined = Undefined
      assert(and4(U, not4(U)) == U and and4(N, not4(N)) == N, "complements counterexample");
      assert(nAbsorption == 12 and nDistributivity == 6, "12 of 64 absorption and 6 of 64 distributivity failures expected");

      // The folds: Undefined elements drop out, the vector is otherwise a Kleene and / or
      assert(and4All({N, S, N}) == S and and4All({N, U, S}) == U and and4All({S, V, U}) == V and and4All({N, N}) == N, "and4All");
      assert(or4All({N, V, N}) == V and or4All({V, U, N}) == U and or4All({V, S, U}) == S and or4All({N, N}) == N, "or4All");
      annotation (experiment(StopTime=16), Documentation(info="<html>
<p>
The four-valued logic of <a href=\"modelica://Requirements.Types.Property\">Types.Property</a>,
asserted: the two sources run through all 16 pairs of values in 16 s and the blocks
<a href=\"modelica://Requirements.LogicalBlocks.PropertyAnd\">PropertyAnd</a>,
<a href=\"modelica://Requirements.LogicalBlocks.PropertyOr\">PropertyOr</a> and
<a href=\"modelica://Requirements.LogicalBlocks.PropertyNot\">PropertyNot</a> are compared with the
tables of the extended temporal logic (ETL) of EDF's ReqSysPro / CRML at every instant; the functions
<a href=\"modelica://Requirements.LogicalFunctions.and4\">and4</a>,
<a href=\"modelica://Requirements.LogicalFunctions.or4\">or4</a> and
<a href=\"modelica://Requirements.LogicalFunctions.not4\">not4</a> are checked against every table entry,
and the laws that hold (commutativity, associativity, involution, De Morgan) and the ones that fail are
asserted with counterexamples. An unconnected PropertyAnd or PropertyOr (<code>nu = 0</code>) gives
Undefined, the neutral element.
</p>

<h4>The laws that fail</h4>
<p>
The Modelica 2023 paper on CRML states that the four-valued algebra satisfies all Boolean laws except the
complements law. Enumerating all 64 triples over the four values from the paper's own three generating
rules (Undefined is neutral; an Undecided operand decides only against Violated for <em>and</em> and
Satisfied for <em>or</em>; negation fixes Undecided and Undefined) shows more:
</p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Law</th><th>Result</th><th>Counterexample</th></tr>
<tr><td>De Morgan, involution, commutativity, associativity, idempotence</td><td>hold</td><td>&mdash;</td></tr>
<tr><td>Absorption <code>a and (a or b) = a</code></td><td><b>fails, 12 of 64 triples</b></td>
    <td><code>a = Undefined, b = Satisfied</code>: <code>Undefined or Satisfied = Satisfied</code>,
        <code>Undefined and Satisfied = Satisfied &ne; Undefined</code></td></tr>
<tr><td>Distributivity <code>a and (b or c) = (a and b) or (a and c)</code></td><td><b>fails, 6 of 64 triples</b></td>
    <td><code>a = Satisfied, b = Violated, c = Undefined</code>: left side <code>Satisfied and Violated = Violated</code>,
        right side <code>Violated or Satisfied = Satisfied</code></td></tr>
<tr><td>Complements <code>a and not a = Violated</code></td><td>fails (acknowledged by the paper)</td>
    <td><code>Undecided</code>, <code>Undefined</code></td></tr>
</table>
<p>
Every absorption and distributivity failure involves Undefined: they are caused by the neutral-element
design itself. The structure is therefore not a Boolean algebra and not a lattice (Undefined is the top of
the <em>and</em>-order and the bottom of the <em>or</em>-order). Absorption and distributivity are exactly
the rewrites an expression simplifier applies, so <b>no Boolean simplification may be applied to an
expression over Property values</b>: a diagram of Property blocks is evaluated as drawn.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end PropertyTable4;
    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a>: the conversions between Boolean,
Integer and Property signals, threshold comparisons of a Real signal, a delayed rising edge, the logical or and and of
Boolean vectors (AnyTrue, AllTrue), and the not, or and and of Property signals in the multi-valued logic of the
library. <a href=\"modelica://Requirements.Examples.Elementary.LogicalBlocks.PropertyTable4\">PropertyTable4</a> asserts the complete
four-valued truth tables of and, or and not, including the value Undefined, together with the algebraic laws that hold
and those that fail.
</p>
</html>"));
  end LogicalBlocks;

  package LogicalFunctions "Library of examples using the functions of LogicalFunctions"
    extends Modelica.Icons.ExamplesPackage;

    record PumpState "State of a pump, as seen by the requirement functions of these examples"
      extends Modelica.Icons.Record;
      Boolean isActive "= true, if the pump is running";
      SI.Pressure p_a "Pressure at the pump inlet";
      annotation (Documentation(info="<html>
<p>
A stand-in for a pump model in the examples
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.exists\">exists</a>,
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.forall\">forall</a> and
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.forall3\">forall3</a>: it carries the two
values a requirement on a pump group looks at, whether the pump runs (<code>isActive</code>) and its inlet pressure
(<code>p_a</code>), so that the requirements can be written with array comprehensions over the pumps, such as
<code>{pumps[i].isActive for i in 1:size(pumps,1)}</code>. The examples set both values as functions of time.
</p>
</html>"));
    end PumpState;

    model card "Example for card (number of true elements of a Boolean vector)"
      extends Modelica.Icons.Example;
      Boolean b[3] = {time >= 1 and time < 2 or time >= 3 and time < 4,
                      time < 1.5 or time >= 3.3 and time < 4.2,
                      true} "Boolean vector";
      Integer nTrueElements = Requirements.LogicalFunctions.card(b) "Number of true elements of b";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.card\">card</a> as
</p>
<blockquote><pre>
nTrueElements = card(b);
</pre></blockquote>
<p>
on a vector of three Boolean signals: <code>b[1]</code> is true from 1 s to 2 s and from 3 s to 4 s, <code>b[2]</code>
until 1.5 s and from 3.3 s to 4.2 s, and <code>b[3]</code> is always true. <code>nTrueElements</code> counts the true
elements: 2 at the start, 3 from 1 s to 1.5 s and from 3.3 s to 4 s, and 1 from 2 s to 3 s and after 4.2 s.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/card.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end card;

    model exists "Example for exists (at least one element of a Boolean vector is true)"
      extends Modelica.Icons.Example;
      PumpState pumps[3] "The three pumps of a pump group";
      Boolean atleastOnePumpActive = Requirements.LogicalFunctions.exists({pumps[i].isActive for i in 1:size(pumps,1)})
        "= true, if at least one pump is running";
    equation
      pumps[1].isActive = time < 1 or time >= 2 and time < 3;
      pumps[2].isActive = time < 0.5 or time >= 2.5;
      pumps[3].isActive = time >= 1.5 and time < 1.9;
      pumps.p_a = fill(2e5, 3);
      annotation (experiment(StopTime=3.5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.exists\">exists</a> as
</p>
<blockquote><pre>
atleastOnePumpActive = exists({pumps[i].isActive <b>for</b> i <b>in</b> 1:size(pumps,1)});
</pre></blockquote>
<p>
on a group of three pumps (<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.PumpState\">PumpState</a>):
pump 1 runs until 1 s and from 2 s to 3 s, pump 2 until 0.5 s and from 2.5 s, and pump 3 from 1.5 s to 1.9 s.
<code>atleastOnePumpActive</code> is false while no pump runs, from 1 s to 1.5 s and from 1.9 s to 2 s, and true
otherwise. The pump pressures are not used here.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/exists.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end exists;

    model forall "Example for forall (all elements of a Boolean vector are true)"
      extends Modelica.Icons.Example;
      parameter SI.Pressure p_cavitate = 1 "Inlet pressure below which a pump cavitates";
      PumpState pumps[3] "The three pumps of a pump group";
      Boolean noCavitation = Requirements.LogicalFunctions.forall({pumps[i].p_a > p_cavitate for i in 1:size(pumps,1)})
        "= true, if no pump cavitates";
    equation
      pumps.isActive = fill(true, 3);
      pumps[1].p_a = 2 + 1.5*sin(2*Modelica.Constants.pi*time/2.1);
      pumps[2].p_a = 5 + 4.5*cos(2*time);
      pumps[3].p_a = 2.5;
      annotation (experiment(StopTime=4), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.forall\">forall</a> as
</p>
<blockquote><pre>
noCavitation = forall({pumps[i].p_a &gt; p_cavitate <b>for</b> i <b>in</b> 1:size(pumps,1)});
</pre></blockquote>
<p>
on a group of three pumps (<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.PumpState\">PumpState</a>)
whose inlet pressures are <code>2 + 1.5*sin(2*pi*time/2.1)</code>, <code>5 + 4.5*cos(2*time)</code> and
<code>2.5</code> (in Pa, small values to keep the plot readable), against <code>p_cavitate = 1</code>.
<code>noCavitation</code> is false while at least one pressure is at or below <code>p_cavitate</code>: from about
1.29 s to 1.86 s (the first pressure, and from 1.33 s to 1.81 s the second one too) and from about 3.39 s to 3.96 s
(the first one).
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/forall.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end forall;

    model implies "Example for implies (logical implication condition => check)"
      extends Modelica.Icons.Example;
      Boolean condition = time >= 1 and time < 2 or time >= 3 and time < 4 "Condition under which check must hold";
      Boolean check = time < 1.5 or time >= 3.3 and time < 4.2 "Value that must be true while condition is true";
      Boolean property = Requirements.LogicalFunctions.implies(condition, check) "= condition => check";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.implies\">implies</a> as
</p>
<blockquote><pre>
property = implies(condition, check);
</pre></blockquote>
<p>
<code>condition</code> is true from 1 s to 2 s and from 3 s to 4 s; <code>check</code> is true until 1.5 s and from
3.3 s to 4.2 s. <code>property</code> is false only where <code>condition</code> is true and <code>check</code> is
false, from 1.5 s to 2 s and from 3 s to 3.3 s. Compare with
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.during\">during</a>, which on the same signals
returns Undefined instead of true while the condition is false.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/implies.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end implies;

    model first "Example for first (first element of a Boolean vector)"
      extends Modelica.Icons.Example;
      Boolean b[3] = {time >= 1 and time < 2 or time >= 3 and time < 4,
                      true,
                      time < 1.5 or time >= 3.3 and time < 4.2} "Boolean vector";
      Boolean firstBooleanElement = Requirements.LogicalFunctions.first(b) "First element of b";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.first\">first</a> as
</p>
<blockquote><pre>
firstBooleanElement = first(b);
</pre></blockquote>
<p>
on a vector of three Boolean signals; <code>firstBooleanElement</code> equals <code>b[1]</code>, which is true from
1 s to 2 s and from 3 s to 4 s. <a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.last\">last</a>
uses the same vector.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/first.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end first;

    model last "Example for last (last element of a Boolean vector)"
      extends Modelica.Icons.Example;
      Boolean b[3] = {time >= 1 and time < 2 or time >= 3 and time < 4,
                      true,
                      time < 1.5 or time >= 3.3 and time < 4.2} "Boolean vector";
      Boolean lastBooleanElement = Requirements.LogicalFunctions.last(b) "Last element of b";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.last\">last</a> as
</p>
<blockquote><pre>
lastBooleanElement = last(b);
</pre></blockquote>
<p>
on the vector of <a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.first\">first</a>;
<code>lastBooleanElement</code> equals <code>b[3]</code>, which is true until 1.5 s and from 3.3 s to 4.2 s.
The function takes the last element whatever the size of the vector, which is useful when the vector is built by an
array comprehension and its size depends on parameters.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/last.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end last;

    model oneTrue "Example for oneTrue (exactly one element of a Boolean vector is true)"
      extends Modelica.Icons.Example;
      Boolean b[4] = {time >= 1 and time < 2 or time >= 3 and time < 4,
                      true,
                      time < 1.5 or time >= 3.3 and time < 4.2,
                      false} "Boolean vector";
      Boolean oneTrueElement = Requirements.LogicalFunctions.oneTrue(b) "= true, if exactly one element of b is true";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.oneTrue\">oneTrue</a> as
</p>
<blockquote><pre>
oneTrueElement = oneTrue(b);
</pre></blockquote>
<p>
on a vector of four Boolean signals: <code>b[1]</code> is true from 1 s to 2 s and from 3 s to 4 s, <code>b[2]</code>
is always true, <code>b[3]</code> is true until 1.5 s and from 3.3 s to 4.2 s, and <code>b[4]</code> is always false.
<code>oneTrueElement</code> is true only where <code>b[2]</code> is the only true element: from 2 s to 3 s and after
4.2 s.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/oneTrue.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end oneTrue;

    model toProperty "Example for BooleanToProperty (Boolean to Property conversion)"
      extends Modelica.Icons.Example;
      Boolean check = time < 1.5 or time >= 3.3 and time < 4.2 "Boolean signal";
      Requirements.Types.Property property = Requirements.LogicalFunctions.BooleanToProperty(check)
        "check as a Property";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">BooleanToProperty</a> as
</p>
<blockquote><pre>
property = BooleanToProperty(check);
</pre></blockquote>
<p>
<code>check</code> is true until 1.5 s and from 3.3 s to 4.2 s; <code>property</code> is Satisfied where it is true and
Violated where it is false. The conversion never gives Undecided or Undefined.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/toProperty.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end toProperty;

    model during "Example for during (check is true as long as condition is true)"
      extends Modelica.Icons.Example;
      Boolean condition = time >= 1 and time < 2 or time >= 3 and time < 4 "Verify check as long as condition = true";
      Boolean check = time < 1.5 or time >= 3.3 and time < 4.2 "As long as condition is true, check should be true";
      Requirements.Types.Property property = Requirements.LogicalFunctions.during(condition, check)
        "Satisfied/Violated (check) while condition is true, otherwise Undefined";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.during\">during</a> as
</p>
<blockquote><pre>
property = during(condition, check);
</pre></blockquote>
<p>
with the signals of <a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.implies\">implies</a>.
While <code>condition</code> is true (1 s to 2 s and 3 s to 4 s), <code>property</code> is Satisfied where
<code>check</code> is true (1 s to 1.5 s, 3.3 s to 4 s) and Violated where it is false (1.5 s to 2 s, 3 s to 3.3 s).
While <code>condition</code> is false it is Undefined: the property does not apply.
</p>
<p>
The screenshot below dates from version 0.6, when <code>during</code> returned Undecided instead of Undefined
while the condition is false; the current result is Undefined there.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/during.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result (version 0.6)</td>
   </tr>
</table>
</html>"));
    end during;

    model during3 "Example for during3 (check is Satisfied as long as condition is true, check in 4-valued logic)"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Boolean condition = time >= 1 and time < 2 or time >= 3 and time < 4 "Verify check as long as condition = true";
      Property check = if time < 1.5 then Property.Satisfied
                       elseif time < 3.3 then Property.Violated
                       elseif time < 4.2 then Property.Satisfied
                       else Property.Violated "As long as condition is true, check should be Satisfied";
      Property property = Requirements.LogicalFunctions.during3(condition, check)
        "check while condition is true, otherwise Undefined";
      annotation (experiment(StopTime=5), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.during3\">during3</a> as
</p>
<blockquote><pre>
property = during3(condition, check);
</pre></blockquote>
<p>
<code>condition</code> is true from 1 s to 2 s and from 3 s to 4 s; <code>check</code> is a Property that is Satisfied
until 1.5 s, Violated until 3.3 s, Satisfied until 4.2 s and Violated after. While <code>condition</code> is true,
<code>property</code> follows <code>check</code>; while it is false, <code>property</code> is Undefined.
</p>
<p>
The screenshot below dates from version 0.6, when <code>during3</code> returned Undecided instead of Undefined
while the condition is false; the current result is Undefined there.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/during3.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result (version 0.6)</td>
   </tr>
</table>
</html>"));
    end during3;

    model forall3 "Example for forall3 (4-valued and of a Property vector, superseded by and4All)"
      extends Modelica.Icons.Example;
      import Requirements.LogicalFunctions.during;
      parameter SI.Pressure p_cavitate = 1 "Inlet pressure below which a pump cavitates";
      PumpState pumps[3] "The three pumps of a pump group";
      Requirements.Types.Property properties[3] = {during(pumps[i].isActive, check=pumps[i].p_a > p_cavitate) for i in 1:size(pumps,1)}
        "No cavitation while the pump runs, per pump";
      Requirements.Types.Property result = Requirements.LogicalFunctions.forall3(properties)
        "No pump that runs cavitates";
    equation
      pumps[1].isActive = time >= 0.5;
      pumps[2].isActive = time < 0.7 or time >= 1.2;
      pumps[3].isActive = time >= 0.5;
      pumps[1].p_a = 2 + 1.5*sin(2*Modelica.Constants.pi*time/2.1);
      pumps[2].p_a = 5 + 4.5*cos(2*time);
      pumps[3].p_a = 2.5;
      annotation (experiment(StopTime=2), Documentation(info="<html>
<p>
Calls function <a href=\"modelica://Requirements.LogicalFunctions.forall3\">forall3</a> as
</p>
<blockquote><pre>
properties = {during(pumps[i].isActive, check=pumps[i].p_a &gt; p_cavitate) <b>for</b> i <b>in</b> 1:size(pumps,1)};
result = forall3(properties);
</pre></blockquote>
<p>
on the pressures of <a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.forall\">forall</a>, now
with the pumps switching: pumps 1 and 3 run from 0.5 s, pump 2 is off from 0.7 s to 1.2 s. Each element of
<code>properties</code> is Undefined while its pump is off, otherwise Satisfied or Violated by its pressure: pump 1
cavitates from about 1.29 s to 1.86 s, pump 2 from about 1.33 s to 1.81 s, pump 3 never. <code>result</code> is
Violated from about 1.29 s to 1.86 s, while at least one element is Violated, and Satisfied otherwise: at the start
only pump 2 runs, and the Undefined elements of the pumps that are off do not affect the result.
</p>
<p>
The screenshots below date from version 0.6, when <code>during</code> returned Undecided instead of Undefined
while the condition is false, and use slightly different pressures.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/forall3_1.png\"></td>
    </tr>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/forall3_2.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result (version 0.6)</td>
   </tr>
</table>
</html>"));
    end forall3;

    model CardProperties "Example for cardSatisfied, cardUndecided and cardViolated (counting the values of a Property vector)"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.LogicalFunctions.cardSatisfied;
      import Requirements.LogicalFunctions.cardUndecided;
      import Requirements.LogicalFunctions.cardViolated;
      Property p[3] = {
        if time < 3 then Property.Violated elseif time < 6 then Property.Undecided elseif time < 9 then Property.Satisfied
          elseif time < 12 then Property.Undecided else Property.Violated,
        if time < 1 then Property.Violated elseif time < 4 then Property.Undecided elseif time < 7 then Property.Satisfied
          elseif time < 10 then Property.Violated elseif time < 13 then Property.Undecided else Property.Satisfied,
        if time < 2 then Property.Violated elseif time < 5 then Property.Satisfied elseif time < 8 then Property.Violated
          elseif time < 11 then Property.Undecided else Property.Satisfied} "Property vector";
      Integer nSatisfied = cardSatisfied(p) "Number of Satisfied elements of p";
      Integer nUndecided = cardUndecided(p) "Number of Undecided elements of p";
      Integer nViolated = cardViolated(p) "Number of Violated elements of p";
      annotation (experiment(StopTime=14), Documentation(info="<html>
<p>
Calls the functions <a href=\"modelica://Requirements.LogicalFunctions.cardSatisfied\">cardSatisfied</a>,
<a href=\"modelica://Requirements.LogicalFunctions.cardUndecided\">cardUndecided</a> and
<a href=\"modelica://Requirements.LogicalFunctions.cardViolated\">cardViolated</a> as
</p>
<blockquote><pre>
nSatisfied = cardSatisfied(p);
nUndecided = cardUndecided(p);
nViolated  = cardViolated(p);
</pre></blockquote>
<p>
on a vector of three Property signals that step between Violated, Undecided and Satisfied every 3 s, offset from each
other: <code>p[1]</code> is Violated until 3 s, Undecided until 6 s, Satisfied until 9 s, Undecided until 12 s and
Violated after; <code>p[2]</code> is Violated until 1 s, Undecided until 4 s, Satisfied until 7 s, Violated until 10 s,
Undecided until 13 s and Satisfied after; <code>p[3]</code> is Violated until 2 s, Satisfied until 5 s, Violated until
8 s, Undecided until 11 s and Satisfied after. At every instant the three counts add up to 3, since no element is
Undefined.
</p>
<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/cardSatisfied.png\"></td>
    </tr>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/cardUndecided.png\"></td>
    </tr>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/cardViolated.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
    end CardProperties;
    annotation (Documentation(info="<html>
<p>
Examples of the functions of package <a href=\"modelica://Requirements.LogicalFunctions\">LogicalFunctions</a>, written
as equations rather than block diagrams: requirements over Boolean vectors (card, exists, forall, oneTrue, first, last),
the implication, the conversion of a Boolean into a Property, the four-valued <code>during</code> and
<code>during3</code>, and the counting and combining of Property vectors (cardSatisfied, cardUndecided, cardViolated,
forall3). The examples on pump groups use array comprehensions over a vector of
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.PumpState\">PumpState</a> records. Each example
reproduces the simulation result shown in the documentation of its function.
</p>
</html>"));
  end LogicalFunctions;

  package Sources "Library of examples using Sources blocks"
    extends Modelica.Icons.ExamplesPackage;
    model ConstantsAndExpressions "Examples for XXXConstant and XXXExpressions"
       extends Modelica.Icons.Example;
      Requirements.Sources.RealExpression expr1(y=time/2) "Real expression time/2"
        annotation (Placement(transformation(extent={{-60,-20},{-20,0}})));
      Requirements.Sources.IntegerExpression expr2(y=integer(time)) "Integer expression integer(time)"
        annotation (Placement(transformation(extent={{-60,-40},{-20,-20}})));
      Requirements.Sources.BooleanExpression expr3(y=time >= 1 and time < 3) "Boolean expression, true on [1, 3) s"
        annotation (Placement(transformation(extent={{-60,-60},{-20,-40}})));
      Requirements.Sources.RealConstant const1(c=1.234) "Real constant 1.234"
        annotation (Placement(transformation(extent={{-60,60},{-40,80}})));
      Requirements.Sources.BooleanConstant const2(c=false) "Boolean constant false"
        annotation (Placement(transformation(extent={{-60,40},{-40,60}})));
      Requirements.Sources.IntegerConstant const3(c=123) "Integer constant 123"
        annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
      Requirements.Sources.PropertyConstant const4(c=Requirements.Types.Property.Undecided) "Property constant Undecided"
        annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
       annotation (experiment(StopTime=4), Documentation(info="<html>
<p>
Demonstrates the constant and expression sources of package <a href=\"modelica://Requirements.Sources\">Sources</a>. The expression
blocks output a time-varying value defined by a modifier of their output <code>y</code>: <code>expr1</code> the Real
expression time/2, <code>expr2</code> the Integer expression integer(time) and <code>expr3</code> the Boolean expression
that is true on [1, 3) s. The constant blocks output the value of their parameter <code>c</code>: 1.234
(<code>const1</code>), false (<code>const2</code>), 123 (<code>const3</code>) and Undecided (<code>const4</code>). Plot
the outputs over the simulation time of 4 s to see the signals.
</p>
</html>"));
    end ConstantsAndExpressions;

    model PropertyTable "Example for PropertyTable"
      import Requirements;
       extends Modelica.Icons.Example;

      Requirements.Sources.PropertyTable propertyTable(table=[0,2; 1,1; 2,3;
            3,2; 4,3; 5,1; 6,2]) "Property signal changing every second (Undecided, Violated, Satisfied, ...)"
        annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
      annotation (experiment(StopTime=8), Documentation(info="<html>
<p>
Demonstrates <a href=\"modelica://Requirements.Sources.PropertyTable\">Sources.PropertyTable</a>. The parameter <code>table</code> is a
matrix whose first column is time and whose second column is the Integer code of the Property (1 Violated,
2 Undecided, 3 Satisfied, 4 Undefined). The output is obtained by constant interpolation: here it is Undecided on
[0, 1) s, Violated on [1, 2), Satisfied on [2, 3), Undecided on [3, 4), Satisfied on [4, 5), Violated on [5, 6) and
Undecided from 6 s on. Such a table is useful to test blocks that operate on Property signals.
</p>
</html>"));
    end PropertyTable;

    model SignalsFromFile "Example for PartialSignalsFromFile (a hand-written MA-HS-CSV reader with named outputs)"
      extends Modelica.Icons.Example;

      block CabinReader "Reads T_cabin, p_cabin, packOn and flightPhase from a MA-HS-CSV file"
        extends Requirements.Sources.PartialSignalsFromFile(
          final realNames = {"T_cabin", "p_cabin"},
          final booleanNames = {"packOn"},
          final integerNames = {"flightPhase"});
        Modelica.Blocks.Interfaces.RealOutput T_cabin = Requirements.Internal.CSV.getReal(file, 1, time, nextTimeEvent, pre(nextTimeEvent)) "Cabin temperature, column T_cabin of the file"
          annotation (Placement(transformation(extent={{100,50},{120,70}})));
        Modelica.Blocks.Interfaces.RealOutput p_cabin = Requirements.Internal.CSV.getReal(file, 2, time, nextTimeEvent, pre(nextTimeEvent)) "Cabin pressure, column p_cabin of the file"
          annotation (Placement(transformation(extent={{100,10},{120,30}})));
        Modelica.Blocks.Interfaces.BooleanOutput packOn "Pack on/off, column packOn of the file"
          annotation (Placement(transformation(extent={{100,-30},{120,-10}})));
        Modelica.Blocks.Interfaces.IntegerOutput flightPhase "Flight phase, column flightPhase of the file"
          annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
      equation
        // Boolean and Integer columns change only at the file's events, so they
        // are read in the when-clause that fires there: the base block's fileEvent,
        // a state event (a time event here can be dropped by a tool, see 0.13.1)
        when {fileEvent, initial()} then
          packOn = Requirements.Internal.CSV.getBoolean(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
          flightPhase = Requirements.Internal.CSV.getInteger(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
        end when;
        annotation(Documentation(info="<html>
<p>The documented pattern for reading a MA-HS-CSV file without the generator: the three name lists fix the column types, one output per column, the column index passed to the C reader fixed at authoring time; Real outputs as declaration equations, Boolean and Integer outputs assigned in the when-clause that fires at the file's events, <code>when {fileEvent, initial()}</code> (since 0.14.0; before, the example used the time event <code>time &gt;= pre(nextTimeEvent)</code> that the reader itself left in 0.13.1).</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
      end CabinReader;

      CabinReader reader(fileName="modelica://Requirements/Resources/Data/SignalsFromFile.csv") "Reads the cabin signals from the CSV file"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Requirements.LogicalBlocks.WithinBand band1(u_min=18, u_max=27) "True while the cabin temperature is within 18 and 27"
        annotation (Placement(transformation(extent={{-40,20},{0,40}})));
      Requirements.ChecksInFixedWindow.During during1(check=band1.y)
        "While the pack is on, the cabin temperature shall remain within 18 and 27 degC"
        annotation (Placement(transformation(extent={{20,20},{60,40}})));
      Requirements.ChecksInFixedWindow.WhenRising whenRising1(check=reader.p_cabin > 0.9e5)
        "When the pack is switched on, the cabin pressure shall be above 0.9 bar"
        annotation (Placement(transformation(extent={{20,-20},{60,0}})));
      Requirements.ChecksInFixedWindow.During during2(check=reader.packOn)
        "While in cruise (flight phase 2), the pack shall be on"
        annotation (Placement(transformation(extent={{20,-60},{60,-40}})));
      Requirements.Sources.BooleanExpression inCruise(y=reader.flightPhase == 2) "True while the flight phase is 2 (cruise)"
        annotation (Placement(transformation(extent={{-40,-60},{0,-40}})));
    equation
      connect(reader.T_cabin, band1.u) annotation (Line(points={{-59,16},{-50,16},{-50,30},{-42,30}}, color={0,0,127}));
      connect(reader.packOn, during1.condition) annotation (Line(points={{-59,8},{-10,8},{-10,30},{18,30}}, color={255,0,255}));
      connect(reader.packOn, whenRising1.condition) annotation (Line(points={{-59,8},{-10,8},{-10,-10},{18,-10}}, color={255,0,255}));
      connect(inCruise.y, during2.condition) annotation (Line(points={{1,-50},{18,-50}}, color={255,0,255}));
      annotation (experiment(StopTime=300), Documentation(info="<html>
<p>
<a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">PartialSignalsFromFile</a> extended by a block with four named outputs
reading <code>Resources/Data/SignalsFromFile.csv</code> &mdash; a 300 s cabin run with the pack switched on at 20 s and off at 200 s
(stored as same-time event rows), a temperature excursion above 27 degC between 120 s and 150 s, and a flight phase that steps
0 &rarr; 1 &rarr; 2. Three checks read the outputs: <code>during1</code> is Violated during the excursion; <code>whenRising1</code> is
Satisfied because the cabin pressure is 1.013 bar when the pack rises at 20 s; <code>during2</code> is Violated from 200 s,
when the pack is switched off while the flight phase is still 2 (until 250 s).
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end SignalsFromFile;

    model ShortExcursionFromFile "Example for rowEvents: a 10 ms excursion above a limit, between two solver steps"
      extends Modelica.Icons.Example;

      block VelocityReader "Reads v from a MA-HS-CSV file"
        extends Requirements.Sources.PartialSignalsFromFile(final realNames = {"v"});
        Modelica.Blocks.Interfaces.RealOutput v = Requirements.Internal.CSV.getReal(file, 1, time, nextTimeEvent, pre(nextTimeEvent)) "Velocity, column v of the file"
          annotation (Placement(transformation(extent={{100,-10},{120,10}})));
        annotation(Documentation(info="<html>
<p>One Real column, <code>v</code>, read as in <a href=\"modelica://Requirements.Examples.Elementary.Sources.SignalsFromFile\">SignalsFromFile</a>.</p>
<p>
The block extends <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">PartialSignalsFromFile</a> with the
single Real column name <code>v</code> and defines the output <code>v</code> by reading column 1 of the Real columns
of the file at the current time. The file name and the option <code>rowEvents</code> are set where the reader is
instantiated, in <a href=\"modelica://Requirements.Examples.Elementary.Sources.ShortExcursionFromFile\">ShortExcursionFromFile</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
      end VelocityReader;

      VelocityReader reader(fileName="modelica://Requirements/Resources/Data/ShortExcursion.csv", rowEvents=true)
        "The solver stops at every row"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Requirements.Sources.BooleanConstant always(c=true) "Condition, always true"
        annotation (Placement(transformation(extent={{-40,-20},{-20,0}})));
      Requirements.ChecksInFixedWindow.During during1(check=reader.v <= 10)
        "The velocity shall be at most 10 m/s"
        annotation (Placement(transformation(extent={{0,0},{40,20}})));
      Boolean violated(start=false, fixed=true) "during1 has been Violated";
    equation
      connect(always.y, during1.condition) annotation (Line(points={{-19,-10},{-10,-10},{-10,10},{-2,10}}, color={255,0,255}));
      when during1.y == Requirements.Types.Property.Violated then
        violated = true;
      end when;
      when terminal() then
        assert(violated, "ShortExcursionFromFile: the excursion to 10.04 at 0.59 s was not seen");
      end when;
      annotation (experiment(StopTime=2), Documentation(info="<html>
<p>
<code>Resources/Data/ShortExcursion.csv</code> holds a velocity that rises to 9.9 at 0.585 s, peaks at 10.04 at
0.59 s and falls back to 9.9 at 0.595 s: above the 10 m/s limit for about 3 ms. Read with the default
<code>rowEvents=false</code>, nothing makes the solver stop there. The model has no physical state, and a
tool may take one step from before the excursion to after it. The check then never sees <code>v &lt;= 10</code>
become false. This happened in Modelon Impact on a co-simulation trace of an oscillator (2026-12-02). With
<code>rowEvents=false</code> it happens here in OpenModelica 1.27.1 too: no output point (every 4 ms) falls inside
the excursion, and the assertion fails.
</p>
<p>
With <code>rowEvents=true</code> the solver stops at every row, and so at the row where the excursion peaks: the check
is Violated in every tool. The model asserts this at the end of the run.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end ShortExcursionFromFile;
    annotation (Documentation(info="<html>
<p>
Examples of the blocks of package <a href=\"modelica://Requirements.Sources\">Sources</a>: constants and time-varying expressions of type
Real, Integer, Boolean and Property
(<a href=\"modelica://Requirements.Examples.Elementary.Sources.ConstantsAndExpressions\">ConstantsAndExpressions</a>), a Property signal
from a table (<a href=\"modelica://Requirements.Examples.Elementary.Sources.PropertyTable\">PropertyTable</a>), and signals read from a
CSV file with a reader derived from <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">PartialSignalsFromFile</a>
(<a href=\"modelica://Requirements.Examples.Elementary.Sources.SignalsFromFile\">SignalsFromFile</a>,
<a href=\"modelica://Requirements.Examples.Elementary.Sources.ShortExcursionFromFile\">ShortExcursionFromFile</a>). These sources provide
the inputs of check blocks when the signals do not come from a physical model.
</p>
</html>"));
  end Sources;

  package Units "Library of examples using the Units package"
    extends Modelica.Icons.ExamplesPackage;
    model Conversions "Every conversion of Requirements.Units.Conversions asserted against its factor, and its round trip"
      extends Modelica.Icons.Example;
      import C = Requirements.Units.Conversions;
      constant Real eps = 1e-12 "Relative tolerance of the assertions";
      Real m_kft = C.from_kft(4.65) "4.65 kft in metres";
      Real kgps = C.from_kgpmin(8.1) "8.1 kg/min in kg/s";
    equation
      assert(abs(C.from_ms(1500) - 1.5) < eps, "from_ms");
      assert(abs(C.from_mm(2540) - 2.54) < eps, "from_mm");
      assert(abs(C.from_cm(254) - 2.54) < eps, "from_cm");
      assert(abs(C.from_km(1.852) - 1852) < eps*1852, "from_km");
      assert(abs(C.from_ft(1000) - 304.8) < eps*304.8, "from_ft");
      assert(abs(C.from_kft(1) - 304.8) < eps*304.8, "from_kft");
      assert(abs(C.from_g(250) - 0.25) < eps, "from_g");
      assert(abs(C.from_kgpmin(60) - 1) < eps, "from_kgpmin");
      assert(abs(C.from_ftps(100) - 30.48) < eps*30.48, "from_ftps");
      assert(abs(C.from_ftpmin(6000) - 30.48) < eps*30.48, "from_ftpmin");
      assert(abs(C.from_kPa(101.325) - 101325) < eps*101325, "from_kPa");
      assert(abs(C.from_MPa(2.5) - 2.5e6) < eps*2.5e6, "from_MPa");
      assert(abs(C.from_mbar(1013.25) - 101325) < eps*101325, "from_mbar");
      assert(abs(C.from_kW(2.5) - 2500) < eps*2500, "from_kW");
      assert(abs(C.from_kJ(3.6) - 3600) < eps*3600, "from_kJ");
      assert(abs(C.from_percent(2.5) - 0.025) < eps*0.025, "from_percent");
      assert(abs(C.from_degps(180) - Modelica.Constants.pi) < eps*abs(Modelica.Constants.pi), "from_degps");
      assert(abs(C.from_degps2(90) - Modelica.Constants.pi/2) < eps*abs(Modelica.Constants.pi/2), "from_degps2");
      assert(abs(C.from_lpmin(60) - 0.001) < eps*abs(0.001), "from_lpmin");
      assert(abs(C.from_m3ph(36) - 0.01) < eps*abs(0.01), "from_m3ph");
      assert(abs(C.from_kJpkg(2676) - 2676000) < eps*abs(2676000), "from_kJpkg");
      assert(abs(C.from_gpkg(8) - 0.008) < eps*abs(0.008), "from_gpkg");
      assert(abs(C.from_mH(2.5) - 0.0025) < eps*abs(0.0025), "from_mH");
      assert(abs(C.from_uH(470) - 0.00047) < eps*abs(0.00047), "from_uH");
      assert(abs(C.from_mWb(12) - 0.012) < eps*abs(0.012), "from_mWb");
      assert(abs(C.from_kOhm(4.7) - 4700) < eps*abs(4700), "from_kOhm");
      assert(abs(C.from_MOhm(2) - 2000000.0) < eps*abs(2000000.0), "from_MOhm");
      assert(abs(C.from_mOhm(50) - 0.05) < eps*abs(0.05), "from_mOhm");
      assert(abs(C.from_uF(470) - 0.00047) < eps*abs(0.00047), "from_uF");
      assert(abs(C.from_nF(100) - 1e-07) < eps*abs(1e-07), "from_nF");
      assert(abs(C.from_pF(22) - 2.2e-11) < eps*abs(2.2e-11), "from_pF");
      assert(abs(C.from_kVA(5) - 5000) < eps*abs(5000), "from_kVA");
      assert(abs(C.from_kvar(0.8) - 800) < eps*abs(800), "from_kvar");
      assert(abs(C.from_kJpkgK(4.18) - 4180) < eps*abs(4180), "from_kJpkgK");
      assert(abs(C.from_gpcm3(0.85) - 850) < eps*abs(850), "from_gpcm3");
      assert(abs(C.from_mPas(50) - 0.05) < eps*abs(0.05), "from_mPas");
      assert(abs(C.from_cm2(4) - 0.0004) < eps*abs(0.0004), "from_cm2");
      assert(abs(C.from_mm2(400) - 0.0004) < eps*abs(0.0004), "from_mm2");
      assert(abs(C.from_mT(800) - 0.8) < eps*abs(0.8), "from_mT");
      assert(abs(C.from_barps(0.2) - 20000) < eps*abs(20000), "from_barps");
      assert(abs(C.from_Kpmin(90) - 1.5) < eps*abs(1.5), "from_Kpmin");
      assert(abs(C.from_mmps(25) - 0.025) < eps*abs(0.025), "from_mmps");
      // round trips
      assert(abs(C.to_ms(C.from_ms(7)) - 7) < eps*7, "ms round trip");
      assert(abs(C.to_mm(C.from_mm(7)) - 7) < eps*7, "mm round trip");
      assert(abs(C.to_cm(C.from_cm(7)) - 7) < eps*7, "cm round trip");
      assert(abs(C.to_km(C.from_km(7)) - 7) < eps*7, "km round trip");
      assert(abs(C.to_ft(C.from_ft(7)) - 7) < eps*7, "ft round trip");
      assert(abs(C.to_kft(C.from_kft(7)) - 7) < eps*7, "kft round trip");
      assert(abs(C.to_g(C.from_g(7)) - 7) < eps*7, "g round trip");
      assert(abs(C.to_kgpmin(C.from_kgpmin(7)) - 7) < eps*7, "kg/min round trip");
      assert(abs(C.to_ftps(C.from_ftps(7)) - 7) < eps*7, "ft/s round trip");
      assert(abs(C.to_ftpmin(C.from_ftpmin(7)) - 7) < eps*7, "ft/min round trip");
      assert(abs(C.to_kPa(C.from_kPa(7)) - 7) < eps*7, "kPa round trip");
      assert(abs(C.to_MPa(C.from_MPa(7)) - 7) < eps*7, "MPa round trip");
      assert(abs(C.to_mbar(C.from_mbar(7)) - 7) < eps*7, "mbar round trip");
      assert(abs(C.to_kW(C.from_kW(7)) - 7) < eps*7, "kW round trip");
      assert(abs(C.to_kJ(C.from_kJ(7)) - 7) < eps*7, "kJ round trip");
      assert(abs(C.to_percent(C.from_percent(7)) - 7) < eps*7, "percent round trip");
      assert(abs(C.to_degps(C.from_degps(7)) - 7) < eps*7, "deg/s round trip");
      assert(abs(C.to_degps2(C.from_degps2(7)) - 7) < eps*7, "deg/s2 round trip");
      assert(abs(C.to_lpmin(C.from_lpmin(7)) - 7) < eps*7, "l/min round trip");
      assert(abs(C.to_m3ph(C.from_m3ph(7)) - 7) < eps*7, "m3/h round trip");
      assert(abs(C.to_kJpkg(C.from_kJpkg(7)) - 7) < eps*7, "kJ/kg round trip");
      assert(abs(C.to_gpkg(C.from_gpkg(7)) - 7) < eps*7, "g/kg round trip");
      assert(abs(C.to_mH(C.from_mH(7)) - 7) < eps*7, "mH round trip");
      assert(abs(C.to_uH(C.from_uH(7)) - 7) < eps*7, "uH round trip");
      assert(abs(C.to_mWb(C.from_mWb(7)) - 7) < eps*7, "mWb round trip");
      assert(abs(C.to_kOhm(C.from_kOhm(7)) - 7) < eps*7, "kOhm round trip");
      assert(abs(C.to_MOhm(C.from_MOhm(7)) - 7) < eps*7, "MOhm round trip");
      assert(abs(C.to_mOhm(C.from_mOhm(7)) - 7) < eps*7, "mOhm round trip");
      assert(abs(C.to_uF(C.from_uF(7)) - 7) < eps*7, "uF round trip");
      assert(abs(C.to_nF(C.from_nF(7)) - 7) < eps*7, "nF round trip");
      assert(abs(C.to_pF(C.from_pF(7)) - 7) < eps*7, "pF round trip");
      assert(abs(C.to_kVA(C.from_kVA(7)) - 7) < eps*7, "kVA round trip");
      assert(abs(C.to_kvar(C.from_kvar(7)) - 7) < eps*7, "kvar round trip");
      assert(abs(C.to_kJpkgK(C.from_kJpkgK(7)) - 7) < eps*7, "kJpkgK round trip");
      assert(abs(C.to_gpcm3(C.from_gpcm3(7)) - 7) < eps*7, "gpcm3 round trip");
      assert(abs(C.to_mPas(C.from_mPas(7)) - 7) < eps*7, "mPas round trip");
      assert(abs(C.to_cm2(C.from_cm2(7)) - 7) < eps*7, "cm2 round trip");
      assert(abs(C.to_mm2(C.from_mm2(7)) - 7) < eps*7, "mm2 round trip");
      assert(abs(C.to_mT(C.from_mT(7)) - 7) < eps*7, "mT round trip");
      assert(abs(C.to_barps(C.from_barps(7)) - 7) < eps*7, "barps round trip");
      assert(abs(C.to_Kpmin(C.from_Kpmin(7)) - 7) < eps*7, "Kpmin round trip");
      assert(abs(C.to_mmps(C.from_mmps(7)) - 7) < eps*7, "mmps round trip");
      annotation (experiment(StopTime=1), Documentation(info="<html>
<p>Asserts every factor of <a href=\"modelica://Requirements.Units.Conversions\">Requirements.Units.Conversions</a> (the international foot is 0.3048 m exactly, 1 kft = 304.8 m, 1 kg/min = 1/60 kg/s, ...) and every round trip; a model that translates and runs is the test. The two variables show how a check model writes a quantity stated in a non-SI unit: <code>from_kft(4.65)</code>, not 1417.32.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Conversions;

    model Phasors "Every transformation of Requirements.Units.Phasors asserted against its closed form, and its round trip"
      extends Modelica.Icons.Example;
      import P = Requirements.Units.Phasors;
      import Modelica.Constants.pi;
      constant Real eps = 1e-12 "Absolute tolerance of the assertions";
      parameter Complex c = Complex(-3, 4) "A phasor in the second quadrant";
      Real r = P.magnitude(c.re, c.im) "Its magnitude, 5";
      SI.Angle phi =P.phaseAngle(c.re, c.im) "Its phase angle";
    equation
      assert(abs(P.magnitude(3, 4) - 5) < eps, "magnitude");
      assert(abs(P.phaseAngle(0, 1) - pi/2) < eps, "phaseAngle, +j");
      assert(abs(P.phaseAngle(-1, 0) - pi) < eps, "phaseAngle, -1 is pi");
      assert(abs(P.phaseAngle(0, -1) + pi/2) < eps, "phaseAngle, -j");
      assert(abs(P.phaseAngle(0, 0)) < eps, "phaseAngle, zero phasor");
      assert(abs(P.realPart(2, pi/3) - 1) < eps, "realPart");
      assert(abs(P.imaginaryPart(2, pi/6) - 1) < eps, "imaginaryPart");
      assert(abs(r - Modelica.ComplexMath.abs(c)) < eps, "magnitude = ComplexMath.abs");
      assert(abs(phi - Modelica.ComplexMath.arg(c)) < eps, "phaseAngle = ComplexMath.arg");
      assert(abs(P.realPart(r, phi) - c.re) < eps, "real part round trip");
      assert(abs(P.imaginaryPart(r, phi) - c.im) < eps, "imaginary part round trip");
      assert(abs(P.wrapAngle(pi) - pi) < eps, "wrapAngle, pi stays");
      assert(abs(P.wrapAngle(-pi) - pi) < eps, "wrapAngle, -pi is pi");
      assert(abs(P.wrapAngle(3*pi/2) + pi/2) < eps, "wrapAngle, 3 pi/2");
      assert(abs(P.wrapAngle(-7*pi/3) + pi/3) < eps, "wrapAngle, -7 pi/3");
      assert(abs(P.phaseDifference(Modelica.Units.Conversions.from_deg(170), Modelica.Units.Conversions.from_deg(-170))
        - Modelica.Units.Conversions.from_deg(-20)) < eps, "phaseDifference across pi");
      assert(abs(P.phaseDifference(0.5, 0.2) - 0.3) < eps, "phaseDifference");
      annotation (experiment(StopTime=1), Documentation(info="<html>
<p>Asserts every function of <a href=\"modelica://Requirements.Units.Phasors\">Requirements.Units.Phasors</a>: the
transformations in both directions, their agreement with <code>Modelica.ComplexMath.abs</code> and <code>arg</code>, the round
trip polar to rectangular and back, and the wrap to (-pi, pi], including across pi (170 deg relative to -170 deg is -20 deg);
a model that translates and runs is the test.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Phasors;
    annotation (Documentation(info="<html>
<p>
Examples of the functions of package <a href=\"modelica://Requirements.Units\">Units</a>.
<a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Conversions</a> asserts every unit conversion of
<a href=\"modelica://Requirements.Units.Conversions\">Units.Conversions</a> against its factor together with its round trip, and
<a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Phasors</a> asserts the phasor transformations of
<a href=\"modelica://Requirements.Units.Phasors\">Units.Phasors</a> against their closed forms. Both models contain only assertions: a
model that translates and simulates without an assertion error is the test.
</p>
</html>"));
  end Units;

  package Margin "Library of examples asserting the margin outputs of the check blocks against closed-form values"
    extends Modelica.Icons.ExamplesPackage;

    model During "A ramp against a threshold: During's margin is (8 - u)/scale in closed form"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.Ramp level(height=10, duration=10) "u = time on [0, 10]"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.During during1(
        check=level.y < 8,
        rho=8 - level.y,
        scale=0.5) "the level shall be below 8, tolerance 0.5"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(always.y, during1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      when time >= 10 then
        assert(noEvent(during1.y == Property.Violated and abs(during1.margin + 4) < 1e-6),
          "During: at the end the level is 10, two above the limit of 8: violated by 4 tolerances");
      end when;
      when sample(0, 0.01) then
        assert(noEvent(abs(during1.margin - (8 - time)/0.5) < 1e-6), "During: the margin is not (8 - u)/scale");
        assert(noEvent(during1.y <> Property.Satisfied or during1.margin >= -1e-6), "During: satisfied with a negative margin");
        assert(noEvent(during1.y <> Property.Violated or during1.margin <= 1e-6), "During: violated with a positive margin");
      end when;
      annotation (experiment(StopTime=10, Interval=0.01), Documentation(info="<html>
<p>The level rises from 0 to 10 in 10 s against <em>the level shall be below 8</em> with a tolerance of 0.5:
<code>During(check = u &lt; 8, rho = 8 &minus; u, scale = 0.5)</code>. The margin is <code>(8 &minus; t)/0.5</code>
at every instant, asserted in closed form; it crosses zero at t = 8 s together with the property, and the
worst value is &minus;4 at the end: violated by four tolerances. The sign invariant (satisfied &hArr; margin &ge; 0)
is asserted continuously.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end During;

    model Band "A sine against a band: During's margin is min(u - lo, hi - u)/scale in closed form, the worst 0.5 at t = 7.5 s"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.Sine T(amplitude=7, f=0.1, offset=293.15) "a temperature in K"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.During during1(
        check=T.y >= 285.15 and T.y <= 303.15,
        rho=min(T.y - 285.15, 303.15 - T.y),
        scale=2) "the temperature shall remain within 12 degC and 30 degC, tolerance 2 K"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    protected
      Real s = sin(2*Modelica.Constants.pi*0.1*time) "The normalized sine sin(2 pi 0.1 t), for the closed-form margin";
    equation
      connect(always.y, during1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      when time >= 7.5 then
        assert(noEvent(abs(during1.margin - 0.5) < 1e-4), "Band: the worst margin, at t = 7.5 s, is not 0.5");
      end when;
      when sample(0, 0.01) then
        assert(noEvent(abs(during1.margin - min(8 + 7*s, 10 - 7*s)/2) < 1e-6), "Band: the margin is not min(u - lo, hi - u)/scale");
        assert(noEvent(during1.y == Property.Satisfied), "Band: the sine stays inside the band");
        assert(noEvent(during1.margin >= 0), "Band: satisfied with a negative margin");
      end when;
      annotation (experiment(StopTime=10, Interval=0.01), Documentation(info="<html>
<p>A temperature 293.15 + 7 sin(2&pi; t / 10 s) K against <em>within 12 degC and 30 degC</em> (285.15 .. 303.15 K)
with a tolerance of 2 K: <code>During(check = lo &le; u &le; hi, rho = min(u &minus; lo, hi &minus; u), scale = 2)</code>.
The margin is <code>min(8 + 7 sin, 10 &minus; 7 sin)/2</code> in closed form; the requirement is satisfied
throughout and the closest call is at t = 7.5 s (the minimum of the sine, 1 K above the lower bound): margin 0.5,
half a tolerance -- what a report shows amber.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Band;

    model Duration "Min/Max/BandDuration on one condition phase: the margin is the running duration against its limit, piecewise linear"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.BooleanTable condition(startValue=false, table={1,4}) "true on [1, 4)"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false, table={1.5,3}) "true on [1.5, 3)"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.ChecksInFixedWindow.MinDuration minDuration(durationMin=1, check=check.y, scale=0.5) "check must be true for at least 1 s per condition phase, tolerance 0.5 s"
        annotation (Placement(transformation(extent={{-40,60},{0,80}})));
      Requirements.ChecksInFixedWindow.MaxDuration maxDuration(durationMax=1, check=check.y, scale=0.5) "check may be true for at most 1 s per condition phase, tolerance 0.5 s"
        annotation (Placement(transformation(extent={{-40,20},{0,40}})));
      Requirements.ChecksInFixedWindow.BandDuration bandDuration(durationMin=0.5, durationMax=2, check=check.y, scale=0.5) "check must be true for between 0.5 s and 2 s per condition phase, tolerance 0.5 s"
        annotation (Placement(transformation(extent={{-40,-20},{0,0}})));
    protected
      Real d = if time < 1.5 then 0 elseif time < 3 then time - 1.5 else 1.5 "the accumulated duration in closed form";
      Boolean inside = (time > 1.6 and time < 2.9) or (time > 3.1 and time < 3.9) or time > 4.1 "away from the event instants";
    equation
      connect(condition.y, minDuration.condition) annotation (Line(points={{-59,50},{-50,50},{-50,70},{-42,70}}, color={255,0,255}));
      connect(condition.y, maxDuration.condition) annotation (Line(points={{-59,50},{-50,50},{-50,30},{-42,30}}, color={255,0,255}));
      connect(condition.y, bandDuration.condition) annotation (Line(points={{-59,50},{-50,50},{-50,-10},{-42,-10}}, color={255,0,255}));
      when time >= 4.5 then
        assert(noEvent(minDuration.y == Property.Satisfied and abs(minDuration.margin - 1) < 1e-6), "MinDuration: 1.5 s of 1 s, margin 1");
        assert(noEvent(maxDuration.y == Property.Violated and abs(maxDuration.margin + 1) < 1e-6), "MaxDuration: 1.5 s over 1 s, margin -1");
        assert(noEvent(bandDuration.y == Property.Satisfied and abs(bandDuration.margin - 1) < 1e-6), "BandDuration: 1.5 s in [0.5, 2], margin 1");
      end when;
      when sample(0, 0.01) then
        assert(noEvent(not inside or abs(minDuration.margin - (d - 1)/0.5) < 1e-6), "MinDuration: the margin is not (duration - durationMin)/scale");
        assert(noEvent(not inside or abs(maxDuration.margin - (1 - d)/0.5) < 1e-6), "MaxDuration: the margin is not (durationMax - duration)/scale");
        assert(noEvent(not inside or abs(bandDuration.margin - min(d - 0.5, 2 - d)/0.5) < 1e-6), "BandDuration: the margin is not min(...)/scale");
        assert(noEvent(minDuration.y <> Property.Satisfied or minDuration.margin >= -1e-6), "MinDuration: satisfied with a negative margin");
        assert(noEvent(minDuration.y <> Property.Violated or minDuration.margin <= 1e-6), "MinDuration: violated with a positive margin");
        assert(noEvent(maxDuration.y <> Property.Satisfied or maxDuration.margin >= -1e-6), "MaxDuration: satisfied with a negative margin");
        assert(noEvent(maxDuration.y <> Property.Violated or maxDuration.margin <= 1e-6), "MaxDuration: violated with a positive margin");
        assert(noEvent(bandDuration.y <> Property.Satisfied or bandDuration.margin >= -1e-6), "BandDuration: satisfied with a negative margin");
        assert(noEvent(bandDuration.y <> Property.Violated or bandDuration.margin <= 1e-6), "BandDuration: violated with a positive margin");
      end when;
      annotation (experiment(StopTime=5, Interval=0.01), Documentation(info="<html>
<p>One condition phase [1, 4) s in which the check is true on [1.5, 3) s, 1.5 s in total, against
<code>MinDuration(durationMin = 1)</code>, <code>MaxDuration(durationMax = 1)</code> and
<code>BandDuration(0.5, 2)</code>, all with <code>scale = 0.5</code>. The blocks' new output <code>duration</code>
is the running accumulated duration of the phase (0, then t &minus; 1.5, then 1.5, frozen after the phase),
and the margins are <code>(duration &minus; 1)/0.5</code>, <code>(1 &minus; duration)/0.5</code> and the band's
minimum, asserted in closed form away from the event instants. MinDuration turns Satisfied at t = 2.5 s where its
margin crosses zero, MaxDuration Violated there; at the end the verdicts are Satisfied / Violated / Satisfied with
margins 1 / &minus;1 / 1. While a duration block is still Undecided its margin is provisional (negative for
MinDuration until the minimum is reached), which is why a consumer takes the worst value over the decided
points only.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Duration;

    model Rising "The five count checks on one edge train: the margins are count differences, scale 1"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.BooleanTable condition(startValue=false, table={1,5}) "true on [1, 5)"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false, table={2,2.1,3,3.1,4,4.1}) "rising edges at 2, 3, 4 s"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.ChecksInFixedWindow.FixedRising fixedRising(nRising=3, check=check.y) "Exactly 3 rising edges in the condition phase"
        annotation (Placement(transformation(extent={{-40,80},{0,100}})));
      Requirements.ChecksInFixedWindow.MinRising minRising(nRisingMin=2, check=check.y) "At least 2 rising edges in the condition phase"
        annotation (Placement(transformation(extent={{-40,50},{0,70}})));
      Requirements.ChecksInFixedWindow.MaxRising maxRising(nRisingMax=2, check=check.y) "At most 2 rising edges in the condition phase"
        annotation (Placement(transformation(extent={{-40,20},{0,40}})));
      Requirements.ChecksInFixedWindow.BandRising bandRising(nRisingMin=1, nRisingMax=2, check=check.y) "Between 1 and 2 rising edges in the condition phase"
        annotation (Placement(transformation(extent={{-40,-10},{0,10}})));
      Requirements.ChecksInFixedWindow.NoRising noRising(check=check.y) "No rising edge in the condition phase"
        annotation (Placement(transformation(extent={{-40,-40},{0,-20}})));
    protected
      Integer n = if time < 2 then 0 elseif time < 3 then 1 elseif time < 4 then 2 else 3 "edges so far";
      Boolean inside = time > 1.1 and time < 4.9 and abs(time - 2) > 0.15 and abs(time - 3) > 0.15 and abs(time - 4) > 0.15
        "inside the phase, away from the edges";
    equation
      connect(condition.y, fixedRising.condition) annotation (Line(points={{-59,50},{-50,50},{-50,90},{-42,90}}, color={255,0,255}));
      connect(condition.y, minRising.condition) annotation (Line(points={{-59,50},{-50,50},{-50,60},{-42,60}}, color={255,0,255}));
      connect(condition.y, maxRising.condition) annotation (Line(points={{-59,50},{-50,50},{-50,30},{-42,30}}, color={255,0,255}));
      connect(condition.y, bandRising.condition) annotation (Line(points={{-59,50},{-50,50},{-50,0},{-42,0}}, color={255,0,255}));
      connect(condition.y, noRising.condition) annotation (Line(points={{-59,50},{-50,50},{-50,-30},{-42,-30}}, color={255,0,255}));
      when time >= 5.5 then
        assert(noEvent(fixedRising.y == Property.Satisfied and abs(fixedRising.margin) < 1e-9), "FixedRising: exactly 3 edges, margin 0");
        assert(noEvent(minRising.y == Property.Satisfied and abs(minRising.margin - 1) < 1e-9), "MinRising: 3 of at least 2, margin 1");
        assert(noEvent(maxRising.y == Property.Undefined), "MaxRising: Undefined after the phase");
        assert(noEvent(bandRising.y == Property.Violated and abs(bandRising.margin + 1) < 1e-9), "BandRising: 3 above the band's 2, margin -1");
        assert(noEvent(noRising.y == Property.Violated and abs(noRising.margin + 3) < 1e-9), "NoRising: 3 edges, margin -3");
      end when;
      when sample(0, 0.01) then
        assert(noEvent(not inside or abs(fixedRising.margin + abs(n - 3)) < 1e-9), "FixedRising: the margin is not -|count - nRising|");
        assert(noEvent(not inside or abs(minRising.margin - (n - 2)) < 1e-9), "MinRising: the margin is not count - nRisingMin");
        assert(noEvent(not inside or abs(maxRising.margin - (2 - n)) < 1e-9), "MaxRising: the margin is not nRisingMax - count");
        assert(noEvent(not inside or abs(bandRising.margin - min(n - 1, 2 - n)) < 1e-9), "BandRising: the margin is not min(count - nMin, nMax - count)");
        assert(noEvent(not inside or abs(noRising.margin + n) < 1e-9), "NoRising: the margin is not -count");
        assert(noEvent(fixedRising.y <> Property.Satisfied or fixedRising.margin >= 0), "FixedRising: satisfied with a negative margin");
        assert(noEvent(fixedRising.y <> Property.Violated or fixedRising.margin <= 0), "FixedRising: violated with a positive margin");
        assert(noEvent(minRising.y <> Property.Satisfied or minRising.margin >= 0), "MinRising: satisfied with a negative margin");
        assert(noEvent(minRising.y <> Property.Violated or minRising.margin <= 0), "MinRising: violated with a positive margin");
        assert(noEvent(maxRising.y <> Property.Satisfied or maxRising.margin >= 0), "MaxRising: satisfied with a negative margin");
        assert(noEvent(maxRising.y <> Property.Violated or maxRising.margin <= 0), "MaxRising: violated with a positive margin");
        assert(noEvent(bandRising.y <> Property.Satisfied or bandRising.margin >= 0), "BandRising: satisfied with a negative margin");
        assert(noEvent(bandRising.y <> Property.Violated or bandRising.margin <= 0), "BandRising: violated with a positive margin");
        assert(noEvent(noRising.y <> Property.Satisfied or noRising.margin >= 0), "NoRising: satisfied with a negative margin");
        assert(noEvent(noRising.y <> Property.Violated or noRising.margin <= 0), "NoRising: violated with a positive margin");
      end when;
      annotation (experiment(StopTime=6, Interval=0.01), Documentation(info="<html>
<p>One condition phase [1, 5) s with rising edges of the check at 2, 3 and 4 s against
<code>FixedRising(3)</code>, <code>MinRising(2)</code>, <code>MaxRising(2)</code>, <code>BandRising(1, 2)</code> and
<code>NoRising</code>, every <code>scale = 1</code> (a count has no other unit). The blocks' <code>countRising</code>
is an output now and the margins are count differences -- <code>&minus;|count &minus; 3|</code>,
<code>count &minus; 2</code>, <code>2 &minus; count</code>, <code>min(count &minus; 1, 2 &minus; count)</code>,
<code>&minus;count</code> -- asserted exactly between the edges. MaxRising turns Violated at the third edge with
margin &minus;1, BandRising too; FixedRising's margin is 0 when satisfied (an exact count has no headroom);
MaxRising is Undefined after the phase and its margin is masked then.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Rising;

    model RisingFrequency "A 2 Hz edge train against MaxRisingFrequency(3 Hz): the margin is 1 Hz once the frequency is known"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      constant Real pi = Modelica.Constants.pi "Circle constant";
      Requirements.Sources.RealExpression expr1(y=sin(2*pi*2*time)) "Sine at 2 Hz"
        annotation (Placement(transformation(extent={{-90,10},{-50,30}})));
      Requirements.SignalAnalysis.CrossingMonitoring crossing "True while expr1 is above zero: rising edges at 2 Hz"
        annotation (Placement(transformation(extent={{-40,10},{-20,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.MaxRisingFrequency maxFrequency1(freqHzMax=3, check=crossing.y) "The rising edges of crossing.y may occur with at most 3 Hz"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(expr1.y, crossing.u) annotation (Line(points={{-48,20},{-42,20}}, color={0,0,127}));
      connect(always.y, maxFrequency1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      when sample(0, 1e-3) then
        assert(noEvent(time > 0.9 or abs(maxFrequency1.margin - 3) < 1e-9), "MaxRisingFrequency: before the second edge the frequency is 0, the margin freqHzMax");
        assert(noEvent(time < 1.2 or abs(maxFrequency1.margin - 1) < 1e-4), "MaxRisingFrequency: the margin is not freqHzMax - 2 Hz");
        assert(noEvent(maxFrequency1.y <> Property.Satisfied or maxFrequency1.margin >= -1e-6), "MaxRisingFrequency: satisfied with a negative margin");
        assert(noEvent(maxFrequency1.y <> Property.Violated or maxFrequency1.margin <= 1e-6), "MaxRisingFrequency: violated with a positive margin");
      end when;
      annotation (experiment(StopTime=3, Interval=1e-3), Documentation(info="<html>
<p>The upward zero crossings of a 2 Hz sine (every 0.5 s from t = 0.5 s) against
<code>MaxRisingFrequency(freqHzMax = 3)</code>: the block's <code>freqHz</code> is 0 until the second rising edge
at t = 1 s (margin 3, the whole limit) and 2 Hz from then on (margin 1, asserted to 1e-4: the edges are located
by the solver). Satisfied throughout with one Hz of headroom.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end RisingFrequency;

    model WithinDomain "A point crossing a square: the margin is the signed distance to the nearest edge over scale, in closed form"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Requirements.ChecksInFixedWindow.WithinDomain withinDomain(polygon=[0,0; 2,0; 2,2; 0,2], scale=0.25) "The point must stay inside the square [0, 2] x [0, 2], tolerance 0.25"
        annotation (Placement(transformation(extent={{-20,0},{20,40}})));
      Requirements.Sources.RealExpression px(y=1) "x = 1, the middle of the square"
        annotation (Placement(transformation(extent={{-90,0},{-50,20}})));
      Requirements.Sources.RealExpression py(y=0.5 + 0.1*time) "y = 0.5 + 0.1 t, moving up inside the square"
        annotation (Placement(transformation(extent={{-90,-30},{-50,-10}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-60,30},{-40,50}})));
    equation
      connect(px.y, withinDomain.point[1]) annotation (Line(points={{-48,10},{-22,10}}, color={0,0,127}));
      connect(py.y, withinDomain.point[2]) annotation (Line(points={{-48,-20},{-30,-20},{-30,10},{-22,10}}, color={0,0,127}));
      connect(always.y, withinDomain.condition) annotation (Line(points={{-39,40},{-30,40},{-30,20},{-22,20}}, color={255,0,255}));
      when time >= 5 then
        assert(noEvent(abs(withinDomain.margin - 4) < 1e-6), "WithinDomain: at t = 5 s the point is 1 from every edge, four tolerances");
      end when;
      when sample(0, 0.01) then
        assert(noEvent(abs(withinDomain.margin - min(0.5 + 0.1*time, 1.5 - 0.1*time)/0.25) < 1e-6), "WithinDomain: the margin is not distance/scale");
        assert(noEvent(withinDomain.y == Property.Satisfied and withinDomain.margin >= 0), "WithinDomain: the point stays inside");
      end when;
      annotation (experiment(StopTime=10, Interval=0.01), Documentation(info="<html>
<p>The point (1, 0.5 + 0.1 t) moves up through the square [0, 2] &times; [0, 2] against
<code>WithinDomain(scale = 0.25)</code>: the block's <code>distance</code> to the nearest edge is
<code>min(0.5 + 0.1 t, 1.5 &minus; 0.1 t)</code> (the bottom edge, then the top one) and the margin is that over
0.25, asserted in closed form; the farthest point from any edge is the centre at t = 5 s, four tolerances away.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end WithinDomain;

    model SlidingIncrease "A ramp against MaxIncrease: the margin is upperLimit - increase, with increase = min(t, window) in closed form"
      extends Modelica.Icons.Example;
      Modelica.Blocks.Sources.Ramp u(height=10, duration=10, offset=20) "u = 20 + t"
        annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
      Requirements.ChecksInSlidingWindow.MaxIncrease maxIncrease(window=2, upperLimit=3) "In every 2 s window, the increase of u may be at most 3"
        annotation (Placement(transformation(extent={{-44,60},{-24,80}})));
    equation
      connect(u.y, maxIncrease.u) annotation (Line(points={{-59,70},{-46,70}}, color={0,0,127}));
      when sample(0, 0.01) then
        assert(noEvent(abs(maxIncrease.margin - (3 - min(time, 2))) < 1e-3), "MaxIncrease: the margin is not upperLimit - increase");
        assert(noEvent(not maxIncrease.y or maxIncrease.margin >= -1e-6), "MaxIncrease: satisfied with a negative margin");
        assert(noEvent(maxIncrease.y or maxIncrease.margin <= 1e-6), "MaxIncrease: violated with a positive margin");
      end when;
      annotation (experiment(StopTime=5, Interval=0.01), Documentation(info="<html>
<p>A ramp of 1 per second against <code>MaxIncrease(window = 2, upperLimit = 3)</code>: the increase over the
window is <code>t</code> while the window still reaches back to the start (u(t &minus; window) = u(0) there) and
2 from t = 2 s on, so the margin is <code>3 &minus; min(t, 2)</code>, asserted to 1e-3 (the delayed signal is
interpolated). Satisfied throughout with one unit of headroom. The sliding-window checks with a buffer
(<code>SlidingWindow.push</code>) carry the same <code>margin</code> output; this example uses the one block of
the family that has no buffer (which was, until October 2026, the one OpenModelica built).</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end SlidingIncrease;

    model FFT "WithinAbsoluteDomain with a scale: the margin is scaledDistance/scale and agrees in sign with the verdict"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      inner Requirements.Verify.PrintViolations printViolations(evaluationTime=6) "Gives the FFT block the end of the run in a tool without terminal() (useEvaluationTime = true)"
        annotation (Placement(transformation(extent={{40,70},{60,90}})));
      Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain fft(
        f_max=4,
        f_resolution=0.2,
        maxAmplitude=[0,6; 1,6; 2,4; 3,1.5; 4,1.5],
        scale=0.5) "FFT of u up to 4 Hz; the amplitudes must stay below the maxAmplitude curve, tolerance 0.5"
        annotation (Placement(transformation(extent={{8,0},{68,60}})));
      Modelica.Blocks.Sources.Sine sine2(amplitude=3, f=2) "Sine of amplitude 3 at 2 Hz"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Modelica.Blocks.Sources.Sine sine3(amplitude=1.5, f=3) "Sine of amplitude 1.5 at 3 Hz"
        annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));
      Modelica.Blocks.Sources.Constant const(k=5) "Constant offset 5"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Math.MultiSum multiSum(nu=3) "Sum of offset and sines: the analysed signal"
        annotation (Placement(transformation(extent={{-36,24},{-24,36}})));
      Requirements.Sources.BooleanConstant const1 "Condition, always true: one FFT at the start"
        annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
    equation
      connect(const.y, multiSum.u[1]) annotation (Line(points={{-59,50},{-48,50},{-48,32.8},{-36,32.8}}, color={0,0,127}));
      connect(sine2.y, multiSum.u[2]) annotation (Line(points={{-59,10},{-48,10},{-48,30},{-36,30}}, color={0,0,127}));
      connect(sine3.y, multiSum.u[3]) annotation (Line(points={{-59,-30},{-46,-30},{-46,27.2},{-36,27.2}}, color={0,0,127}));
      connect(multiSum.y, fft.u) annotation (Line(points={{-23,30},{6,30}}, color={0,0,127}));
      connect(const1.y, fft.condition) annotation (Line(points={{-19,70},{-10,70},{-10,50},{6,50}}, color={255,0,255}));
      when time >= 5.5 then
        assert(noEvent(fft.y == Property.Satisfied and fft.margin > 0), "FFT: the spectrum is within the limit, the margin positive");
      end when;
      when sample(0, 0.01) then
        assert(noEvent(abs(fft.margin - fft.scaledDistance/0.5) < 1e-12), "FFT: the margin is not scaledDistance/scale");
        assert(noEvent(fft.y <> Property.Satisfied or fft.margin >= 0), "FFT: satisfied with a negative margin");
        assert(noEvent(fft.y <> Property.Violated or fft.margin <= 0), "FFT: violated with a positive margin");
      end when;
      annotation (experiment(StopTime=6), Documentation(info="<html>
<p>The stimulus of <a href=\"modelica://Requirements.Examples.Elementary.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain1\">WithinAbsoluteDomain1</a>
(5 + 3 sin 2 Hz + 1.5 sin 3 Hz against the limit polygon) with <code>scale = 0.5</code> and without the terminate
block: the FFT completes at t = 4.975 s, the property is Satisfied and the margin is <code>scaledDistance/scale</code>,
positive -- the FFT blocks' <code>scaledDistance</code> is their robustness. The
value itself is not closed-form (leakage); it is the stored reference of this example in the regression lists.
The example runs on Dymola, OpenModelica and Modelon Impact.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end FFT;

    model Gated "WithinBand and GreaterEqual behind a pulsed condition and a delay: the margins in closed form while active, Undefined otherwise"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.Sine u(amplitude=1, f=0.1) "u = sin(2 pi t / 10 s)"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Modelica.Blocks.Sources.Constant lower(k=-0.5) "-0.5"
        annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));
      Modelica.Blocks.Sources.BooleanPulse condition(width=50, period=10) "true on [0, 5) s of every 10 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.WithinBand withinBand1(
        u_max=0.8,
        u_min=-0.8,
        delayTime=1,
        scale=0.2) "|u| <= 0.8 from 1 s after the condition rises, tolerance 0.2"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.GreaterEqual greaterEqual1(delayTime=1, scale=0.5)
        "u >= -0.5 from 1 s after the condition rises, tolerance 0.5"
        annotation (Placement(transformation(extent={{-40,-20},{0,0}})));
      Requirements.Verify.ViolationStatistics statistics "Statistics of withinBand1"
        annotation (Placement(transformation(extent={{30,40},{50,60}})));
    protected
      Real s = sin(2*Modelica.Constants.pi*0.1*time) "The normalized sine sin(2 pi 0.1 t), for the closed-form margin";
      Real tm = mod(time, 10) "Time within the period of the condition";
      constant Real t1 = asin(0.8)/(2*Modelica.Constants.pi*0.1) "u rises above 0.8 at t1 within each period";
    equation
      connect(condition.y, withinBand1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      connect(condition.y, greaterEqual1.condition) annotation (Line(points={{-59,50},{-50,50},{-50,-10},{-42,-10}}, color={255,0,255}));
      connect(u.y, withinBand1.u) annotation (Line(points={{-59,20},{-50,20},{-50,56},{-42,56}}, color={0,0,127}));
      connect(u.y, greaterEqual1.u_max) annotation (Line(points={{-59,20},{-50,20},{-50,-4},{-42,-4}}, color={0,0,127}));
      connect(lower.y, greaterEqual1.u_min) annotation (Line(points={{-59,-30},{-50,-30},{-50,-16},{-42,-16}}, color={0,0,127}));
      connect(withinBand1.y, statistics.property) annotation (Line(points={{1,50},{16,50},{16,54},{28,54}}, color={0,0,255}));
      connect(withinBand1.margin, statistics.margin) annotation (Line(points={{1,41},{16,41},{16,46},{28,46}}, color={0,127,0}));
      // Each assert carries its own guard (no if-equation in the when-equation: OpenModelica 1.27.1 cannot lower one
      // that holds asserts, "BackendDAECreate.lowerWhenEqn: equation not handled")
      when sample(0, 0.01) then
        assert(noEvent(not (tm > 1.001 and tm < 4.999) or abs(withinBand1.margin - min(s + 0.8, 0.8 - s)/0.2) < 1e-6),
          "Gated: WithinBand's margin is not min(u - u_min, u_max - u)/scale");
        assert(noEvent(not (tm > 1.001 and tm < 4.999) or withinBand1.y <> Property.Satisfied or withinBand1.margin >= -1e-6),
          "Gated: WithinBand satisfied with a negative margin");
        assert(noEvent(not (tm > 1.001 and tm < 4.999) or withinBand1.y <> Property.Violated or withinBand1.margin <= 1e-6),
          "Gated: WithinBand violated with a positive margin");
        assert(noEvent(not (tm > 1.001 and tm < 4.999) or withinBand1.y <> Property.Undefined and withinBand1.y <> Property.Undecided),
          "Gated: WithinBand undecided while active");
        assert(noEvent(not (tm > 1.001 and tm < 4.999) or abs(greaterEqual1.margin - (s + 0.5)/0.5) < 1e-6),
          "Gated: GreaterEqual's margin is not (u_max - u_min)/scale");
        assert(noEvent(not (tm > 1.001 and tm < 4.999) or greaterEqual1.y == Property.Satisfied),
          "Gated: u stays above -0.5 while active");
        assert(noEvent(not (tm < 0.999 or tm > 5.001) or withinBand1.y == Property.Undefined and greaterEqual1.y == Property.Undefined),
          "Gated: not Undefined while the condition is false or during the delay");
        assert(noEvent(not (tm < 0.999 or tm > 5.001) or abs(withinBand1.margin - 4) < 1e-12 and abs(greaterEqual1.margin) < 1e-12),
          "Gated: an inactive check does not have the margin of the middle of the band (WithinBand) or 0 (GreaterEqual)");
      end when;
      when time >= 19.9 then
        assert(noEvent(statistics.nViolations == 2), "Gated: one violation in each of the two active phases");
        assert(noEvent(abs(statistics.totalDuration - 2*(5 - 2*t1)) < 1e-3), "Gated: total violated time is not 2 (5 s - 2 t1)");
        assert(noEvent(abs(statistics.violatedFraction - 2*(5 - 2*t1)/8) < 1e-3),
          "Gated: the violated fraction is not of the 8 s in which the check applies");
        assert(noEvent(abs(statistics.worstMargin + 1) < 1e-3), "Gated: the worst margin, at the peak u = 1, is not -1");
      end when;
      annotation (experiment(StopTime=20, Interval=0.01), Documentation(info="<html>
<p>u = sin(2&pi;t / 10 s) against <a href=\"modelica://Requirements.ChecksInFixedWindow.WithinBand\">WithinBand</a>
(|u| &le; 0.8, tolerance 0.2) and <a href=\"modelica://Requirements.ChecksInFixedWindow.GreaterEqual\">GreaterEqual</a>
(u &ge; &minus;0.5, tolerance 0.5), both behind a condition that is true for the first 5 s of every 10 s and a delay of
1 s: the checks apply on [1, 5) s and [11, 15) s. Asserted at every output point:</p>
<ul>
<li>while the checks apply, the margins are min(u + 0.8, 0.8 &minus; u)/0.2 and (u + 0.5)/0.5 in closed form, and the
    sign of WithinBand's margin is its verdict; GreaterEqual is satisfied (u is positive on (0, 5) s);</li>
<li>while the condition is false and during the delay, both are Undefined, with the margin of the inactive check:
    the middle of the band for WithinBand (4 tolerances), 0 for GreaterEqual;</li>
<li>a <a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a> counts one violation of
    WithinBand per active phase, u &gt; 0.8 from t1 = asin(0.8)/(0.2&pi;) = 1.476 s to 5 &minus; t1 within the period,
    a violated fraction of the 8 s in which the check applies (the inactive time does not count), and the worst
    margin &minus;1 at the peak u = 1.</li>
</ul>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Gated;

    model StableSignal "StableSignal on a sine that stops: the moving average of |du/dt| and the margin in closed form, and the hysteresis"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.RealExpression u(y=if time < 100 then sin(2*Modelica.Constants.pi*0.05*time) else 0)
        "sin(2 pi t / 20 s) until 100 s, 0 after"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.StableSignal stable1(
        window=40,
        upperLimit=0.25,
        Td=0.1,
        scale=0.05) "Limit above the sine's average speed: satisfied"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.StableSignal stable2(
        window=40,
        upperLimit=0.15,
        Td=0.1,
        scale=0.05) "Limit below it: violated while the sine runs"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      Requirements.ChecksInFixedWindow.StableSignal stable3(
        window=40,
        upperLimit=0.15,
        h=0.06,
        Td=0.1,
        scale=0.05) "As stable2, with hysteresis: stable again only at or below 0.09"
        annotation (Placement(transformation(extent={{-40,-40},{0,-20}})));
    protected
      constant Real w = 2*Modelica.Constants.pi*0.05 "Angular frequency of the sine";
      constant Real average = 2/Modelica.Constants.pi*w/sqrt(1 + (w*0.1)^2)
        "Moving average of |du/dt| over whole periods: 2/pi times the amplitude of the filtered derivative";
    equation
      connect(always.y, stable1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      connect(always.y, stable2.condition) annotation (Line(points={{-59,50},{-50,50},{-50,10},{-42,10}}, color={255,0,255}));
      connect(always.y, stable3.condition) annotation (Line(points={{-59,50},{-50,50},{-50,-30},{-42,-30}}, color={255,0,255}));
      connect(u.y, stable1.u) annotation (Line(points={{-59,20},{-54,20},{-54,56},{-42,56}}, color={0,0,127}));
      connect(u.y, stable2.u) annotation (Line(points={{-59,20},{-54,20},{-54,16},{-42,16}}, color={0,0,127}));
      connect(u.y, stable3.u) annotation (Line(points={{-59,20},{-54,20},{-54,-24},{-42,-24}}, color={0,0,127}));
      // Each assert carries its own guard (no if-equation in the when-equation: OpenModelica 1.27.1 cannot lower one
      // that holds asserts, "BackendDAECreate.lowerWhenEqn: equation not handled")
      when sample(0, 0.1) then
        assert(noEvent(time >= 39.99 or stable1.y == Property.Undecided and stable2.y == Property.Undecided and stable3.y == Property.Undecided),
          "StableSignal: not Undecided during the first window");
        assert(noEvent(time >= 39.99 or abs(stable1.rateAverage) < 1e-15), "StableSignal: rateAverage is not 0 during the first window");
        assert(noEvent(not (time > 42 and time < 99) or abs(stable1.rateAverage - average) < 2e-4),
          "StableSignal: rateAverage is not 2/pi times the amplitude of du/dt");
        assert(noEvent(not (time > 42 and time < 99) or abs(stable1.margin - (0.25 - average)/0.05) < 5e-3),
          "StableSignal: stable1's margin is not (upperLimit - rateAverage)/scale");
        assert(noEvent(not (time > 42 and time < 99) or abs(stable2.margin - (0.15 - average)/0.05) < 5e-3),
          "StableSignal: stable2's margin is not (upperLimit - rateAverage)/scale");
        assert(noEvent(not (time > 42 and time < 99) or stable1.y == Property.Satisfied and stable2.y == Property.Violated and stable3.y == Property.Violated),
          "StableSignal: wrong verdict while the sine runs");
        assert(noEvent(time <= 40.01 or stable2.y <> Property.Satisfied or stable2.margin >= -1e-6),
          "StableSignal: satisfied with a negative margin (h = 0)");
        assert(noEvent(time <= 40.01 or stable2.y <> Property.Violated or stable2.margin <= 1e-6),
          "StableSignal: violated with a positive margin (h = 0)");
      end when;
      when time >= 115 then
        assert(noEvent(stable2.y == Property.Satisfied), "StableSignal: stable2 not satisfied once the average fell below 0.15");
        assert(noEvent(stable3.y == Property.Violated and stable3.margin > 0),
          "StableSignal: stable3 not still violated (with a positive margin) above upperLimit - h = 0.09");
      end when;
      when time >= 145 then
        assert(noEvent(stable3.y == Property.Satisfied), "StableSignal: stable3 not satisfied once the average fell below 0.09");
      end when;
      annotation (experiment(StopTime=150, Interval=0.1), Documentation(info="<html>
<p>u = sin(2&pi;t / 20 s) until 100 s, 0 after, against <a href=\"modelica://Requirements.ChecksInFixedWindow.StableSignal\">StableSignal</a>
with a 40 s window (two periods) and the derivative filter's time constant Td = 0.1 s. Over whole periods the moving
average of |du/dt| is (2/&pi;) &omega;/&radic;(1 + (&omega; Td)<sup>2</sup>) = 0.1999 s<sup>-1</sup> with &omega; = 2&pi;/20 s,
asserted from 42 s (after the filter's start-up has left the window) until the sine stops:</p>
<ul>
<li>during the first 40 s all three checks are Undecided and rateAverage is 0;</li>
<li><code>stable1</code> (limit 0.25) is satisfied with margin (0.25 &minus; 0.1999)/0.05 = 1.0, <code>stable2</code> (limit 0.15)
    violated with margin &minus;1.0, and the sign of stable2's margin is its verdict throughout;</li>
<li>after 100 s the oscillation slides out of the window and the average falls. At 115 s it is about 0.12: stable2 is
    satisfied again, while <code>stable3</code>, the same check with hysteresis h = 0.06, is still violated although its
    margin is already positive -- the documented price of a hysteresis. At 145 s, with the average below 0.09, it is
    satisfied too.</li>
</ul>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end StableSignal;
    annotation (Documentation(info="<html>
<p>Every check block of the library carries a <code>margin</code> output since version 0.9.0: the signed distance of the check to its limit divided by the block's <code>scale</code> (the
requirement's tolerance), &ge; 0 exactly when the check holds. These examples assert the margins against
closed-form values at every instant and the sign invariant (satisfied &hArr; margin &ge; 0) continuously, one
example per block family; each is a case in the regression lists beside this library, with the margins stored.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Margin;

  package ViolationStatistics "Examples of Verify.ViolationStatistics: how often, how long and how badly a requirement was violated, asserted against closed-form values"
    extends Modelica.Icons.ExamplesPackage;

    model Sine "A sine against a limit: four episodes of 10/3 s each, the worst margin -2 between two output points"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.WorstMarginMethod;
      Modelica.Blocks.Sources.Sine u(amplitude=1, f=0.1) "u = sin(2 pi t / 10 s)"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.During during1(
        check=u.y < 0.5,
        rho=0.5 - u.y,
        scale=0.25) "u shall stay below 0.5, tolerance 0.25"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.Verify.ViolationStatistics continuous
        "Worst margin at the local extrema of the margin (default)"
        annotation (Placement(transformation(extent={{30,40},{50,60}})));
      Requirements.Verify.ViolationStatistics ratchet(method=WorstMarginMethod.Ratchet, resolution=0.01)
        "Worst margin at every new low by more than 0.01"
        annotation (Placement(transformation(extent={{30,0},{50,20}})));
    protected
      constant Real P = 10 "Period of the sine";
    equation
      connect(always.y, during1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      connect(during1.y, continuous.property) annotation (Line(points={{1,50},{16,50},{16,54},{28,54}}, color={0,0,255}));
      connect(during1.margin, continuous.margin) annotation (Line(points={{1,42},{16,42},{16,46},{28,46}}, color={0,127,0}));
      connect(during1.y, ratchet.property) annotation (Line(points={{1,50},{16,50},{16,14},{28,14}}, color={0,0,255}));
      connect(during1.margin, ratchet.margin) annotation (Line(points={{1,42},{12,42},{12,6},{28,6}}, color={0,127,0}));
      when time >= 34.99 then
        assert(noEvent(continuous.nViolations == 4), "Sine: four episodes, one per period in which sin > 0.5");
        assert(noEvent(abs(continuous.totalDuration - 4*P/3) < 1e-4), "Sine: violated 4 x 10/3 s in total");
        assert(noEvent(abs(continuous.violatedFraction - 4*P/3/34.99) < 1e-5), "Sine: the fraction is the total over the run so far");
        assert(noEvent(abs(continuous.longestDuration - P/3) < 1e-4
          and abs(continuous.tLongestStart - P*floor(continuous.tLongestStart/P) - P/12) < 1e-4),
          "Sine: the longest episode is 10/3 s long and starts at 10/12 s in its period");
        assert(noEvent(abs(continuous.worstMargin + 2) < 1e-4), "Sine: the worst margin is (0.5 - 1)/0.25 = -2");
        assert(noEvent(abs(continuous.tWorst - P*floor(continuous.tWorst/P) - P/4) < 2*continuous.T),
          "Sine: the worst margin is at a maximum of the sine, found about T after it");
        assert(noEvent(abs(continuous.episodeWorstMargin + 2) < 1e-4 and abs(continuous.tEpisodeWorst - 32.5) < 2*continuous.T),
          "Sine: the last episode is as bad, at 32.5 s");
        assert(noEvent(abs(continuous.currentDuration) < 1e-12), "Sine: not violated at the end");
        assert(noEvent(ratchet.nViolations == 4 and abs(ratchet.totalDuration - continuous.totalDuration) < 1e-6),
          "Sine: the method changes the worst margin only");
        assert(noEvent(ratchet.worstMargin >= -2 - 1e-6 and ratchet.worstMargin <= -2 + 0.01),
          "Sine: the ratchet is within its resolution of -2");
        assert(noEvent(abs(ratchet.tWorst - P*floor(ratchet.tWorst/P) - P/4) < 0.12),
          "Sine: the ratchet's instant is within a resolution of the maximum");
      end when;
      annotation (experiment(StopTime=35, Interval=1), Documentation(info="<html>
<p>u = sin(2&pi; t / 10 s) against <em>u shall stay below 0.5</em> with a tolerance of 0.25:
<code>During(check = u &lt; 0.5, rho = 0.5 &minus; u, scale = 0.25)</code>, into two
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a>, one per worst-margin method.
The sine exceeds 0.5 from 10/12 s to 50/12 s in every period: four episodes of 10/3 s each in 35 s, 40/3 s in total;
which of the four equally long ones is reported as the longest is decided by the last digits of the event times. The worst margin is (0.5 &minus; 1)/0.25 = &minus;2 at
every maximum, t = 2.5 s + k&middot;10 s; the continuous method reports it T = 0.01 s late (2.51 s), off by
8&middot;10<sup>&minus;5</sup>.</p>
<p>The output interval is 1 s on purpose. The stored result has no point at a maximum of the sine, so the least margin
over the stored points is (0.5 &minus; sin(0.4&pi;))/0.25 = &minus;1.80 (at 2 s and 3 s); the block finds &minus;2.
The ratchet method is within its resolution of 0.01.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Sine;

    model Episodes "Five violations against mergeGap and minDuration, and against a property that is applicable half of the time"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      Modelica.Blocks.Sources.BooleanTable violatedTable(startValue=false, table={1,1.2,1.3,2,5,5.05,8,8.9,9.7})
        "true on [1, 1.2), [1.3, 2), [5, 5.05), [8, 8.9) and from 9.7 s"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Property p = if violatedTable.y then Property.Violated else Property.Satisfied "Violated while the table is true";
      Property q = if time < 5 then Property.Undefined elseif violatedTable.y then Property.Violated else Property.Satisfied
        "The same, not applicable before 5 s";
      Requirements.Verify.ViolationStatistics plain(useMargin=false, property=p) "Every violation an episode"
        annotation (Placement(transformation(extent={{-20,60},{0,80}})));
      Requirements.Verify.ViolationStatistics merged(useMargin=false, mergeGap=0.2, property=p)
        "A violation within 0.2 s of the previous one continues its episode"
        annotation (Placement(transformation(extent={{20,60},{40,80}})));
      Requirements.Verify.ViolationStatistics mergedMin(useMargin=false, mergeGap=0.2, minDuration=0.1, property=p)
        "Merged, and episodes under 0.1 s not counted"
        annotation (Placement(transformation(extent={{-20,20},{0,40}})));
      Requirements.Verify.ViolationStatistics minOnly(useMargin=false, minDuration=0.25, property=p)
        "Episodes under 0.25 s not counted"
        annotation (Placement(transformation(extent={{20,20},{40,40}})));
      Requirements.Verify.ViolationStatistics partly(useMargin=false, property=q)
        "Applicable from 5 s only"
        annotation (Placement(transformation(extent={{-20,-20},{0,0}})));
    equation
      when time >= 9.9 then
        assert(noEvent(minOnly.nViolations == 2), "Episodes: at 9.9 s the running violation (0.2 s) is still under 0.25 s");
      end when;
      when time >= 9.99 then
        assert(noEvent(plain.nViolations == 5), "Episodes: five violations");
        assert(noEvent(abs(plain.totalDuration - 2.14) < 1e-6), "Episodes: 0.2 + 0.7 + 0.05 + 0.9 + 0.29 s violated");
        assert(noEvent(abs(plain.violatedFraction - 2.14/9.99) < 1e-6), "Episodes: always applicable");
        assert(noEvent(abs(plain.longestDuration - 0.9) < 1e-6 and abs(plain.tLongestStart - 8) < 1e-6), "Episodes: the longest is [8, 8.9)");
        assert(noEvent(abs(plain.currentDuration - 0.29) < 1e-6), "Episodes: violated for 0.29 s at 9.99 s");
        assert(noEvent(merged.nViolations == 4), "Episodes: [1, 1.2) and [1.3, 2) merge, the gap at 8.9 s is too long");
        assert(noEvent(abs(merged.longestDuration - 1) < 1e-6 and abs(merged.tLongestStart - 1) < 1e-6),
          "Episodes: the merged [1, 2) is the longest, its gap included");
        assert(noEvent(abs(merged.totalDuration - 2.14) < 1e-6), "Episodes: merging leaves the total unchanged");
        assert(noEvent(mergedMin.nViolations == 3), "Episodes: merged, and [5, 5.05) too short");
        assert(noEvent(abs(mergedMin.totalDuration - 2.14) < 1e-6), "Episodes: minDuration leaves the total unchanged");
        assert(noEvent(minOnly.nViolations == 3 and abs(minOnly.longestDuration - 0.9) < 1e-6), "Episodes: 0.7, 0.9 and the running 0.29 s count");
        assert(noEvent(partly.nViolations == 3), "Episodes: three violations after 5 s");
        assert(noEvent(abs(partly.totalDuration - 1.24) < 1e-6), "Episodes: 0.05 + 0.9 + 0.29 s violated after 5 s");
        assert(noEvent(abs(partly.violatedFraction - 1.24/4.99) < 1e-6), "Episodes: applicable for 4.99 s");
        assert(noEvent(abs(plain.worstMargin) < 1e-12 and abs(plain.tWorst) < 1e-12), "Episodes: without margin the worst margin is 0");
      end when;
      annotation (experiment(StopTime=10, Interval=0.01), Documentation(info="<html>
<p>A property that is <code>Violated</code> on [1, 1.2), [1.3, 2), [5, 5.05), [8, 8.9) and from 9.7 s, and
<code>Satisfied</code> otherwise, into five <a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a>
without margin. At 9.99 s:</p>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Instance</th><th>Settings</th><th>nViolations</th><th>longest</th><th>total</th></tr>
<tr><td>plain</td><td>&mdash;</td><td>5</td><td>0.9 s from 8 s</td><td>2.14 s</td></tr>
<tr><td>merged</td><td>mergeGap = 0.2 s</td><td>4: the first two merge across their 0.1 s gap</td><td>1 s from 1 s (gap included)</td><td>2.14 s</td></tr>
<tr><td>mergedMin</td><td>mergeGap = 0.2 s, minDuration = 0.1 s</td><td>3: [5, 5.05) is too short</td><td>1 s from 1 s</td><td>2.14 s</td></tr>
<tr><td>minOnly</td><td>minDuration = 0.25 s</td><td>3 (2 at 9.9 s: the running violation counts once it is 0.25 s long)</td><td>0.9 s from 8 s</td><td>2.14 s</td></tr>
<tr><td>partly</td><td>property <code>Undefined</code> before 5 s</td><td>3</td><td>0.9 s from 8 s</td><td>1.24 s, 1.24/4.99 of the applicable time</td></tr>
</table>
<p>The filters change the count and the longest episode, never the total.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Episodes;

    model Gating "A MinDuration check: its provisional margin while Undecided does not count, the worst decided margin is 0"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.WorstMarginMethod;
      Modelica.Blocks.Sources.BooleanTable condition(startValue=false, table={1,4}) "true on [1, 4)"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Blocks.Sources.BooleanTable check(startValue=false, table={1.5,3}) "true on [1.5, 3)"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.ChecksInFixedWindow.MinDuration minDuration(durationMin=1, check=check.y, scale=0.5) "check must be true for at least 1 s in the condition phase, tolerance 0.5 s"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.Verify.ViolationStatistics continuous "Statistics of minDuration, continuous worst-margin method"
        annotation (Placement(transformation(extent={{30,40},{50,60}})));
      Requirements.Verify.ViolationStatistics ratchet(method=WorstMarginMethod.Ratchet) "Statistics of minDuration, ratchet worst-margin method"
        annotation (Placement(transformation(extent={{30,0},{50,20}})));
    equation
      connect(condition.y, minDuration.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      connect(minDuration.y, continuous.property) annotation (Line(points={{1,50},{16,50},{16,54},{28,54}}, color={0,0,255}));
      connect(minDuration.margin, continuous.margin) annotation (Line(points={{1,42},{16,42},{16,46},{28,46}}, color={0,127,0}));
      connect(minDuration.y, ratchet.property) annotation (Line(points={{1,50},{16,50},{16,14},{28,14}}, color={0,0,255}));
      connect(minDuration.margin, ratchet.margin) annotation (Line(points={{1,42},{12,42},{12,6},{28,6}}, color={0,127,0}));
      when time >= 2 then
        assert(noEvent(minDuration.y == Property.Undecided and minDuration.margin < -0.9),
          "Gating: at 2 s the check is still Undecided, its margin provisional and negative");
        assert(noEvent(abs(continuous.worstMargin) < 1e-12 and abs(ratchet.worstMargin) < 1e-12),
          "Gating: nothing is decided yet, the worst margin is 0");
      end when;
      when time >= 4.5 then
        assert(noEvent(minDuration.y == Property.Satisfied), "Gating: satisfied once the duration reached 1 s");
        assert(noEvent(abs(continuous.worstMargin) < 1e-6 and abs(continuous.tWorst - 2.5) < 1e-6),
          "Gating: the worst decided margin is 0, at 2.5 s, not the provisional -2 before");
        assert(noEvent(abs(ratchet.worstMargin) < 1e-6 and abs(ratchet.tWorst - 2.5) < 1e-6),
          "Gating: the same with the ratchet");
        assert(noEvent(continuous.nViolations == 0 and abs(continuous.totalDuration) < 1e-12), "Gating: never violated");
      end when;
      annotation (experiment(StopTime=5, Interval=0.01), Documentation(info="<html>
<p>The condition phase [1, 4) s with the check true on [1.5, 3) s against <code>MinDuration(durationMin = 1, scale = 0.5)</code>.
The check is <code>Undecided</code> until the accumulated duration reaches 1 s at 2.5 s; until then its margin
(duration &minus; 1)/0.5 is provisional, &minus;2 at 1.5 s. A
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a> takes the worst margin over the
decided phases only: 0 at 2.5 s, the instant the requirement became satisfied. The verdict of the requirement follows
the same rule.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Gating;

    model RequirementLog "Verify.Requirement with computeStatistics: the statistics are logged beside the verdict and printed in the summary"
      extends Modelica.Icons.Example;
      Modelica.Blocks.Sources.Sine u(amplitude=1, f=0.1) "u = sin(2 pi t / 10 s)"
        annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.During during1(
        check=u.y < 0.5,
        rho=0.5 - u.y,
        scale=0.25) "u shall stay below 0.5, tolerance 0.25"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.ChecksInFixedWindow.During during2(check=u.y > -1.5) "u shall stay above -1.5"
        annotation (Placement(transformation(extent={{-40,0},{0,20}})));
      Requirements.Verify.Requirement below(
        text="u shall stay below 0.5",
        computeStatistics=true,
        useMargin=true) "Violated four times; its statistics with the worst margin"
        annotation (Placement(transformation(extent={{20,40},{80,60}})));
      Requirements.Verify.Requirement above(text="u shall stay above -1.5", computeStatistics=true)
        "Satisfied; its statistics without margin"
        annotation (Placement(transformation(extent={{20,0},{80,20}})));
      Requirements.Verify.Requirement plain(text="u shall stay above -1.5")
        "Without statistics: logged as before"
        annotation (Placement(transformation(extent={{20,-40},{80,-20}})));
      inner Requirements.Verify.PrintViolations printViolations(evaluationTime=35) "Prints the requirement summary at 35 s"
        annotation (Placement(transformation(extent={{-80,-60},{-20,-40}})));
    equation
      connect(always.y, during1.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      connect(always.y, during2.condition) annotation (Line(points={{-59,50},{-50,50},{-50,10},{-42,10}}, color={255,0,255}));
      connect(during1.y, below.property) annotation (Line(points={{1,50},{16,50}}, color={0,0,255}));
      connect(during1.margin, below.margin) annotation (Line(points={{1,42},{8,42},{8,43},{16,43}}, color={0,127,0}));
      connect(during2.y, above.property) annotation (Line(points={{1,10},{16,10}}, color={0,0,255}));
      connect(during2.y, plain.property) annotation (Line(points={{1,10},{10,10},{10,-30},{16,-30}}, color={0,0,255}));
      annotation (experiment(StopTime=35, Interval=1), Documentation(info="<html>
<p>The sine of <a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.Sine\">Sine</a> against two
requirements in <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> blocks with
<code>computeStatistics = true</code> (tab Statistics). <code>below</code> also has <code>useMargin = true</code> and its
<code>margin</code> input connected to the check's margin; <code>above</code> has no margin; <code>plain</code> has no
statistics. Each requirement with statistics writes a <code>Statistics</code> line to the log file beside its verdict line,
and <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> prints them in a section of its summary:</p>
<pre>
Violation statistics (2 of 3 requirements):
   RequirementLog (below): 4 violations, 13.3333 s violated in total (38.1 % of the applicable time), longest 3.33333 s from 0.833333 s, worst margin -2 at 2.5 s
   RequirementLog (above): 0 violations, 0 s violated in total (0.0 % of the applicable time), longest 0 s from 0 s
</pre>
<p>Set <code>useEvaluationTime = true</code> in <code>printViolations</code> to print in a tool without <code>terminal()</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end RequirementLog;

    partial model PartialYear "A year of a room temperature against a comfort band, hourly output"
      extends Modelica.Icons.Example;
      parameter Real ripple(unit="K") = 0 "Amplitude of a 10-minute oscillation, as of a controller";
      Modelica.Blocks.Sources.RealExpression load(y=22.5 + 3*sin(2*Modelica.Constants.pi*(time - 9*3600)/86400)
          + 2.5*sin(2*Modelica.Constants.pi*(time - 105*86400)/(365*86400))
          + ripple*sin(2*Modelica.Constants.pi*time/600))
        "Temperature the room is driven to, in degC: daily swing of 3 K peaking at 15:00, seasonal swing of 2.5 K peaking in mid-July"
        annotation (Placement(transformation(extent={{-100,10},{-80,30}})));
      Modelica.Blocks.Continuous.FirstOrder T(T=60, initType=Modelica.Blocks.Types.Init.SteadyState)
        "Room temperature in degC: the room air follows with a time constant of 60 s"
        annotation (Placement(transformation(extent={{-70,10},{-50,30}})));
      Requirements.Sources.BooleanConstant always "Condition, always true"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Requirements.ChecksInFixedWindow.During comfort(
        check=T.y >= 20 and T.y <= 26,
        rho=min(T.y - 20, 26 - T.y),
        scale=1) "The room temperature shall stay within 20 degC and 26 degC, tolerance 1 K"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
    equation
      connect(always.y, comfort.condition) annotation (Line(points={{-59,50},{-42,50}}, color={255,0,255}));
      connect(load.y, T.u) annotation (Line(points={{-79,20},{-72,20}}, color={0,0,127}));
      annotation (experiment(StopTime=31536000, Interval=3600), Documentation(info="<html>
<p>The plant of the year-long examples: a synthetic room temperature over a year (t = 0 is 1 January, 0:00),
22.5 &deg;C + 3 K daily (peak at 15:00) + 2.5 K seasonal (peak in mid-July), optionally with a 10-minute <code>ripple</code>,
through a first-order lag of 60 s for the room air, against <em>within 20 &deg;C and 26 &deg;C, tolerance 1 K</em>. It is
too warm on summer afternoons and too cold on winter nights. The output interval is one hour, as is usual for an annual
building simulation.</p>
<p>The lag is what a real room has, and it matters here: it gives the solver a state to control its error on. Without it
the temperature is a plain expression, the solver takes steps of up to an hour, and a 10-minute ripple's dip across a band
edge, or below the least margin so far, falls between two steps and is missed &mdash; by every event-based check, the check
block's own included. ViolationStatistics sees what the solver resolves, no more.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end PartialYear;

    model YearRippleNoStatistics "A year with a 10-minute ripple, no statistics: the reference for the cost of the statistics"
      extends PartialYear(ripple=0.1);
      annotation (experiment(StopTime=31536000, Interval=3600), Documentation(info="<html>
<p><a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.PartialYear\">PartialYear</a> with a 0.1 K ripple
of 10-minute period and no statistics: the reference that the two models with statistics are timed against.</p>
<p>
The model contains only the room temperature, its comfort check <code>comfort</code> and the condition
<code>always</code> inherited from PartialYear. Comparing its run time with those of
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.YearRippleContinuous\">YearRippleContinuous</a> and
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.YearRippleRatchet\">YearRippleRatchet</a>
shows what the two worst-margin methods cost.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end YearRippleNoStatistics;

    model YearRippleContinuous "A year with a 10-minute ripple, continuous method: one event per local extremum of the margin"
      extends PartialYear(ripple=0.1);
      Requirements.Verify.ViolationStatistics statistics(mergeGap=1800, T=0.6)
        "Violations within 30 min of each other are one episode; T a thousandth of the ripple's period"
        annotation (Placement(transformation(extent={{30,40},{50,60}})));
    equation
      connect(comfort.y, statistics.property) annotation (Line(points={{1,50},{16,50},{16,54},{28,54}}, color={0,0,255}));
      connect(comfort.margin, statistics.margin) annotation (Line(points={{1,42},{16,42},{16,46},{28,46}}, color={0,127,0}));
      annotation (experiment(StopTime=31536000, Interval=3600), Documentation(info="<html>
<p><a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.PartialYear\">PartialYear</a> with a 0.1 K ripple
of 10-minute period into a <a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a> with the
continuous method: the margin has two local extrema every 10 minutes, about 105,000 in the year, and the method fires an
event at each. <code>mergeGap</code> = 30 min keeps the ripple's repeated crossings of the band edge from counting as
separate violations.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end YearRippleContinuous;

    model YearRippleRatchet "A year with a 10-minute ripple, ratchet method: an event only at a new low"
      extends PartialYear(ripple=0.1);
      Requirements.Verify.ViolationStatistics statistics(mergeGap=1800, method=Requirements.Types.WorstMarginMethod.Ratchet)
        "Violations within 30 min of each other are one episode"
        annotation (Placement(transformation(extent={{30,40},{50,60}})));
    equation
      connect(comfort.y, statistics.property) annotation (Line(points={{1,50},{16,50},{16,54},{28,54}}, color={0,0,255}));
      connect(comfort.margin, statistics.margin) annotation (Line(points={{1,42},{16,42},{16,46},{28,46}}, color={0,127,0}));
      annotation (experiment(StopTime=31536000, Interval=3600), Documentation(info="<html>
<p>The same as <a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.YearRippleContinuous\">YearRippleContinuous</a>
with the ratchet method: an event only when the margin falls 0.01 below its least value so far, however often it
oscillates.</p>
<p>
The statistics block <code>statistics</code> receives the property and the margin of the inherited check
<code>comfort</code>; violations within <code>mergeGap</code> = 30 min of each other are counted as one episode. Its
run time can be compared with that of
<a href=\"modelica://Requirements.Examples.Elementary.ViolationStatistics.YearRippleNoStatistics\">YearRippleNoStatistics</a>
to see the cost of the ratchet method.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end YearRippleRatchet;

    annotation (Documentation(info="<html>
<p>
Examples of <a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> and of the
statistics option of the requirement blocks. <code>Sine</code>, <code>Episodes</code> and <code>Gating</code> assert every
output against closed-form values; <code>RequirementLog</code> shows the log and the summary; the <code>Year*</code> models
run a year with hourly output, as an annual building simulation does, and measure what the two worst-margin methods cost.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end ViolationStatistics;

  package StepResponse "Library of examples asserting the step-response blocks against the closed forms of a second-order system"
    extends Modelica.Icons.ExamplesPackage;

    model SecondOrder "A 0.1 m step into a second-order system (D = 0.5, w = 5 rad/s): every metric against its closed form, every check against its verdict"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.StepMetric;
      Modelica.Blocks.Sources.Step step(height=0.1, startTime=1) "the reference"
        annotation (Placement(transformation(extent={{-90,10},{-70,30}})));
      Modelica.Blocks.Continuous.SecondOrder sys(k=1, w=5, D=0.5, initType=Modelica.Blocks.Types.Init.InitialState,
        y(nominal=0.1), yd(nominal=0.5))
        "the response; the states' nominal values scale the solver's absolute tolerance to the 0.1 m step (the owner's call)"
        annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
      Requirements.ControlResponse.StepResponse.StepResponse metrics(T_window=4) "the running metrics, the window closing 4 s after the step"
        annotation (Placement(transformation(extent={{0,40},{40,80}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck overshoot20(metric=StepMetric.Overshoot, bound=20, T_window=4, scale=1)
        "the overshoot shall be at most 20 %, tolerance 1 %: satisfied at the close by 3.70 tolerances"
        annotation (Placement(transformation(extent={{0,-10},{40,10}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck overshoot10(metric=StepMetric.Overshoot, bound=10, T_window=4, scale=1)
        "at most 10 %: violated at the first sample the excursion exceeds 10 % (1.52 s)"
        annotation (Placement(transformation(extent={{0,-40},{40,-20}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck rise(metric=StepMetric.RiseTime, bound=0.5, T_window=4, scale=0.05)
        "the 10-90 % rise time shall be at most 0.5 s: satisfied at the 90 % crossing (1.43 s)"
        annotation (Placement(transformation(extent={{0,-70},{40,-50}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck delay(metric=StepMetric.DelayTime, bound=0.3, T_window=4, scale=0.05)
        "the delay time shall be at most 0.3 s: satisfied at the 50 % crossing (1.26 s)"
        annotation (Placement(transformation(extent={{60,40},{100,60}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck settle(metric=StepMetric.SettlingTime, bound=2, band=0.02, T_window=4, scale=0.1)
        "settled to within 2 % within 2 s: satisfied at the close (the last exit at 1.615 s)"
        annotation (Placement(transformation(extent={{60,10},{100,30}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck settle1(metric=StepMetric.SettlingTime, bound=1, band=0.02, T_window=4, scale=0.1)
        "within 1 s: violated at the first sample after the deadline outside the band"
        annotation (Placement(transformation(extent={{60,-20},{100,0}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck damping(metric=StepMetric.DampingRatio, bound=0.4, T_window=4, scale=0.05)
        "the damping ratio shall be at least 0.4: 0.5 from the log decrement, satisfied at the close"
        annotation (Placement(transformation(extent={{60,-50},{100,-30}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck decay(metric=StepMetric.DecayRatio, bound=0.25, T_window=4, scale=0.05)
        "the decay ratio shall be at most 0.25: 0.0266"
        annotation (Placement(transformation(extent={{60,-80},{100,-60}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck error(metric=StepMetric.SteadyStateError, bound=1, T_window=4, scale=0.5)
        "the steady-state error 4 s after the step shall be at most 1 %"
        annotation (Placement(transformation(extent={{-50,-80},{-10,-60}})));
    equation
      connect(step.y, sys.u) annotation (Line(points={{-69,20},{-52,20}}, color={0,0,127}));
      connect(sys.y, metrics.u) annotation (Line(points={{-29,20},{-20,20},{-20,72},{-4,72}}, color={0,0,127}));
      connect(step.y, metrics.r) annotation (Line(points={{-69,20},{-60,20},{-60,60},{-4,60}}, color={0,0,127}));
      connect(sys.y, overshoot20.u) annotation (Line(points={{-29,20},{-20,20},{-20,6},{-2,6}}, color={0,0,127}));
      connect(step.y, overshoot20.r) annotation (Line(points={{-69,20},{-60,20},{-60,0},{-2,0}}, color={0,0,127}));
      connect(sys.y, overshoot10.u) annotation (Line(points={{-29,20},{-20,20},{-20,-24},{-2,-24}}, color={0,0,127}));
      connect(step.y, overshoot10.r) annotation (Line(points={{-69,20},{-60,20},{-60,0},{-6,0},{-6,-30},{-2,-30}}, color={0,0,127}));
      connect(sys.y, rise.u) annotation (Line(points={{-29,20},{-20,20},{-20,-54},{-2,-54}}, color={0,0,127}));
      connect(step.y, rise.r) annotation (Line(points={{-69,20},{-60,20},{-60,0},{-6,0},{-6,-60},{-2,-60}}, color={0,0,127}));
      connect(sys.y, delay.u) annotation (Line(points={{-29,20},{-20,20},{-20,30},{50,30},{50,56},{58,56}}, color={0,0,127}));
      connect(step.y, delay.r) annotation (Line(points={{-69,20},{-60,20},{-60,-90},{54,-90},{54,50},{58,50}}, color={0,0,127}));
      connect(sys.y, settle.u) annotation (Line(points={{-29,20},{-20,20},{-20,30},{50,30},{50,26},{58,26}}, color={0,0,127}));
      connect(step.y, settle.r) annotation (Line(points={{-69,20},{-60,20},{-60,-90},{54,-90},{54,20},{58,20}}, color={0,0,127}));
      connect(sys.y, settle1.u) annotation (Line(points={{-29,20},{-20,20},{-20,30},{50,30},{50,-4},{58,-4}}, color={0,0,127}));
      connect(step.y, settle1.r) annotation (Line(points={{-69,20},{-60,20},{-60,-90},{54,-90},{54,-10},{58,-10}}, color={0,0,127}));
      connect(sys.y, damping.u) annotation (Line(points={{-29,20},{-20,20},{-20,30},{50,30},{50,-34},{58,-34}}, color={0,0,127}));
      connect(step.y, damping.r) annotation (Line(points={{-69,20},{-60,20},{-60,-90},{54,-90},{54,-40},{58,-40}}, color={0,0,127}));
      connect(sys.y, decay.u) annotation (Line(points={{-29,20},{-20,20},{-20,30},{50,30},{50,-64},{58,-64}}, color={0,0,127}));
      connect(step.y, decay.r) annotation (Line(points={{-69,20},{-60,20},{-60,-90},{54,-90},{54,-70},{58,-70}}, color={0,0,127}));
      connect(sys.y, error.u) annotation (Line(points={{-29,20},{-20,20},{-20,-50},{-56,-50},{-56,-64},{-52,-64}}, color={0,0,127}));
      connect(step.y, error.r) annotation (Line(points={{-69,20},{-60,20},{-60,-70},{-52,-70}}, color={0,0,127}));
      when time >= 5.5 then
        // the closed forms of the second-order step response at D = 0.5, w = 5
        // The tolerances below are the solver's, not the block's: the 6000 sample events restart the
        // solver every millisecond and its accumulated error is what the sampled block sees (measured
        // 2026-09-16) -- dassl and ida reproduce the closed form to 1e-6, OpenModelica's
        // cvode reads the peak 0.2 % low at rtol 1e-6, Modelon Impact's cvode 0.3 % low at 1e-6 and
        // 0.9 % low at 1e-4 (the regression suites' comparison runs), the time metrics up to 3 ms off.
        assert(noEvent(abs(metrics.overshoot - 0.0163033) < 2.5e-4), "StepResponse: the overshoot is not 16.303 % of 0.1 m");
        assert(noEvent(abs(metrics.tPeak - 1.7255) < 0.005), "StepResponse: the peak is not at 1 + pi / (w sqrt(1 - D^2)) = 1.7255 s");
        assert(noEvent(abs(metrics.riseTime - 0.32752) < 0.005), "StepResponse: the 10-90 % rise time is not 0.3275 s");
        assert(noEvent(abs(metrics.delayTime - 0.25881) < 0.005), "StepResponse: the delay time is not 0.2588 s");
        assert(noEvent(abs(metrics.settlingTime - 1.61527) < 0.005), "StepResponse: the 2 % settling time is not 1.615 s");
        assert(noEvent(abs(metrics.zeta - 0.5) < 0.01), "StepResponse: the damping ratio from the log decrement is not 0.5");
        assert(noEvent(abs(metrics.decayRatio - 0.026580) < 0.002), "StepResponse: the decay ratio is not exp(-2 pi D / sqrt(1 - D^2))");
        assert(noEvent(overshoot20.y == Property.Satisfied and abs(overshoot20.margin - 3.6967) < 0.25), "overshoot20: satisfied by 3.70 tolerances at the close");
        assert(noEvent(overshoot10.y == Property.Violated and abs(overshoot10.margin + 6.3033) < 0.25), "overshoot10: violated by 6.30 tolerances (the margin follows the peak after the early decision)");
        assert(noEvent(rise.y == Property.Satisfied and abs(rise.margin - 3.4497) < 0.1), "rise: satisfied by 3.45 tolerances");
        assert(noEvent(delay.y == Property.Satisfied and abs(delay.margin - 0.8238) < 0.1), "delay: satisfied by 0.82 tolerances");
        assert(noEvent(settle.y == Property.Satisfied and abs(settle.margin - 3.8473) < 0.05), "settle: satisfied by 3.85 tolerances");
        assert(noEvent(settle1.y == Property.Violated and abs(settle1.margin + 6.1527) < 0.05), "settle1: violated by 6.15 tolerances");
        assert(noEvent(damping.y == Property.Satisfied and abs(damping.margin - 2.0) < 0.1), "damping: satisfied by 2 tolerances");
        assert(noEvent(decay.y == Property.Satisfied and abs(decay.margin - 4.4684) < 0.03), "decay: satisfied by 4.47 tolerances");
        assert(noEvent(error.y == Property.Satisfied and error.margin > 1.9), "error: satisfied by two tolerances");
      end when;
      when time >= 2.0 then
        assert(noEvent(overshoot10.y == Property.Violated), "overshoot10: not yet violated at 2 s (the excursion passed 10 % at 1.52 s)");
        assert(noEvent(rise.y == Property.Satisfied and delay.y == Property.Satisfied), "rise / delay: not decided at their crossings");
        assert(noEvent(overshoot20.y == Property.Undecided and settle.y == Property.Undecided), "overshoot20 / settle: decided before the window closed");
      end when;
      when time >= 3.5 then
        assert(noEvent(settle1.y == Property.Violated), "settle1: not violated after the 1 s deadline while outside the band");
      end when;
      annotation (experiment(StopTime=6, Interval=0.001), Documentation(info="<html>
<p>The textbook step response, <code>y'' + 2 D w y' + w&sup2; y = w&sup2; r</code> with r stepping 0.1 m at 1 s,
D = 0.5, w = 5 rad/s, under <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">StepResponse</a>
and one <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a> per
metric, the window closing 4 s after the step. Every metric is asserted against its closed form
(the overshoot <code>exp(-D pi / sqrt(1 - D&sup2;))</code> = 16.30 %, the peak time
<code>pi / (w sqrt(1 - D&sup2;))</code>, the rise, delay and settling times by root finding on the analytic
solution, the damping ratio recovered from the log decrement, the decay ratio
<code>exp(-2 pi D / sqrt(1 - D&sup2;))</code>), and every check against its verdict and margin: the early
decisions (an overshoot bound broken at 1.52 s, a settling deadline missed, a level reached) and the
decisions at the close. The same closed-form numbers hold for an evaluation of the metrics on the stored
trajectory after the run.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end SecondOrder;

    model Disturbance "A load step with the response returning to its setpoint: the peak deviation is the overshoot, a percent bound has no base"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.StepMetric;
      import Requirements.Types.StepTarget;
      Modelica.Blocks.Sources.Step load(height=-5, offset=-10, startTime=2.5) "the load torque, stepping at 2.5 s"
        annotation (Placement(transformation(extent={{-90,10},{-70,30}})));
      Modelica.Blocks.Sources.ExpSine response(amplitude=-0.1, f=4/(2*Modelica.Constants.pi), damping=3, startTime=2.5, offset=1)
        "the speed: 1 - 0.1 exp(-3 (t - 2.5)) sin(4 (t - 2.5)) after the load step -- a dip and a damped return"
        annotation (Placement(transformation(extent={{-90,-30},{-70,-10}})));
      Modelica.Blocks.Sources.Constant setpoint(k=1) "the speed setpoint"
        annotation (Placement(transformation(extent={{-90,-70},{-70,-50}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck dip(metric=StepMetric.Overshoot, boundIsPercent=false, bound=0.03, target=StepTarget.Reference, scale=0.01)
        "the deviation from the setpoint shall be at most 0.03: the dip of 0.040 violates it (the overshoot of a disturbance is the peak deviation)"
        annotation (Placement(transformation(extent={{0,40},{40,60}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck dipPercent(metric=StepMetric.Overshoot, boundIsPercent=true, bound=5, target=StepTarget.Reference, T_window=3)
        "the same in percent: no base (the speed starts and ends at the setpoint), Undefined at the close"
        annotation (Placement(transformation(extent={{0,0},{40,20}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck recovery(metric=StepMetric.SettlingTime, bound=1.5, band=0.01, bandIsFraction=false, target=StepTarget.Reference, T_window=3, scale=0.1)
        "back within 0.01 of the setpoint within 1.5 s: satisfied at the close"
        annotation (Placement(transformation(extent={{0,-40},{40,-20}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck damping(metric=StepMetric.DampingRatio, bound=0.3, target=StepTarget.Reference, T_window=3, scale=0.1)
        "the damping ratio from the dip and its return"
        annotation (Placement(transformation(extent={{0,-80},{40,-60}})));
    equation
      connect(response.y, dip.u) annotation (Line(points={{-69,-20},{-40,-20},{-40,56},{-2,56}}, color={0,0,127}));
      connect(load.y, dip.r) annotation (Line(points={{-69,20},{-50,20},{-50,50},{-2,50}}, color={0,0,127}));
      connect(setpoint.y, dip.yRef) annotation (Line(points={{-69,-60},{-30,-60},{-30,44},{-2,44}}, color={0,0,127}));
      connect(response.y, dipPercent.u) annotation (Line(points={{-69,-20},{-40,-20},{-40,16},{-2,16}}, color={0,0,127}));
      connect(load.y, dipPercent.r) annotation (Line(points={{-69,20},{-50,20},{-50,10},{-2,10}}, color={0,0,127}));
      connect(setpoint.y, dipPercent.yRef) annotation (Line(points={{-69,-60},{-30,-60},{-30,4},{-2,4}}, color={0,0,127}));
      connect(response.y, recovery.u) annotation (Line(points={{-69,-20},{-40,-20},{-40,-24},{-2,-24}}, color={0,0,127}));
      connect(load.y, recovery.r) annotation (Line(points={{-69,20},{-50,20},{-50,-30},{-2,-30}}, color={0,0,127}));
      connect(setpoint.y, recovery.yRef) annotation (Line(points={{-69,-60},{-30,-60},{-30,-36},{-2,-36}}, color={0,0,127}));
      connect(response.y, damping.u) annotation (Line(points={{-69,-20},{-40,-20},{-40,-64},{-2,-64}}, color={0,0,127}));
      connect(load.y, damping.r) annotation (Line(points={{-69,20},{-50,20},{-50,-70},{-2,-70}}, color={0,0,127}));
      connect(setpoint.y, damping.yRef) annotation (Line(points={{-69,-60},{-30,-60},{-30,-76},{-2,-76}}, color={0,0,127}));
      when time >= 3.0 then
        assert(noEvent(dip.y == Property.Violated and dip.value > 0.039 and dip.value < 0.041), "dip: the peak deviation of 0.040 must violate the 0.03 bound early");
      end when;
      when time >= 5.6 then
        assert(noEvent(dipPercent.y == Property.Undefined), "dipPercent: a percent bound on a disturbance has no base and must be Undefined");
        assert(noEvent(recovery.y == Property.Satisfied and recovery.value < 1.5), "recovery: settled within 1.5 s");
        assert(noEvent(damping.y == Property.Satisfied and damping.value > 0.3 and damping.value < 1), "damping: the log decrement of the dip and its return");
      end when;
      annotation (experiment(StopTime=6, Interval=0.001), Documentation(info="<html>
<p>A disturbance step: the load steps at 2.5 s and the speed dips by 0.040 and returns to its setpoint of 1 as a
damped oscillation. With <code>target = Reference</code> the metrics are measured against the setpoint input:
the response's change over the step is zero, so the excursion is oriented by its largest deviation and the
<em>overshoot</em> is the peak deviation (0.040, violating an absolute bound of 0.03 as soon as it is passed);
a percent bound has no base and its property is Undefined; the settling time is the return to within 0.01 of the
setpoint; the damping ratio comes from the dip and the return overshoot.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end Disturbance;
    annotation (Documentation(info="<html>
<p>The step-response blocks: the running metrics of
<a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponse\">StepResponse</a> and the
Property of <a href=\"modelica://Requirements.ControlResponse.StepResponse.StepResponseCheck\">StepResponseCheck</a>,
asserted against the closed forms of a second-order step response and a disturbance.</p>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.StepResponse.SecondOrder\">SecondOrder</a> applies a 0.1 m step to a
second-order system and checks overshoot, rise, delay and settling time, damping and decay ratio and steady-state
error; <a href=\"modelica://Requirements.Examples.Elementary.StepResponse.Disturbance\">Disturbance</a> measures a
load disturbance against a setpoint. Both models terminate with an assertion error if a metric or verdict differs from
its expected value, so they also serve as regression tests.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end StepResponse;

  package DisturbanceRejection "Library of examples asserting the disturbance-response blocks against the closed forms of two control loops"
    extends Modelica.Icons.ExamplesPackage;

    model LoadStep "A PI loop that follows its setpoint well and rejects a load badly, because the controller cancels the slow pole of the plant"
      extends Modelica.Icons.Example;
      import Requirements.Types.DisturbanceMetric;
      import Requirements.Types.Property;
      import Requirements.Types.StepMetric;
      Modelica.Blocks.Sources.Step setpoint(height=1, startTime=1) "The setpoint"
        annotation (Placement(transformation(extent={{-200,-10},{-180,10}})));
      Modelica.Blocks.Math.Feedback error "Setpoint minus controlled variable"
        annotation (Placement(transformation(extent={{-160,-10},{-140,10}})));
      Modelica.Blocks.Continuous.PI controller(k=1, T=50, initType=Modelica.Blocks.Types.Init.InitialState)
        "The integral time equals the slow time constant of the plant"
        annotation (Placement(transformation(extent={{-130,-10},{-110,10}})));
      Modelica.Blocks.Sources.Step load(height=1, startTime=30) "The load, acting at the input of the plant"
        annotation (Placement(transformation(extent={{-130,-50},{-110,-30}})));
      Modelica.Blocks.Math.Add plantInput "Controller output plus load"
        annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));
      Modelica.Blocks.Continuous.FirstOrder slow(k=50, T=50, initType=Modelica.Blocks.Types.Init.InitialState) "The slow part of the plant"
        annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
      Modelica.Blocks.Continuous.FirstOrder fast(k=1, T=1, initType=Modelica.Blocks.Types.Init.InitialState) "The fast part of the plant; its output is the controlled variable"
        annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
      Requirements.ControlResponse.StepResponse.StepResponseCheck overshoot(metric=StepMetric.Overshoot, bound=20, T_window=20, samplePeriod=0.01)
        "The overshoot after a step of the setpoint shall be at most 20 %: 16.3 %, satisfied"
        annotation (Placement(transformation(extent={{40,70},{80,90}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck peak(metric=DisturbanceMetric.PeakDeviation, bound=1.2, T_window=180, band=0.05, threshold=0.5, samplePeriod=0.01)
        "The deviation after a load step shall be at most 1.2: 1.116, satisfied"
        annotation (Placement(transformation(extent={{40,40},{80,60}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck recovery(metric=DisturbanceMetric.RecoveryTime, bound=40, T_window=180, band=0.05, threshold=0.5, samplePeriod=0.01)
        "It shall be back within 0.05 of the setpoint 40 s after the load step: 151 s, violated"
        annotation (Placement(transformation(extent={{40,10},{80,30}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck residual(metric=DisturbanceMetric.ResidualDeviation, bound=0.05, T_window=180, band=0.05, threshold=0.5, samplePeriod=0.01)
        "The deviation 180 s after the load step shall be at most 0.05: 0.028, satisfied"
        annotation (Placement(transformation(extent={{40,-20},{80,0}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck returnOvershoot(metric=DisturbanceMetric.ReturnOvershoot, bound=0.1, T_window=180, band=0.05, threshold=0.5, samplePeriod=0.01)
        "It shall not pass the setpoint by more than 0.1 on its return: it does not pass it, satisfied"
        annotation (Placement(transformation(extent={{40,-50},{80,-30}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse metrics(T_window=180, band=0.05, threshold=0.5, samplePeriod=0.01) "The running metrics"
        annotation (Placement(transformation(extent={{40,-100},{80,-60}})));
    equation
      connect(setpoint.y, error.u1) annotation (Line(points={{-179,0},{-158,0}}, color={0,0,127}));
      connect(error.y, controller.u) annotation (Line(points={{-141,0},{-132,0}}, color={0,0,127}));
      connect(controller.y, plantInput.u1) annotation (Line(points={{-109,0},{-104,0},{-104,6},{-92,6}}, color={0,0,127}));
      connect(load.y, plantInput.u2) annotation (Line(points={{-109,-40},{-100,-40},{-100,-6},{-92,-6}}, color={0,0,127}));
      connect(plantInput.y, slow.u) annotation (Line(points={{-69,0},{-62,0}}, color={0,0,127}));
      connect(slow.y, fast.u) annotation (Line(points={{-39,0},{-32,0}}, color={0,0,127}));
      connect(fast.y, error.u2) annotation (Line(points={{-9,0},{14,0},{14,-60},{-150,-60},{-150,-8}}, color={0,0,127}));
      connect(fast.y, overshoot.u) annotation (Line(points={{-9,0},{14,0},{14,86},{38,86}}, color={0,0,127}));
      connect(setpoint.y, overshoot.r) annotation (Line(points={{-179,0},{-170,0},{-170,94},{20,94},{20,80},{38,80}}, color={0,0,127}));
      connect(fast.y, peak.u) annotation (Line(points={{-9,0},{14,0},{14,56},{38,56}}, color={0,0,127}));
      connect(setpoint.y, peak.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,94},{20,94},{20,51},{38,51}}, color={0,0,127}));
      connect(load.y, peak.d) annotation (Line(points={{-109,-40},{26,-40},{26,46},{38,46}}, color={0,0,127}));
      connect(fast.y, recovery.u) annotation (Line(points={{-9,0},{14,0},{14,26},{38,26}}, color={0,0,127}));
      connect(setpoint.y, recovery.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,94},{20,94},{20,21},{38,21}}, color={0,0,127}));
      connect(load.y, recovery.d) annotation (Line(points={{-109,-40},{26,-40},{26,16},{38,16}}, color={0,0,127}));
      connect(fast.y, residual.u) annotation (Line(points={{-9,0},{14,0},{14,-4},{38,-4}}, color={0,0,127}));
      connect(setpoint.y, residual.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,94},{20,94},{20,-9},{38,-9}}, color={0,0,127}));
      connect(load.y, residual.d) annotation (Line(points={{-109,-40},{26,-40},{26,-14},{38,-14}}, color={0,0,127}));
      connect(fast.y, returnOvershoot.u) annotation (Line(points={{-9,0},{14,0},{14,-34},{38,-34}}, color={0,0,127}));
      connect(setpoint.y, returnOvershoot.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,94},{20,94},{20,-39},{38,-39}}, color={0,0,127}));
      connect(load.y, returnOvershoot.d) annotation (Line(points={{-109,-40},{26,-40},{26,-44},{38,-44}}, color={0,0,127}));
      connect(fast.y, metrics.u) annotation (Line(points={{-9,0},{14,0},{14,-68},{36,-68}}, color={0,0,127}));
      connect(setpoint.y, metrics.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,94},{20,94},{20,-80},{36,-80}}, color={0,0,127}));
      connect(load.y, metrics.d) annotation (Line(points={{-109,-40},{26,-40},{26,-92},{36,-92}}, color={0,0,127}));
      when time >= 25 then
        assert(noEvent(overshoot.y == Property.Satisfied and abs(overshoot.value - 16.303) < 0.1), "overshoot: exp(-pi*D/sqrt(1 - D^2)) = 16.3 % with D = 0.5, satisfied");
        assert(noEvent(peak.y == Property.Undefined and recovery.y == Property.Undefined), "peak, recovery: not applicable before the load step");
      end when;
      when time >= 100 then
        assert(noEvent(recovery.y == Property.Violated), "recovery: outside of the band 40 s after the load step");
        assert(noEvent(peak.y == Property.Undecided and residual.y == Property.Undecided), "peak, residual: undecided while the window is open");
      end when;
      when time >= 214 then
        // the closed form of the deviation, see the documentation
        assert(noEvent(abs(metrics.peakDeviation - 1.11637) < 0.005), "metrics: the peak deviation is not 1.116");
        assert(noEvent(abs(metrics.recoveryTime - 150.776) < 0.2), "metrics: the recovery time is not 150.8 s");
        assert(noEvent(abs(metrics.residualDeviation - 0.02787) < 0.001), "metrics: the residual deviation is not 0.0279");
        assert(noEvent(abs(metrics.returnOvershoot) < 0.001), "metrics: the response passes the setpoint");
        assert(noEvent(peak.y == Property.Satisfied and abs(peak.margin - 0.08363) < 0.005), "peak: satisfied with a margin of 0.084");
        assert(noEvent(recovery.y == Property.Violated and abs(recovery.margin + 110.776) < 0.2), "recovery: violated by 110.8 s");
        assert(noEvent(residual.y == Property.Satisfied and abs(residual.margin - 0.02213) < 0.001), "residual: satisfied with a margin of 0.022");
        assert(noEvent(returnOvershoot.y == Property.Satisfied and abs(returnOvershoot.margin - 0.1) < 0.001), "returnOvershoot: satisfied with the whole bound as margin");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-210,-110},{100,110}})),
        experiment(StopTime=215, Interval=0.05, Tolerance=1e-06), Documentation(info="<html>
<p>
Why a requirement on the setpoint response is not enough. The plant has a slow time constant of 50 s and a fast one of 1 s. The PI
controller has an integral time of 50 s, so its zero cancels the slow pole. The setpoint then sees only a second-order loop,
<code>1/(s&sup2; + s + 1)</code>: the overshoot is 16.3 % and the response has settled after 10 s.
</p>
<p>
A load at the input of the plant still excites the slow pole. For a unit step the deviation from the setpoint is, with a = 0.02 1/s
and w = &radic;0.75 rad/s,
</p>
<blockquote><p>
<code>e(t) = (exp(-a t) - exp(-t/2) (cos(w t) + (0.5 - a)/w sin(w t))) / (a&sup2; - a + 1)</code>.
</p></blockquote>
<p>
It peaks at 1.116 after 3.5 s and then decays with the 50 s of the plant: the response is back within 0.05 of the setpoint only after
151 s. The requirement of 40 s is violated, already at 70 s, while the requirement on the overshoot is satisfied.
</p>
<p>
The window of 180 s is longer than the recovery. With a shorter one the recovery time would be known only as a lower limit. The
simulation stops with an error if a metric, a verdict or a margin differs from the closed form.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end LoadStep;

    model LoadConnected "A load is connected to a drive with a speed controller: the disturbance is an event"
      extends Modelica.Icons.Example;
      import Requirements.Types.DisturbanceMetric;
      import Requirements.Types.Property;
      constant Real D = 0.6 "Damping ratio of the loop";
      constant Real w = 2 "Natural frequency of the loop [rad/s]";
      constant Real peakExact = 2/w*exp(-D*Modelica.Math.acos(D)/sqrt(1 - D^2)) "Peak deviation after a load of 2";
      constant Real returnExact = peakExact*exp(-Modelica.Constants.pi*D/sqrt(1 - D^2)) "The second extremum, on the other side of the setpoint";
      Modelica.Blocks.Sources.Constant setpoint(k=1) "The speed setpoint"
        annotation (Placement(transformation(extent={{-200,-10},{-180,10}})));
      Modelica.Blocks.Math.Feedback error "Setpoint minus speed"
        annotation (Placement(transformation(extent={{-160,-10},{-140,10}})));
      Modelica.Blocks.Continuous.PI controller(k=1.4, T=0.35, initType=Modelica.Blocks.Types.Init.InitialState, x_start=1/1.4) "The speed controller"
        annotation (Placement(transformation(extent={{-130,-10},{-110,10}})));
      Modelica.Blocks.Sources.BooleanStep connected(startTime=1) "The load is connected at 1 s"
        annotation (Placement(transformation(extent={{-160,-50},{-140,-30}})));
      Modelica.Blocks.Math.BooleanToReal load(realTrue=2) "The load torque"
        annotation (Placement(transformation(extent={{-130,-50},{-110,-30}})));
      Modelica.Blocks.Math.Add torque(k2=-1) "Motor torque minus load torque"
        annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));
      Modelica.Blocks.Continuous.FirstOrder drive(k=1, T=1, initType=Modelica.Blocks.Types.Init.InitialState, y_start=1) "The drive; its output is the speed"
        annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dip(useEvent=true, metric=DisturbanceMetric.PeakDeviation, bound=0.6, T_window=8, band=0.05)
        "The speed shall not dip by more than 0.6: 0.499, satisfied"
        annotation (Placement(transformation(extent={{40,40},{80,60}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck recovery(useEvent=true, metric=DisturbanceMetric.RecoveryTime, bound=2, T_window=8, band=0.05)
        "The speed shall be back within 0.05 of the setpoint after 2 s: 1.75 s, satisfied"
        annotation (Placement(transformation(extent={{40,10},{80,30}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck returnOvershoot(useEvent=true, metric=DisturbanceMetric.ReturnOvershoot, bound=0.04, T_window=8, band=0.05)
        "The speed shall not pass the setpoint by more than 0.04 on its return: 0.047, violated"
        annotation (Placement(transformation(extent={{40,-20},{80,0}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponse metrics(useEvent=true, T_window=8, band=0.05) "The running metrics"
        annotation (Placement(transformation(extent={{40,-80},{80,-40}})));
    equation
      connect(setpoint.y, error.u1) annotation (Line(points={{-179,0},{-158,0}}, color={0,0,127}));
      connect(error.y, controller.u) annotation (Line(points={{-141,0},{-132,0}}, color={0,0,127}));
      connect(controller.y, torque.u1) annotation (Line(points={{-109,0},{-104,0},{-104,6},{-92,6}}, color={0,0,127}));
      connect(connected.y, load.u) annotation (Line(points={{-139,-40},{-132,-40}}, color={255,0,255}));
      connect(load.y, torque.u2) annotation (Line(points={{-109,-40},{-100,-40},{-100,-6},{-92,-6}}, color={0,0,127}));
      connect(torque.y, drive.u) annotation (Line(points={{-69,0},{-62,0}}, color={0,0,127}));
      connect(drive.y, error.u2) annotation (Line(points={{-39,0},{-20,0},{-20,-20},{-150,-20},{-150,-8}}, color={0,0,127}));
      connect(drive.y, dip.u) annotation (Line(points={{-39,0},{14,0},{14,56},{38,56}}, color={0,0,127}));
      connect(setpoint.y, dip.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,70},{20,70},{20,51},{38,51}}, color={0,0,127}));
      connect(connected.y, dip.event) annotation (Line(points={{-139,-40},{-136,-40},{-136,-90},{26,-90},{26,41},{38,41}}, color={255,0,255}));
      connect(drive.y, recovery.u) annotation (Line(points={{-39,0},{14,0},{14,26},{38,26}}, color={0,0,127}));
      connect(setpoint.y, recovery.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,70},{20,70},{20,21},{38,21}}, color={0,0,127}));
      connect(connected.y, recovery.event) annotation (Line(points={{-139,-40},{-136,-40},{-136,-90},{26,-90},{26,11},{38,11}}, color={255,0,255}));
      connect(drive.y, returnOvershoot.u) annotation (Line(points={{-39,0},{14,0},{14,-4},{38,-4}}, color={0,0,127}));
      connect(setpoint.y, returnOvershoot.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,70},{20,70},{20,-9},{38,-9}}, color={0,0,127}));
      connect(connected.y, returnOvershoot.event) annotation (Line(points={{-139,-40},{-136,-40},{-136,-90},{26,-90},{26,-19},{38,-19}}, color={255,0,255}));
      connect(drive.y, metrics.u) annotation (Line(points={{-39,0},{14,0},{14,-48},{36,-48}}, color={0,0,127}));
      connect(setpoint.y, metrics.yRef) annotation (Line(points={{-179,0},{-170,0},{-170,70},{20,70},{20,-60},{36,-60}}, color={0,0,127}));
      connect(connected.y, metrics.event) annotation (Line(points={{-139,-40},{-136,-40},{-136,-90},{26,-90},{26,-80},{36,-80}}, color={255,0,255}));
      when time >= 9.5 then
        assert(noEvent(abs(metrics.peakDeviation - peakExact) < 0.002), "metrics: the peak deviation differs from the closed form");
        assert(noEvent(abs(metrics.returnOvershoot - returnExact) < 0.001), "metrics: the return overshoot differs from the closed form");
        assert(noEvent(abs(metrics.recoveryTime - 1.7544) < 0.005), "metrics: the recovery time is not 1.754 s");
        assert(noEvent(metrics.nEvents == 1 and not metrics.outsideAtStart), "metrics: one event, from rest");
        assert(noEvent(dip.y == Property.Satisfied and abs(dip.margin - (0.6 - peakExact)) < 0.002), "dip: satisfied with a margin of 0.101");
        assert(noEvent(recovery.y == Property.Satisfied and abs(recovery.margin - 0.2456) < 0.005), "recovery: satisfied with a margin of 0.25 s");
        assert(noEvent(returnOvershoot.y == Property.Violated and abs(returnOvershoot.margin - (0.04 - returnExact)) < 0.001), "returnOvershoot: violated by 0.007");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-210,-110},{100,110}})),
        experiment(StopTime=10, Interval=0.005, Tolerance=1e-06), Documentation(info="<html>
<p>
A drive runs at its speed setpoint when a load is connected. The disturbance is the switching, a Boolean, and not a signal whose step
the block could see; <code>useEvent = true</code> takes its rising edge.
</p>
<p>
The speed loop has the natural frequency w = 2 rad/s and the damping ratio D = 0.6. After a load of 2 the speed deviates from its
setpoint by <code>-2/(w &radic;(1 - D&sup2;)) exp(-D w t) sin(w &radic;(1 - D&sup2;) t)</code>. The dip is
<code>2/w exp(-D acos(D)/&radic;(1 - D&sup2;))</code> = 0.499. The speed is back within 0.05 of the setpoint after 1.754 s and
passes it by 0.047, which violates the bound of 0.04. The simulation stops with an error if a metric, a verdict or a margin differs from
these values.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end LoadConnected;
    annotation (Documentation(info="<html>
<p>
The blocks of <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection\">ControlResponse.DisturbanceRejection</a> on two
control loops with known closed forms:
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection.LoadStep\">LoadStep</a>: a loop with a good setpoint response that needs 151 s to recover from a load,</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.DisturbanceRejection.LoadConnected\">LoadConnected</a>: a disturbance given by a Boolean event.</li>
</ul>
<p>
Both stop with an error if a metric, a verdict or a margin differs from its expected value, so they also serve as regression tests.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end DisturbanceRejection;

  package ReferenceTracking "Library of examples asserting the reference-tracking blocks on a ramp, a servo, a milling table, a drone and a robot"
    extends Modelica.Icons.ExamplesPackage;

    model RampLoop "A temperature loop follows a setpoint ramp with a constant lag"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.TrackingMetric;
      constant Real T = 10 "Time constant of the closed loop [s]";
      constant Real D = 120 "Duration of the ramp [s]";
      constant Real rmsExact = 0.5*T*sqrt(1 - 2*T/D*(1 - exp(-D/T)) + T/(2*D)*(1 - exp(-2*D/T))) "Root mean square of 0.5*T*(1 - exp(-t/T)) over the ramp";
      Modelica.Blocks.Sources.Ramp setpoint(height=60, duration=D, offset=20, startTime=10) "The setpoint rises at 0.5 K/s"
        annotation (Placement(transformation(extent={{-200,-10},{-180,10}})));
      Modelica.Blocks.Math.Feedback error "Setpoint minus temperature"
        annotation (Placement(transformation(extent={{-160,-10},{-140,10}})));
      Modelica.Blocks.Math.Gain controller(k=1/T) "Proportional controller"
        annotation (Placement(transformation(extent={{-120,-10},{-100,10}})));
      Modelica.Blocks.Continuous.Integrator furnace(initType=Modelica.Blocks.Types.Init.InitialState, y_start=20) "The furnace; its output is the temperature"
        annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck following(metric=TrackingMetric.TrackingError, bound=6, speedMin=0.1, samplePeriod=0.01)
        "The temperature shall be within 6 K of the setpoint during the ramp: 5 K, satisfied"
        annotation (Placement(transformation(extent={{40,70},{80,90}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck lag(metric=TrackingMetric.TimeLag, bound=8, speedMin=0.1, samplePeriod=0.01)
        "It shall be at most 8 s late: 10 s, violated"
        annotation (Placement(transformation(extent={{40,40},{80,60}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck overshoot(metric=TrackingMetric.EndOvershoot, bound=1, T_end=30, speedMin=0.1, samplePeriod=0.01)
        "It shall not pass the end of the ramp by more than 1 K: it does not pass it, satisfied"
        annotation (Placement(transformation(extent={{40,10},{80,30}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck settling(metric=TrackingMetric.EndSettlingTime, bound=20, T_end=30, band=1, speedMin=0.1, samplePeriod=0.01)
        "It shall be within 1 K of the end of the ramp after 20 s: 16.1 s, satisfied"
        annotation (Placement(transformation(extent={{40,-20},{80,0}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponse metrics(T_end=30, band=1, speedMin=0.1, samplePeriod=0.01) "The running metrics"
        annotation (Placement(transformation(extent={{40,-80},{80,-40}})));
    equation
      connect(setpoint.y, error.u1) annotation (Line(points={{-179,0},{-158,0}}, color={0,0,127}));
      connect(error.y, controller.u) annotation (Line(points={{-141,0},{-122,0}}, color={0,0,127}));
      connect(controller.y, furnace.u) annotation (Line(points={{-99,0},{-82,0}}, color={0,0,127}));
      connect(furnace.y, error.u2) annotation (Line(points={{-59,0},{-40,0},{-40,-30},{-150,-30},{-150,-8}}, color={0,0,127}));
      connect(furnace.y, following.u[1]) annotation (Line(points={{-59,0},{0,0},{0,86},{38,86}}, color={0,0,127}));
      connect(setpoint.y, following.r[1]) annotation (Line(points={{-179,0},{-170,0},{-170,98},{20,98},{20,81},{38,81}}, color={0,0,127}));
      connect(furnace.y, lag.u[1]) annotation (Line(points={{-59,0},{0,0},{0,56},{38,56}}, color={0,0,127}));
      connect(setpoint.y, lag.r[1]) annotation (Line(points={{-179,0},{-170,0},{-170,98},{20,98},{20,51},{38,51}}, color={0,0,127}));
      connect(furnace.y, overshoot.u[1]) annotation (Line(points={{-59,0},{0,0},{0,26},{38,26}}, color={0,0,127}));
      connect(setpoint.y, overshoot.r[1]) annotation (Line(points={{-179,0},{-170,0},{-170,98},{20,98},{20,21},{38,21}}, color={0,0,127}));
      connect(furnace.y, settling.u[1]) annotation (Line(points={{-59,0},{0,0},{0,-4},{38,-4}}, color={0,0,127}));
      connect(setpoint.y, settling.r[1]) annotation (Line(points={{-179,0},{-170,0},{-170,98},{20,98},{20,-9},{38,-9}}, color={0,0,127}));
      connect(furnace.y, metrics.u[1]) annotation (Line(points={{-59,0},{0,0},{0,-48},{36,-48}}, color={0,0,127}));
      connect(setpoint.y, metrics.r[1]) annotation (Line(points={{-179,0},{-170,0},{-170,98},{20,98},{20,-58},{36,-58}}, color={0,0,127}));
      when time >= 50 then
        assert(noEvent(following.y == Property.Undecided and overshoot.y == Property.Undefined), "following: undecided during the ramp; overshoot: not applicable before its end");
        assert(noEvent(lag.y == Property.Violated), "lag: violated as soon as the lag passes 8 s");
      end when;
      when time >= 165 then
        // the closed forms, see the documentation
        assert(noEvent(abs(metrics.trackingError - 5) < 0.01), "metrics: the tracking error is not 5 K");
        assert(noEvent(abs(metrics.rmsTrackingError - rmsExact) < 0.01), "metrics: the root mean square error differs from the closed form");
        assert(noEvent(abs(metrics.timeLag - T) < 0.03), "metrics: the time lag is not the time constant");
        assert(noEvent(abs(metrics.endOvershoot) < 0.001), "metrics: the temperature passes the end of the ramp");
        assert(noEvent(abs(metrics.endSettlingTime - T*log(5)) < 0.05), "metrics: the settling time at the end is not 16.1 s");
        assert(noEvent(following.y == Property.Satisfied and abs(following.margin - 1) < 0.01), "following: satisfied with a margin of 1 K");
        assert(noEvent(lag.y == Property.Violated and abs(lag.margin + 2) < 0.03), "lag: violated by 2 s");
        assert(noEvent(overshoot.y == Property.Satisfied and abs(overshoot.margin - 1) < 0.001), "overshoot: satisfied with the whole bound as margin");
        assert(noEvent(settling.y == Property.Satisfied and abs(settling.margin - 3.906) < 0.05), "settling: satisfied with a margin of 3.9 s");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-210,-110},{100,110}})),
        experiment(StopTime=170, Interval=0.05, Tolerance=1e-06), Documentation(info="<html>
<p>
A proportional controller on an integrating furnace gives a first-order loop with the time constant T = 10 s. On a ramp of 0.5 K/s the
temperature is <code>0.5 T (1 - exp(-t/T))</code> below the setpoint: 5 K, which is a lag of T. After the end of the ramp the rest decays
without overshoot and is below 1 K after <code>T log(5)</code> = 16.1 s.
</p>
<p>
The movement of the setpoint is found from its speed: it moves while it changes by at least 0.1 K/s. The requirement on the lag is
violated, the three others are satisfied. The simulation stops with an error if a metric, a verdict or a margin differs from the closed
form.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end RampLoop;

    model ServoSpeed "The speed of one axis of the robot r3 against its reference"
      extends Modelica.Mechanics.MultiBody.Examples.Systems.RobotR3.OneAxis;
      import Requirements.Types.Property;
      import Requirements.Types.TrackingMetric;
      Modelica.Blocks.Sources.RealExpression speed(y=load.w) "The speed of the axis"
        annotation (Placement(transformation(extent={{100,60},{130,80}})));
      Modelica.Blocks.Sources.RealExpression speedRef(y=pathPlanning.path.qd[1]) "The reference speed of the axis"
        annotation (Placement(transformation(extent={{100,40},{130,60}})));
      Modelica.Blocks.Sources.BooleanExpression moving(y=pathPlanning.path.moving[1]) "= true from the start to the end of the movement"
        annotation (Placement(transformation(extent={{100,20},{130,40}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck following(metric=TrackingMetric.TrackingError, bound=0.1, useMoving=true)
        "The speed shall be within 0.1 rad/s of its reference during the whole movement: 0.089, satisfied"
        annotation (Placement(transformation(extent={{180,50},{220,70}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck overshoot(metric=TrackingMetric.EndOvershoot, bound=0.05, speedMin=1, T_end=0.3)
        "After each ramp the speed shall not pass its new value by more than 0.05 rad/s: 0.08, violated"
        annotation (Placement(transformation(extent={{180,10},{220,30}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponse metrics(useMoving=true, T_end=0.3, band=0.1) "The running metrics of the whole movement"
        annotation (Placement(transformation(extent={{180,-50},{220,-10}})));
    equation
      connect(speed.y, following.u[1]) annotation (Line(points={{131.5,70},{150,70},{150,66},{178,66}}, color={0,0,127}));
      connect(speedRef.y, following.r[1]) annotation (Line(points={{131.5,50},{156,50},{156,61},{178,61}}, color={0,0,127}));
      connect(moving.y, following.moving) annotation (Line(points={{131.5,30},{162,30},{162,56},{178,56}}, color={255,0,255}));
      connect(speed.y, overshoot.u[1]) annotation (Line(points={{131.5,70},{150,70},{150,26},{178,26}}, color={0,0,127}));
      connect(speedRef.y, overshoot.r[1]) annotation (Line(points={{131.5,50},{156,50},{156,21},{178,21}}, color={0,0,127}));
      connect(speed.y, metrics.u[1]) annotation (Line(points={{131.5,70},{150,70},{150,-18},{176,-18}}, color={0,0,127}));
      connect(speedRef.y, metrics.r[1]) annotation (Line(points={{131.5,50},{156,50},{156,-28},{176,-28}}, color={0,0,127}));
      connect(moving.y, metrics.moving) annotation (Line(points={{131.5,30},{162,30},{162,-38},{176,-38}}, color={255,0,255}));
      when time >= 1.35 then
        // expected values from a simulation: the axis has no closed form
        assert(noEvent(abs(metrics.trackingError - 0.0891) < 0.001 and abs(metrics.rmsTrackingError - 0.0200) < 0.0005), "metrics: the tracking errors changed");
        assert(noEvent(metrics.nMovements == 1 and overshoot.response.nMovements == 2), "one movement of the axis, two ramps of its speed");
        assert(noEvent(following.y == Property.Satisfied), "following: satisfied");
        assert(noEvent(overshoot.y == Property.Violated and abs(overshoot.value - 0.0801) < 0.001), "overshoot: violated by 0.03 rad/s");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{240,100}})),
        experiment(StopTime=1.4, Interval=0.001, Tolerance=1e-06), Documentation(info="<html>
<p>
The model <a href=\"modelica://Modelica.Mechanics.MultiBody.Examples.Systems.RobotR3.OneAxis\">OneAxis</a> of the Modelica Standard Library,
extended by requirements on the speed of the axis. A servo needs no block of its own: the speed is u and its reference is r.
</p>
<p>
The reference speed rises to 3 rad/s in 0.3 s, stays there for 0.4 s and falls to 0 in 0.3 s. There are two ways to say when the
reference moves, and they answer different questions:
</p>
<ul>
<li> <b>following</b> takes the Boolean of the path planning, which is true during the whole movement of the axis. The speed must
     stay close to its reference all the time.</li>
<li> <b>overshoot</b> finds the phases in which the <i>reference speed</i> changes, by at least 1 rad/s&sup2;. These are the two ramps,
     and the end point of each is the speed it ends at.</li>
</ul>
<p>
The speed stays within 0.089 rad/s of its reference but passes the end of a ramp by 0.080 rad/s, which violates the second requirement. The
axis has no closed form; the expected values come from a simulation, and the run stops with an error if they change.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end ServoSpeed;

    model MillingTable "Two axes with a lag follow a corner, a slanted line and a circle: path error and feed rate"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.TrackingMetric;
      constant Real v = 0.1 "Feed rate [m/s]";
      constant Real T = 0.02 "Lag of an axis [s]";
      constant Real dT = 0.01 "Additional lag of the second axis on the slanted line [s]";
      constant Real R = 0.05 "Radius of the circle [m]";
      Modelica.Blocks.Sources.CombiTimeTable corner(table=[0, 0, 0; 0.5, 0, 0; 1.5, v, 0; 2.5, v, v; 4, v, v]) "Along x, then along y: a corner of 90 degrees"
        annotation (Placement(transformation(extent={{-200,50},{-180,70}})));
      Modelica.Blocks.Sources.CombiTimeTable line(table=[0, 0, 0; 0.5, 0, 0; 2.5, 2*v/sqrt(2), 2*v/sqrt(2); 4, 2*v/sqrt(2), 2*v/sqrt(2)]) "A line at 45 degrees"
        annotation (Placement(transformation(extent={{-200,-10},{-180,10}})));
      Modelica.Blocks.Sources.Cosine circle[2](each amplitude=R, each f=v/R/(2*Modelica.Constants.pi), phase={0, -Modelica.Constants.pi/2}) "A circle"
        annotation (Placement(transformation(extent={{-200,-70},{-180,-50}})));
      Modelica.Blocks.Sources.BooleanTable milling(table={0.5, 3.5}) "= true while the tool mills the circle"
        annotation (Placement(transformation(extent={{-200,-100},{-180,-80}})));
      Modelica.Blocks.Continuous.FirstOrder axesCorner[2](each T=T, each initType=Modelica.Blocks.Types.Init.InitialState) "The position loops of the two axes"
        annotation (Placement(transformation(extent={{-140,50},{-120,70}})));
      Modelica.Blocks.Continuous.FirstOrder axesLine[2](T={T, T + dT}, each initType=Modelica.Blocks.Types.Init.InitialState) "The same, the second axis slower"
        annotation (Placement(transformation(extent={{-140,-10},{-120,10}})));
      Modelica.Blocks.Continuous.FirstOrder axesCircle[2](each T=T, each initType=Modelica.Blocks.Types.Init.InitialState, y_start={R, 0}) "The same as for the corner"
        annotation (Placement(transformation(extent={{-140,-70},{-120,-50}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck cornerPath(n=2, metric=TrackingMetric.PathError, bound=5e-4, speedMin=0.01, lookBack=0.1, lookAhead=0.02, scale=1e-4)
        "The tool shall be within 0.5 mm of the corner: it cuts it by 0.74 mm, violated"
        annotation (Placement(transformation(extent={{0,70},{40,90}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck cornerError(n=2, metric=TrackingMetric.TrackingError, bound=3e-3, speedMin=0.01, scale=1e-4)
        "It shall be within 3 mm of the reference at every instant: 2 mm, satisfied"
        annotation (Placement(transformation(extent={{0,40},{40,60}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck linePath(n=2, metric=TrackingMetric.PathError, bound=6e-4, speedMin=0.01, lookBack=0.1, lookAhead=0.02, scale=1e-4)
        "The tool shall be within 0.6 mm of the line: 0.5 mm, satisfied"
        annotation (Placement(transformation(extent={{0,-10},{40,10}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck circlePath(n=2, metric=TrackingMetric.PathError, bound=5e-5, useMoving=true, lookBack=0.1, lookAhead=0.02, scale=1e-4)
        "The tool shall be within 0.05 mm of the circle: 0.04 mm, satisfied"
        annotation (Placement(transformation(extent={{0,-50},{40,-30}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck circleFeed(n=2, metric=TrackingMetric.SpeedError, bound=1e-3, useMoving=true, scale=1e-3)
        "The feed rate shall be within 1 mm/s of 100 mm/s: 0.08 mm/s, satisfied"
        annotation (Placement(transformation(extent={{0,-90},{40,-70}})));
    equation
      connect(corner.y, axesCorner.u) annotation (Line(points={{-179,60},{-142,60}}, color={0,0,127}));
      connect(line.y, axesLine.u) annotation (Line(points={{-179,0},{-142,0}}, color={0,0,127}));
      connect(circle.y, axesCircle.u) annotation (Line(points={{-179,-60},{-142,-60}}, color={0,0,127}));
      connect(axesCorner.y, cornerPath.u) annotation (Line(points={{-119,60},{-60,60},{-60,86},{-2,86}}, color={0,0,127}));
      connect(corner.y, cornerPath.r) annotation (Line(points={{-179,60},{-160,60},{-160,81},{-2,81}}, color={0,0,127}));
      connect(axesCorner.y, cornerError.u) annotation (Line(points={{-119,60},{-60,60},{-60,56},{-2,56}}, color={0,0,127}));
      connect(corner.y, cornerError.r) annotation (Line(points={{-179,60},{-160,60},{-160,40},{-50,40},{-50,51},{-2,51}}, color={0,0,127}));
      connect(axesLine.y, linePath.u) annotation (Line(points={{-119,0},{-60,0},{-60,6},{-2,6}}, color={0,0,127}));
      connect(line.y, linePath.r) annotation (Line(points={{-179,0},{-160,0},{-160,-20},{-50,-20},{-50,1},{-2,1}}, color={0,0,127}));
      connect(axesCircle.y, circlePath.u) annotation (Line(points={{-119,-60},{-60,-60},{-60,-34},{-2,-34}}, color={0,0,127}));
      connect(circle.y, circlePath.r) annotation (Line(points={{-179,-60},{-160,-60},{-160,-39},{-2,-39}}, color={0,0,127}));
      connect(milling.y, circlePath.moving) annotation (Line(points={{-179,-90},{-40,-90},{-40,-44},{-2,-44}}, color={255,0,255}));
      connect(axesCircle.y, circleFeed.u) annotation (Line(points={{-119,-60},{-60,-60},{-60,-74},{-2,-74}}, color={0,0,127}));
      connect(circle.y, circleFeed.r) annotation (Line(points={{-179,-60},{-160,-60},{-160,-79},{-2,-79}}, color={0,0,127}));
      connect(milling.y, circleFeed.moving) annotation (Line(points={{-179,-90},{-40,-90},{-40,-84},{-2,-84}}, color={255,0,255}));
      when time >= 3.8 then
        // the closed forms, see the documentation
        assert(noEvent(abs(cornerPath.value - v*T*exp(-1)) < 2.5e-5), "cornerPath: the largest path error is not v*T/e");
        assert(noEvent(abs(cornerError.value - v*T) < 1e-5), "cornerError: the largest tracking error is not v*T");
        assert(noEvent(abs(linePath.value - v*dT/2) < 1e-6), "linePath: the path error is not v*dT/2");
        assert(noEvent(abs(circlePath.value - R*(1 - 1/sqrt(1 + (v*T/R)^2))) < 2e-6), "circlePath: the path error is not R*(1 - 1/sqrt(1 + (w*T)^2))");
        assert(noEvent(abs(circleFeed.value - v*(1 - 1/sqrt(1 + (v*T/R)^2))) < 2e-6), "circleFeed: the feed rate error is not v*(1 - 1/sqrt(1 + (w*T)^2))");
        assert(noEvent(cornerPath.y == Property.Violated and cornerPath.margin < 0), "cornerPath: the corner is cut by more than 0.5 mm, violated");
        assert(noEvent(cornerError.y == Property.Satisfied and linePath.y == Property.Satisfied and circlePath.y == Property.Satisfied and circleFeed.y == Property.Satisfied), "the four others: satisfied");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-210,-110},{60,110}})),
        experiment(StopTime=4, Interval=0.002, Tolerance=1e-08), Documentation(info="<html>
<p>
The position loops of the two axes of a milling table, each a first-order lag of T = 20 ms, at the feed rate v = 100 mm/s. Three contours
with known closed forms:
</p>
<ul>
<li> A corner of 90 degrees is cut by at most <code>v T/e</code> = 0.74 mm. The tool is 2 mm behind its reference all the time, but
     on a straight piece that does not show in the workpiece.</li>
<li> On a line at 45 degrees equal lags would give no path error. Here the second axis is 10 ms slower: <code>v dT/2</code> = 0.5 mm.</li>
<li> On a circle of 50 mm the tool moves on a smaller circle, by <code>R (1 - 1/&radic;(1 + (v T/R)&sup2;))</code> = 0.04 mm, and its feed
     rate is lower by the same ratio.</li>
</ul>
<p>
The path error says what the workpiece looks like, the tracking error what the axes do. The path is searched 0.1 s back, five times the
lag, and 0.02 s ahead. The simulation stops with an error if a metric or a verdict differs from the closed form.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end MillingTable;

    model DroneGust "A drone on a helix is hit by a gust: limits for the horizontal and the vertical error, and the recovery"
      extends Modelica.Icons.Example;
      import Requirements.Types.DisturbanceMetric;
      import Requirements.Types.Property;
      import Requirements.Types.TrackingMetric;
      constant Real w = 2 "Natural frequency of the position control [rad/s]";
      constant Real D = 0.7 "Damping ratio of the position control";
      constant Real R = 5 "Radius of the helix [m]";
      constant Real W = 0.4 "Angular speed on the helix [rad/s]";
      constant Real climb = 0.5 "Climb rate [m/s]";
      constant Real a[3] = {1, 0, 0.4} "Acceleration of the drone by the gust [m/s2]";
      constant Real peakPerUnit = (1 + exp(-Modelica.Constants.pi*D/sqrt(1 - D^2)))/w^2 "Largest deviation for a gust of 1 m/s2 [m]";
      constant Real T_brake = 19 "The reference slows down from this time [s]";
      constant Real T_stop = 21 "The reference stands still from this time [s]";
      Real v = if time < T_brake then 1 elseif time < T_stop then (T_stop - time)/(T_stop - T_brake) else 0 "Speed along the helix, relative to that of the flight";
      Real dv = if time < T_brake then 0 elseif time < T_stop then -1/(T_stop - T_brake) else 0 "Its derivative";
      Real theta(start=0, fixed=true) "Flight time along the helix [s]; equal to the time until the reference slows down";
      Modelica.Blocks.Interfaces.RealOutput r[3] = {R*cos(W*theta), R*sin(W*theta), climb*theta} "The reference: a helix"
        annotation (Placement(transformation(extent={{-140,50},{-120,70}})));
      Modelica.Blocks.Interfaces.RealOutput p[3](start={R, 0, 0}, each fixed=true) "The position of the drone, a point mass"
        annotation (Placement(transformation(extent={{-140,-10},{-120,10}})));
      Real s[3](start={0, R*W, climb}, each fixed=true) "Its velocity";
      Modelica.Blocks.Sources.BooleanStep gust(startTime=10) "The gust starts at 10 s and stays"
        annotation (Placement(transformation(extent={{-160,-70},{-140,-50}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck horizontal(n=2, metric=TrackingMetric.TrackingError, bound=0.3, speedMin=0.1)
        "The horizontal error shall be at most 0.3 m: 0.26 m, satisfied"
        annotation (Placement(transformation(extent={{0,70},{40,90}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck vertical(metric=TrackingMetric.TrackingError, bound=0.1, speedMin=0.1)
        "The vertical error shall be at most 0.1 m: 0.105 m, violated"
        annotation (Placement(transformation(extent={{0,40},{40,60}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck path(n=3, metric=TrackingMetric.PathError, bound=0.3, speedMin=0.1, lookBack=0.5, lookAhead=0.5)
        "The drone shall be within 0.3 m of the helix, whatever the timing: satisfied"
        annotation (Placement(transformation(extent={{0,10},{40,30}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck peak(useEvent=true, metric=DisturbanceMetric.PeakDeviation, bound=0.3, T_window=8, band=0.27)
        "The deviation in the direction x after the gust shall be at most 0.3 m: 0.26 m, satisfied"
        annotation (Placement(transformation(extent={{0,-50},{40,-30}})));
      Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck residual(useEvent=true, metric=DisturbanceMetric.ResidualDeviation, bound=0.2, T_window=8, band=0.27)
        "The deviation in the direction x 8 s after the gust shall be at most 0.2 m: 0.25 m, violated"
        annotation (Placement(transformation(extent={{0,-80},{40,-60}})));
    equation
      der(theta) = v;
      der(p) = s;
      // position control with the velocity and the acceleration of the reference fed forward
      der(s) = v^2*{-R*W^2*cos(W*theta), -R*W^2*sin(W*theta), 0} + dv*{-R*W*sin(W*theta), R*W*cos(W*theta), climb} + w^2*(r - p)
        + 2*D*w*(v*{-R*W*sin(W*theta), R*W*cos(W*theta), climb} - s) + (if gust.y then a else zeros(3));
      connect(p[1:2], horizontal.u) annotation (Line(points={{-130,0},{-40,0},{-40,86},{-2,86}}, color={0,0,127}));
      connect(r[1:2], horizontal.r) annotation (Line(points={{-130,60},{-60,60},{-60,81},{-2,81}}, color={0,0,127}));
      connect(p[3], vertical.u[1]) annotation (Line(points={{-130,0},{-40,0},{-40,56},{-2,56}}, color={0,0,127}));
      connect(r[3], vertical.r[1]) annotation (Line(points={{-130,60},{-60,60},{-60,51},{-2,51}}, color={0,0,127}));
      connect(p, path.u) annotation (Line(points={{-130,0},{-40,0},{-40,26},{-2,26}}, color={0,0,127}));
      connect(r, path.r) annotation (Line(points={{-130,60},{-60,60},{-60,21},{-2,21}}, color={0,0,127}));
      connect(p[1], peak.u) annotation (Line(points={{-130,0},{-40,0},{-40,-34},{-2,-34}}, color={0,0,127}));
      connect(r[1], peak.yRef) annotation (Line(points={{-130,60},{-60,60},{-60,-39},{-2,-39}}, color={0,0,127}));
      connect(gust.y, peak.event) annotation (Line(points={{-139,-60},{-80,-60},{-80,-49},{-2,-49}}, color={255,0,255}));
      connect(p[1], residual.u) annotation (Line(points={{-130,0},{-40,0},{-40,-64},{-2,-64}}, color={0,0,127}));
      connect(r[1], residual.yRef) annotation (Line(points={{-130,60},{-60,60},{-60,-69},{-2,-69}}, color={0,0,127}));
      connect(gust.y, residual.event) annotation (Line(points={{-139,-60},{-80,-60},{-80,-79},{-2,-79}}, color={255,0,255}));
      when time >= 9 then
        assert(noEvent(horizontal.value < 1e-3 and vertical.value < 1e-3 and path.value < 1e-3), "the drone is not on its reference before the gust");
        assert(noEvent(peak.y == Property.Undefined), "peak: not applicable before the gust");
      end when;
      when time >= 18.5 then
        // the closed forms, see the documentation
        assert(noEvent(abs(horizontal.value - peakPerUnit*a[1]) < 1e-3), "horizontal: the largest error differs from the closed form");
        assert(noEvent(abs(vertical.value - peakPerUnit*a[3]) < 1e-3), "vertical: the largest error differs from the closed form");
        assert(noEvent(path.value < sqrt(horizontal.value^2 + vertical.value^2)), "path: the distance to the path is larger than the tracking error");
        assert(noEvent(abs(residual.value - a[1]/w^2) < 1e-3), "residual: the steady deviation is not a/w^2");
        assert(noEvent(horizontal.y == Property.Undecided and path.y == Property.Undecided), "horizontal, path: undecided as long as the reference moves");
        assert(noEvent(vertical.y == Property.Violated), "vertical: violated although the movement goes on");
        assert(noEvent(peak.y == Property.Satisfied and residual.y == Property.Violated), "peak: satisfied, residual: violated");
      end when;
      when time >= 21.75 then
        // the flight has ended: the verdicts, and the largest errors are still those of the gust
        assert(noEvent(horizontal.y == Property.Satisfied and path.y == Property.Satisfied), "horizontal, path: not satisfied after the end of the flight");
        assert(noEvent(vertical.y == Property.Violated), "vertical: not violated after the end of the flight");
        assert(noEvent(abs(horizontal.value - peakPerUnit*a[1]) < 1e-3 and abs(vertical.value - peakPerUnit*a[3]) < 1e-3), "horizontal, vertical: the end of the flight changed the largest error");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-170,-100},{60,100}})),
        experiment(StopTime=22, Interval=0.005, Tolerance=1e-08), Documentation(info="<html>
<p>
A drone, taken as a point mass with a position controller, flies a helix exactly until a gust accelerates it at 10 s. The gust stays, and
the controller has no integral action, so the drone settles <code>a/w&sup2;</code> beside its reference: 0.25 m horizontally and 0.1 m
vertically. The largest deviation is <code>a/w&sup2; (1 + exp(-&pi; D/&radic;(1 - D&sup2;)))</code>, 5 % more.
</p>
<p>
Limits that differ between the horizontal and the vertical direction need two checks, one with n = 2 on x and y and one with n = 1 on
z. The requirement on the height is violated.
</p>
<p>
The same gust is a disturbance for <a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection\">DisturbanceRejection</a>: the
Boolean is its event. The reference of the deviation moves, which that block allows.
</p>
<p>
The reference slows down from 19 s and stands still from 21 s. With the end of the flight the horizontal limit becomes Satisfied, and 0.5 s
(<code>lookAhead</code>) later the limit for the distance to the path. If a run ends during a movement, a limit that holds is still
Undecided at the end, and a report must call it untested.
</p>
<p>
The simulation stops with an error if a value or a verdict differs from the closed form.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end DroneGust;

    model RobotTool "The tool of the robot r3 in space: position, path and orientation against an ideal robot"
      extends Modelica.Mechanics.MultiBody.Examples.Systems.RobotR3.FullRobot(mechanics(animation=false));
      import Requirements.Types.Property;
      import Requirements.Types.TrackingMetric;
      Modelica.Mechanics.MultiBody.Examples.Systems.RobotR3.Utilities.MechanicalStructure ideal(mLoad=mLoad, rLoad=rLoad, g=g, animation=false)
        "The same arm, driven exactly along the reference angles: its tool is the reference"
        annotation (Placement(transformation(extent={{160,-30},{220,30}})));
      Modelica.Mechanics.Rotational.Sources.Move move[6] "The reference angles, speeds and accelerations"
        annotation (Placement(transformation(extent={{120,-10},{140,10}})));
      Modelica.Blocks.Interfaces.RealOutput tool[3] = mechanics.load.frame_b.r_0 "Position of the load"
        annotation (Placement(transformation(extent={{240,60},{260,80}})));
      Modelica.Blocks.Interfaces.RealOutput toolRef[3] = ideal.load.frame_b.r_0 "Position of the load of the ideal arm"
        annotation (Placement(transformation(extent={{240,30},{260,50}})));
      Modelica.Blocks.Interfaces.RealOutput T[3, 3] = mechanics.load.frame_b.R.T "Orientation of the load"
        annotation (Placement(transformation(extent={{240,-50},{260,-30}})));
      Modelica.Blocks.Interfaces.RealOutput TRef[3, 3] = ideal.load.frame_b.R.T "Orientation of the load of the ideal arm"
        annotation (Placement(transformation(extent={{240,-80},{260,-60}})));
      Modelica.Blocks.Interfaces.BooleanOutput moving = pathPlanning.path.moving[1] "= true while the reference moves"
        annotation (Placement(transformation(extent={{240,-10},{260,10}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck position(n=3, metric=TrackingMetric.TrackingError, bound=0.02, useMoving=true, scale=1e-3)
        "The tool shall be within 20 mm of its reference at every instant: 22 mm, violated"
        annotation (Placement(transformation(extent={{320,70},{360,90}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck path(n=3, metric=TrackingMetric.PathError, bound=0.015, useMoving=true, lookBack=0.1, lookAhead=0.1, scale=1e-3)
        "The tool shall be within 15 mm of its path: 14.5 mm, satisfied"
        annotation (Placement(transformation(extent={{320,40},{360,60}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck orientation(n=3, metric=TrackingMetric.OrientationError, bound=Modelica.Units.Conversions.from_deg(2), useMoving=true,
        scale=Modelica.Units.Conversions.from_deg(1))
        "The tool shall be turned by at most 2 degrees against its reference: 1.8 degrees, satisfied"
        annotation (Placement(transformation(extent={{320,-20},{360,0}})));
      Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck settling(n=3, metric=TrackingMetric.EndSettlingTime, bound=0.1, band=5e-3, T_end=0.4, useMoving=true, scale=0.01)
        "The tool shall be within 5 mm of the end point 0.1 s after the movement: after 0.035 s, satisfied"
        annotation (Placement(transformation(extent={{320,-70},{360,-50}})));
    equation
      for i in 1:6 loop
        move[i].u = {pathPlanning.path.q[i], pathPlanning.path.qd[i], pathPlanning.path.qdd[i]};
      end for;
      connect(move[1].flange, ideal.axis1) annotation (Line(points={{140,0},{150,0},{150,-25.5},{158.5,-25.5}}, color={0,0,0}));
      connect(move[2].flange, ideal.axis2) annotation (Line(points={{140,0},{150,0},{150,-16.5},{158.5,-16.5}}, color={0,0,0}));
      connect(move[3].flange, ideal.axis3) annotation (Line(points={{140,0},{150,0},{150,-7.5},{158.5,-7.5}}, color={0,0,0}));
      connect(move[4].flange, ideal.axis4) annotation (Line(points={{140,0},{150,0},{150,1.5},{158.5,1.5}}, color={0,0,0}));
      connect(move[5].flange, ideal.axis5) annotation (Line(points={{140,0},{150,0},{150,10.5},{158.5,10.5}}, color={0,0,0}));
      connect(move[6].flange, ideal.axis6) annotation (Line(points={{140,0},{150,0},{150,19.5},{158.5,19.5}}, color={0,0,0}));
      connect(tool, position.u) annotation (Line(points={{250,70},{280,70},{280,86},{318,86}}, color={0,0,127}));
      connect(toolRef, position.r) annotation (Line(points={{250,40},{288,40},{288,81},{318,81}}, color={0,0,127}));
      connect(moving, position.moving) annotation (Line(points={{250,0},{296,0},{296,76},{318,76}}, color={255,0,255}));
      connect(tool, path.u) annotation (Line(points={{250,70},{280,70},{280,56},{318,56}}, color={0,0,127}));
      connect(toolRef, path.r) annotation (Line(points={{250,40},{288,40},{288,51},{318,51}}, color={0,0,127}));
      connect(moving, path.moving) annotation (Line(points={{250,0},{296,0},{296,46},{318,46}}, color={255,0,255}));
      connect(tool, orientation.u) annotation (Line(points={{250,70},{280,70},{280,-4},{318,-4}}, color={0,0,127}));
      connect(toolRef, orientation.r) annotation (Line(points={{250,40},{288,40},{288,-9},{318,-9}}, color={0,0,127}));
      connect(moving, orientation.moving) annotation (Line(points={{250,0},{296,0},{296,-14},{318,-14}}, color={255,0,255}));
      connect(T, orientation.T) annotation (Line(points={{250,-40},{304,-40},{304,-18},{318,-18}}, color={0,0,127}));
      connect(TRef, orientation.TRef) annotation (Line(points={{250,-70},{310,-70},{310,-22},{318,-22}}, color={0,0,127}));
      connect(tool, settling.u) annotation (Line(points={{250,70},{280,70},{280,-54},{318,-54}}, color={0,0,127}));
      connect(toolRef, settling.r) annotation (Line(points={{250,40},{288,40},{288,-59},{318,-59}}, color={0,0,127}));
      connect(moving, settling.moving) annotation (Line(points={{250,0},{296,0},{296,-64},{318,-64}}, color={255,0,255}));
      when time >= 1.78 then
        // expected values from a separate evaluation of the trajectories of both arms, see the documentation
        assert(noEvent(abs(position.value - 0.02224) < 5e-5), "position: the largest position error is not 22.2 mm");
        assert(noEvent(abs(path.value - 0.01445) < 5e-5), "path: the largest distance to the path is not 14.5 mm");
        assert(noEvent(abs(orientation.value - Modelica.Units.Conversions.from_deg(1.825)) < 1e-4), "orientation: the largest angle is not 1.825 degrees");
        assert(noEvent(position.y == Property.Violated and path.y == Property.Satisfied), "position: violated, path: satisfied");
        assert(noEvent(orientation.y == Property.Satisfied and settling.y == Property.Satisfied), "orientation, settling: satisfied");
      end when;
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{380,100}})),
        experiment(StopTime=1.8, Interval=0.001, Tolerance=1e-06), Documentation(info="<html>
<p>
The model <a href=\"modelica://Modelica.Mechanics.MultiBody.Examples.Systems.RobotR3.FullRobot\">FullRobot</a> of the Modelica Standard
Library, extended and not changed. Its reference exists as six joint angles only. A second arm without motors and gears is driven exactly
along these angles; its load is the reference in space for the load of the real arm.
</p>
<p>
The tool is up to 22.2 mm away from its reference, which violates the first requirement, but only up to 14.5 mm away from its path: a part
of the error is time. It is turned by up to 1.8 degrees. After the movement it is within 5 mm of the end point after 0.035 s.
</p>
<p>
The robot has no closed form. The expected values were computed outside the library from the trajectories of both arms: the largest
distance of the two positions, the distance to the whole reference path, and the angle between the two frames.
</p>
<p>
FullRobot ends the simulation itself, <b>refSwingTime</b> = 0.5 s after the movement, at 1.856 s. The window for the end point, 0.4 s, and
lookAhead, 0.1 s, must be shorter than that; otherwise the requirement is untested. Set refSwingTime for a longer window.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end RobotTool;
    annotation (Documentation(info="<html>
<p>
The blocks of <a href=\"modelica://Requirements.ControlResponse.ReferenceTracking\">ControlResponse.ReferenceTracking</a> on five plants:
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking.RampLoop\">RampLoop</a>: a temperature loop on a setpoint ramp,</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking.ServoSpeed\">ServoSpeed</a>: the speed of one axis of a robot,</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking.MillingTable\">MillingTable</a>: a corner, a line and a circle in the plane,</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking.DroneGust\">DroneGust</a>: a helix in space and a gust,</li>
<li> <a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking.RobotTool\">RobotTool</a>: the tool of a robot with six axes, in position and orientation.</li>
</ul>
<p>
The ramp, the milling table and the drone have closed forms. The two robots have none: their expected values come from a simulation, and
for the tool of the robot from a separate evaluation of the trajectories. All stop with an error if a value or a verdict differs, so they
also serve as regression tests.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end ReferenceTracking;

  package LinearAnalysis "Library of examples asserting the eigenvalue blocks on a shipped second-order state matrix"
    extends Modelica.Icons.ExamplesPackage;

    model SecondOrder "The state matrix of a second-order system (w0 = 2 rad/s, D = 0.2) read from a MATLAB v4 file: every predicate against its closed form"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.EigenMetric;
      parameter String fileName = "modelica://Requirements/Resources/Data/SecondOrderLinearization.mat"
        "A = [0, 1; -4, -0.8] (w0 = 2, D = 0.2): eigenvalues -0.4 +- 1.9596j, damping 0.2, 0.3183 Hz, time constant 2.5 s";
      parameter String filePath = Modelica.Utilities.Files.loadResource(fileName) "the URI resolved (folded at translation)";
      parameter Real A[2, 2](each fixed=false) "the state matrix from the file, read at initialization (an impure read cannot be evaluated when the model is translated: some tools refuse it at flattening)";
      Requirements.LinearAnalysis.EigenvalueCheck realPart(nx=2, A=A, metric=EigenMetric.RealPart, bound=-0.1, scale=0.1)
        "every real part below -0.1 1/s: satisfied, margin (0.4 - 0.1) / 0.1 = 3"
        annotation (Placement(transformation(extent={{-40,40},{0,60}})));
      Requirements.LinearAnalysis.EigenvalueCheck damping(nx=2, A=A, metric=EigenMetric.Damping, bound=0.5, scale=0.1)
        "every mode damped to at least 0.5: violated, margin (0.2 - 0.5) / 0.1 = -3"
        annotation (Placement(transformation(extent={{-40,10},{0,30}})));
      Requirements.LinearAnalysis.EigenvalueCheck frequency(nx=2, A=A, metric=EigenMetric.FrequencyMax, bound=1, fBandLo=0.1, scale=0.1)
        "every mode above 0.1 Hz at most 1 Hz: satisfied, margin (1 - 0.3183) / 0.1 = 6.817"
        annotation (Placement(transformation(extent={{-40,-20},{0,0}})));
      Requirements.LinearAnalysis.EigenvalueCheck outsideBand(nx=2, A=A, metric=EigenMetric.Damping, bound=0.5, fBandLo=10, scale=0.1)
        "no mode above 10 Hz: Undefined (untested), margin 0"
        annotation (Placement(transformation(extent={{-40,-50},{0,-30}})));
      Requirements.LinearAnalysis.EigenvalueCheck timeConstant(nx=2, A=A, metric=EigenMetric.TimeConstant, bound=3, scale=0.5)
        "the slowest mode within 3 s: satisfied (2.5 s), margin 0.5 / 0.5 = 1"
        annotation (Placement(transformation(extent={{-40,-80},{0,-60}})));
      Requirements.LinearAnalysis.EigenvaluesWithinRegion region(nx=2, A=A, polygon=[-100, -100; -0.1, -100; -0.1, 100; -100, 100], scale=0.1)
        "the half-plane Re < -0.1 as a polygon: satisfied, margin 0.3 / 0.1 = 3"
        annotation (Placement(transformation(extent={{40,40},{80,60}})));
    initial equation
      A = Requirements.LinearAnalysis.readStateMatrix(filePath, 2);
    equation
      assert(abs(A[2, 1] + 4) < 1e-12 and abs(A[2, 2] + 0.8) < 1e-12, "the file did not give A = [0, 1; -4, -0.8]");
      assert(realPart.n == 1 and abs(realPart.re[1] + 0.4) < 1e-9 and abs(realPart.im[1] - 2*sqrt(1 - 0.04)) < 1e-9, "the mode is not -0.4 + 1.9596j");
      assert(realPart.y == Property.Satisfied and abs(realPart.margin - 3) < 1e-9, "realPart: expected Satisfied with margin 3");
      assert(damping.y == Property.Violated and abs(damping.margin + 3) < 1e-9, "damping: expected Violated with margin -3");
      assert(frequency.y == Property.Satisfied and abs(frequency.margin - (1 - 1/Modelica.Constants.pi)/0.1) < 1e-9, "frequency: expected Satisfied with margin 6.817");
      assert(outsideBand.y == Property.Undefined and abs(outsideBand.margin) < 1e-12, "outsideBand: expected Undefined");
      assert(timeConstant.y == Property.Satisfied and abs(timeConstant.margin - 1) < 1e-9, "timeConstant: expected Satisfied with margin 1");
      assert(region.y == Property.Satisfied and abs(region.margin - 3) < 1e-9, "region: expected Satisfied with margin 3");
      annotation (experiment(StopTime=1), Documentation(info="<html>
<p>The eigenvalue blocks of <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a> on a state
matrix read from a shipped MATLAB v4 file (<code>Resources/Data/SecondOrderLinearization.mat</code>, a matrix named <code>A</code> in MATLAB v4 format,
the layout <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a> describes): the second-order system with
<code>w0 = 2 rad/s</code> and <code>D = 0.2</code>, whose mode is <code>-0.4 &plusmn; 1.9596j</code> --
damping 0.2, 0.3183 Hz, a 2.5 s time constant. Every block's <code>Property</code> and <code>margin</code> is
asserted against the closed form, including the Undefined of an empty band. To check a plant of your own, linearize it in your
Modelica tool, write its A matrix to such a file, and point <code>readStateMatrix</code> at it.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end SecondOrder;

    model ModeTable "The modes of a cantilever (code_aster, six modes) read from a mode table: every predicate against its closed form, and against the state-matrix route on the same modes"
      extends Modelica.Icons.Example;
      import Requirements.Types.Property;
      import Requirements.Types.EigenMetric;
      parameter String fileName = "modelica://Requirements/Resources/Data/CantileverModes.csv"
        "six modes of a steel cantilever: f 209.6 .. 3572 Hz, damping ratio 0.019988 each, effective-mass fractions per direction";
      parameter String filePath = Modelica.Utilities.Files.loadResource(fileName) "the URI resolved (folded at translation)";
      parameter Integer n = 6 "the number of modes";
      parameter Real f[n](each fixed=false) "frequencies [Hz], read at initialization";
      parameter Real zeta[n](each fixed=false) "damping ratios";
      parameter Real meffZ[n](each fixed=false) "effective-mass fractions in z";
      parameter Real A[2*n, 2*n] = Requirements.LinearAnalysis.stateMatrixOfModes(f, zeta) "the same modes as a state matrix";
      Requirements.LinearAnalysis.ModeTableCheck fMin(nModes=n, f=f, zeta=zeta, metric=EigenMetric.FrequencyMin, bound=200, scale=10)
        "every mode at or above 200 Hz: satisfied, margin (209.558 - 200)/10"
        annotation (Placement(transformation(extent={{-80,60},{-40,80}})));
      Requirements.LinearAnalysis.ModeTableCheck damping(nModes=n, f=f, zeta=zeta, metric=EigenMetric.Damping, bound=0.015, scale=0.001)
        "every mode damped to at least 0.015: satisfied, margin (0.019988 - 0.015)/0.001"
        annotation (Placement(transformation(extent={{-80,30},{-40,50}})));
      Requirements.LinearAnalysis.ModeTableCheck dampingHigh(nModes=n, f=f, zeta=zeta, metric=EigenMetric.Damping, bound=0.03, scale=0.001)
        "every mode damped to at least 0.03: violated"
        annotation (Placement(transformation(extent={{-80,0},{-40,20}})));
      Requirements.LinearAnalysis.ModeTableCheck realPart(nModes=n, f=f, zeta=zeta, metric=EigenMetric.RealPart, bound=-20, fBandHi=1000, scale=1)
        "every mode below 1 kHz decays faster than 20 1/s: satisfied"
        annotation (Placement(transformation(extent={{-80,-30},{-40,-10}})));
      Requirements.LinearAnalysis.ModeTableCheck timeConstant(nModes=n, f=f, zeta=zeta, metric=EigenMetric.TimeConstant, bound=0.05, scale=0.01)
        "the slowest mode decays within 0.05 s: satisfied (1/(0.019988 w1) = 0.038 s)"
        annotation (Placement(transformation(extent={{-80,-60},{-40,-40}})));
      Requirements.LinearAnalysis.ModeTableCheck massive(nModes=n, f=f, zeta=zeta, metric=EigenMetric.FrequencyMax, bound=1500, meff=meffZ, meffMin=0.1, scale=10)
        "every mode carrying 10 % of the mass in z at most 1500 Hz: satisfied (modes 1 and 3)"
        annotation (Placement(transformation(extent={{-80,-90},{-40,-70}})));
      Requirements.LinearAnalysis.ModeTableCheck undamped(nModes=n, f=f, damped=false, metric=EigenMetric.Damping, bound=0.015, scale=0.001)
        "the same table without its damping column: the damping is unknown, Undefined"
        annotation (Placement(transformation(extent={{0,60},{40,80}})));
      Requirements.LinearAnalysis.ModeTableCheck undampedF(nModes=n, f=f, damped=false, metric=EigenMetric.FrequencyMin, bound=200, scale=10)
        "without damping the frequencies are still decided: as fMin"
        annotation (Placement(transformation(extent={{0,30},{40,50}})));
      Requirements.LinearAnalysis.ModesWithinRegion region(nModes=n, f=f, zeta=zeta, polygon=[-1e5, -1e5; -20, -1e5; -20, 1e5; -1e5, 1e5], scale=1)
        "the half-plane Re < -20 1/s: satisfied, margin -20 - (-zeta w1)"
        annotation (Placement(transformation(extent={{0,0},{40,20}})));
      // the state-matrix route on the same modes
      Requirements.LinearAnalysis.EigenvalueCheck fMinA(nx=2*n, A=A, metric=EigenMetric.FrequencyMin, bound=200, scale=10) "As fMin, on the state matrix of the same modes"
        annotation (Placement(transformation(extent={{60,60},{100,80}})));
      Requirements.LinearAnalysis.EigenvalueCheck dampingA(nx=2*n, A=A, metric=EigenMetric.Damping, bound=0.015, scale=0.001) "As damping, on the state matrix of the same modes"
        annotation (Placement(transformation(extent={{60,30},{100,50}})));
      Requirements.LinearAnalysis.EigenvalueCheck dampingHighA(nx=2*n, A=A, metric=EigenMetric.Damping, bound=0.03, scale=0.001) "As dampingHigh, on the state matrix of the same modes"
        annotation (Placement(transformation(extent={{60,0},{100,20}})));
      Requirements.LinearAnalysis.EigenvalueCheck realPartA(nx=2*n, A=A, metric=EigenMetric.RealPart, bound=-20, fBandHi=1000, scale=1) "As realPart, on the state matrix of the same modes"
        annotation (Placement(transformation(extent={{60,-30},{100,-10}})));
      Requirements.LinearAnalysis.EigenvalueCheck timeConstantA(nx=2*n, A=A, metric=EigenMetric.TimeConstant, bound=0.05, scale=0.01) "As timeConstant, on the state matrix of the same modes"
        annotation (Placement(transformation(extent={{60,-60},{100,-40}})));
      Requirements.LinearAnalysis.EigenvaluesWithinRegion regionA(nx=2*n, A=A, polygon=[-1e5, -1e5; -20, -1e5; -20, 1e5; -1e5, 1e5], scale=1) "As region, on the state matrix of the same modes"
        annotation (Placement(transformation(extent={{60,-90},{100,-70}})));
    protected
      constant Real w1 = 2*Modelica.Constants.pi*209.5581001284966 "Angular frequency of the lowest mode (209.558 Hz), for the closed-form margins";
      constant Real z = 0.019988012386828055 "Damping ratio of every mode of the table, for the closed-form margins";
      function same "The two routes agree: the same property, the same margin (relative 1e-9)"
        input Property p1 "Property of the mode-table route";
        input Property p2 "Property of the state-matrix route";
        input Real m1 "Margin of the mode-table route";
        input Real m2 "Margin of the state-matrix route";
        output Boolean ok "True if property and margin agree";
      algorithm
        ok := p1 == p2 and abs(m1 - m2) <= 1e-9*max(1, abs(m2));
      end same;
    initial equation
      f = Requirements.LinearAnalysis.readModeColumn(filePath, n, "f");
      zeta = Requirements.LinearAnalysis.readModeColumn(filePath, n, "zeta");
      meffZ = Requirements.LinearAnalysis.readModeColumn(filePath, n, "meff_z");
      // the reader's asserts at initialization: hasModeColumn reads the file (impure), which Modelon Impact
      // allows in an initial equation and not in an equation
      assert(abs(f[1] - 209.5581001284966) < 1e-9 and abs(zeta[1] - 0.019988012386828055) < 1e-15 and Requirements.LinearAnalysis.hasModeColumn(filePath, "meff_x")
        and not Requirements.LinearAnalysis.hasModeColumn(filePath, "phase"), "the table was not read as written");
    equation
      assert(fMin.y == Property.Satisfied and abs(fMin.margin - (209.5581001284966 - 200)/10) < 1e-9, "fMin: expected Satisfied, margin 0.9558");
      assert(damping.y == Property.Satisfied and abs(damping.margin - (0.019988012385048288 - 0.015)/0.001) < 1e-9, "damping: expected Satisfied, margin 4.988");
      assert(dampingHigh.y == Property.Violated and dampingHigh.margin < 0, "dampingHigh: expected Violated");
      assert(realPart.y == Property.Satisfied, "realPart: expected Satisfied");
      assert(timeConstant.y == Property.Satisfied and abs(timeConstant.margin - (0.05 - 1/(z*w1))/0.01) < 1e-6, "timeConstant: expected Satisfied, margin (0.05 - 0.0380)/0.01");
      assert(massive.y == Property.Satisfied and massive.p[2] == Property.Undefined and massive.p[1] == Property.Satisfied
        and massive.p[3] == Property.Satisfied, "massive: the modes above 10 % of the mass in z (1 and 3) decided, the others Undefined");
      assert(undamped.y == Property.Undefined and abs(undamped.margin) < 1e-12, "undamped: the damping of a table without one is Undefined");
      assert(undampedF.y == fMin.y and abs(undampedF.margin - fMin.margin) < 1e-12, "undampedF: the frequencies are decided without damping");
      assert(region.y == Property.Satisfied and abs(region.margin - (z*w1 - 20)) < 1e-6, "region: expected Satisfied, margin zeta w1 - 20");
      assert(same(fMin.y, fMinA.y, fMin.margin, fMinA.margin) and same(damping.y, dampingA.y, damping.margin, dampingA.margin)
        and same(dampingHigh.y, dampingHighA.y, dampingHigh.margin, dampingHighA.margin)
        and same(realPart.y, realPartA.y, realPart.margin, realPartA.margin)
        and same(timeConstant.y, timeConstantA.y, timeConstant.margin, timeConstantA.margin)
        and same(region.y, regionA.y, region.margin, regionA.margin), "the mode-table route and the state-matrix route disagree");
      annotation (experiment(StopTime=1), Documentation(info="<html>
<p>The mode-table blocks of <a href=\"modelica://Requirements.LinearAnalysis\">LinearAnalysis</a> on a shipped
mode table (<code>Resources/Data/CantileverModes.csv</code>: the six modes of a steel cantilever from a
code_aster modal run with a structural loss factor of 0.04, each mode's damping ratio 0.019988, and the
effective-mass fractions in x, y and z), read with
<a href=\"modelica://Requirements.LinearAnalysis.readModeColumn\">readModeColumn</a>. Every block's
<code>Property</code> and <code>margin</code> is asserted against its closed form, including:</p>
<ul>
<li>the effective-mass filter (<code>meffMin</code>), which only the table carries;</li>
<li>a table without damping, whose damping predicate is Undefined while its frequency predicate is decided.</li>
</ul>
<p>Each check is also run by the state-matrix route on the same modes
(<a href=\"modelica://Requirements.LinearAnalysis.stateMatrixOfModes\">stateMatrixOfModes</a>, then
<a href=\"modelica://Requirements.LinearAnalysis.EigenvalueCheck\">EigenvalueCheck</a>), and the two are asserted to
give the same property and margin.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end ModeTable;

    annotation (Documentation(info="<html>
<p>The eigenvalue blocks asserted on a shipped state matrix and on a shipped mode table.</p>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.SecondOrder\">SecondOrder</a> reads the 2x2 state
matrix of a second-order system from a MATLAB v4 file and checks real part, damping, frequency and time constant of
its eigenvalues as well as their location in a region of the complex plane.
<a href=\"modelica://Requirements.Examples.Elementary.LinearAnalysis.ModeTable\">ModeTable</a> reads the six modes of a
cantilever from a CSV mode table and compares the mode-table checks with the state-matrix route on the same modes.
Every property and margin is asserted against its closed form.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end LinearAnalysis;
  annotation (Documentation(info="<html>
<p>
This package contains example models to demonstrate all components of library
Requirements. Every example demonstrates usually <b>one</b> component, in order
to understand the fine details of this component. <b>Every</b> component of library
Requirements is used at least once in one of the examples of package Elementary.
Using the Requirements components in applications is performed
in the other packages of the Examples package.
</p>
</html>"));
end Elementary;
