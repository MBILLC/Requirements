within Requirements.Examples;
package MotorsWithLosses
  "Demonstrate requirements definition and checking at hand of a electrical motors"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.ExamplesPackage;

  model CheckMotorWithLosses
    "Check model Modelica.Electrical.Machines.Examples.DCMachines.DCPM_withLosses"
    extends Modelica.Icons.Example;

    Modelica.Electrical.Machines.Examples.DCMachines.DCPM_withLosses DCPM_withLosses
      "MSL example with two permanent magnet DC motors (dcpm1, dcpm2) whose requirements are checked"
      annotation (Placement(transformation(extent={{-60,60},{-40,80}})));

    Components.Verify checkRequirements(
       evaluationTime=2,
       dcmotorWatching={
         Components.watchDCMotor(name="DCPM_withLosses.dcpm1",
           obj=Components.MotorData(
             VaNominal=DCPM_withLosses.dcpm1.VaNominal,
             IaNominal=DCPM_withLosses.dcpm1.IaNominal,
             wNominal=DCPM_withLosses.dcpm1.wNominal,
             va=DCPM_withLosses.dcpm1.va,
             ia=DCPM_withLosses.dcpm1.ia,
             inertiaRotor=Components.InertiaData(w=DCPM_withLosses.dcpm1.inertiaRotor.w))),
         Components.watchDCMotor(name="DCPM_withLosses.dcpm2",
           obj=Components.MotorData(
             VaNominal=DCPM_withLosses.dcpm2.VaNominal,
             IaNominal=DCPM_withLosses.dcpm2.IaNominal,
             wNominal=DCPM_withLosses.dcpm2.wNominal,
             va=DCPM_withLosses.dcpm2.va,
             ia=DCPM_withLosses.dcpm2.ia,
             inertiaRotor=Components.InertiaData(w=DCPM_withLosses.dcpm2.inertiaRotor.w)))})
      "Checks the speed and current requirements of both DC motors"
      annotation (Placement(transformation(extent={{60,60},{80,80}})));

    annotation (experiment(StopTime=2),
      Documentation(info="<html>
<p>
Example that checks requirements of the two permanent magnet DC motors of the Modelica Standard Library example
<a href=\"modelica://Modelica.Electrical.Machines.Examples.DCMachines.DCPM_withLosses\">Modelica.Electrical.Machines.Examples.DCMachines.DCPM_withLosses</a>,
which is instantiated unchanged as <code>DCPM_withLosses</code>. For each motor (<code>dcpm1</code> and
<code>dcpm2</code>) the following requirements are checked by
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorRequirements\">DCMotorRequirements</a>:
</p>
<ul>
<li> <b>R_SpeedMax</b>: the absolute speed is at most 1.2 times the nominal speed <code>wNominal</code>.</li>
<li> <b>R_IaMax</b>: the absolute armature current is at most 1.5 times the nominal current <code>IaNominal</code>.</li>
</ul>
<p>
The motor variables are bound to the requirements in the modifier of <code>checkRequirements</code>
(<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.Verify\">Components.Verify</a>): a
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.MotorData\">MotorData</a> record is built for each motor
with an explicit record constructor and mapped by
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.watchDCMotor\">watchDCMotor</a> to a
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorWatching\">DCMotorWatching</a> record.
The example demonstrates that requirements can be attached to an existing model without modifying it.
Simulate for 2 s; the PrintViolations block inside <code>checkRequirements</code> prints the verdicts at the end of the
simulation. <code>checkRequirements.evaluationTime</code> is set to the StopTime (2 s), so that the verdicts are also
taken at the end of the simulation when <code>useEvaluationTime</code> is switched on.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> The two motor instances are no longer passed to <code>watchDCMotor</code> themselves; the call site builds <code>Components.MotorData</code> with an explicit record constructor. Passing the instance is a Dymola extension, and the record cast <code>MotorData(dcpm1)</code> of the Modelica Language Specification (section 12.6.1) is implemented by Dymola alone; OpenModelica 1.27 and Modelon Impact run the explicit form (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> <code>checkRequirements.evaluationTime</code> set to the StopTime (2 s) like in every other example; the default 1 s took the verdict in the middle of the run when <code>useEvaluationTime</code> is set (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end CheckMotorWithLosses;

  package Components "Utility components needed for example"
    extends Modelica.Icons.UtilitiesPackage;

    record DCMotorWatching
      "Signals observed from a DC motor as needed by DCMotorRequirements block"
       extends Requirements.Interfaces.PartialWatching;

      SI.Voltage VaNominal "Nominal voltage (no parameter prefix: see the package documentation)";
      SI.Current IaNominal "Nominal current";
      SI.AngularVelocity wNominal "Nominal speed";

      SI.Voltage v "Armature voltage" annotation (Dialog);
      SI.Current i "Armature current" annotation (Dialog);
      SI.AngularVelocity w "Rotor speed" annotation (Dialog);
      annotation (Documentation(info="<html>
<p>
Record with the signals of a DC motor that
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorRequirements\">DCMotorRequirements</a>
observes: the nominal values <code>VaNominal</code>, <code>IaNominal</code> and <code>wNominal</code>, and the armature
voltage <code>v</code>, armature current <code>i</code> and rotor speed <code>w</code>. The string <code>name</code>
(from <a href=\"modelica://Requirements.Interfaces.PartialWatching\">PartialWatching</a>) holds the full path name of the
observed motor instance. The record is built by the binding function
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.watchDCMotor\">watchDCMotor</a>. The nominal values
are declared without <code>parameter</code> prefix, for the reason given in the revisions.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> <code>VaNominal</code>, <code>IaNominal</code>, <code>wNominal</code> lose their <code>parameter</code> prefix. The record is built by <code>watchDCMotor</code>, and a record with parameter components returned by a function is continuous-time to Modelon Impact (a variability error) and over-determined to OpenModelica; Dymola alone takes it (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end DCMotorWatching;

    block DCMotorRequirements "Requirements for one DC Motor"
      import Requirements;
      extends Requirements.Interfaces.PartialRequirements;

      input DCMotorWatching watch "Signals observed from source" annotation (Dialog,
          Placement(transformation(extent={{-74,80},{-54,100}})));
      Sources.BooleanExpression speed(y=abs(watch.w) <= 1.2*watch.wNominal)
        "True while the absolute speed is at most 1.2 times the nominal speed"
        annotation (Placement(transformation(extent={{-100,30},{-40,50}})));
      Requirements.Verify.BooleanRequirement R_SpeedMax(text="Maximum speed is limited")
        "Requirement: the motor speed is limited to 1.2 times the nominal speed"
        annotation (Placement(transformation(extent={{0,30},{60,50}})));
      Sources.BooleanExpression current(y=abs(watch.i) <= 1.5*watch.IaNominal)
        "True while the absolute armature current is at most 1.5 times the nominal current"
        annotation (Placement(transformation(extent={{-100,-10},{-40,10}})));
      Requirements.Verify.BooleanRequirement R_IaMax(text="Maximum current is limited")
        "Requirement: the armature current is limited to 1.5 times the nominal current"
        annotation (Placement(transformation(extent={{40,-36},{100,-16}})));
    equation

      connect(speed.y, R_SpeedMax.u) annotation (Line(
          points={{-38.5,40},{-2,40}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(current.y, R_IaMax.u) annotation (Line(
          points={{-38.5,0},{60,0},{60,-12},{26,-12},{26,-26},{38,-26}},
          color={255,0,255},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent=
                {{-100,-100},{100,100}}), graphics),
        Documentation(info="<html>
<p>
Requirements for one DC motor. The input <code>watch</code> is a
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorWatching\">DCMotorWatching</a> record with
the observed motor signals. Two requirements are checked, each as a Boolean expression fed into a
<a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a>:
</p>
<ul>
<li> <b>R_SpeedMax</b>: <code>abs(watch.w) &lt;= 1.2*watch.wNominal</code> (maximum speed is limited).</li>
<li> <b>R_IaMax</b>: <code>abs(watch.i) &lt;= 1.5*watch.IaNominal</code> (maximum current is limited).</li>
</ul>
<p>
The block extends <a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>. It is
instantiated once per motor by <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.Verify\">Verify</a>.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> The current limit is a <code>BooleanExpression</code>, <code>abs(watch.i) &lt;= 1.5*watch.IaNominal</code>, as the speed limit already was, instead of <code>Abs</code> and <code>LessEqualThreshold</code> blocks: <code>watch.IaNominal</code> is no longer a parameter and cannot bind a parameter threshold (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end DCMotorRequirements;

    record InertiaData
      "Data needed from Modelica.Mechanics.Rotational.Components.Inertia"
      extends Modelica.Icons.Record;
      SI.AngularVelocity w "Absolute angular velocity of the inertia";
      annotation (Documentation(info="<html>
<p>
The subset of a <a href=\"modelica://Modelica.Mechanics.Rotational.Components.Inertia\">Modelica.Mechanics.Rotational.Components.Inertia</a>
instance that the requirements observe: its absolute angular velocity <code>w</code>. It is the type of the component
<code>inertiaRotor</code> of <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.MotorData\">MotorData</a>
and is built at the call site with an explicit record constructor, <code>InertiaData(w=dcpm1.inertiaRotor.w)</code>.
</p>
</html>"));
    end InertiaData;

    record MotorData
      "Data needed from Modelica.Electrical.Machines.BasicMachines.DCMachines.DC_PermanentMagnet"
      extends Modelica.Icons.Record;
      parameter SI.Voltage VaNominal "Nominal armature voltage";
      parameter SI.Current IaNominal "Nominal armature current";
      parameter SI.AngularVelocity wNominal "Nominal speed";
      SI.Voltage va "Armature voltage";
      SI.Current ia "Armature current";
      InertiaData inertiaRotor "Data of the rotor inertia";
      annotation (Documentation(info="<html>
<p>The subset of a <code>DC_PermanentMagnet</code> instance that the requirements
observe, built at the call site with an explicit record constructor,
<code>MotorData(VaNominal=dcpm1.VaNominal, ..., inertiaRotor=InertiaData(w=dcpm1.inertiaRotor.w))</code>.
The Modelica Language Specification (section 12.6.1, casting to record) also
allows the short form <code>MotorData(dcpm1)</code>, and Dymola accepts it;
OpenModelica 1.27 and Modelon Impact (OCT) do not, nor do they accept passing
the instance itself. The explicit constructor is what all three run
(measured 2026-09-14).</p>
</html>"));
    end MotorData;

    function watchDCMotor
      "Map data from Modelica.Electrical.Machines.BasicMachines.DCMachines.DC_PermanentMagnet to DCMotor"
      extends Modelica.Icons.Function;
      input String name "Full name of DCmotor instance";
      input MotorData obj "DCmotor model data to be watched, built at the call site with the MotorData record constructor";
      output DCMotorWatching watchObj=DCMotorWatching(
          name=name,
          VaNominal=obj.VaNominal,
          IaNominal=obj.IaNominal,
          wNominal=obj.wNominal,
          v=obj.va,
          i=obj.ia,
          w=obj.inertiaRotor.w) "Data in DCmotor format";
    algorithm
      annotation(Inline=true,
        Documentation(info="<html>
<p>
Binding function that maps the data of a
<a href=\"modelica://Modelica.Electrical.Machines.BasicMachines.DCMachines.DC_PermanentMagnet\">DC_PermanentMagnet</a>
motor, collected in a <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.MotorData\">MotorData</a>
record, to the <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorWatching\">DCMotorWatching</a>
record observed by the requirements. The input <code>name</code> is the full name of the motor instance and is stored in
the output record; the armature voltage <code>va</code> and current <code>ia</code> become <code>v</code> and
<code>i</code>, and the rotor speed <code>inertiaRotor.w</code> becomes <code>w</code>. Example call:
</p>
<blockquote><pre>
Components.watchDCMotor(name=\"DCPM_withLosses.dcpm1\",
  obj=Components.MotorData(VaNominal=DCPM_withLosses.dcpm1.VaNominal, ...,
    inertiaRotor=Components.InertiaData(w=DCPM_withLosses.dcpm1.inertiaRotor.w)))
</pre></blockquote>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> <code>MotorData</code> and <code>InertiaData</code> moved from the protected part of this function into the package, so that the call site can build them (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end watchDCMotor;

    block Verify "Check requirements of DC motors"
      import Requirements.Examples.MotorsWithLosses.Components;

      extends Requirements.Interfaces.PartialVerify;

      Components.DCMotorWatching dcmotorWatching[:]=fill(Components.DCMotorWatching(
                                                 name="Unknown",
                                                 VaNominal=100,
                                                 IaNominal=10,
                                                 wNominal=100,
                                                 v=100,
                                                 i=10,
                                                 w=100),0)
        "Vector of DCMotorWatching records"
        annotation (Dialog, Placement(transformation(extent={{-40,20},{-20,40}})));

      Components.DCMotorRequirements dcmotorRequirements[size(dcmotorWatching,1)](
                                                              watch=dcmotorWatching)
        "Requirements of each watched DC motor"
        annotation (Placement(transformation(extent={{-40,-20},{-20,0}})));

      annotation (Documentation(info="<html>
<p>
Block that checks the requirements of a vector of DC motors. The parameter <code>dcmotorWatching</code> is a vector of
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorWatching\">DCMotorWatching</a> records
(default: empty); for each element one
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorRequirements\">DCMotorRequirements</a> block
is instantiated in <code>dcmotorRequirements</code>. The records are usually built with the binding function
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.watchDCMotor\">watchDCMotor</a>, see
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.CheckMotorWithLosses\">CheckMotorWithLosses</a>.
</p>
<p>
The block extends <a href=\"modelica://Requirements.Interfaces.PartialVerify\">PartialVerify</a>, which contains the
<code>inner</code> <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> block and exposes its
parameters; the output <code>satisfaction</code> gives the percentage of satisfied requirements.
</p>
</html>"));
    end Verify;
    annotation (Documentation(info="<html>
<p>
Utility components of the DC motor example:
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.MotorData\">MotorData</a> and
     <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.InertiaData\">InertiaData</a>: the data of a DC
     motor instance as needed by the binding, built at the call site.</li>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.watchDCMotor\">watchDCMotor</a>: binding function
     from MotorData to the observation record.</li>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorWatching\">DCMotorWatching</a>: the
     observation record of a DC motor.</li>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorRequirements\">DCMotorRequirements</a>:
     speed and current requirements of one motor.</li>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.Verify\">Verify</a>: checks the requirements
     of a vector of motors and prints the verdicts.</li>
</ul>
</html>"));
  end Components;
  annotation (Documentation(info="<html>
<p>
Example package that demonstrates how requirements are defined for a type of component (a permanent magnet DC motor)
and attached to the instances of an existing model without modifying it. The model checked is
<a href=\"modelica://Modelica.Electrical.Machines.Examples.DCMachines.DCPM_withLosses\">Modelica.Electrical.Machines.Examples.DCMachines.DCPM_withLosses</a>
with its two DC motors.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.CheckMotorWithLosses\">CheckMotorWithLosses</a> is the
     runnable example: it limits speed and armature current of both motors relative to their nominal values.</li>
<li> <a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components\">Components</a> contains the observation and
     data records, the binding function and the requirement blocks.</li>
</ul>
<p>
The motor data are passed to the binding function as records built with explicit record constructors; the nominal values
in the observation record carry no <code>parameter</code> prefix. The reasons (tool support of the record cast and of
records with parameter components returned by functions) are given in the revisions of
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.MotorData\">MotorData</a>,
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.Components.DCMotorWatching\">DCMotorWatching</a> and
<a href=\"modelica://Requirements.Examples.MotorsWithLosses.CheckMotorWithLosses\">CheckMotorWithLosses</a>.
</p>
</html>"));
end MotorsWithLosses;
