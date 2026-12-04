within Requirements.Examples;
package BackupPowerSupply
  "Example package to evaluate the requirements of the EDF Backup Power Supply benchmark (using a graphical definition)"
    extends Modelica.Icons.ExamplesPackage;
    model MainPowerSupplyRequirements
    "Evaluating the requirement definitions for the Main Power Supply system"
    extends Modelica.Icons.Example;
    inner Verify.PrintViolations printViolations(printSatisfied=true, evaluationTime=70)
      "Prints the requirement verdicts and writes the log files at the end of the simulation"
      annotation (Placement(transformation(extent={{40,60},{60,80}})));

    Modelica.Blocks.Sources.CombiTimeTable MPSVoltageTable(table=[0,240; 10,
          220; 20,165; 30,150; 40,165; 50,190; 60,220; 70,210])
      "Test trajectory of the MPS voltage in V"
      annotation (Placement(transformation(extent={{-80,20},{-60,40}})));
    Modelica.Blocks.Sources.BooleanTable onTable(table={0,10,15,18,25,30,40,50,
          60,70})
      "Test signal: MPS declared On (toggles at the table instants, starting false)"
      annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
    Modelica.Blocks.Sources.BooleanTable availableTable(table={0,15,25,35,45,55,65,
          70})
      "Test signal: MPS declared Available (toggles at the table instants, starting false)"
      annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));

    Components.MPS MPS
      "Requirements R1 to R8 of the Main Power Supply"
      annotation (Placement(transformation(extent={{-20,0},{20,40}})));
    equation

    connect(MPSVoltageTable.y[1], MPS.MPSVoltage) annotation (Line(
        points={{-59,30},{-40,30},{-40,26},{-22,26}},
        color={0,0,127},
        smooth=Smooth.None));
    connect(onTable.y, MPS.On) annotation (Line(
        points={{-59,0},{-40,0},{-40,18},{-22,18}},
        color={255,0,255},
        smooth=Smooth.None));
    connect(availableTable.y, MPS.Available) annotation (Line(
        points={{-59,-30},{-34,-30},{-34,10},{-22,10}},
        color={255,0,255},
        smooth=Smooth.None));
    annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
              100,100}}),        graphics), experiment(StopTime=70),
    Documentation(info="<html>
<p>
Using the given input signals <b>MPSVoltage</b>, <b>On</b>, and 
<b>Available</b> results in<br>
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td><img src=\"modelica://Requirements/Resources/Images/Examples/MainPowerSupplyRequirements/MPS1.png\"></td>
   </tr>
</table>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"160\"></td>
    <td>Simulation results for requirements R1 and R2:<br>
    R1: MPS CAN be declared Off when the voltage gets below 170 V<br>
    R2: MPS MUST be declared Off when the voltage gets below 160 V</td>
   </tr>
</table>

<p>
&nbsp;
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td><img src=\"modelica://Requirements/Resources/Images/Examples/MainPowerSupplyRequirements/MPS2.png\"></td>
   </tr>
</table>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"160\"></td>
    <td>Simulation results for requirements R3 and R4:<br>
    R3: MPS CAN be declared On again when the voltage gets above 200 V<br>
    R4: MPS MUST be declared On again when the voltage gets above 210 V</td>
   </tr>
</table>

<p>
At the end of the simulation (70 s), the following verdicts are printed to the output window
(simulated with OpenModelica 1.27.1 on 2026-12-03; requirement texts abbreviated):
</p>


<blockquote>
<pre>
Requirements violated (6 of 8):
    (MPS.R5 first violation at 14 s, 1 attempts): MPS CAN be declared Unavailable when it has been Off ...
    (MPS.R6 first violation at 25 s, 3 attempts): MPS MUST be declared Unavailable when it has been Off ...
    (MPS.R7 first violation at 0 s, 1 attempts): MPS CAN be declared Available again when On for more than 8 consecutive seconds
    (MPS.R4 first violation at 10 s, 2 attempts): MPS MUST be declared On again when the voltage gets above 210 V
    (MPS.R3 first violation at 53.3333 s, 1 attempts): MPS CAN be declared On again when the voltage gets above 200 V
    (MPS.R2 first violation at 25 s, 1 attempts): MPS MUST be declared Off when the voltage gets below 160 V

Requirements untested (1 of 8):
    (MPS.R8, 0 attempts): MPS MUST be declared Available again when On for more than 10 consecutive seconds

Requirements satisfied (1 of 8):
    (MPS.R1, 1 attempts): MPS CAN be declared Off when the voltage gets below 170 V
</pre>
</blockquote>
<p>
These verdicts follow from the test signals: the voltage falls below 170 V at 19.1 s, when MPS is already Off
(R1 satisfied); it is below 160 V on (23.3 s, 36.7 s) while MPS is On on [25 s, 30 s) (R2); it rises above 200 V at
53.3 s while MPS is Off on [50 s, 60 s) (R3); it is above 210 V at 10 s when MPS is declared Off (R4); MPS has been
Off for 4 s at 14 s while still Available (R5); it is Available again at 25 s while it has been Off for more than
6 s of the last 10 s (R6); MPS is declared Available at 0 s without having been On for 8 s (R7); and MPS is never On
for more than 10 consecutive seconds, so R8 is never applicable (untested).
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Documentation: the printed verdicts are replaced by those of a simulation with OpenModelica 1.27.1 (R1 satisfied, R3 violated at 53.3 s, R5 and R6 violated, which the old list did not show) and explained from the test signals; input name MPSVoltage corrected (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end MainPowerSupplyRequirements;

  package Components
    "Utility components needed for Backup-Power-Supply examples"
    extends Modelica.Icons.UtilitiesPackage;

    block MPS
      "Requirements for Main Power Supply (MPS) defined in graphical form"

      /* FORM-L

     Set 1 of requirements
     external real MBSVoltage;
     external Boolean on;
     Boolean Off = not(On);
     requirement during (MBSVoltage > V170) check no (Off becomes true)  ????
     requirement during (MBSVoltage < V160) check off
     requirement during (MBSVoltage < 200) check no (On becomes true) ????
     requirement during (MBSVoltage) > V210) check on

     Set 2 of requirements
     external fsa Availability = {Available; Unavailable};
     event eLoss = when Availability becomes Unavailable;
     event eRestore = when Availability becomes Available;
     
     private condition C1a = duringAny s4 check Off;
     private condition C1b = duringAny s10 check duration(Off) >= s4;
     private condition C2a = duringAny s6 check Off;
     private condition C2b = duringAny s10 check duration(Off) >= s6;

     requirement during (Available and not(C1a or C1b)) check no eLoss;
     requirement during (C2a or C2b) check Unavailable;
     requirement during (Unavailable and not(duringAny s8 check On)) check no eRestore;
     requirement during (duringAny s10 check On) check Available;
  */

      // Modelica
      extends Requirements.Interfaces.PartialEnvironment;

      // Interface to this block
      Modelica.Blocks.Interfaces.RealInput MPSVoltage(unit="V")
        "Voltage of MPS"                                                         annotation (Placement(
            transformation(extent={{-240,40},{-200,80}}), iconTransformation(extent=
               {{-240,40},{-200,80}})));
      Modelica.Blocks.Interfaces.BooleanInput On(start=false, fixed=true)
        "= true, if MPS is on"   annotation (Placement(
            transformation(extent={{-240,-80},{-200,-40}}), iconTransformation(
              extent={{-240,-40},{-200,0}})));

      Modelica.Blocks.Interfaces.BooleanInput Available(start=false,fixed=true)
        "= true, if MPS is available" annotation (Placement(transformation(extent={{-240,
                -20},{-200,20}}),      iconTransformation(extent={{-240,-120},{-200,
                -80}})));
      Requirements.Interfaces.EventOutput eLoss
        "Signals that the MPS has transited from available to unavailable" annotation (Placement(
            transformation(extent={{-10,-10},{10,10}},
            rotation=-90,
            origin={-80,-270}),                             iconTransformation(
            extent={{-10,-10},{10,10}},
            rotation=-90,
            origin={-120,-210})));
      Requirements.Interfaces.EventOutput eRestore
        "Signals that the MPS has transited from unavailable to available" annotation (Placement(
            transformation(extent={{-10,-10},{10,10}},
            rotation=-90,
            origin={20,-270}),                              iconTransformation(
            extent={{-10,-10},{10,10}},
            rotation=-90,
            origin={122,-210})));

      Modelica.Blocks.MathBoolean.Not Off
        "= true, if MPS is not on"
        annotation (Placement(transformation(extent={{-190,-64},{-182,-56}})));
      Verify.Requirement R1(text="MPS CAN be declared Off
when the voltage
gets below 170 V")
        "Requirement R1: Off is true when the voltage falls below 170 V"
        annotation (Placement(transformation(extent={{-60,140},{20,160}})));
      Verify.Requirement R2(text="MPS MUST be declared Off
when the voltage
gets below 160 V")
        "Requirement R2: Off is true while the voltage is below 160 V"
        annotation (Placement(transformation(extent={{-60,110},{20,130}})));
      Verify.Requirement R3(text="MPS CAN be declared On again
when the voltage
gets above 200 V")
        "Requirement R3: On is true when the voltage rises above 200 V"
        annotation (Placement(transformation(extent={{-60,80},{20,100}})));
      Verify.Requirement R4(text="MPS MUST be declared On again
when the voltage
gets above 210 V")
        "Requirement R4: On is true while the voltage is above 210 V"
        annotation (Placement(transformation(extent={{-60,50},{20,70}})));
      Modelica.Blocks.MathBoolean.Not Unavailable
        "= true, if MPS is not available"
        annotation (Placement(transformation(extent={{-164,-4},{-156,4}})));
      LogicalBlocks.DelayedRising
                    duringAny1(duration=4, u=Off.y)
        "= true, when MPS has been Off for more than 4 consecutive seconds"
        annotation (Placement(transformation(extent={{-120,-20},{-80,0}})));
      ChecksInSlidingWindow.MinAccumulatedDuration2
                            duringAcc1(
        window=10,
        lowerLimit=4,
        check=Off.y)
        "= true, when MPS has been Off for more than 4 accumulated seconds during any 10 seconds time window"
        annotation (Placement(transformation(extent={{-120,-60},{-80,-40}})));
      Modelica.Blocks.Logical.Or or1
        "= true, when MPS has been Off for more than 4 consecutive or 4 accumulated seconds in a 10 s window"
        annotation (Placement(transformation(extent={{-60,-40},{-40,-20}})));
      Verify.Requirement R5(text=
    "MPS CAN be declared Unavailable
when it has been Off
for more than 4 consecutive seconds or
for more than 4 accumulated seconds
during any 10 seconds time window")
        "Requirement R5: Unavailable is true when the 4 s Off condition becomes true"
        annotation (Placement(transformation(extent={{40,-44},{120,-16}})));
      LogicalBlocks.DelayedRising
                    duringAny2(duration=6, u=Off.y)
        "= true, when MPS has been Off for more than 6 consecutive seconds"
        annotation (Placement(transformation(extent={{-120,-100},{-80,-80}})));
      ChecksInSlidingWindow.MinAccumulatedDuration2
                            duringAcc2(
        window=10,
        lowerLimit=6,
        check=Off.y)
        "= true, when MPS has been Off for more than 6 accumulated seconds during any 10 seconds time window"
        annotation (Placement(transformation(extent={{-120,-140},{-80,-120}})));
      Modelica.Blocks.Logical.Or or2
        "= true, when MPS has been Off for more than 6 consecutive or 6 accumulated seconds in a 10 s window" annotation (Placement(transformation(
              extent={{-60,-120},{-40,-100}})));
      ChecksInFixedWindow.During
                 during3(check=Unavailable.y)
        "Checks that Unavailable is true while the 6 s Off condition holds"
        annotation (Placement(transformation(extent={{-20,-120},{20,-100}})));
      Verify.Requirement R6(text=
    "MPS MUST be declared Unavailable
when it has been Off
for more than 6 consecutive seconds or
for more than 6 accumulated seconds
during any 10 seconds time window")
        "Requirement R6: Unavailable is true while the 6 s Off condition holds"
        annotation (Placement(transformation(extent={{40,-126},{120,-94}})));
      LogicalBlocks.DelayedRising
                    duringAny3(duration=8, u=On)
        "= true, when MPS has been On for more than 8 consecutive seconds"
        annotation (Placement(transformation(extent={{-120,-180},{-80,-160}})));
      Verify.Requirement R7(text=
    "MPS CAN be declared Available again
when On for more than
8 consecutive seconds")
        "Requirement R7: when MPS becomes Available, it has been On for more than 8 consecutive seconds"
        annotation (Placement(transformation(extent={{20,-180},{100,-160}})));
      LogicalBlocks.DelayedRising
                    duringAny4(duration=10, u=On)
        "= true, when MPS has been On for more than 10 consecutive seconds"
        annotation (Placement(transformation(extent={{-120,-220},{-80,-200}})));
      ChecksInFixedWindow.During
                 during4(check=Available)
        "Checks that Available is true while MPS has been On for more than 10 consecutive seconds"
        annotation (Placement(transformation(extent={{-60,-220},{-20,-200}})));
      Verify.Requirement R8(text=
    "MPS MUST be declared Available again
when On for more than
10 consecutive seconds")
        "Requirement R8: Available is true while MPS has been On for more than 10 consecutive seconds"
        annotation (Placement(transformation(extent={{20,-220},{100,-200}})));
      Modelica.Blocks.Logical.Edge edge1
        "Rising edge of Unavailable (loss of availability)" annotation (Placement(transformation(
              extent={{-120,-260},{-100,-240}})));
      Modelica.Blocks.Logical.Edge edge2
        "Rising edge of Available (restoration of availability)" annotation (Placement(transformation(
              extent={{-40,-260},{-20,-240}})));
      ChecksInFixedWindow.WhenRising whenRising1(check=Off.y)
        "Checks that Off is true when the voltage falls below 170 V"
        annotation (Placement(transformation(extent={{-120,140},{-80,160}})));
      Sources.BooleanExpression expr1(y=MPSVoltage < 170)
        "= true, if the voltage is below 170 V"
        annotation (Placement(transformation(extent={{-180,140},{-140,160}})));
      ChecksInFixedWindow.During during1(check=Off.y)
        "Checks that Off is true while the voltage is below 160 V"
        annotation (Placement(transformation(extent={{-120,110},{-80,130}})));
      Sources.BooleanExpression expr2(y=MPSVoltage < 160)
        "= true, if the voltage is below 160 V"
        annotation (Placement(transformation(extent={{-180,110},{-140,130}})));
      ChecksInFixedWindow.WhenRising whenRising2(check=On)
        "Checks that On is true when the voltage rises above 200 V"
        annotation (Placement(transformation(extent={{-120,80},{-80,100}})));
      Sources.BooleanExpression expr3(y=MPSVoltage > 200)
        "= true, if the voltage is above 200 V"
        annotation (Placement(transformation(extent={{-180,80},{-140,100}})));
      ChecksInFixedWindow.During during2(check=On)
        "Checks that On is true while the voltage is above 210 V"
        annotation (Placement(transformation(extent={{-120,50},{-80,70}})));
      Sources.BooleanExpression expr4(y=MPSVoltage > 210)
        "= true, if the voltage is above 210 V"
        annotation (Placement(transformation(extent={{-180,50},{-140,70}})));
      ChecksInFixedWindow.WhenRising whenRising3(check=Unavailable.y)
        "Checks that Unavailable is true when the 4 s Off condition becomes true"
        annotation (Placement(transformation(extent={{-20,-40},{20,-20}})));
      ChecksInFixedWindow.WhenRising whenRising4(check=duringAny3.y)
        "Checks that MPS has been On for more than 8 s when it becomes Available"
        annotation (Placement(transformation(extent={{-40,-180},{0,-160}})));
    equation
      connect(On, Off.u) annotation (Line(
          points={{-220,-60},{-191.6,-60}},
          color={255,0,255},
          smooth=Smooth.None));

      connect(Unavailable.u, Available) annotation (Line(
          points={{-165.6,0},{-220,0}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(duringAny1.y, or1.u1) annotation (Line(
          points={{-79,-10},{-72,-10},{-72,-30},{-62,-30}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(duringAcc1.y, or1.u2) annotation (Line(
          points={{-79,-50},{-72,-50},{-72,-38},{-62,-38}},
          color={255,0,255},
          smooth=Smooth.None));

      connect(duringAny2.y, or2.u1) annotation (Line(
          points={{-79,-90},{-74,-90},{-74,-110},{-62,-110}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(duringAcc2.y, or2.u2) annotation (Line(
          points={{-79,-130},{-74,-130},{-74,-118},{-62,-118}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(or2.y, during3.condition) annotation (Line(
          points={{-39,-110},{-32,-110},{-32,-109.9},{-22,-109.9}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(during3.y, R6.property) annotation (Line(
          points={{21,-110},{37.3333,-110}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(duringAny4.y, during4.condition) annotation (Line(
          points={{-79,-210},{-72.5,-210},{-72.5,-209.9},{-62,-209.9}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(during4.y, R8.property) annotation (Line(
          points={{-19,-210},{17.3333,-210}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(Unavailable.y, edge1.u) annotation (Line(
          points={{-155.2,0},{-146,0},{-146,-250},{-122,-250}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(edge1.y, eLoss) annotation (Line(
          points={{-99,-250},{-80,-250},{-80,-270}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(edge2.y, eRestore) annotation (Line(
          points={{-19,-250},{20,-250},{20,-270}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(whenRising1.y, R1.property) annotation (Line(
          points={{-79,150},{-62.6667,150}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(expr1.y, whenRising1.condition) annotation (Line(
          points={{-139,150},{-128,150},{-128,150.1},{-122,150.1}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(during1.y, R2.property) annotation (Line(
          points={{-79,120},{-62.6667,120}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(expr2.y, during1.condition) annotation (Line(
          points={{-139,120},{-128,120},{-128,120.1},{-122,120.1}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(whenRising2.y, R3.property) annotation (Line(
          points={{-79,90},{-62.6667,90}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(expr3.y, whenRising2.condition) annotation (Line(
          points={{-139,90},{-130,90},{-130,90.1},{-122,90.1}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(expr4.y, during2.condition) annotation (Line(
          points={{-139,60},{-130,60},{-130,60.1},{-122,60.1}},
          color={255,0,255},
          smooth=Smooth.None));

      connect(Available, whenRising4.condition) annotation (Line(
          points={{-220,0},{-174,0},{-174,-150},{-56,-150},{-56,-169.9},{-42,
              -169.9}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(whenRising4.y, R7.property) annotation (Line(
          points={{1,-170},{17.3333,-170}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(whenRising3.y, R5.property) annotation (Line(
          points={{21,-30},{37.3333,-30}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(during2.y, R4.property) annotation (Line(
          points={{-79,60},{-62.6667,60}},
          color={255,0,128},
          smooth=Smooth.None));
      connect(edge2.u, whenRising4.condition) annotation (Line(
          points={{-42,-250},{-70,-250},{-70,-150},{-56,-150},{-56,-169.9},{-42,
              -169.9}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(or1.y, whenRising3.condition) annotation (Line(points={{-39,-30},{-22,
              -30},{-22,-29.9}}, color={255,0,255}));
      annotation (Documentation(info="<html>
<p>
Requirements for the Main Power Supply (MPS) of the EDF Backup Power Supply benchmark, defined in graphical form.
The FORM-L formulation of the benchmark is kept as a comment in the class. The block extends
<a href=\"modelica://Requirements.Interfaces.PartialEnvironment\">PartialEnvironment</a>.
</p>
<p>
Inputs: the voltage <code>MPSVoltage</code> (V), and the Boolean status signals <code>On</code> and
<code>Available</code> of the MPS. Outputs: the events <code>eLoss</code> (rising edge of <code>not Available</code>)
and <code>eRestore</code> (rising edge of <code>Available</code>).
</p>
<p>
Requirements (Set 1, voltage and On/Off):
</p>
<ul>
<li> <b>R1</b>: MPS CAN be declared Off when the voltage gets below 170 V
     (<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenRising\">WhenRising</a>: Off at the instant the voltage falls below 170 V).</li>
<li> <b>R2</b>: MPS MUST be declared Off when the voltage gets below 160 V
     (<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a>: Off while the voltage is below 160 V).</li>
<li> <b>R3</b>: MPS CAN be declared On again when the voltage gets above 200 V (WhenRising).</li>
<li> <b>R4</b>: MPS MUST be declared On again when the voltage gets above 210 V (During).</li>
</ul>
<p>
Requirements (Set 2, availability):
</p>
<ul>
<li> <b>R5</b>: MPS CAN be declared Unavailable when it has been Off for more than 4 consecutive seconds
     (<a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">DelayedRising</a>) or for more than 4 accumulated
     seconds during any 10 s window
     (<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration2\">MinAccumulatedDuration2</a>).</li>
<li> <b>R6</b>: the same with 6 s: then MPS MUST be declared Unavailable.</li>
<li> <b>R7</b>: MPS CAN be declared Available again when On for more than 8 consecutive seconds (checked at the
     instant Available becomes true).</li>
<li> <b>R8</b>: MPS MUST be declared Available again when On for more than 10 consecutive seconds.</li>
</ul>
<p>
The block is used in
<a href=\"modelica://Requirements.Examples.BackupPowerSupply.MainPowerSupplyRequirements\">MainPowerSupplyRequirements</a>,
which drives its inputs with tables.
</p>
</html>"),
        
         Icon(coordinateSystem(preserveAspectRatio=false,extent={{-200,-200},
                {200,200}}),  graphics={
            Text(
              extent={{-190,84},{54,40}},
              lineColor={95,95,95},
              textString="MPSVoltage",
              horizontalAlignment=TextAlignment.Left),
            Text(
              extent={{-188,2},{56,-42}},
              lineColor={95,95,95},
              horizontalAlignment=TextAlignment.Left,
              textString="On"),
            Text(
              extent={{-188,-76},{56,-120}},
              lineColor={95,95,95},
              horizontalAlignment=TextAlignment.Left,
              textString="Available"),
            Text(
              extent={{-208,-146},{-36,-190}},
              lineColor={95,95,95},
              textString="eLoss"),
            Text(
              extent={{30,-148},{202,-192}},
              lineColor={95,95,95},
              textString="eRestore")}), Diagram(coordinateSystem(
              preserveAspectRatio=false, extent={{-200,-260},{120,180}})));
    end MPS;

    annotation (Documentation(info="<html>
<p>
Utility components of the Backup Power Supply examples. The block
<a href=\"modelica://Requirements.Examples.BackupPowerSupply.Components.MPS\">MPS</a> contains the eight requirements of
the Main Power Supply, formulated graphically with blocks of the Requirements library from the FORM-L definition of the
EDF benchmark. It has the MPS voltage and the On and Available status signals as inputs and the loss and restore events
as outputs, so that it can be connected to a model or to test signals.
</p>
</html>"));
  end Components;
  annotation (Documentation(info="<html>
<p>
Example package that evaluates the requirements of the EDF Backup Power Supply benchmark. The requirements of the Main
Power Supply (MPS), given in the benchmark in the FORM-L language, are formulated graphically in the block
<a href=\"modelica://Requirements.Examples.BackupPowerSupply.Components.MPS\">Components.MPS</a>: when the MPS may or must
be declared Off or On depending on its voltage, and when it may or must be declared Unavailable or Available depending
on how long it has been Off or On.
</p>
<p>
<a href=\"modelica://Requirements.Examples.BackupPowerSupply.MainPowerSupplyRequirements\">MainPowerSupplyRequirements</a>
drives this block with tables of the voltage and of the On and Available signals over 70 s and prints the verdicts.
Its documentation shows the simulation results and the list of violated and untested requirements.
</p>
</html>"));
end BackupPowerSupply;
