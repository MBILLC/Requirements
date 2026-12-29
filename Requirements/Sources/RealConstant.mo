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
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "ab796c3e1f32eb266c7cf3fc71134b41ccdd45b33f1385418c9adc0959269b15",
      effects = {
        __CMP_Effect(id = "source-real-constant.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "source-real-constant.output/definition",
            referent = "closed-form",
            statement = "The output y equals the given constant, expression or table at every check instant",
            tolerance = "1e-6 absolute, checked in every establishing test",
            domain = "as run: c = 2.5",
            evidence = "report sec 3.7; Testing.Sources.ConstantsAndTables.Constants")})}));
end RealConstant;
