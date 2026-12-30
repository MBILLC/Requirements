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
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "9c10fc72ffd8154b5a5dfef2bac14b3686662fa9429e8fcf3faa7ef2fc754bba",
      effects = {
        __CMP_Effect(id = "source-boolean-constant.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "source-boolean-constant.output/definition",
            referent = "closed-form",
            statement = "The output y equals the given constant, expression or table at every check instant",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: c = false",
            evidence = "report sec 3.7; Testing.Sources.ConstantsAndTables.Constants")})}));
end BooleanConstant;
