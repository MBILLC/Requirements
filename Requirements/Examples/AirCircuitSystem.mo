within Requirements.Examples;
package AirCircuitSystem
  "Simple air circuit example system to demonstrate requirements definition, binding and checking"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.ExamplesPackage;

  model CheckAirCircuitSystem
    "Air circuit system with the pressure and temperature requirements of pipe2 bound and checked"
    extends Modelica.Icons.Example;
    extends Components.AirCircuitSystem_B;
    inner Verify.PrintViolations printViolations(evaluationTime=1)
      "Prints the requirement verdicts and writes the log files at the end of the simulation"
      annotation (Placement(transformation(extent={{40,80},{60,100}})));
    Components.Checks.PipeRequirements pipe2Requirements(
      observationName="pipe2",
      observation=Components.Bindings.pipeObservation_from_DynamicPipe(
        Components.Checks.Records.MediumVector(mediums={
          Components.Checks.Records.Medium(p=pipe2.mediums[i].p, T=pipe2.mediums[i].T)
          for i in 1:pipe2.nNodes})),
      pMax=200000)
      "Pressure and temperature requirements of every node of pipe2"
      annotation (Placement(transformation(extent={{40,40},{60,60}})));
    annotation (Documentation(info="<html>
<p>
Example that demonstrates the three steps of requirement checking with the Requirements library:
requirement <b>definition</b>, <b>binding</b> to a plant model and <b>checking</b> during simulation.
</p>
<ul>
<li> The plant is the air circuit
     <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.AirCircuitSystem_B\">AirCircuitSystem_B</a>,
     inherited by this model.</li>
<li> The requirements are defined in
     <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeRequirements\">PipeRequirements</a>:
     in every node of a pipe the pressure shall stay below <code>pMax</code> (here set to 200000 Pa) and the
     temperature shall be within <code>[Tmin, Tmax]</code> (default 255 K to 300 K).</li>
<li> The binding function
     <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Bindings.pipeObservation_from_DynamicPipe\">pipeObservation_from_DynamicPipe</a>
     maps the medium states of <code>pipe2</code> to the observation record of the requirement block
     <code>pipe2Requirements</code>. Its argument, a
     <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.MediumVector\">MediumVector</a>
     record, is built at the call site with explicit record constructors from the pressure <code>p</code> and
     temperature <code>T</code> of every medium model <code>pipe2.mediums[i]</code>.</li>
<li> The <code>inner</code> <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> block prints
     the verdicts of the 10 requirements (2 per node of <code>pipe2</code>) at the end of the simulation and writes
     them to the log files.</li>
</ul>
<p>
The example runs for 1 s (StopTime), and <code>printViolations.evaluationTime</code> is set to the same instant.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> The pipe instance <code>pipe2</code> is no longer passed to <code>pipeObservation_from_DynamicPipe</code>; the call site builds the
    <code>MediumVector</code> record with explicit record constructors from <code>pipe2.mediums[i].p</code> and <code>pipe2.mediums[i].T</code>.
    Passing the instance (record cast) was rejected by Modelon Impact (\"Accesses to composite components other than records are not allowed\")
    and OpenModelica 1.27 (type mismatch). <code>experiment(StopTime=1)</code> and <code>printViolations.evaluationTime=1</code> are now
    explicit (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
    experiment(StopTime=1));
  end CheckAirCircuitSystem;

  package Components "Utility components needed for example"
    extends Modelica.Icons.UtilitiesPackage;

    model AirCircuitSystem_B "Behavioral model ofair circuit system"
      extends Modelica.Icons.Example;

      inner Modelica.Fluid.System system
        "System wide properties and defaults (ambient pressure and temperature)"
        annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
      Modelica.Fluid.Pipes.DynamicPipe pipe2(
        redeclare package Medium = Medium,
        modelStructure=Modelica.Fluid.Types.ModelStructure.a_vb,
        length=0.1,
        diameter=0.03,
        nNodes=5)
        "Dynamic pipe with 5 nodes whose medium states are observed by the requirements"
        annotation (Placement(transformation(extent={{-46,0},{-26,20}})));
      Modelica.Fluid.Sources.FixedBoundary boundary2(
        redeclare package Medium = Medium,
        use_T=false,
        nPorts=1) "Fixed boundary at the inlet of pipe2"
        annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
      Modelica.Fluid.Sources.FixedBoundary boundary1(
        redeclare package Medium = Medium,
        use_T=false,
        nPorts=1) "Fixed boundary at the outlet of pipe1"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=180,
            origin={42,10})));
      replaceable package Medium = Modelica.Media.Air.SimpleAir
        "Medium in the air circuit"
        annotation (Documentation(info="<html>
<p>
Medium of the air circuit, used by both pipes and both boundaries. The default is
<a href=\"modelica://Modelica.Media.Air.SimpleAir\">Modelica.Media.Air.SimpleAir</a>, an ideal gas model of air
without moisture. The package is replaceable, so that the circuit can be simulated with another air model,
for example a moist air medium, without changing the requirements: they observe only pressure and temperature.
</p>
</html>"));
      Modelica.Fluid.Pipes.StaticPipe  pipe1(
        redeclare package Medium = Medium,
        length=0.15,
        diameter=0.03)
        "Static pipe between pipe2 and boundary1"
        annotation (Placement(transformation(extent={{-8,0},{12,20}})));
    equation
      connect(pipe2.port_b, pipe1.port_a)
        annotation (Line(points={{-26,10},{-16,10},{-8,10}},
                                                        color={0,127,255}));
      connect(pipe1.port_b, boundary1.ports[1])
        annotation (Line(points={{12,10},{22,10},{32,10}},
                                                        color={0,127,255}));
      connect(boundary2.ports[1], pipe2.port_a)
        annotation (Line(points={{-60,10},{-53,10},{-46,10}}, color={0,127,255}));
      annotation (Documentation(info="<html>
<p>
Behavioral model of a simple air circuit, the plant of the example
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.CheckAirCircuitSystem\">CheckAirCircuitSystem</a>.
It contains no requirements. Air (replaceable package <code>Medium</code>, default
<a href=\"modelica://Modelica.Media.Air.SimpleAir\">Modelica.Media.Air.SimpleAir</a>) flows from the fixed boundary
<code>boundary2</code> through the dynamic pipe <code>pipe2</code> (length 0.1 m, diameter 0.03 m, 5 nodes,
model structure <code>a_vb</code>) and the static pipe <code>pipe1</code> (length 0.15 m, diameter 0.03 m) into the fixed
boundary <code>boundary1</code>. Both boundaries prescribe their default pressure (<code>use_T=false</code>), and
<code>system</code> provides the ambient conditions and defaults.
</p>
<p>
The medium states of <code>pipe2</code> are the variables that the requirements observe. The model can be simulated
on its own to inspect the plant behaviour without any requirement block.
</p>
</html>"),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}})));
    end AirCircuitSystem_B;

    package Checks "Requirement blocks and their observation records"
       extends Modelica.Icons.Package;

      package Records
        "Records containing observation variables needed by the Requirement models"
           extends Modelica.Icons.Package;

        record Medium "Observation variables from a medium"
          extends Modelica.Icons.Record;
          SI.Pressure p "Medium pressure" annotation (Dialog);
          SI.Temperature T "Medium temperature"
            annotation (Dialog);
          annotation (Documentation(info="<html>
<p>
Observation record with the variables of one medium state (one node of a pipe) that the requirements in
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeNodeRequirements\">PipeNodeRequirements</a>
need: the pressure <code>p</code> and the temperature <code>T</code>. A vector of these records forms
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.MediumVector\">MediumVector</a>,
which is filled from the medium models of a pipe by the binding function
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Bindings.pipeObservation_from_DynamicPipe\">pipeObservation_from_DynamicPipe</a>.
</p>
</html>"));
        end Medium;

        record MediumVector
          "Observation variables from a vector of medium properties"
          extends Modelica.Icons.Record;
          Medium mediums[:] "Vector of medium properties" annotation(Dialog);
          annotation (Documentation(info="<html>
<p>
Observation record of a whole pipe: the vector <code>mediums</code> of
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.Medium\">Medium</a> records, one per pipe
node, each with pressure <code>p</code> and temperature <code>T</code>. Its size is not fixed in the record; it follows
from the observed pipe (5 nodes for <code>pipe2</code> of
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.AirCircuitSystem_B\">AirCircuitSystem_B</a>).
It is the input of
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeRequirements\">PipeRequirements</a>,
which instantiates one node requirement block per element.
</p>
</html>"));
        end MediumVector;
        annotation (Documentation(info="<html>
<p>
Records that contain the observation variables needed by the requirement blocks of package
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks\">Checks</a>. They form the interface between the
plant model and the requirements: a binding function in
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Bindings\">Bindings</a> fills them from the plant,
and the requirement blocks only see these records.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.Medium\">Medium</a>:
     pressure and temperature of one medium state.</li>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.MediumVector\">MediumVector</a>:
     vector of Medium records, one per pipe node.</li>
</ul>
</html>"));
      end Records;

      block PipeRequirements "Requirements for a Pipe"
         extends Requirements.Interfaces.PartialRequirements;

        parameter SI.Pressure pMax=1e5
          "Maximal allowed pressure";
        parameter SI.Temperature Tmin=255
          "Minimum pipe temperature";
        parameter SI.Temperature Tmax=300
          "Maximum pipe temperature";

        input Records.MediumVector observation
          "Observation variables record from a pipe"
          annotation (Dialog(group="Observation variables"), Placement(transformation(
                extent={{-100,80},{-80,100}})));

        PipeNodeRequirements mediums[size(observation.mediums,1)](observation=observation.mediums,
          each pMax=pMax, each Tmin=Tmin, each Tmax=Tmax)
          "Requirements of every observed pipe node"
          annotation (Placement(transformation(extent={{-60,60},{-40,80}})));
        annotation (Documentation(info="<html>
<p>
Requirements for a whole pipe of the air distribution circuit. The input <code>observation</code> is a
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.MediumVector\">MediumVector</a>
record with the pressure and temperature of every pipe node; the block contains a vector
<code>mediums</code> of
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeNodeRequirements\">PipeNodeRequirements</a>,
one per node, sized from the observation. The parameters <code>pMax</code> (maximum pressure),
<code>Tmin</code> and <code>Tmax</code> (temperature range) are propagated to every node.
</p>
<p>
The block extends <a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>:
its parameter <code>observationName</code> names the observed instance (e.g. <code>\"pipe2\"</code>) and is shown in
the icon. Typical use is
</p>
<blockquote><pre>
Components.Checks.PipeRequirements pipe2Requirements(
  observationName=\"pipe2\",
  observation=Components.Bindings.pipeObservation_from_DynamicPipe(
    Components.Checks.Records.MediumVector(mediums={
      Components.Checks.Records.Medium(p=pipe2.mediums[i].p, T=pipe2.mediums[i].T)
      for i in 1:pipe2.nNodes})),
  pMax=200000);
</pre></blockquote>
</html>"),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                  -100},{100,100}}), graphics), Icon(coordinateSystem(
                preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
              Rectangle(
                extent={{-16,20},{92,-26}},
                lineColor={0,0,0},
                fillPattern=FillPattern.HorizontalCylinder,
                fillColor={0,127,255}),
              Ellipse(
                extent={{86,14},{96,-19}},
                lineColor={0,0,0},
                fillColor={0,0,0},
                fillPattern=FillPattern.Solid),
              Ellipse(
                extent={{-22,14},{-12,-19}},
                lineColor={0,0,0},
                fillColor={0,0,0},
                fillPattern=FillPattern.Solid)}));
      end PipeRequirements;

      block PipeNodeRequirements "Requirements for a a node of a pipe"
         extends Modelica.Blocks.Icons.Block;
        parameter SI.Pressure pMax=1e5
          "Maximal allowed pressure";
        parameter SI.Temperature Tmin=255
          "Minimum pipe temperature";
        parameter SI.Temperature Tmax=300
          "Maximum pipe temperature";

        input Records.Medium observation
          "Observation variables record for a node of a pipe"
          annotation (Dialog(group="Observation variables"), Placement(transformation(
                extent={{-100,80},{-80,100}})));

        Requirements.Verify.BooleanRequirement R_pMax(text="The maximal pressure in a pipe of
the air distribution circuit shall not
exceed " + String(Modelica.Units.Conversions.to_bar(pMax)) + " bar")
          "Requirement: the pressure in the node does not exceed pMax"
          annotation (Placement(transformation(extent={{20,40},{80,60}})));
        Requirements.LogicalBlocks.LessThreshold lt1(threshold=
              pMax) "True while the node pressure is below pMax"
          annotation (Placement(transformation(extent={{-38,40},{2,60}})));
        Sources.RealExpression                 PipePressure(y=observation.p)
          "Observed pressure of the pipe node"
          annotation (Placement(transformation(extent={{-94,40},{-54,60}})));

         Requirements.Verify.BooleanRequirement R_InBand1(text="The operating temperature range
of a pipe shall be between
" + String(Modelica.Units.Conversions.to_degC(Tmin)) + " °C and " + String(Modelica.Units.Conversions.to_degC(Tmax)) + " °C
(cruising in ISA conditions).")
           "Requirement: the temperature of the node is between Tmin and Tmax"
           annotation (Placement(transformation(extent={{20,0},{80,20}})));
         Requirements.LogicalBlocks.WithinBand band2(u_max=Tmax, u_min=
             Tmin)
           "True while the node temperature is within [Tmin, Tmax]"
           annotation (Placement(transformation(extent={{-38,0},{2,20}})));
         Sources.RealExpression                 PipeTemperature(y=observation.T)
           "Observed temperature of the pipe node"
           annotation (Placement(transformation(extent={{-94,0},{-54,20}})));
      equation
        connect(PipePressure.y,lt1. u)
          annotation (Line(points={{-53,50},{-53,50},{-40,50}},   color={0,0,127}));
        connect(lt1.y,R_pMax. u)
          annotation (Line(points={{3,50},{10.5,50},{18,50}},color={255,0,255}));
         connect(PipeTemperature.y,band2. u) annotation (Line(points={{-53,10},{-53,10},
                {-40,10}},        color={0,0,127}));
         connect(band2.y, R_InBand1.u)
           annotation (Line(points={{3,10},{10.5,10},{18,10}}, color={255,0,255}));
        annotation (Documentation(info="<html>
<p>
Requirements for a single node (control volume) of a pipe of the air distribution circuit.
The input <code>observation</code> is a
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.Medium\">Medium</a> record with the
pressure <code>p</code> and temperature <code>T</code> of the node. Two requirements are checked:
</p>
<ul>
<li> <b>R_pMax</b>: the pressure stays below <code>pMax</code>
     (<a href=\"modelica://Requirements.LogicalBlocks.LessThreshold\">LessThreshold</a>).</li>
<li> <b>R_InBand1</b>: the temperature stays within <code>[Tmin, Tmax]</code>
     (<a href=\"modelica://Requirements.LogicalBlocks.WithinBand\">WithinBand</a>), the operating temperature range
     when cruising in ISA conditions.</li>
</ul>
<p>
Parameters: <code>pMax</code> (default 1e5 Pa), <code>Tmin</code> (default 255 K) and <code>Tmax</code>
(default 300 K). The requirement texts print <code>pMax</code> converted to bar and the temperature limits converted
to &deg;C (<code>Modelica.Units.Conversions.to_bar</code> and <code>to_degC</code>), for example
\"exceed 2 bar\" for <code>pMax</code> = 200000 Pa and \"between -18.15 &deg;C and 26.85 &deg;C\" for the defaults.
The block is instantiated once per pipe node by
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeRequirements\">PipeRequirements</a>.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> The requirement texts print the limits in the units they name: <code>pMax</code> converted from Pa to bar and
    <code>Tmin</code>, <code>Tmax</code> converted from K to &deg;C. Before, the texts read <code>%pMax bars</code> and
    <code>%Tmin&deg;C to %Tmax&deg;C</code> while the parameters are given in Pa and K (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                  -100},{100,100}}), graphics), Icon(coordinateSystem(
                preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
              Rectangle(
                extent={{-56,60},{52,14}},
                lineColor={0,0,0},
                fillPattern=FillPattern.HorizontalCylinder,
                fillColor={0,127,255}),
              Ellipse(
                extent={{46,54},{56,21}},
                lineColor={0,0,0},
                fillColor={0,0,0},
                fillPattern=FillPattern.Solid),
              Ellipse(
                extent={{-62,54},{-52,21}},
                lineColor={0,0,0},
                fillColor={0,0,0},
                fillPattern=FillPattern.Solid),
              Line(
                points={{-18,-52},{0,-72},{12,-20}},
                color={0,127,0},
                smooth=Smooth.None,
                thickness=0.5),
              Ellipse(
                extent={{-10,44},{2,32}},
                lineColor={0,0,0},
                fillColor={0,0,0},
                fillPattern=FillPattern.Solid)}));
      end PipeNodeRequirements;
      annotation (Documentation(info="<html>
<p>
Requirement blocks of the air circuit example and the observation records they read. The requirements are
formulated independently of the plant model: they observe only the records of
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records\">Records</a>.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeNodeRequirements\">PipeNodeRequirements</a>:
     maximum pressure and temperature range in one pipe node.</li>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeRequirements\">PipeRequirements</a>:
     the node requirements applied to every node of a pipe.</li>
</ul>
</html>"));
    end Checks;

    package Bindings
      "Functions to map variables from the target to the requirement component"
       extends Modelica.Icons.Package;

      function pipeObservation_from_DynamicPipe
        "Map DynamicPipe variables to Pipe observations record"
        extends Modelica.Icons.Function;
        import  Requirements.Examples.AirCircuitSystem.Components.*;
        input Checks.Records.MediumVector dynamicPipe
          "Observation variables from a DynamicPipe";
        output Checks.Records.MediumVector pipeObservation=dynamicPipe
          "Pipe observation variables in requirements model";
      algorithm

         annotation(Documentation(info="<html>
<p>
Binding function that maps the medium states of a
<a href=\"modelica://Modelica.Fluid.Pipes.DynamicPipe\">Modelica.Fluid.Pipes.DynamicPipe</a> to the
observation record
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.Records.MediumVector\">MediumVector</a>
that is the input of
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks.PipeRequirements\">PipeRequirements</a>.
The input <code>dynamicPipe</code> is of the record type <code>MediumVector</code>, and the output is a copy of it.
The input record is built at the call site with explicit record constructors from the medium models
<code>pipe2.mediums[i]</code> of the pipe, as in
</p>
<blockquote><pre>
observation = Components.Bindings.pipeObservation_from_DynamicPipe(
  Components.Checks.Records.MediumVector(mediums={
    Components.Checks.Records.Medium(p=pipe2.mediums[i].p, T=pipe2.mediums[i].T)
    for i in 1:pipe2.nNodes}))
</pre></blockquote>
<p>
in <a href=\"modelica://Requirements.Examples.AirCircuitSystem.CheckAirCircuitSystem\">CheckAirCircuitSystem</a>.
Passing the pipe instance itself (<code>pipeObservation_from_DynamicPipe(pipe2)</code>) would rely on the record cast of
the Modelica Language Specification (section 12.6.1), which Modelon Impact and OpenModelica 1.27 reject.
</p>
<p>
The function is <code>Inline=true</code> and has no algorithm: it only documents and isolates the binding,
so that the requirement blocks do not depend on the plant library.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Documentation: the argument is built at the call site with record constructors instead of passing the pipe instance (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
          Inline=true);
      end pipeObservation_from_DynamicPipe;
      annotation (Documentation(info="<html>
<p>
Functions that bind the variables of the plant model (here: Modelica.Fluid pipes) to the observation records
of the requirement blocks in
<a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks\">Checks</a>.
Keeping the binding in a separate function decouples the requirement definition from the model it is applied to:
the same requirement block can observe another pipe model when a binding function for that model is provided.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Bindings.pipeObservation_from_DynamicPipe\">pipeObservation_from_DynamicPipe</a>
     maps the medium states of a DynamicPipe to a MediumVector observation record.</li>
</ul>
</html>"));
    end Bindings;
    annotation (Documentation(info="<html>
<p>
Utility components of the air circuit example, organized by their role in requirement checking:
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.AirCircuitSystem_B\">AirCircuitSystem_B</a>:
     the plant, a fluid circuit of two pipes between two fixed boundaries.</li>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Checks\">Checks</a>: the requirement blocks
     and the observation records they read.</li>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components.Bindings\">Bindings</a>: the functions that map
     the plant variables to the observation records.</li>
</ul>
</html>"));
  end Components;
  annotation (Documentation(info="<html>
<p>
Simple air circuit example that demonstrates how requirements are <b>defined</b> independently of a plant model,
<b>bound</b> to the plant with binding functions, and <b>checked</b> during the simulation.
</p>
<ul>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.CheckAirCircuitSystem\">CheckAirCircuitSystem</a> is the
     runnable example: it extends the plant, instantiates the pipe requirements for <code>pipe2</code>, binds them to
     the pipe and prints the verdicts with PrintViolations.</li>
<li> <a href=\"modelica://Requirements.Examples.AirCircuitSystem.Components\">Components</a> contains the plant model, the
     requirement blocks with their observation records, and the binding functions.</li>
</ul>
<p>
The requirements state that the pressure in every node of a pipe of the air distribution circuit shall not exceed a
maximum and that the pipe temperature shall stay within the operating range for cruising in ISA conditions.
</p>
</html>"));
end AirCircuitSystem;