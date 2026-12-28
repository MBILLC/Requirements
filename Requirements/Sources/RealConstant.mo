within Requirements.Sources;
block RealConstant "Output y is a Real parameter"
  extends Requirements.Interfaces.PartialConstant;

  parameter Real c=0.0 "Fixed Real output value";
  Modelica.Blocks.Interfaces.RealOutput y "Value of Real output"
                              annotation (Placement(transformation(
          extent={{100,-10},{120,10}}, rotation=0), iconTransformation(extent={{100,-10},
            {120,10}})));
equation
  y = c;
  annotation(defaultComponentName="const1",
      Icon(graphics={
        Text(
          extent={{-90,-15},{90,15}},
          lineColor={0,0,0},
          textString="%c")}),
Documentation(info="<html>
<p>
Output y is the Real constant <b>c</b> defined in the parameter menu.
</p>

<p>
Alternatively component <a href=\"modelica://Requirements.Sources.RealExpression\">RealExpression</a>
could be used to define a constant. The advantage of RealConstant is that a literal value
given as parameter can still be changed after model translation which is not the case for a
literal value defined with RealExpression.
</p>
</html>"));
end RealConstant;
