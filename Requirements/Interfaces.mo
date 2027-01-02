within Requirements;
package Interfaces "Library of interfaces and of partial blocks"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.InterfacesPackage;
  connector PropertyInput =   input Requirements.Types.Property
    "'input Property' as connector"
    annotation (
    defaultComponentName="u",
    Icon(graphics={Polygon(
          points={{-100,100},{100,0},{-100,-100},{-100,100}},
          fillColor={255,0,128},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={255,0,128})},         coordinateSystem(
        extent={{-100,-100},{100,100}},
        preserveAspectRatio=true,
        initialScale=0.2)),
    Diagram(coordinateSystem(
        preserveAspectRatio=true,
        initialScale=0.2,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{0,50},{100,0},{0,-50},{0,50}},
          lineColor={255,0,128},
          fillColor={255,0,128},
          fillPattern=FillPattern.Solid), Text(
          extent={{-10,85},{-10,60}},
          lineColor={255,0,128},
          textString="%name")}),
    Documentation(info="<html>
<p>
Connector with one input signal of type Requirements.Types.Property.
</p>
<p>
The connector is the input counterpart of <a href=\"modelica://Requirements.Interfaces.PropertyOutput\">PropertyOutput</a> and carries the 4-valued
<a href=\"modelica://Requirements.Types.Property\">Property</a> of a requirement (Violated, Undecided, Satisfied or Undefined).
It is drawn as a filled pink triangle. It is used, for example, as input of
<a href=\"modelica://Requirements.LogicalBlocks.PropertyToBoolean\">PropertyToBoolean</a> and of the requirement blocks in <a href=\"modelica://Requirements.Verify\">Verify</a>.
For a vector of Property inputs with connectorSizing use <a href=\"modelica://Requirements.Interfaces.PropertyVectorInput\">PropertyVectorInput</a>.
</p>
</html>"));

  connector PropertyOutput = output Requirements.Types.Property
    "'output Property' as connector"
    annotation (
    defaultComponentName="y",
    Icon(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,100},{100,0},{-100,-100},{-100,100}},
          lineColor={255,0,128},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,50},{0,0},{-100,-50},{-100,50}},
          lineColor={255,0,128},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{30,110},{30,60}},
          lineColor={255,0,128},
          textString="%name")}),
    Documentation(info="<html>
<p>
Connector with one output signal of type Requirements.Types.Property.
</p>
<p>
The connector is the output counterpart of <a href=\"modelica://Requirements.Interfaces.PropertyInput\">PropertyInput</a> and carries the 4-valued
<a href=\"modelica://Requirements.Types.Property\">Property</a> computed by a block (Violated, Undecided, Satisfied or Undefined).
It is drawn as an unfilled pink triangle. It is, for example, the output y of all check blocks
(<a href=\"modelica://Requirements.Interfaces.PartialCheck\">PartialCheck</a>, <a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithPropertyOutput\">PartialCheckInSlidingWindowWithPropertyOutput</a>) and of the Property logic blocks in <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a>.
</p>
</html>"));

  connector MarginOutput = output Real(unit="1")
    "'output Real' connector for a normalized margin: robustness/scale, >= 0 exactly when the check holds"
    annotation (
    defaultComponentName="margin",
    Icon(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,100},{100,0},{-100,-100},{-100,100}},
          lineColor={0,127,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,50},{0,0},{-100,-50},{-100,50}},
          lineColor={0,127,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{30,110},{30,60}},
          lineColor={0,127,0},
          textString="%name")}),
    Documentation(info="<html>
<p>
Connector with one output signal of type Real and <code>unit=\"1\"</code>: the <b>normalized margin</b> of a
check, the signed distance of the check to its limit divided by the check block's <code>scale</code>
(the requirement's tolerance). The margin is &ge; 0 exactly when the check holds, 1 is one tolerance of
headroom, &lt; 0 a violation by that many tolerances. Its own connector type keeps a margin from being
connected to a physical-unit signal by mistake, and lets a report find every margin of a model by type.
A check block emits the instantaneous value. The worst value over a run and its instant are taken from the
stored trajectory, or computed during the run by
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a>
(through its <a href=\"modelica://Requirements.Interfaces.MarginInput\">MarginInput</a>).
</p>
</html>"));

  connector MarginInput = input Real(unit="1")
    "'input Real' connector for a normalized margin: robustness/scale, >= 0 exactly when the check holds"
    annotation (
    defaultComponentName="margin",
    Icon(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,100},{100,0},{-100,-100},{-100,100}},
          lineColor={0,127,0},
          fillColor={0,127,0},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{0,50},{100,0},{0,-50},{0,50}},
          lineColor={0,127,0},
          fillColor={0,127,0},
          fillPattern=FillPattern.Solid), Text(
          extent={{-10,85},{-10,60}},
          lineColor={0,127,0},
          textString="%name")}),
    Documentation(info="<html>
<p>
Connector with one input signal of type Real and <code>unit=\"1\"</code>: the counterpart of
<a href=\"modelica://Requirements.Interfaces.MarginOutput\">MarginOutput</a>. It takes the normalized margin of a check
(&ge; 0 exactly when the check holds, in tolerances), for example in
<a href=\"modelica://Requirements.Verify.ViolationStatistics\">Verify.ViolationStatistics</a> and in the requirement
blocks of <a href=\"modelica://Requirements.Verify\">Verify</a> when their violation statistics are switched on.
</p>
</html>"));

  connector PropertyVectorInput =input Requirements.Types.Property
    "Property input connector used for vector of connectors" annotation (
    defaultComponentName="u",
    Icon(graphics={Ellipse(
          extent={{-100,-100},{100,100}},
          lineColor={255,0,128},
          fillColor={255,0,128},
          fillPattern=FillPattern.Solid)}, coordinateSystem(
        extent={{-100,-100},{100,100}},
        preserveAspectRatio=false,
        initialScale=0.2)),
    Diagram(coordinateSystem(
        preserveAspectRatio=false,
        initialScale=0.2,
        extent={{-100,-100},{100,100}}), graphics={Text(
          extent={{-10,85},{-10,60}},
          lineColor={255,0,128},
          textString="%name"), Ellipse(
          extent={{-50,50},{50,-50}},
          lineColor={255,0,128},
          fillColor={255,0,128},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<p>
Property input connector that is used for a vector of connectors,
for example <a href=\"modelica://Requirements.Interfaces.PartialPropertyVISO\">PartialPropertyVISO</a>,
and has therefore a different icon as PropertyInput connector.
</p>
<p>
It carries one signal of type <a href=\"modelica://Requirements.Types.Property\">Property</a> and is drawn as a filled pink circle, so that the
individual elements of a vector <code>u[nu]</code> can be placed compactly on one side of a block.
Together with parameter <code>nu</code> and <code>Dialog(connectorSizing=true)</code> a tool
can increase the vector dimension automatically when a new connection is drawn, as done in
<a href=\"modelica://Requirements.LogicalBlocks.PropertyAnd\">PropertyAnd</a> and <a href=\"modelica://Requirements.LogicalBlocks.PropertyOr\">PropertyOr</a>.
</p>
</html>"));
  connector EventInput =   input Boolean "'input Event' as connector"
    annotation (
    defaultComponentName="u",
    Icon(graphics={Polygon(
          points={{-100,100},{100,0},{-100,-100},{-100,100}},
          fillColor={255,170,255},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={255,170,255})},       coordinateSystem(
        extent={{-100,-100},{100,100}},
        preserveAspectRatio=true,
        initialScale=0.2)),
    Diagram(coordinateSystem(
        preserveAspectRatio=true,
        initialScale=0.2,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{0,50},{100,0},{0,-50},{0,50}},
          lineColor={255,170,255},
          fillColor={255,170,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-10,85},{-10,60}},
          lineColor={255,170,255},
          textString="%name")}),
    Documentation(info="<html>
<p>
Connector with one input signal of type Boolean.
</p>
<p>
The connector is intended for Boolean signals that represent events (for example the occurrence of a
fault or of a mode change), in contrast to the Property signals of
<a href=\"modelica://Requirements.Interfaces.PropertyInput\">PropertyInput</a>. It is drawn as a filled light-pink triangle to distinguish it
from the Boolean connectors of the Modelica Standard Library. The output counterpart is
<a href=\"modelica://Requirements.Interfaces.EventOutput\">EventOutput</a>.
</p>
</html>"));
  connector EventOutput =   output Boolean "'output Event' as connector"
    annotation (
    defaultComponentName="y",
    Icon(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,100},{100,0},{-100,-100},{-100,100}},
          lineColor={255,170,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(
        preserveAspectRatio=true,
        extent={{-100,-100},{100,100}}), graphics={Polygon(
          points={{-100,50},{0,0},{-100,-50},{-100,50}},
          lineColor={255,170,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{30,110},{30,60}},
          lineColor={255,170,255},
          textString="%name")}),
    Documentation(info="<html>
<p>
Connector with one output signal of type Boolean.
</p>
<p>
The connector is intended for Boolean signals that represent events (for example the loss and the
restoration of a power supply in example <a href=\"modelica://Requirements.Examples.BackupPowerSupply\">BackupPowerSupply</a>), in contrast to the
Property signals of <a href=\"modelica://Requirements.Interfaces.PropertyOutput\">PropertyOutput</a>. It is drawn as an unfilled light-pink
triangle. The input counterpart is <a href=\"modelica://Requirements.Interfaces.EventInput\">EventInput</a>.
</p>
</html>"));

  partial block PartialSystem "Block defining properties of a system"

    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-200},{200,200}}),
                        graphics={Rectangle(
          extent={{-200,-200},{200,200}},
          lineColor={0,0,0},
          fillColor={213,255,170},
          fillPattern=FillPattern.Solid),
          Rectangle(
            extent={{-200,200},{200,120}},
            lineColor={0,0,0},
            fillColor={0,179,0},
            fillPattern=FillPattern.Solid),
                                          Text(
          extent={{-190,190},{190,140}},
          textString="%name",
          lineColor={0,0,0})}),
    Documentation(info="<html>
<p>
Block that defines properties of a system
</p>
<p>
This partial block has no declarations and no equations. It only provides an icon
(a light-green box with a dark-green title bar showing the instance name) and is intended as
base class of blocks that collect the properties of a system under investigation, i.e., the
signals of the system that are needed to formulate requirements. The counterpart for the environment
of the system is <a href=\"modelica://Requirements.Interfaces.PartialEnvironment\">PartialEnvironment</a>.
</p>
</html>"));

  end PartialSystem;

  partial block PartialEnvironment
    "Block defining properties of the environment"

    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-200},{200,200}}),
                        graphics={Rectangle(
          extent={{-200,-200},{200,200}},
          lineColor={0,0,0},
          fillColor={255,255,170},
          fillPattern=FillPattern.Solid),
          Rectangle(
            extent={{-200,200},{200,120}},
            lineColor={0,0,0},
            fillColor={255,170,85},
            fillPattern=FillPattern.Solid),
                                          Text(
          extent={{-190,190},{190,140}},
          textString="%name",
          lineColor={0,0,0})}),
    Documentation(info="<html>
<p>
Block that defines properties of the environment
</p>
<p>
This partial block has no declarations and no equations. It only provides an icon
(a light-yellow box with an orange title bar showing the instance name) and is intended as
base class of blocks that model or describe the environment of a system, for example the
external events acting on it. It is used in example <a href=\"modelica://Requirements.Examples.BackupPowerSupply\">BackupPowerSupply</a>.
The counterpart for the system itself is <a href=\"modelica://Requirements.Interfaces.PartialSystem\">PartialSystem</a>.
</p>
</html>"));

  end PartialEnvironment;

  partial function PropertyFunction
    "Icon for functions returning a variable of type Property"

    annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
          Text(
            lineColor={0,0,255},
            extent={{-150,105},{150,145}},
            textString="%name"),
          Ellipse(
            lineColor={255,0,128},
            fillColor={255,215,136},
            fillPattern=FillPattern.Solid,
            extent={{-100,-100},{100,100}}),
          Text(
            lineColor={108,88,49},
            extent={{-90,-90},{90,90}},
            textString="f")}),
  Documentation(info="<html>
<p>This icon indicates Modelica functions.</p>
<p>
It is the icon of functions that return a value of enumeration <a href=\"modelica://Requirements.Types.Property\">Property</a>,
for example <a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">BooleanToProperty</a>, <a href=\"modelica://Requirements.LogicalFunctions.IntegerToProperty\">IntegerToProperty</a>,
<a href=\"modelica://Requirements.LogicalFunctions.during\">during</a> and <a href=\"modelica://Requirements.LogicalFunctions.and4\">and4</a>.
The partial function has no inputs and no outputs; a function that extends from it declares its own
inputs and its Property output. Functions with other return types use
<a href=\"modelica://Modelica.Icons.Function\">Modelica.Icons.Function</a> instead.
</p>
</html>"));
  end PropertyFunction;

  partial block PartialBooleanVISO
    "Partial block with a BooleanVectorInput and a BooleanOutput signal"

    parameter Integer nu(min=0) = 0 "Number of input connections"
      annotation (Dialog(connectorSizing=true), HideResult=true);
    Modelica.Blocks.Interfaces.BooleanVectorInput u[nu]
      "Vector of Boolean input signals"
      annotation (Placement(transformation(extent={{-60,40},{-40,-40}})));
    Modelica.Blocks.Interfaces.BooleanOutput y "Boolean output signal"
      annotation (Placement(transformation(extent={{50,-10},{70,10}})));
  initial equation
    pre(u) = fill(false, nu);

    annotation (Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-50,50},{50,-50}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised), Text(
            extent={{-150,100},{150,60}},
            lineColor={175,175,175},
            textString="%name"),
          Ellipse(
            extent={{35,6},{45,-4}},
            lineColor=DynamicSelect({235,235,235}, if y > 0.5 then {0,255,0}
                 else {235,235,235}),
            fillColor=DynamicSelect({235,235,235}, if y > 0.5 then {0,255,0}
                 else {235,235,235}),
            fillPattern=FillPattern.Solid)}),
          Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1})),
      Documentation(info="<html>
<p>
Partial block with a <b>V</b>ector of Boolean <b>I</b>nputs and a <b>S</b>ingle Boolean <b>O</b>utput (VISO).
The dimension <code>nu</code> of input vector <code>u</code> has <code>Dialog(connectorSizing=true)</code>,
so a tool can set it automatically when connections are drawn to the block. The initial values
<code>pre(u)</code> are set to false. The icon shows a small lamp that is green while output y is true.
</p>
<p>
The block has no equation for y; a block that extends from it defines y as function of u,
for example <a href=\"modelica://Requirements.LogicalBlocks.AnyTrue\">AnyTrue</a> (y is true if at least one input is true) and
<a href=\"modelica://Requirements.LogicalBlocks.AllTrue\">AllTrue</a> (y is true if all inputs are true).
The Property version is <a href=\"modelica://Requirements.Interfaces.PartialPropertyVISO\">PartialPropertyVISO</a>.
</p>
</html>"));
  end PartialBooleanVISO;

  partial block PartialPropertyVISO
    "Partial block with a PropertyVectorInput and a PropertyOutput signal"

    parameter Integer nu(min=0) = 0 "Number of input connections"
      annotation (Dialog(connectorSizing=true), HideResult=true);
    Requirements.Interfaces.PropertyVectorInput u[nu]
      "Vector of Property input signals"
      annotation (Placement(transformation(extent={{-60,40},{-40,-40}})));
    Requirements.Interfaces.PropertyOutput y "Property output signal"
      annotation (Placement(transformation(extent={{50,-10},{70,10}})));

    annotation (Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-50,50},{50,-50}},
            lineColor={0,0,0},
            lineThickness=5,
            fillColor={255,170,213},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised), Text(
            extent={{-150,100},{150,60}},
            lineColor={175,175,175},
            textString="%name")}),
          Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1})),
      Documentation(info="<html>
<p>
Partial block with a <b>V</b>ector of Property <b>I</b>nputs and a <b>S</b>ingle Property <b>O</b>utput (VISO).
The inputs <code>u[nu]</code> are <a href=\"modelica://Requirements.Interfaces.PropertyVectorInput\">PropertyVectorInput</a> connectors; the dimension
<code>nu</code> has <code>Dialog(connectorSizing=true)</code>, so a tool can set it automatically when
connections are drawn to the block. Output <code>y</code> is a <a href=\"modelica://Requirements.Interfaces.PropertyOutput\">PropertyOutput</a>.
</p>
<p>
The block has no equation for y; a block that extends from it defines y as a 4-valued logic function of u,
for example <a href=\"modelica://Requirements.LogicalBlocks.PropertyAnd\">PropertyAnd</a> (y = and4All(u)) and <a href=\"modelica://Requirements.LogicalBlocks.PropertyOr\">PropertyOr</a> (y = or4All(u)).
The Boolean version is <a href=\"modelica://Requirements.Interfaces.PartialBooleanVISO\">PartialBooleanVISO</a>.
</p>
</html>"));
  end PartialPropertyVISO;

  partial block PartialExpression "Icon for expression block"

    annotation (Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1})), Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-200,50},{200,-50}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-190,40},{190,-40}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-200,100},{200,60}},
            lineColor={175,175,175},
            textString="%name")}),
      Documentation(info="<html>
<p>
Partial block that only provides the icon of an expression block: a wide raised box (coordinate system
{-200,-100} .. {200,100}) with a sunken field in which the extending block displays its expression, and
the instance name above. It has no declarations and no equations.
</p>
<p>
It is extended by the source blocks <a href=\"modelica://Requirements.Sources.RealExpression\">RealExpression</a>, <a href=\"modelica://Requirements.Sources.IntegerExpression\">IntegerExpression</a>
and <a href=\"modelica://Requirements.Sources.BooleanExpression\">BooleanExpression</a>, which declare the expression as input and its output connector.
The icon of blocks with a constant output is <a href=\"modelica://Requirements.Interfaces.PartialConstant\">PartialConstant</a>.
</p>
</html>"));
  end PartialExpression;

  partial block PartialConstant "Icon for Constant block"

    annotation (Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1})), Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-100,50},{100,-50}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-90,40},{90,-40}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-150,100},{150,60}},
            lineColor={175,175,175},
            textString="%name")}),
      Documentation(info="<html>
<p>
Partial block that only provides the icon of a constant source block: a raised box with a sunken field in
which the extending block displays its constant value, and the instance name above. It has no
declarations and no equations.
</p>
<p>
It is extended by the source blocks <a href=\"modelica://Requirements.Sources.RealConstant\">RealConstant</a>, <a href=\"modelica://Requirements.Sources.IntegerConstant\">IntegerConstant</a>,
<a href=\"modelica://Requirements.Sources.BooleanConstant\">BooleanConstant</a> and <a href=\"modelica://Requirements.Sources.PropertyConstant\">PropertyConstant</a>, which declare the parameter c and the output y.
The icon of blocks with a time-varying expression is <a href=\"modelica://Requirements.Interfaces.PartialExpression\">PartialExpression</a>.
</p>
</html>"));
  end PartialConstant;

  partial block partialThresholdComparison
    "Partial block to compare the Real input u with a threshold and provide the result as 1 Boolean output signal"

    parameter Real threshold=0 "Comparison with respect to threshold";

    Modelica.Blocks.Interfaces.RealInput u "Real input signal that is compared with threshold"
      annotation (Placement(transformation(extent={{-240,-20},{-200,20}})));
    Modelica.Blocks.Interfaces.BooleanOutput y "Boolean output signal (result of the comparison)"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));

    annotation (Documentation(info="<html>
<p>
Block has one continuous Real input and one continuous Boolean output signal
as well as a 3D icon (e.g., used in Blocks.Logical library).
</p>
<p>
The block declares parameter <code>threshold</code> (default 0), input <code>u</code> and output
<code>y</code>, and displays the value of threshold in its icon. It has no equation; a block that extends
from it defines y as comparison of u with threshold and adds the comparison symbol to the icon:
<a href=\"modelica://Requirements.LogicalBlocks.GreaterThreshold\">GreaterThreshold</a>, <a href=\"modelica://Requirements.LogicalBlocks.GreaterEqualThreshold\">GreaterEqualThreshold</a>,
<a href=\"modelica://Requirements.LogicalBlocks.LessThreshold\">LessThreshold</a> and <a href=\"modelica://Requirements.LogicalBlocks.LessEqualThreshold\">LessEqualThreshold</a>.
</p>
</html>"),
     Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1})),
     Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}),
        graphics={
         Rectangle(
            extent={{-200,50},{200,-50}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-140,40},{190,-40}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-140,-15},{190,15}},
            lineColor={0,0,0},
            fontSize=8,
            textString="%threshold"),
          Text(
            extent={{-200,101},{200,61}},
            lineColor={175,175,175},
            textString="%name")}));

  end partialThresholdComparison;

  partial block PartialTriggeredMovingWindow
    "Icon and equations for a block with a trigger signal and a moving time window"
    parameter SI.Time T(min=Modelica.Constants.eps)
      "Length of sliding time window";

    Modelica.Blocks.Interfaces.RealInput u "Real input signal"
      annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
    Modelica.Blocks.Interfaces.RealOutput y "Real output signal"
      annotation (Placement(transformation(extent={{100,-10},{120,10}})));
    Modelica.Blocks.Interfaces.BooleanInput active "Boolean input signal (= true: the block is active)" annotation (Placement(
          transformation(
          extent={{-20,-20},{20,20}},
          rotation=90,
          origin={0,-120})));
    annotation (Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1})), Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-100,100},{100,-100}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-90,-30},{90,-90}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-150,110},{150,150}},
            lineColor={175,175,175},
            textString="%name"),
          Text(
            extent={{-90,-77},{90,-47}},
            lineColor={0,0,0},
            textString="%T s"),
          Text(
            extent={{-80,0},{90,-20}},
            lineColor={102,102,102},
            textString="T",
            horizontalAlignment=TextAlignment.Left)}),
      Documentation(info="<html>
<p>
Partial block for signal analysis over a moving time window that is enabled by a trigger.
It declares the length <code>T</code> of the time window, the Real input <code>u</code>, the Real output
<code>y</code> and the Boolean trigger input <code>active</code> at the bottom of the icon, and displays the
value of T in its icon. It has no equations: the extending block defines how y is computed from the
values of u in the last T seconds while active is true.
</p>
<p>
It is extended by <a href=\"modelica://Requirements.SignalAnalysis.MovingAverage\">MovingAverage</a>, whose output is the moving
average of u over the window while active = true, and 0 otherwise.
</p>
</html>"));
  end PartialTriggeredMovingWindow;

  partial block PartialCheck "Interfaces and icon for check block"

    Modelica.Blocks.Interfaces.BooleanInput condition
      "Boolean input condition signal"
      annotation (Placement(transformation(extent={{-240,-20},{-200,20}})));
    input Boolean check(start = false) "Boolean to check"
       annotation(Dialog);
    Requirements.Interfaces.PropertyOutput y "Property output signal"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    parameter Real scale(min=Modelica.Constants.eps) = 1
      "Scale of the margin: margin = robustness/scale, with scale the requirement's tolerance (1 = the raw robustness in the quantity's unit)"
      annotation(Dialog(tab="Margin"));
    parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
      annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
    Requirements.Interfaces.MarginOutput margin = robustness/scale if computeMargin
      "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  protected
    Real robustness
      "Signed distance of the check to its limit, in the quantity's unit (>= 0 exactly when the check holds); each block defines it";
    annotation (Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1})), Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-200,100},{200,-100}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-190,0},{190,-90}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-200,110},{200,150}},
            lineColor={175,175,175},
            textString="%name"),
          Text(
            extent={{50,30},{180,0}},
            lineColor={95,95,95},
            horizontalAlignment=TextAlignment.Right,
            textString="check"),
          Text(
            extent={{-190,-30},{190,-60}},
            lineColor={0,0,0},
            textString="%check")}),
      Documentation(info="<html>
<p>
Interfaces and icon of the check blocks in <a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>.
It declares
</p>
<ul>
<li> the Boolean input connector <b>condition</b>, which defines when (or at which events) the property is applicable,</li>
<li> the Boolean input <b>check</b> (entered in the parameter dialog and displayed in the icon), the expression that must hold,</li>
<li> the <a href=\"modelica://Requirements.Interfaces.PropertyOutput\">Property output</a> <b>y</b>, the verdict of the check
     (Violated, Undecided, Satisfied or Undefined, see <a href=\"modelica://Requirements.Types.Property\">Property</a>),</li>
<li> the optional <a href=\"modelica://Requirements.Interfaces.MarginOutput\">MarginOutput</a> <b>margin</b> = robustness/scale
     (present if <code>computeMargin</code> = true), and the parameter <b>scale</b> of the margin (tab \"Margin\"),</li>
<li> the protected variable <b>robustness</b>, the signed distance of the check to its limit in the quantity's unit,
     &ge; 0 exactly when the check holds.</li>
</ul>
<p>
An extending block must provide the equations for y and robustness. Check blocks with a comparison against fixed
limits additionally extend <a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>. The equivalent base classes for
checks in a sliding time window are <a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithPropertyOutput\">PartialCheckInSlidingWindowWithPropertyOutput</a> and
<a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithBooleanOutput\">PartialCheckInSlidingWindowWithBooleanOutput</a>.
</p>
</html>"));
  end PartialCheck;

  partial block PartialResponseWindowCheck
    "Interfaces, decision and icon of a check of one metric in the window after an event"
    parameter Real bound "The bound: the metric must be at most this, in the metric's unit";
    parameter Modelica.Units.SI.Time samplePeriod = 1e-3 "The sampling period of the metrics";
    parameter Real scale(min=Modelica.Constants.eps) = 1
      "Scale of the margin: margin = robustness/scale, with scale the requirement's tolerance (1 = the raw robustness in the metric's unit)"
      annotation(Dialog(tab="Margin"));
    parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
      annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
    Requirements.Interfaces.PropertyOutput y "Property output signal"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    Requirements.Interfaces.MarginOutput margin = robustness/scale if computeMargin
      "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
    Modelica.Blocks.Interfaces.RealOutput value "The running value of the metric (its growing value after the window)"
      annotation (Placement(transformation(extent={{200,60},{220,80}})));
  protected
    discrete Boolean opened "A window opens at this sample (defined by the extending block)";
    discrete Boolean closed "A window closes at this sample (defined by the extending block)";
    discrete Real judged "Metric of the window being judged; at a sample that closes a window and opens the next, of the closed one (defined by the extending block)";
    discrete Boolean growing "The metric can only grow in a window, so a value above the bound is a violation at once (defined by the extending block)";
    discrete Boolean unreached "The metric is not known yet, judged is a lower limit of it: Violated if the window closes so (defined by the extending block)";
    discrete Boolean open "A window is open";
    discrete Boolean decided "The open window is decided";
    discrete Boolean pendingStart "A window opened at the sample that closed the one before: Undecided from the next sample";
    discrete Real robustness "Signed distance of the metric to its bound, in the metric's unit (>= 0 exactly when the check holds)";
  initial equation
    opened = false;
    closed = false;
    judged = 0;
    growing = false;
    unreached = false;
    open = false;
    decided = false;
    pendingStart = false;
    robustness = 0;
    value = 0;
    y = Requirements.Types.Property.Undefined;
  algorithm
    when sample(samplePeriod/2, samplePeriod) then
      if pendingStart then
        y := Requirements.Types.Property.Undecided;
        pendingStart := false;
      end if;
      // noEvent: Modelon Impact compares with a tolerance otherwise, and a value on its bound can be misjudged
      if open or opened then
        value := judged;
        robustness := if closed and unreached and noEvent(judged <= bound) then -max(bound, samplePeriod) else bound - judged;
      end if;
      if closed then
        if not decided then
          y := if noEvent(robustness >= 0) then Requirements.Types.Property.Satisfied else Requirements.Types.Property.Violated;
        end if;
        pendingStart := opened;
        open := opened;
        decided := false;
      elseif opened then
        y := Requirements.Types.Property.Undecided;
        open := true;
        decided := false;
      elseif open and not decided and growing and noEvent(robustness < 0) then
        y := Requirements.Types.Property.Violated;
        decided := true;
      end if;
    end when;
    annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}}), graphics={
          Rectangle(extent={{-200,100},{200,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
            fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
          Rectangle(extent={{-190,0},{190,-90}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={245,245,245},
            fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Sunken),
          Text(extent={{-200,110},{200,150}}, textColor={175,175,175}, textString="%name"),
          Text(extent={{-190,90},{190,10}}, textColor={0,0,0}, textString="%metric <= %bound")}),
      Documentation(info="<html>
<p>
Interfaces, decision and icon of the blocks that bound one metric of a control loop's response in the window after an event, such as
<a href=\"modelica://Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck\">DisturbanceResponseCheck</a>.
It declares the parameters <b>bound</b>, <b>samplePeriod</b>, <b>scale</b> and <b>computeMargin</b> and the outputs <b>y</b>,
<b>margin</b> and <b>value</b>, and decides:
</p>
<ul>
<li> Undefined before the first window, Undecided from the sample that opens one,</li>
<li> Violated inside the window as soon as a metric that can only grow (<code>growing</code>) is above the bound,</li>
<li> Satisfied or Violated when the window closes; the decision holds until the next window opens. If the next window opens at the
     sample that closes the one before, the decision lasts that one sample.</li>
</ul>
<p>
An extending block has a parameter <code>metric</code>, shown in the icon, and assigns the protected variables <code>opened</code>,
<code>closed</code>, <code>judged</code>, <code>growing</code> and <code>unreached</code> in a
<code>when sample(samplePeriod/2, samplePeriod)</code> clause. When the window opens and closes is up to the extending block: it may
close a time after an event, or a time after a movement of the reference has ended.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end PartialResponseWindowCheck;

  partial block PartialUncertaintyBand
    "Optional uncertainty band of a check against fixed limits: inputs rhoLow, rhoHigh and output inBand"
    parameter Boolean useUncertainty = false
      "= true, if the checked value carries an uncertainty interval (inputs rhoLow, rhoHigh) and output inBand is provided"
      annotation(Dialog(tab="Uncertainty"), choices(checkBox=true), Evaluate=true);
    input Real rhoLow = 0
      "Robustness at the pessimistic end of the checked value's uncertainty interval (<= rho), in the quantity's unit"
      annotation(Dialog(tab="Uncertainty", enable=useUncertainty));
    input Real rhoHigh = 0
      "Robustness at the optimistic end of the checked value's uncertainty interval (>= rho), in the quantity's unit"
      annotation(Dialog(tab="Uncertainty", enable=useUncertainty));
    Modelica.Blocks.Interfaces.BooleanOutput inBand = band if useUncertainty
      "= true while the check is decided and its verdict could flip inside the uncertainty interval (rhoLow < 0 <= rhoHigh)"
      annotation (Placement(transformation(extent={{200,-60},{220,-40}})));
  protected
    Boolean band "The band; each block defines it (false whenever useUncertainty = false)";
    annotation (Documentation(info="<html>
<p>
The interface of the uncertainty band (version 0.19.0), extended by the check blocks whose check is a
comparison with fixed limits:
<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a>,
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenRising\">WhenRising</a>,
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenFalling\">WhenFalling</a> and
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenChanging\">WhenChanging</a>.
</p>
<p>
A checked value with a known uncertainty -- a numerical KPI from a field solver, a quantity from an
uncertainty-quantification study -- lies in an interval [y &minus; lower, y + upper]. The robustness <code>rho</code>
of a comparison with fixed limits (<code>u &minus; limit</code>, <code>limit &minus; u</code>,
<code>min(u &minus; lo, hi &minus; u)</code>, and min / max / &minus; over and / or / not) is monotone in every
value it reads, so its extremes over that interval are exact: <b>rhoLow</b> at the pessimistic end,
<b>rhoHigh</b> at the optimistic one, rhoLow &le; rho &le; rhoHigh. The caller (a generator, a user) computes them
and connects them; for <em>u &le; limit</em> with the interval [u &minus; uL, u + uU]:
<code>rhoLow = limit &minus; (u + uU)</code>, <code>rhoHigh = limit &minus; (u &minus; uL)</code>.
</p>
<p>
With <b>useUncertainty</b> = true, output <b>inBand</b> is true while the check is decided and
rhoLow &lt; 0 &le; rhoHigh: the limit lies inside the interval, so the verdict could flip. Then the check is
certainly satisfied when rhoLow &ge; 0 and certainly violated when rhoHigh &lt; 0 (the closed boundary of the
library: rho = 0 is satisfied). Output <b>y</b> and output <b>margin</b> are computed from the nominal value,
exactly as without the band, which is additional information only: what to report for a verdict inside its
band (keep it, flagged, or report it undecided) is a policy of the evaluating tool, not of the model.
With useUncertainty = false (the default) the block computes exactly what it did before 0.19.0 and has no
output inBand.
</p>
<p>
The band of a combination of checks: <a href=\"modelica://Requirements.LogicalFunctions.bandAnd\">bandAnd</a> and
<a href=\"modelica://Requirements.LogicalFunctions.bandOr\">bandOr</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end PartialUncertaintyBand;

  partial block PartialCheckInSlidingWindowWithBooleanOutput
    "Interfaces and icon for check block that evaluates a property in a sliding time window and returns the result as Boolean"

    input Boolean check(start = false) "Boolean to check"
       annotation(Dialog);
    parameter SI.Time window(min=Modelica.Constants.eps)
      "Length of sliding time window (> 0)";
    Modelica.Blocks.Interfaces.BooleanOutput y
      "= true if property satisfied, otherwise false"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    parameter Real scale(min=Modelica.Constants.eps) = 1
      "Scale of the margin: margin = robustness/scale, with scale the requirement's tolerance (1 = the raw robustness in the quantity's unit)"
      annotation(Dialog(tab="Margin"));
    parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
      annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
    Requirements.Interfaces.MarginOutput margin = robustness/scale if computeMargin
      "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  protected
    Real robustness
      "Signed distance of the check to its limit, in the quantity's unit (>= 0 exactly when the check holds); each block defines it";
    annotation (Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}), graphics),
                        Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-200,100},{200,-100}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-190,-30},{190,-90}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-200,110},{200,150}},
            lineColor={175,175,175},
            textString="%name"),
          Text(
            extent={{0,-5},{185,-30}},
            lineColor={95,95,95},
            horizontalAlignment=TextAlignment.Right,
            textString="check"),
          Text(
            extent={{-190,-47},{190,-77}},
            lineColor={0,0,0},
            textString="%check"),
          Line(
            points={{-194,10},{-171,10}},
            color={0,0,0},
            smooth=Smooth.None),
          Line(
            points={{-186,10},{-186,65},{5,65},{5,10}},
            color={255,0,0},
            pattern=LinePattern.Dot),
          Rectangle(
            extent={{10,60},{190,10}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{10,47},{190,17}},
            lineColor={0,0,0},
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid,
            textString="%window s"),
          Rectangle(
            extent={{-180,60},{0,10}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{0,85},{190,60}},
            lineColor={95,95,95},
            horizontalAlignment=TextAlignment.Right,
            textString="window"),
          Line(
            points={{0,10},{10,10}},
            color={0,0,0},
            smooth=Smooth.None)}),
      Documentation(info="<html>
<p>
Interfaces and icon of the check blocks in <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> that evaluate a property in a
sliding time window and return the result as Boolean. It declares
</p>
<ul>
<li> the Boolean input <b>check</b> (entered in the parameter dialog and displayed in the icon), the signal that is inspected,</li>
<li> the parameter <b>window</b> &gt; 0, the length of the sliding time window, displayed in the icon,</li>
<li> the Boolean output <b>y</b>, which is true if the property is satisfied in the window and false otherwise,</li>
<li> the optional <a href=\"modelica://Requirements.Interfaces.MarginOutput\">MarginOutput</a> <b>margin</b> = robustness/scale
     (present if <code>computeMargin</code> = true), and the parameter <b>scale</b> of the margin (tab \"Margin\"),</li>
<li> the protected variable <b>robustness</b>, the signed distance of the check to its limit in the quantity's unit,
     &ge; 0 exactly when the check holds.</li>
</ul>
<p>
An extending block must provide the equations for y and robustness. It is extended, for example, by
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxDuration\">MaxDuration</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxAccumulatedDuration\">MaxAccumulatedDuration</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRising\">MaxRising</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxFrequency\">MaxFrequency</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxRisingFrequency\">MaxRisingFrequency</a>. The variant with Property output is
<a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithPropertyOutput\">PartialCheckInSlidingWindowWithPropertyOutput</a>; the base class of checks in a fixed window is <a href=\"modelica://Requirements.Interfaces.PartialCheck\">PartialCheck</a>.
</p>
</html>"));
  end PartialCheckInSlidingWindowWithBooleanOutput;

  partial block PartialCheckInSlidingWindowWithPropertyOutput
    "Interfaces and icon for check block that evaluates a property in a sliding time window and returns the result as Property"

    input Boolean check(start = false) "Boolean to check"
       annotation(Dialog);
    parameter SI.Time window(min=Modelica.Constants.eps)
      "Length of sliding time window (> 0)";
    Requirements.Interfaces.PropertyOutput y "Property output signal"
      annotation (Placement(transformation(extent={{200,-10},{220,10}})));
    parameter Real scale(min=Modelica.Constants.eps) = 1
      "Scale of the margin: margin = robustness/scale, with scale the requirement's tolerance (1 = the raw robustness in the quantity's unit)"
      annotation(Dialog(tab="Margin"));
    parameter Boolean computeMargin = true "= true, if the normalized margin output is provided"
      annotation(Dialog(tab="Margin"), choices(checkBox=true), Evaluate=true);
    Requirements.Interfaces.MarginOutput margin = robustness/scale if computeMargin
      "Normalized margin of the check: >= 0 exactly when the check holds, in units of scale"
      annotation (Placement(transformation(extent={{200,-100},{220,-80}})));
  protected
    Real robustness
      "Signed distance of the check to its limit, in the quantity's unit (>= 0 exactly when the check holds); each block defines it";
    annotation (Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}), graphics),
                        Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-200,-100},{200,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-200,100},{200,-100}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised),
          Rectangle(
            extent={{-190,-30},{190,-90}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{-200,110},{200,150}},
            lineColor={175,175,175},
            textString="%name"),
          Text(
            extent={{0,-5},{185,-30}},
            lineColor={95,95,95},
            horizontalAlignment=TextAlignment.Right,
            textString="check"),
          Text(
            extent={{-190,-47},{190,-77}},
            lineColor={0,0,0},
            textString="%check"),
          Line(
            points={{-194,10},{-171,10}},
            color={0,0,0},
            smooth=Smooth.None),
          Line(
            points={{-186,10},{-186,65},{5,65},{5,10}},
            color={255,0,0},
            pattern=LinePattern.Dot),
          Rectangle(
            extent={{10,60},{190,10}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{10,47},{190,17}},
            lineColor={0,0,0},
            fillColor={255,0,0},
            fillPattern=FillPattern.Solid,
            textString="%window s"),
          Rectangle(
            extent={{-180,60},{0,10}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={245,245,245},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Sunken),
          Text(
            extent={{0,85},{190,60}},
            lineColor={95,95,95},
            horizontalAlignment=TextAlignment.Right,
            textString="window"),
          Line(
            points={{0,10},{10,10}},
            color={0,0,0},
            smooth=Smooth.None)}),
      Documentation(info="<html>
<p>
Interfaces and icon of the check blocks in <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> that evaluate a property in a
sliding time window and return the result as <a href=\"modelica://Requirements.Types.Property\">Property</a>. It declares
</p>
<ul>
<li> the Boolean input <b>check</b> (entered in the parameter dialog and displayed in the icon), the signal that is inspected,</li>
<li> the parameter <b>window</b> &gt; 0, the length of the sliding time window, displayed in the icon,</li>
<li> the <a href=\"modelica://Requirements.Interfaces.PropertyOutput\">Property output</a> <b>y</b>, the verdict in the window (Violated, Undecided or Satisfied; for example Undecided while the first window is not yet complete),</li>
<li> the optional <a href=\"modelica://Requirements.Interfaces.MarginOutput\">MarginOutput</a> <b>margin</b> = robustness/scale
     (present if <code>computeMargin</code> = true), and the parameter <b>scale</b> of the margin (tab \"Margin\"),</li>
<li> the protected variable <b>robustness</b>, the signed distance of the check to its limit in the quantity's unit,
     &ge; 0 exactly when the check holds.</li>
</ul>
<p>
An extending block must provide the equations for y and robustness. It is extended, for example, by
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinDuration\">MinDuration</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration\">MinAccumulatedDuration</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandDuration\">BandDuration</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandAccumulatedDuration\">BandAccumulatedDuration</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>, <a href=\"modelica://Requirements.ChecksInSlidingWindow.BandRising\">BandRising</a>. The variant with Boolean output is
<a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithBooleanOutput\">PartialCheckInSlidingWindowWithBooleanOutput</a>; the base class of checks in a fixed window is <a href=\"modelica://Requirements.Interfaces.PartialCheck\">PartialCheck</a>.
</p>
</html>"));
  end PartialCheckInSlidingWindowWithPropertyOutput;

  partial block PartialConversion "Icon for conversion block"

    annotation (Icon(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1}), graphics={
          Rectangle(
            extent={{-50,50},{50,-50}},
            lineColor={0,0,0},
            lineThickness=5.0,
            fillColor={210,210,210},
            fillPattern=FillPattern.Solid,
            borderPattern=BorderPattern.Raised), Text(
            extent={{-150,100},{150,60}},
            lineColor={175,175,175},
            textString="%name"),
          Line(
            points={{50,50},{-50,-50}},
            color={135,135,135},
            smooth=Smooth.None)}), Diagram(coordinateSystem(
          preserveAspectRatio=false,
          extent={{-100,-100},{100,100}},
          grid={1,1})),
      Documentation(info="<html>
<p>
Partial block that only provides the icon of a conversion block: a small raised square with a diagonal line
and the instance name above. It has no declarations and no equations. A block that extends from it declares
an input u and an output y of different types, defines y from u, and writes the abbreviations of the two
types into the two halves of the icon. It is extended by <a href=\"modelica://Requirements.LogicalBlocks.BooleanToProperty\">BooleanToProperty</a>,
<a href=\"modelica://Requirements.LogicalBlocks.IntegerToProperty\">IntegerToProperty</a> and <a href=\"modelica://Requirements.LogicalBlocks.PropertyToInteger\">PropertyToInteger</a>.
</p>
</html>"));
  end PartialConversion;

  record ObservationID
    "Identification of instance from which observations are used"
    extends Modelica.Icons.Record;

     parameter String name = ""
      "Name of instance from which variables are used for observation";

     annotation(defaultComponentName="observationID",
                defaultComponentPrefixes="inner",
   missingInnerMessage="No \"observationID\" component is defined. A default
observationID component with name=\"\" will be used. 
If this is not desired, drag Requirements.Interfaces.ObservationID
into the top level of your model.",
   Documentation(info="<html>
<p>
Record that identifies the instance from which the observed variables of a set of requirements are taken.
Its only element is the String parameter <b>name</b>. The record is used as an <code>inner</code>/<code>outer</code>
pair: <a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a> declares <code>inner ObservationID observationID(name=observationName)</code>,
and every requirement block (<a href=\"modelica://Requirements.Interfaces.PartialRequirement\">PartialRequirement</a>) accesses it as <code>outer</code> and writes
<code>observationID.name</code> together with its verdict to the log file. If no inner instance exists, a default
one with name = \"\" is used and a corresponding message is given.
</p>
</html>"));
  end ObservationID;

  partial block PartialRequirement
    "Common properties of all requirement blocks"
    import Requirements.Types.Property;
    import Modelica.Utilities.Streams.print;

    parameter String text="" "Requirement stated in natural language";
    input Requirements.Types.Property localProperty
      "Property that is required to be satisfied";

    parameter Boolean computeStatistics = false
      "= true, if violation statistics are computed (Verify.ViolationStatistics) and logged beside the verdict"
      annotation(Dialog(tab="Statistics"), Evaluate=true, choices(checkBox=true));
    parameter Boolean useMargin = false
      "= true, if the margin input is enabled: the worst margin is computed and logged as well"
      annotation(Dialog(tab="Statistics", enable=computeStatistics), Evaluate=true, choices(checkBox=true));
    parameter SI.Time minDuration(min=0) = 0
      "Violation episodes shorter than this are not counted (0: every one is)"
      annotation(Dialog(tab="Statistics", enable=computeStatistics));
    parameter SI.Time mergeGap(min=0) = 0
      "A violation that starts within this time after the previous one ended continues that episode"
      annotation(Dialog(tab="Statistics", enable=computeStatistics));
    parameter Requirements.Types.WorstMarginMethod method = Requirements.Types.WorstMarginMethod.Continuous
      "How the worst margin is found"
      annotation(Dialog(tab="Statistics", group="Worst margin", enable=computeStatistics and useMargin), Evaluate=true);
    parameter SI.Time T(min=Modelica.Constants.small) = 0.01
      "Continuous: time constant of the derivative filter, about a thousandth of the margin's time scale (60 s for a year)"
      annotation(Dialog(tab="Statistics", group="Worst margin", enable=computeStatistics and useMargin));
    parameter Real resolution(min=Modelica.Constants.small) = 0.01
      "Ratchet: resolution of the worst margin, in margin units (tolerances)"
      annotation(Dialog(tab="Statistics", group="Worst margin", enable=computeStatistics and useMargin));
    Requirements.Interfaces.MarginInput margin if computeStatistics and useMargin
      "Margin of the property (connect the check block's margin output)"
      annotation (Placement(transformation(extent={{-100,-80},{-80,-60}}),
          iconTransformation(extent={{-340,-90},{-300,-50}})));
    Requirements.Verify.ViolationStatistics statistics(
      final useMargin=useMargin,
      final minDuration=minDuration,
      final mergeGap=mergeGap,
      final method=method,
      final T=T,
      final resolution=resolution,
      final logStatistics=true,
      final requirementName=instanceName,
      property=localProperty) if computeStatistics
      "Violation statistics of the property (computeStatistics = true)"
      annotation (Placement(transformation(extent={{-60,-60},{-20,-20}})));

  protected
    outer Requirements.Verify.PrintViolations printViolations
      "Inner block that collects the verdicts and defines log file and evaluation instant";
    outer Requirements.Interfaces.ObservationID observationID
      "Identification of the instance from which the observed variables are used";

    /*
  outer parameter String observationName 
    "Name of instance from which variables are used for observation"
 annotation(missingInnerMessage="inner parameter String observationName is missing");
 */

    constant String instanceName = getInstanceName()
      "Instance name of Requirement";
    Boolean atLeastOneFailure "=true, if property = Violated at least one time";
    Boolean untested
      "= true, if property was never Satisfied or Violated (Undecided or Undefined all the time), otherwise false";
    Integer attempts
      "Number of times the property became applicable (maximal phases with property <> Property.Undefined)";
    Boolean applicable "= true while property <> Property.Undefined";
    Boolean violated = localProperty == Property.Violated "= true while the property is Violated";
    Boolean decided = localProperty == Property.Satisfied or localProperty == Property.Violated
      "= true while the property is Satisfied or Violated";
    Real firstFailureTime "Instant of the first violation (startTime if never violated)";
    Real firstTestedTime "Instant at which the property was first Satisfied or Violated (startTime if untested)";
    parameter Real startTime(fixed=false) "Start time of the simulation";

    /* Declarations used to enforce that the printViolationsToFile function is
  called before the printViolationsToOutput in the inner printViolations model.
  */
    model Dummy "Passes ok and status to printViolations through a sorting port"
      input Real one=1.0 "Value that is 1 once the log line is written";
      input Real status=3.0 "Status of the requirement";
      Requirements.Internal.SortingPort sortingPort "Port connected to printViolations.sortingPort";
    equation
      sortingPort.one = one;
      sortingPort.status = status;
    end Dummy;
    Real ok "Result of writing the log line; orders the write before the summary of printViolations";
    Real status "= 0 (Violated), =1 (Undecided), ... =2 (Satisfied)";
    Dummy dummy(one=ok,status=status) "Connects ok and status to printViolations (equation sorting)";
  initial equation
    pre(localProperty)    = Property.Undecided;
    startTime             = time;
    pre(firstFailureTime) = startTime;
    pre(firstTestedTime)  = startTime;
    pre(ok) = 1.0;
    attempts              = if localProperty <> Property.Undefined then 1 else 0;

    // One equation per variable instead of an if-equation over the three Boolean/Integer
    // assignments: OpenModelica cannot bring such an if-equation into residual form.
    atLeastOneFailure     = localProperty == Property.Violated;
    untested              = localProperty == Property.Undecided or localProperty == Property.Undefined;

  equation
    /* Print information about violated and untested requirements to file.
  The problem is that during event iteration the property variable can change
  between different values and for the printing only the last value of the 
  event iteration matters. This "last" value is approximately determined 
  with the "if abs(time - firstXXXTime)" clause.
  */

  algorithm
    // Every change up to and including the instant of the verdict counts (printViolations.closed
    // becomes true after it). During an event iteration the property can pass through values
    // that do not last: a violation, or a first decision, that is gone again at the same
    // instant is taken back. Entering and leaving are two conditions, because the condition
    // change(localProperty) would stay true over two successive iterations and fire only once.
    when violated then
      if not printViolations.closed and not pre(atLeastOneFailure) then
        atLeastOneFailure := true;
        firstFailureTime := time;
      end if;
    elsewhen not violated then
      if not printViolations.closed and pre(atLeastOneFailure) and time <= firstFailureTime then
        atLeastOneFailure := false;
        firstFailureTime := startTime;
      end if;
    end when;

    when decided then
      if not printViolations.closed and pre(untested) then
        untested := false;
        firstTestedTime := time;
      end if;
    elsewhen not decided then
      if not printViolations.closed and not pre(untested) and time <= firstTestedTime then
        untested := true;
        firstTestedTime := startTime;
      end if;
    end when;

  equation
    status = if atLeastOneFailure then 0 else (if untested then 1 else 2);
    connect(dummy.sortingPort, printViolations.sortingPort);
    connect(margin, statistics.margin)
      annotation (Line(points={{-90,-70},{-70,-70},{-70,-48},{-64,-48}}, color={0,0,127}));

    // attempts: the number of phases in which the property was applicable
    applicable = localProperty <> Property.Undefined;
    when applicable then
       attempts = pre(attempts) + 1;
    end when;

    when printViolations.verdictInstant then
      ok =Requirements.Internal.printViolationsToLogFile(
          printViolations.logFile,
          observationID.name,
          instanceName,
          text,
          atLeastOneFailure,
          untested,
          firstFailureTime,
          attempts);
    end when;
    annotation (Diagram(coordinateSystem(
            preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                                                      graphics),
      Documentation(info="<html>
<p>
This block is used to verify a requirement. The input signal \"property\" can have the
four values Violated, Undecided, Satisfied or Undefined
(<a href=\"modelica://Requirements.Types.Property\">Property</a>). The goal is that \"property\" is
always Satisfied. A requirement is violated, if property = Violated at any instant up to and including the
instant of the verdict, after the event iteration at that instant has settled. It is untested,
if property was Undecided (applicable, but not decided) or Undefined (not applicable) all the time:
the four values collapse to the three verdicts violated / untested / satisfied here, and the log
records beside the verdict the number of <em>attempts</em>, the phases in which the property was
applicable (not Undefined); an untested requirement with 0 attempts was never applicable.
A Boolean signal can be casted to the three-valued logic required by \"property\"
by cast blocks, such as 
<a href=\"modelica://Requirements.LogicalBlocks.BooleanToProperty\">BooleanToProperty</a>,
<a href=\"modelica://Requirements.ChecksInFixedWindow.During\">During</a>, or
<a href=\"modelica://Requirements.ChecksInFixedWindow.WhenRising\">WhenRising</a>
</p>

<p>
In the top level of a model, block <a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a>
has to be dragged. This block prints an information message at the end of a simulation, whether
a Requirement has been violated or untested in the current simulation run.
Furthermore, all Requirement instances store information about the Requirement in a log file
(the default name is \"&lt;root-name&gt;_log.txt\"; this name can be changed via parameter logFile
in the instance of PrintViolations. Exactly one line is printed in the log file for every used
Requirement block that is either violated or untested:
</p>

<p>
If the Requirement instance is violated at least once:
</p>
<pre>
   Requirement violated: &lt;full path name&gt; (at time = &lt;first failure time&gt; s, &lt;n&gt; attempts)
</pre>

<p>
If the Requirement instance is not tested:
</p>

<pre>
   Requirement untested: &lt;full path name&gt; (&lt;n&gt; attempts)
</pre>

<p>
For an example to use the Requirement block in graphical form, see
<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">Examples.Elementary.Verify.Requirement</a>.<br>
For an example to use the Requirement block in textual form, see
<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">Examples.Elementary.Verify.Requirement</a>.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> The instant the verdict is taken at comes from the inner <code>printViolations</code>: <code>terminal()</code>, or <code>evaluationTime</code> when its <code>useEvaluationTime</code> is set (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Four-valued <code>Property</code>: <code>Undefined</code> (not applicable) counts as untested like <code>Undecided</code>; <code>attempts</code>, the number of phases in which the property was applicable, is logged beside the verdict (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Oct. 19, 2026 </td>
    <td valign=\"top\"> Optional violation statistics (<code>computeStatistics</code>, tab Statistics): a
    <a href=\"modelica://Requirements.Verify.ViolationStatistics\">ViolationStatistics</a> on the property, with the
    conditional <code>margin</code> input when <code>useMargin</code> is set, logged as a <code>Statistics</code> line beside the
    verdict and printed in the summary (H. Tummescheit, Model Based Innovation LLC)</td></tr>
<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> Initial values of <code>atLeastOneFailure</code>, <code>untested</code> and <code>status</code> set by one
    equation each instead of an if-equation (same values; OpenModelica could not bring the if-equation into residual form).
    Diagram position of the <code>margin</code> input moved inside the diagram, icon position unchanged (Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end PartialRequirement;

  partial record PartialWatching
    "Partial definition of watch record to observe the signals from a source"
    extends Modelica.Icons.Record;
    String name = "Unknown" "Full path name of data source";
    annotation (Documentation(info="<html>
<p>
Partial record that is the base class of watch records: records that collect the signals of a data
source (for example the instance of a component in a system model) that are needed to formulate requirements.
It only declares the String <b>name</b>, the full path name of the data source; an extending record adds the
observed signals. It is used, for example, in <a href=\"modelica://Requirements.Examples.MotorsWithLosses\">MotorsWithLosses</a>.
</p>
</html>"));
  end PartialWatching;

  partial block PartialRequirements "Partial requirements block"

    parameter String observationName="Unknown"
      "Name of instance from which variables are used for observation"
      annotation(Dialog(group="Observation variables"));
  protected
    inner Requirements.Interfaces.ObservationID observationID(name=observationName)
      "Identification of the observed instance, used by all requirement blocks inside";

    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
              100}}),   graphics={Rectangle(
          extent={{-100,-100},{100,100}},
          lineColor={0,0,127},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
            extent={{-250,150},{250,110}},
            textString="%name",
            lineColor={175,175,175}),       Line(
            points={{-86,-14},{-62,-48},{-28,40}},
            color={0,127,0},
            smooth=Smooth.None,
            thickness=0.5),
          Text(
            extent={{-150,-110},{150,-140}},
            lineColor={0,0,0},
            textString="%observationName")}),
    Documentation(info="<html>
<p>
Partial block to collect a set of requirements that observe the variables of one instance of a model.
It declares the parameter <b>observationName</b>, the name of the instance from which the observed variables
are used, and passes it to the protected <code>inner</code> record
<a href=\"modelica://Requirements.Interfaces.ObservationID\">ObservationID</a>. Every requirement block inside (extending
<a href=\"modelica://Requirements.Interfaces.PartialRequirement\">PartialRequirement</a>) writes this name with its verdict to the log file,
so that the log identifies which instance was observed. The icon shows a white box with a check mark and the
value of observationName below.
</p>
<p>
It is used, for example, in <a href=\"modelica://Requirements.Examples.MotorsWithLosses\">MotorsWithLosses</a>,
<a href=\"modelica://Requirements.Examples.AirCircuitSystem\">AirCircuitSystem</a> and <a href=\"modelica://Requirements.Examples.SimplePumpingSystem\">SimplePumpingSystem</a>.
</p>
</html>"));
  end PartialRequirements;

  partial block PartialVerify
    "Partial model containing the common interfaces to check requirements"
      parameter Boolean printViolated = true
      "= true, if violated requirements shall be printed"
       annotation(choices(checkBox=true));
      parameter Boolean printUntested = true
      "= true, if untested requirements shall be printed"
       annotation(choices(checkBox=true));
      parameter Boolean printSatisfied = true
      "= true, if satisfied requirements shall be printed"
       annotation(choices(checkBox=true));
      parameter Boolean useEvaluationTime = false
      "= true: take the verdict at evaluationTime instead of at terminal() (tools without terminal())"
       annotation(Dialog(tab="Advanced"));
      parameter SI.Time evaluationTime = 1
      "Instant the verdict is taken at when useEvaluationTime = true"
       annotation(Dialog(tab="Advanced", enable=useEvaluationTime));
    final output Real satisfaction = printViolations.satisfaction
      "Satisfaction of all requirements in % (0% ... 100%)";

    inner Verify.PrintViolations printViolations(final printViolated=printViolated,
       final printUntested=printUntested, final printSatisfied=printSatisfied,
       final useEvaluationTime=useEvaluationTime, final evaluationTime=evaluationTime)
      "Inner block that collects and prints the verdicts of all requirements inside"
      annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                        graphics={Rectangle(
          extent={{-100,-100},{100,100}},
          lineColor={0,0,127},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-250,150},{250,110}},
          textString="%name",
          lineColor={0,0,255}),             Line(
            points={{-48,0},{-8,-58},{54,68}},
            color={0,127,0},
            smooth=Smooth.None,
            thickness=1),
          Text(
            extent={{-200,-105},{20,-145}},
            lineColor={0,0,0},
            horizontalAlignment=TextAlignment.Right,
            textString="satisfaction:"),
          Text(
            extent={{0,-105},{100,-145}},
            lineColor={0,0,0},
            textStyle={TextStyle.Bold},
            textString=DynamicSelect("   ",String(satisfaction, format="3.1f")),
            horizontalAlignment=TextAlignment.Right),
          Text(
            extent={{105,-105},{130,-145}},
            lineColor={0,0,0},
            horizontalAlignment=TextAlignment.Left,
            textString="%%")}),
    Documentation(info="<html>
<p>
Base class of a model that verifies requirements: it carries the inner
<a href=\"modelica://Requirements.Verify.PrintViolations\">PrintViolations</a> block and
exposes its parameters. <code>useEvaluationTime</code> and <code>evaluationTime</code> are passed
through for tools that do not support <code>terminal()</code>; see PrintViolations.
</p>
<p>
The output <b>satisfaction</b> is the percentage of satisfied requirements as computed by printViolations,
and is displayed in the icon during and after a simulation. A model that extends from this block contains the
requirement blocks (for example from <a href=\"modelica://Requirements.Verify\">Verify</a>); they access printViolations as
<code>outer</code>. It is used, for example, in <a href=\"modelica://Requirements.Examples.MotorsWithLosses\">MotorsWithLosses</a>.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Parameters <code>useEvaluationTime</code> and <code>evaluationTime</code> passed through to the inner PrintViolations (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end PartialVerify;

  annotation (Documentation(info="<html>
<p>
This package contains the connectors and the partial blocks, records and functions from which the
blocks of the library are built:
</p>
<ul>
<li> <b>Connectors</b> for signals of the 4-valued <a href=\"modelica://Requirements.Types.Property\">Property</a> type
     (<a href=\"modelica://Requirements.Interfaces.PropertyInput\">PropertyInput</a>, <a href=\"modelica://Requirements.Interfaces.PropertyOutput\">PropertyOutput</a>, <a href=\"modelica://Requirements.Interfaces.PropertyVectorInput\">PropertyVectorInput</a>),
     for normalized margins (<a href=\"modelica://Requirements.Interfaces.MarginInput\">MarginInput</a>, <a href=\"modelica://Requirements.Interfaces.MarginOutput\">MarginOutput</a>) and
     for Boolean events (<a href=\"modelica://Requirements.Interfaces.EventInput\">EventInput</a>, <a href=\"modelica://Requirements.Interfaces.EventOutput\">EventOutput</a>).</li>
<li> <b>Partial check blocks</b> that define the interface, the margin output and the icon of the check blocks:
     <a href=\"modelica://Requirements.Interfaces.PartialCheck\">PartialCheck</a> (checks in a fixed window, see <a href=\"modelica://Requirements.ChecksInFixedWindow\">ChecksInFixedWindow</a>),
     <a href=\"modelica://Requirements.Interfaces.PartialResponseWindowCheck\">PartialResponseWindowCheck</a> (one metric in the window after an event, see <a href=\"modelica://Requirements.ControlResponse\">ControlResponse</a>),
     <a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithPropertyOutput\">PartialCheckInSlidingWindowWithPropertyOutput</a> and
     <a href=\"modelica://Requirements.Interfaces.PartialCheckInSlidingWindowWithBooleanOutput\">PartialCheckInSlidingWindowWithBooleanOutput</a> (checks in a sliding time window, see <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>),
     and the optional uncertainty band <a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">PartialUncertaintyBand</a>.</li>
<li> <b>Partial requirement and verification classes</b>:
     <a href=\"modelica://Requirements.Interfaces.PartialRequirement\">PartialRequirement</a> (base class of the requirement blocks in <a href=\"modelica://Requirements.Verify\">Verify</a>),
     <a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>, <a href=\"modelica://Requirements.Interfaces.PartialVerify\">PartialVerify</a>, <a href=\"modelica://Requirements.Interfaces.PartialWatching\">PartialWatching</a> and the
     inner/outer record <a href=\"modelica://Requirements.Interfaces.ObservationID\">ObservationID</a>.</li>
<li> <b>Icon-only partial classes</b> for the other blocks and functions of the library:
     <a href=\"modelica://Requirements.Interfaces.PropertyFunction\">PropertyFunction</a>, <a href=\"modelica://Requirements.Interfaces.PartialBooleanVISO\">PartialBooleanVISO</a>, <a href=\"modelica://Requirements.Interfaces.PartialPropertyVISO\">PartialPropertyVISO</a>,
     <a href=\"modelica://Requirements.Interfaces.PartialConversion\">PartialConversion</a>, <a href=\"modelica://Requirements.Interfaces.PartialConstant\">PartialConstant</a>, <a href=\"modelica://Requirements.Interfaces.PartialExpression\">PartialExpression</a>,
     <a href=\"modelica://Requirements.Interfaces.partialThresholdComparison\">partialThresholdComparison</a>, <a href=\"modelica://Requirements.Interfaces.PartialTriggeredMovingWindow\">PartialTriggeredMovingWindow</a>, <a href=\"modelica://Requirements.Interfaces.PartialSystem\">PartialSystem</a> and
     <a href=\"modelica://Requirements.Interfaces.PartialEnvironment\">PartialEnvironment</a>.</li>
</ul>
<p>
A user normally does not use these classes directly, except the connectors and, for building own
requirement models, <a href=\"modelica://Requirements.Interfaces.PartialRequirements\">PartialRequirements</a>, <a href=\"modelica://Requirements.Interfaces.PartialVerify\">PartialVerify</a> and <a href=\"modelica://Requirements.Interfaces.PartialWatching\">PartialWatching</a>.
</p>
</html>"));
end Interfaces;
