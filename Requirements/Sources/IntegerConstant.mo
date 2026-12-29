within Requirements.Sources;
block IntegerConstant "Output y is an Integer parameter"
  extends Requirements.Interfaces.PartialConstant;

  parameter Integer c=0 "Fixed Integer output value";
  Modelica.Blocks.Interfaces.IntegerOutput y "Value of Integer output"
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
Output y is the Integer constant <b>c</b> defined in the parameter menu.
</p>

<p>
Alternatively component <a href=\"modelica://Requirements.Sources.IntegerExpression\">IntegerExpression</a>
could be used to define a constant. The advantage of IntegerConstant is that a literal value
given as parameter can still be changed after model translation which is not the case for a
literal value defined with IntegerExpression.
</p>
</html>"));
end IntegerConstant;
