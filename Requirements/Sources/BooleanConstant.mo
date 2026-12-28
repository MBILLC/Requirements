within Requirements.Sources;
block BooleanConstant "Output y is a Boolean parameter"
  extends Requirements.Interfaces.PartialConstant;

  parameter Boolean c=true "Fixed Boolean output value" annotation(choices(checkBox=true));
  Modelica.Blocks.Interfaces.BooleanOutput y "Value of Boolean output"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  y = c;
  annotation (defaultComponentName="const1",
      Icon(graphics={
        Text(
          extent={{-90,-15},{90,15}},
          lineColor={0,0,0},
          textString="%c")}),
      Documentation(info="<html>
<p>
Output y is the Boolean constant <b>c</b> defined in the parameter menu.
</p>

<p>
Alternatively component <a href=\"modelica://Requirements.Sources.BooleanExpression\">BooleanExpression</a>
could be used to define a constant. The advantage of BooleanConstant is that a literal value
given as parameter can still be changed after model translation which is not the case for a
literal value defined with BooleanExpression.
</p>
</html>"));
end BooleanConstant;
