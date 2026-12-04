within Requirements.Examples;
package SimplePumpingSystem
  "Simple example system to demonstrate requirements definition and checking"
  import SI = Modelica.Units.SI;
  model CheckPumpingSystem "Check model PumpingSystem"
    extends Modelica.Icons.Example;
    import
      Requirements.Examples.SimplePumpingSystem.Components.Bindings;
    extends
      Requirements.Examples.SimplePumpingSystem.Components.PumpingSystem;

    inner Verify.PrintViolations printViolations(printSatisfied=true, evaluationTime=2000)
      "Prints the requirement verdicts and writes the log files at the end of the simulation"
      annotation (Placement(transformation(extent={{120,80},{140,100}})));

    SimplePumpingSystem.Components.Checks.TankRequirements tankRequirements(
        observationName="reservoir",
        observation=Bindings.tankObservation_from_OpenTank(
          Components.Checks.Records.Tank(level=reservoir.level)))
      "Level requirements of the reservoir"
      annotation (Placement(transformation(extent={{120,40},{140,60}})));

    SimplePumpingSystem.Components.Checks.PumpRequirements pumpRequirements(
        observationName="pumps",
        observation=Bindings.pumpObservation_from_PrescribedPump(
          Bindings.Records.PrescribedPump(
            N_in=pumps.N_in,
            port_a=Bindings.Records.FluidPort_p(p=pumps.port_a.p),
            port_b=Bindings.Records.FluidPort_p(p=pumps.port_b.p))))
      "Speed and cavitation requirements of the pumps"
      annotation (Placement(transformation(extent={{120,0},{140,20}})));
    Components.Checks.SourceRequirements sourceRequirements1(
        observationName="source",
        observation=Components.Checks.Records.Source(
          p={source.ports[i].p for i in 1:source.nPorts}))
      "Cavitation requirements at the ports of the source"
      annotation (Placement(transformation(extent={{120,-40},{140,-20}})));
    Components.Checks.SourceRequirements sourceRequirements2(
        observationName="sink",
        observation=Components.Checks.Records.Source(
          p={sink.ports[i].p for i in 1:sink.nPorts}))
      "Cavitation requirements at the ports of the sink"
      annotation (Placement(transformation(extent={{120,-82},{140,-62}})));
    annotation(experiment(StopTime=2000, Tolerance=1e-006),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{160,
              100}})),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}})),
      Documentation(info="<html>
<p>
Example that checks the requirements of the drinking water pumping system
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.PumpingSystem\">PumpingSystem</a>, which this
model extends. When the users' valve opens at t = 200 s, the on-off controller turns the pump on and off to keep the
reservoir level around 2 m. The following requirement blocks observe the plant:
</p>
<ul>
<li> <code>tankRequirements</code>
     (<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.TankRequirements\">TankRequirements</a>)
     observes <code>reservoir</code> through
     <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.tankObservation_from_OpenTank\">tankObservation_from_OpenTank</a>:
     the level stays within 1.8 m to 2.21 m and is not below 2.0 m for more than 300 s.</li>
<li> <code>pumpRequirements</code>
     (<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.PumpRequirements\">PumpRequirements</a>)
     observes <code>pumps</code> through
     <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.pumpObservation_from_PrescribedPump\">pumpObservation_from_PrescribedPump</a>:
     the speed is at most 1000 rev/min and the pressures at both ports are at least 100 Pa.</li>
<li> <code>sourceRequirements1</code> and <code>sourceRequirements2</code>
     (<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.SourceRequirements\">SourceRequirements</a>)
     check that the pressures at the ports of <code>source</code> and <code>sink</code> are at least 100 Pa.</li>
</ul>
<p>
The observation records are built at the call site with explicit record constructors (see the revisions). Simulate for
2000 s; the <code>inner</code> <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> block
(with <code>evaluationTime</code> = 2000 s) prints the violated, untested and satisfied requirements at the end of the
run and writes them to <code>CheckPumpingSystem_log.txt</code> and <code>CheckPumpingSystem_log.html</code>.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> The observation records are built with explicit record constructors from <code>reservoir</code>, <code>pumps</code>, <code>source</code> and <code>sink</code>, which are no longer passed to the binding functions themselves (a Dymola extension; the record cast of the Modelica Language Specification, section 12.6.1, is implemented by Dymola alone). The source and sink observations use the <code>Source</code> record constructor directly: OpenModelica 1.27 returns zeros from a function whose result is a record with an array component when the call has parameter variability, as a fixed boundary's pressures have (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end CheckPumpingSystem;
  extends Modelica.Icons.ExamplesPackage;


  package Components "Utility components needed for example"
    extends Modelica.Icons.UtilitiesPackage;

    model PumpingSystem "Model of a pumping system for drinking water"
      extends Modelica.Icons.Example;
      extends Modelica.Fluid.Examples.PumpingSystem(pumps(p_b_start=600000, T_start=system.T_start));
    equation

      annotation (Documentation(info="<html>
<p>
Water is pumped from a source by a pump (fitted with check valves), through a pipe whose outlet is 50 m higher than the source, into a reservoir. The users are represented by an equivalent valve, connected to the reservoir.
</p>
<p>
The water controller is a simple on-off controller, regulating on the gauge pressure measured at the base of the tower; the output of the controller is the rotational speed of the pump, which is represented by the output of a first-order system. A small but nonzero rotational speed is used to represent the standby state of the pumps, in order to avoid singularities in the flow characteristic.
</p>
<p>
Simulate for 2000 s. When the valve is opened at time t=200, the pump starts turning on and off to keep the reservoir level around 2 meters, which roughly corresponds to a gauge pressure of 200 mbar.
</p>

<p><blockquote>
<img src=\"modelica://Modelica/Resources/Images/Fluid/Examples/PumpingSystem.png\" border=\"1\"
     alt=\"PumpingSystem.png\">
</blockquote></p>
</html>", revisions="<html>
<ul>
<li><i>Jan 2009</i>
    by R&uuml;diger Franke:<br>
       Reduce diameters of pipe and reservoir ports; use separate port for measurement of reservoirPressure, avoiding disturbances due to pressure losses.</li>
<li><i>1 Oct 2007</i>
    by <a href=\"mailto:francesco.casella@polimi.it\">Francesco Casella</a>:<br>
       Parameters updated.</li>
<li><i>2 Nov 2005</i>
    by <a href=\"mailto:francesco.casella@polimi.it\">Francesco Casella</a>:<br>
       Created.</li>
</ul>
</html>"),
        experiment(StopTime=2000, Interval=0.4, Tolerance=1e-006));
    end PumpingSystem;

    package Checks "Requirement blocks and their observation records"
      package Records
        "Records containing observation variables needed by the Requirement models"
           extends Modelica.Icons.Package;
         record Tank "Observation variables from a tank"
           extends Modelica.Icons.Record;
          SI.Height level "Tank level" annotation (Dialog);
           annotation (Documentation(info="<html>
<p>
Observation record with the variable of a tank that the requirements in
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.TankRequirements\">TankRequirements</a>
need: the fluid <code>level</code> in the tank (in m). In
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.CheckPumpingSystem\">CheckPumpingSystem</a> it is built with
the explicit record constructor <code>Tank(level=reservoir.level)</code> and passed through the binding function
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.tankObservation_from_OpenTank\">tankObservation_from_OpenTank</a>.
</p>
</html>"));
         end Tank;

         record Pump "Observation variables from a pump"
            import NonSI = Modelica.Units.NonSI;
            extends Modelica.Icons.Record;

            NonSI.AngularVelocity_rpm speed "Pump speed";
          SI.AbsolutePressure p_port_a "Pressure at port_a"
            annotation (Dialog);
          SI.AbsolutePressure p_port_b "Pressure at port_b"
            annotation (Dialog);
           annotation (Documentation(info="<html>
<p>
Observation record with the variables of a pump that the requirements in
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.PumpRequirements\">PumpRequirements</a>
need: the pump <code>speed</code> in rpm and the absolute pressures <code>p_port_a</code> and <code>p_port_b</code> at its
two ports. It is filled from the variables of a
<a href=\"modelica://Modelica.Fluid.Machines.PrescribedPump\">PrescribedPump</a> by the binding function
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.pumpObservation_from_PrescribedPump\">pumpObservation_from_PrescribedPump</a>,
which renames the pump's variables to the names used by the requirements.
</p>
</html>"));
         end Pump;

         record Source "Observation variables from a source component"
            import NonSI = Modelica.Units.NonSI;
            extends Modelica.Icons.Record;

          SI.AbsolutePressure p[:] "Pressures at vector port"
            annotation (Dialog);
           annotation (Documentation(info="<html>
<p>
Observation record of a source or sink component: the vector <code>p</code> of the absolute pressures at its ports,
needed by
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.SourceRequirements\">SourceRequirements</a>.
The size of <code>p</code> follows from the observed component. In
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.CheckPumpingSystem\">CheckPumpingSystem</a> it is built
directly, <code>Source(p={source.ports[i].p for i in 1:source.nPorts})</code>, without a binding function
(see <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.Records\">Bindings.Records</a> for the reason).
</p>
</html>"));
         end Source;
        annotation (Documentation(info="<html>
<p>
Records that contain the observation variables needed by the requirement blocks of package
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks\">Checks</a>. They are the interface
between the plant model and the requirements: the requirement blocks read only these records, which are filled from the
plant at the call site, directly or through a binding function of
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings\">Bindings</a>.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Tank\">Tank</a>: tank level.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Pump\">Pump</a>: pump speed and port pressures.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Source\">Source</a>: pressures at the ports of a source or sink.</li>
</ul>
</html>"));
      end Records;
       extends Modelica.Icons.Package;

      block TankRequirements "Requirements for a Tank"
        extends Requirements.Interfaces.PartialRequirements;

        parameter SI.Height levelMax=2.21
          "Maximum allowed level";
        parameter SI.Height levelMin=1.8 "Minimum allowed level";
        parameter SI.Height limLevel=2.0
          "Level cannot be lower as LimLevel for more as LimDuration";
        parameter SI.Time limDuration=300
          "Maximum allowed duration for LimLevel";

        input Records.Tank observation
          "Observation variables record from a tank" annotation (Dialog(group=
                "Observation variables"), Placement(transformation(extent={{-100,
                  80},{-80,100}})));

        Modelica.Blocks.MathBoolean.Not not1
          "True unless the level has been below limLevel for longer than limDuration"
          annotation (Placement(transformation(extent={{2,6},{10,14}})));
        Requirements.Verify.BooleanRequirement R_InBand(text="Tank level must be within given bounds")
          "Requirement: the tank level is within [levelMin, levelMax]"
          annotation (Placement(transformation(extent={{20,50},{80,70}})));
        Requirements.Verify.BooleanRequirement R_LimLevel(text="Tank level cannot be below " + String(limLevel) +
                                                                         " m for more as " + String(limDuration) + " s")
          "Requirement: the tank level is not below limLevel for longer than limDuration"
          annotation (Placement(transformation(extent={{20,0},{80,20}})));
        Sources.RealExpression o_level(y=observation.level)
          "Observed tank level"
          annotation (Placement(transformation(extent={{-100,50},{-60,70}})));
        LogicalBlocks.WithinBand band1(u_max=levelMax, u_min=levelMin)
          "True while the level is within [levelMin, levelMax]"
          annotation (Placement(transformation(extent={{-40,50},{0,70}})));
        LogicalBlocks.DelayedRising delayedRising1(duration=limDuration, u=
              observation.level < limLevel)
          "True once the level has been below limLevel for longer than limDuration"
          annotation (Placement(transformation(extent={{-50,0},{-10,20}})));
      equation
        connect(not1.y, R_LimLevel.u) annotation (Line(
            points={{10.8,10},{18,10}},
            color={255,0,255},
            smooth=Smooth.None));
        connect(o_level.y, band1.u) annotation (Line(
            points={{-59,60},{-42,60}},
            color={0,0,127},
            smooth=Smooth.None));
        connect(band1.y, R_InBand.u) annotation (Line(
            points={{1,60},{18,60}},
            color={255,0,255},
            smooth=Smooth.None));
        connect(not1.u, delayedRising1.y)
          annotation (Line(points={{0.4,10},{-4,10},{-9,10}}, color={255,0,255}));
        annotation (Documentation(info="<html>
<p>
Requirements for a tank of the pumping system. The input <code>observation</code> is a
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Tank\">Tank</a> record with the tank
<code>level</code>. Two requirements are checked:
</p>
<ul>
<li> <b>R_InBand</b>: the level stays within <code>[levelMin, levelMax]</code> (defaults 1.8 m and 2.21 m),
     checked with <a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">WithinBand</a>.</li>
<li> <b>R_LimLevel</b>: the level is not below <code>limLevel</code> (default 2.0 m) for longer than
     <code>limDuration</code> (default 300 s). <a href=\"modelica://Requirements.LogicalBlocks.DelayedRising\">DelayedRising</a>
     becomes true once <code>level &lt; limLevel</code> has held for <code>limDuration</code>, and its negation is the
     checked property.</li>
</ul>
<p>
The block extends <a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>; its
parameter <code>observationName</code> names the observed tank and is shown in the icon.
</p>
</html>"),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                  -100},{100,100}}), graphics), Icon(coordinateSystem(
                preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
                Rectangle(
                  extent={{-4,52},{90,-18}},
                  lineColor={255,255,255},
                  fillColor={255,255,255},
                  fillPattern=FillPattern.VerticalCylinder),
                Rectangle(
                  extent={{-4,-48},{90,16}},
                  lineColor={0,0,0},
                  fillColor={85,170,255},
                  fillPattern=FillPattern.VerticalCylinder)}));
      end TankRequirements;

      block PumpRequirements "Requirements for one pump"
        import NonSI = Modelica.Units.NonSI;
        extends Requirements.Interfaces.PartialRequirements;

        parameter Real max_rpm(unit="rev/min") = 1000 "Maximum pump speed";
        parameter SI.Pressure p_min=100 "Cavitation pressure";

        input Records.Pump observation
          "Observation variables record from a pump" annotation (Dialog(group=
                "Observation variables"), Placement(transformation(extent={{-100,
                  80},{-80,100}})));

        Requirements.Verify.BooleanRequirement R_speedMax(text="Pump speed is limited by " + String(max_rpm) + " rpm")
          "Requirement: the pump speed does not exceed max_rpm"
          annotation (Placement(transformation(extent={{20,50},{80,70}})));
        Requirements.Verify.BooleanRequirement R_cavPortA(text="Pump must not cavitate at port_a")
          "Requirement: the pressure at port_a is at least p_min"
          annotation (Placement(transformation(extent={{20,20},{80,40}})));
        Requirements.Verify.BooleanRequirement R_cavPortB(text="Pump must not cavitate at port_b")
          "Requirement: the pressure at port_b is at least p_min"
          annotation (Placement(transformation(extent={{20,-20},{80,0}})));
        Sources.BooleanExpression p_speed(y=observation.speed <= max_rpm)
          "True while the pump speed is at most max_rpm"
          annotation (Placement(transformation(extent={{-90,50},{-40,70}})));
        Sources.BooleanExpression p_pa(y=observation.p_port_a >= p_min)
          "True while the pressure at port_a is at least p_min"
          annotation (Placement(transformation(extent={{-88,20},{-40,40}})));
        Sources.BooleanExpression p_pb(y=observation.p_port_b >= p_min)
          "True while the pressure at port_b is at least p_min"
          annotation (Placement(transformation(extent={{-88,-20},{-40,0}})));
      equation
        connect(p_speed.y, R_speedMax.u) annotation (Line(
            points={{-38.75,60},{18,60}},
            color={255,0,255},
            smooth=Smooth.None));
        connect(p_pa.y, R_cavPortA.u) annotation (Line(
            points={{-38.8,30},{18,30}},
            color={255,0,255},
            smooth=Smooth.None));
        connect(p_pb.y, R_cavPortB.u) annotation (Line(
            points={{-38.8,-10},{18,-10}},
            color={255,0,255},
            smooth=Smooth.None));
        annotation (Documentation(info="<html>
<p>
Requirements for a pump of the pumping system. The input <code>observation</code> is a
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Pump\">Pump</a> record with the pump
speed and the pressures at both ports. Three requirements are checked:
</p>
<ul>
<li> <b>R_speedMax</b>: the pump speed does not exceed <code>max_rpm</code> (default 1000 rev/min).</li>
<li> <b>R_cavPortA</b> and <b>R_cavPortB</b>: the pump does not cavitate, i.e., the absolute pressure at
     <code>port_a</code> and at <code>port_b</code> is at least <code>p_min</code> (default 100 Pa).</li>
</ul>
<p>
Each property is a Boolean expression of the observation fed into a
<a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a>. The block extends
<a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>; its parameter
<code>observationName</code> names the observed pump.
</p>
</html>"),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                  -100},{100,100}}), graphics), Icon(coordinateSystem(
                preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
                Bitmap(extent={{-18,50},{90,-52}}, fileName="modelica://Requirements/Resources/Images/Examples/PumpingSystem/pump.png")}));
      end PumpRequirements;

      block SourceRequirements "Requirements for a Source component"
        import NonSI = Modelica.Units.NonSI;
        extends Requirements.Interfaces.PartialRequirements;

        parameter SI.Pressure p_min=100 "Cavitation pressure";
        input Records.Source observation
          "Observation variables record from a source" annotation (Dialog(group=
               "Observation variables"), Placement(transformation(extent={{-100,
                  80},{-80,100}})));

        Requirements.Verify.BooleanRequirement R_source[size(observation.p,1)](
           each text="Fixed boundary must not cavitate at port")
          "Requirements: the pressure at every port is at least p_min";
      equation
        for i in 1:size(observation.p,1) loop
           R_source[i].u = observation.p[i] >= p_min;
        end for;

        annotation (Documentation(info="<html>
<p>
Requirements for a source or sink component (for example a
<a href=\"modelica://Modelica.Fluid.Sources.FixedBoundary\">FixedBoundary</a>) of the pumping system. The input
<code>observation</code> is a
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Source\">Source</a> record with the
absolute pressures <code>p</code> at the ports of the component. For every port one
<a href=\"modelica://Requirements.Verify.BooleanRequirement\">BooleanRequirement</a> in the vector <code>R_source</code>
checks that the fluid does not cavitate there, i.e., that the pressure is at least <code>p_min</code> (default 100 Pa).
The number of requirements follows from the size of the observation. The block extends
<a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>; its parameter
<code>observationName</code> names the observed component.
</p>
</html>"),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                  -100},{100,100}}), graphics), Icon(coordinateSystem(
                preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
                                                         Ellipse(
                extent={{-4,30},{84,-58}},
                lineColor={0,0,0},
                fillPattern=FillPattern.Sphere,
                fillColor={0,127,255})}));
      end SourceRequirements;
      annotation (Documentation(info="<html>
<p>
Requirement blocks of the pumping system example and the observation records they read. Each block extends
<a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>, has an
<code>observation</code> input record and is independent of the Modelica.Fluid component it observes.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.TankRequirements\">TankRequirements</a>:
     level band and limited duration below a level.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.PumpRequirements\">PumpRequirements</a>:
     maximum speed and no cavitation at both ports.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.SourceRequirements\">SourceRequirements</a>:
     no cavitation at the ports of a source or sink.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records\">Records</a>:
     the observation records.</li>
</ul>
</html>"));
    end Checks;

    package Bindings
      "Functions to map variables from the target to the requirement component"
      package Records
        "Records containing observation variables used as inputs to the binding functions"
           extends Modelica.Icons.Package;
         record FluidPort_p
          "Observation variables from a Modelica.Fluid.Interfaces.FluidPort component (only pressure p)"
            extends Modelica.Icons.Record;

          SI.AbsolutePressure p
            "Thermodynamic pressure in the connection point";
           annotation (Documentation(info="<html>
<p>
Observation record with the only variable of a
<a href=\"modelica://Modelica.Fluid.Interfaces.FluidPort\">Modelica.Fluid.Interfaces.FluidPort</a> that the pump requirements
need: the thermodynamic pressure <code>p</code> in the connection point. It is a component of
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.Records.PrescribedPump\">PrescribedPump</a>
and is built at the call site with the explicit record constructor, e.g. <code>FluidPort_p(p=pumps.port_a.p)</code>.
</p>
</html>"));
         end FluidPort_p;

         record PrescribedPump
          "Observation variables from a Modelica.Fluid.Machines.PrescribedPump component"
            import NonSI = Modelica.Units.NonSI;
            extends Modelica.Icons.Record;

            NonSI.AngularVelocity_rpm N_in "Pump speed";
          Bindings.Records.FluidPort_p port_a "Connector variables at port_a";
          Bindings.Records.FluidPort_p port_b "Connector variables at port_b";
           annotation (Documentation(info="<html>
<p>
Input record of the binding function
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.pumpObservation_from_PrescribedPump\">pumpObservation_from_PrescribedPump</a>:
the variables of a <a href=\"modelica://Modelica.Fluid.Machines.PrescribedPump\">Modelica.Fluid.Machines.PrescribedPump</a>
that the pump requirements observe, with the names they have in the pump model: the speed input <code>N_in</code> in rpm
and the pressures of the connectors <code>port_a</code> and <code>port_b</code>
(<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.Records.FluidPort_p\">FluidPort_p</a>).
</p>
</html>"));
         end PrescribedPump;
           annotation (Documentation(info="<html>
<p>These records are filled at the call site with explicit record constructors,
e.g. <code>PrescribedPump(N_in=pumps.N_in, port_a=FluidPort_p(p=pumps.port_a.p), ...)</code>.
The Modelica Language Specification (section 12.6.1, casting to record) also
allows the short form <code>PrescribedPump(pumps)</code>, and Dymola accepts it;
OpenModelica 1.27 and Modelon Impact (OCT) do not, nor do they accept passing
the instance itself. The explicit constructor is what all three run
(measured 2026-09-14).</p>
<p>The source and sink observations are built directly as
<code>Checks.Records.Source(p={source.ports[i].p for i in 1:source.nPorts})</code>,
without a binding function: OpenModelica 1.27 silently returns zeros from a
function whose result is a record with an array component when the call has
parameter variability, which a fixed boundary's pressures have.</p>
</html>"));
      end Records;
       extends Modelica.Icons.Package;

      function tankObservation_from_OpenTank
        "Map OpenTank variables to Tank observations record"
        extends Modelica.Icons.Function;
        input Checks.Records.Tank openTank
          "Observation variables from an OpenTank";
        output Checks.Records.Tank tankObservation=openTank
          "OpenTank observation variables in requirements model";
      algorithm

         annotation(Documentation(info="<html>
<p>
Binding function that maps the variables of a
<a href=\"modelica://Modelica.Fluid.Vessels.OpenTank\">Modelica.Fluid.Vessels.OpenTank</a> to the
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Tank\">Tank</a> observation record of
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.TankRequirements\">TankRequirements</a>.
Since the names in the tank model and in the observation record are identical (<code>level</code>), the output is a copy
of the input. The input record is built at the call site with the explicit record constructor:
</p>
<blockquote><pre>
observation = Bindings.tankObservation_from_OpenTank(
                Components.Checks.Records.Tank(level=reservoir.level))
</pre></blockquote>
<p>
The function is <code>Inline=true</code> and has no algorithm; it documents and isolates the binding between the
plant model and the requirement.
</p>
</html>"),
          Inline=true);
      end tankObservation_from_OpenTank;

      function pumpObservation_from_PrescribedPump
        "Map PrescribedPump variables to pump observations record"
        extends Modelica.Icons.Function;
        input Bindings.Records.PrescribedPump prescribedPump
          "Observation variables from a PrescribedPump";
        output Checks.Records.Pump pumpObservation=Checks.Records.Pump(
            speed=prescribedPump.N_in,
            p_port_a=prescribedPump.port_a.p,
            p_port_b=prescribedPump.port_b.p)
          "Pump observation variables in requirements model";
      algorithm

         annotation(Documentation(info="<html>
<p>
Binding function that maps the variables of a
<a href=\"modelica://Modelica.Fluid.Machines.PrescribedPump\">Modelica.Fluid.Machines.PrescribedPump</a>, collected in the
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.Records.PrescribedPump\">Bindings.Records.PrescribedPump</a>
record, to the
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.Records.Pump\">Pump</a> observation record of
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks.PumpRequirements\">PumpRequirements</a>:
</p>
<blockquote><pre>
speed    = prescribedPump.N_in
p_port_a = prescribedPump.port_a.p
p_port_b = prescribedPump.port_b.p
</pre></blockquote>
<p>
The renaming is the actual binding: the requirement block uses its own names and does not depend on the pump model.
The function is <code>Inline=true</code>. See
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.CheckPumpingSystem\">CheckPumpingSystem</a> for the call.
</p>
</html>"),
          Inline=true);
      end pumpObservation_from_PrescribedPump;
      annotation (Documentation(info="<html>
<p>
Binding functions that map the variables of the Modelica.Fluid components of the plant to the observation records of
the requirement blocks in
<a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks\">Checks</a>. Keeping the binding in a
function decouples the requirement definition from the plant model: the requirement blocks use their own variable names,
and only the binding function knows the names of the plant component.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.tankObservation_from_OpenTank\">tankObservation_from_OpenTank</a>:
     OpenTank to Tank observation.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.pumpObservation_from_PrescribedPump\">pumpObservation_from_PrescribedPump</a>:
     PrescribedPump to Pump observation.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings.Records\">Records</a>:
     the input records of the binding functions, built at the call site.</li>
</ul>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> <code>SourceObservation_from_PartialSource</code> and <code>Records.PartialSource</code> removed; <code>CheckPumpingSystem</code> builds the source observations with the <code>Checks.Records.Source</code> constructor (see there) (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
    end Bindings;
    annotation (Documentation(info="<html>
<p>
Utility components of the pumping system example:
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.PumpingSystem\">PumpingSystem</a>: the plant,
     <a href=\"modelica://Modelica.Fluid.Examples.PumpingSystem\">Modelica.Fluid.Examples.PumpingSystem</a> with modified
     start values of the pumps. It can be simulated on its own.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Checks\">Checks</a>: the requirement blocks
     for tanks, pumps and sources, and their observation records.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components.Bindings\">Bindings</a>: the functions
     that map the variables of the Modelica.Fluid components to the observation records.</li>
</ul>
</html>"));
  end Components;
  annotation (Documentation(info="<html>
<p>
Simple example system that demonstrates how requirements are defined independently of a plant model, bound to its
components and checked during the simulation. The plant is the drinking water pumping system of
<a href=\"modelica://Modelica.Fluid.Examples.PumpingSystem\">Modelica.Fluid.Examples.PumpingSystem</a>: a pump with an on-off
pressure controller fills a reservoir 50 m above the source, and a valve representing the users drains it.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.CheckPumpingSystem\">CheckPumpingSystem</a> is the
     runnable example with the requirements on the reservoir, the pumps, the source and the sink.</li>
<li> <a href=\"modelica://Requirements.Examples.SimplePumpingSystem.Components\">Components</a> contains the plant model,
     the requirement blocks with their observation records, and the binding functions.</li>
</ul>
</html>"));
end SimplePumpingSystem;
